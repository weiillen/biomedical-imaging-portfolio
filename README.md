[README.md](https://github.com/user-attachments/files/36871352/README.md)
# biomedical-imaging-portfolio# Biomedical Imaging — MATLAB Simulations and Image Reconstruction

A collection of selected work from **Introduction to Biomedical Imaging (EE441000)** at National Tsing Hua University, Fall 2026.

I explored how medical images are formed from measured signals, how reconstruction algorithms recover spatial information, and how imaging parameters affect resolution, contrast, noise, and artifacts. The projects cover ultrasound, MRI, X-ray and computed tomography (CT), supported by Fourier analysis and MATLAB simulations.

## Highlights

| Ultrasound: dynamic receive focusing | CT: filtered backprojection |
| :---: | :---: |
| ![Successive ultrasound array contributions](media/ultrasound-beamforming.gif) | ![CT reconstruction as projections accumulate](media/ct-filtered-backprojection.gif) |
| [Original MP4](media/ultrasound-beamforming.mp4) | [Original MP4](media/ct-filtered-backprojection.mp4) |

| MRI: k-space reconstruction (synthetic demo) | X-ray: dual-energy imaging (synthetic demo) |
| :---: | :---: |
| ![Synthetic MRI illustrating DC offset and foldover](media/mri-synthetic.png) | ![Synthetic dual-energy material decomposition](media/xray-synthetic.png) |

The ultrasound and CT animations are selected results from my coursework. The MRI and X-ray illustrations are new synthetic portfolio examples, not original experimental results.

## Projects

| Topic | Methods and concepts | Demo |
| --- | --- | --- |
| [Fourier analysis](#1-fourier-analysis) | FFT, zero-padding, spectral leakage, frequency resolvability | [MATLAB](matlab/fourier_demo.m) |
| [Ultrasound image formation](#2-ultrasound-image-formation) | Synthetic aperture focusing, apodization, envelope detection, PSF | [MATLAB](matlab/ultrasound_demo.m) |
| [Ultrasound speckle](#3-ultrasound-speckle) | Rayleigh and exponential statistics, spatial filtering, correlation | [MATLAB](matlab/speckle_demo.m) |
| [MRI and k-space](#4-mri-and-k-space) | 2D IFFT, DC correction, sampling, artifacts, partial Fourier | [MATLAB](matlab/mri_demo.m) |
| [X-ray imaging](#5-x-ray-imaging) | Beer–Lambert law, contrast, dual-energy decomposition | [MATLAB](matlab/xray_demo.m) |
| [CT reconstruction](#6-ct-reconstruction) | Sinograms, backprojection, reconstruction filters, sampling artifacts | [MATLAB](matlab/ct_demo.m) |

### 1. Fourier analysis

Compared direct Fourier analysis with FFT-based calculations and investigated the effect of zero-padding and observation time.

| 2 ms observation | 8 ms observation |
| :---: | :---: |
| ![Two-tone spectrum from 2 ms record](media/fourier-2ms.png) | ![Two-tone spectrum from 8 ms record](media/fourier-8ms.png) |

**What I learned:** Zero-padding makes frequency-domain sampling denser, but resolving closely spaced frequencies depends primarily on the length of the acquired signal.

### 2. Ultrasound image formation

Implemented delay-and-sum dynamic receive focusing for a simulated 65-element array. Reconstructed three point targets at depths of 25, 35 and 45 mm using envelope detection and log compression, and compared uniform and Hann apodization.

![B-mode comparison with and without Hann apodization](media/ultrasound-apodization.png)

| Lateral beam profile | Axial and lateral PSF profiles |
| :---: | :---: |
| ![Apodization beam profile](media/ultrasound-beam-profile.png) | ![PSFs at multiple depths](media/ultrasound-psf.png) |

- Hann apodization reduced the estimated peak sidelobe level from **−17.13 dB to −39.04 dB**, at the cost of a wider main lobe.
- Measured −6 dB lateral beam width increased from **0.460 to 0.830 mm** between 25 and 45 mm depth.
- Axial beam width remained approximately **0.177 mm** under the tested conditions.

I also investigated spatial sampling, sound-speed mismatch, and the effect of focusing-delay update intervals.

**What I learned:** Focusing and apodization change the PSF; lateral and axial resolution respond differently to imaging depth and system parameters.

[Resolution measurements (CSV)](results/ultrasound_psf.csv)

### 3. Ultrasound speckle

Analyzed simulated B-mode images of tissue-mimicking phantoms, comparing amplitude and intensity distributions, inclusion detectability, low-pass filtering, and speckle tracking.

| Amplitude histogram | Intensity histogram |
| :---: | :---: |
| ![Amplitude distribution](media/speckle-amplitude.png) | ![Intensity distribution](media/speckle-intensity.png) |

| Spatial filtering | Speckle tracking |
| :---: | :---: |
| ![Unfiltered and filtered simulated image](media/speckle-filtering.jpg) | ![Correlation versus lateral displacement](media/speckle-tracking.png) |

The measured mean-to-standard-deviation ratios in the background were **1.925** (amplitude) and **1.024** (intensity), close to the theoretical Rayleigh and exponential values of 1.91 and 1.00. Cross-correlation also identified the simulated 5-pixel lateral shift.

**What I learned:** Speckle can hide low-contrast structures, but its spatial correlation can also be used to estimate motion.

[Speckle statistics (CSV)](results/speckle_snr.csv)

### 4. MRI and k-space

Reconstructed images from 256 × 256 complex k-space data using a 2D inverse Fourier transform. Studied receiver DC offset, phase-encoding undersampling, missing frequency components, interference artifacts, and half-Fourier imaging.

![Synthetic example of k-space DC offset, correction, and undersampling](media/mri-synthetic.png)

In the original coursework, a constant receiver offset produced a bright central image artifact; removing the offset substantially improved image visibility. The example above uses a synthetic phantom rather than the course-provided MRI data. 

**What I learned:** The spacing and extent of k-space sampling determine field of view and spatial detail. Missing samples and errors in the acquired signal can become structured image artifacts.

### 5. X-ray imaging

Analyzed photon attenuation through tissue and blood at different energies using the Beer–Lambert law:

$$I = I_0 e^{-\mu d}$$

Compared vessel contrast at 15 and 40 keV in an idealized attenuation problem and studied how contrast agents and energy-dependent attenuation can improve material discrimination. Also reviewed the distinction between exposure, absorbed dose, and effective dose.

![Synthetic two-energy transmission and basis material images](media/xray-synthetic.png)

The synthetic example illustrates material decomposition from two attenuation measurements using assumed coefficients; it is not a clinical simulation.

**What I learned:** Contrast depends on differences in attenuation, not simply on brightness. Dual-energy measurements can help separate materials with different energy dependence.

### 6. CT reconstruction

Generated a sinogram and reconstructed a 128 × 128 phantom using simple and filtered backprojection. Compared Ram-Lak, Shepp–Logan, Cosine, Hamming and Hann filters, and tested reduced detector-ray and angular-view sampling.

| Sinogram | Simple backprojection |
| :---: | :---: |
| ![Sinogram of course phantom](media/ct-sinogram.jpg) | ![Blurred laminogram](media/ct-backprojection.jpg) |

| Ram-Lak reconstruction | Hann reconstruction |
| :---: | :---: |
| ![Ram-Lak filtered reconstruction](media/ct-ram-lak.jpg) | ![Hann filtered reconstruction](media/ct-hann.jpg) |

Measured −6 dB point spread function widths in the original simulation:

| Filter | Axial (mm) | Lateral (mm) |
| --- | ---: | ---: |
| None | 8.56 | 8.56 |
| Ram-Lak | 6.00 | 6.00 |
| Shepp–Logan | 6.32 | 6.32 |
| Cosine | 7.76 | 7.76 |
| Hamming | 8.32 | 8.32 |
| Hann | 9.12 | 9.12 |

Ram-Lak provided the smallest measured PSF width. Hann produced a smoother image and broader PSF. Reducing the number of angles produced directional streaking, while reducing detector sampling caused loss of detail and sampling artifacts.

**What I learned:** Reconstruction quality depends on both frequency-domain filtering and the completeness of measured projection data.

[CT filter measurements (CSV)](results/ct_psf.csv)

## Repository structure

```text
biomedical-imaging-portfolio/
├── README.md
├── matlab/      # Standalone synthetic portfolio demos
├── media/       # Selected coursework figures and animations
└── results/     # Selected quantitative results from the coursework
```

## Running the demos

Open any script in `matlab/` and run it in MATLAB. The ultrasound script uses Signal Processing Toolbox; the CT script uses Image Processing Toolbox. The other examples use base MATLAB functions.

The scripts are new, AI-assisted portfolio companion examples based on the concepts studied in the course. They are not the original homework submissions, and were not run in MATLAB during repository preparation. Their outputs are illustrative and need not match the reported coursework measurements.

## Acknowledgments

Course: Introduction to Biomedical Imaging, Department of Electrical Engineering, National Tsing Hua University. Course templates and simulation resources were provided by Prof. Meng-Lin Li.

This repository is an educational portfolio, not a clinical tool. Selected coursework figures and animations are derived from course-provided materials and simulations. Full assignment documents, instructor templates, raw MRI data and student identifiers are not included. Review course sharing rules and rights to derived results before making the repository public.
