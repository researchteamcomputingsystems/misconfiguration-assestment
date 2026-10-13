LLM-Based Security Misconfiguration Detection in Configuration Files

📖 Overview

This repository contains a dataset and experimental results for evaluating the ability of Large Language Models (LLMs) to identify security misconfigurations, weaknesses, and potential vulnerabilities in configuration files across different technologies.

The project investigates how effectively different LLMs can analyze configuration files, recognize insecure settings, and identify potential security risks.

Three LLMs were evaluated:

* Qwen3-Coder
* DeepSeek-Coder
* Gemma 4

The evaluation was conducted using Ollama, allowing the models to analyze configuration files in a local environment.

Each configuration file was evaluated 10 independent times per model to assess detection performance and consistency across repeated runs.

The repository provides the configuration datasets, individual model responses, and aggregated evaluation results in JSON and Excel formats, including charts for visual analysis.

⸻

🎯 Objectives

The main objectives of this project are to:

1. Evaluate LLM detection capabilities: Assess the ability of different LLMs to identify security misconfigurations, weaknesses, and vulnerabilities in configuration files.
2. Compare model performance: Analyze differences in detection capabilities between Qwen3-Coder, DeepSeek-Coder, and Gemma 4.
3. Measure consistency: Evaluate how consistently each model identifies security issues across 10 independent runs of the same configuration file.
4. Analyze technology-specific performance: Investigate whether detection capabilities vary depending on the configuration technology.
5. Provide reproducible evaluation data: Make the datasets, individual model outputs, and summarized results available for further research.

⸻

🛠️ Supported Configuration Technologies

The dataset includes configuration files from multiple technologies commonly used in web servers, application deployment, databases, and infrastructure management.

These include:

Technology	Category
Apache HTTP Server	Web Server
Nginx	Web Server / Reverse Proxy
Docker	Containerization
Kubernetes	Container Orchestration
PHP	Application Runtime
OpenSSH	Remote Access / SSH
Database Systems	Database Configuration
Other Technologies	Additional Infrastructure Configurations

Each technology contains configuration files designed to evaluate the models’ ability to recognize both secure configuration practices and security-related issues.

⸻

📂 Repository Structure

The repository is organized into two main components: the configuration datasets and the experimental results.

.
├── Dataset/
│   ├── Apache/
│   │   ├── ...
│   ├── Docker/
│   │   ├── ...
│   ├── Kubernetes/
│   │   ├── ...
│   ├── Nginx/
│   │   ├── ...
│   ├── PHP/
│   │   ├── ...
│   ├── OpenSSH/
│   │   ├── ...
│   └── ...
│
├── Results/
│   ├── Qwen3-Coder/
│   │   └── ...
│   ├── DeepSeek-Coder/
│   │   └── ...
│   ├── Gemma-4/
│   │   └── ...
│   ├── summarized_results.xlsx
│   └── summarized_results.json
│
└── README.md

⸻

📊 Dataset Description

The dataset consists of configuration files representing different security scenarios across the supported technologies.

It includes both correctly configured settings and intentionally introduced security misconfigurations.

For each technology, the dataset provides two main types of files.

1. Configuration Descriptions (Ground Truth)

These files document the security characteristics of the configuration examples.

They include descriptions of:

* Correct and secure configuration settings.
* Intentionally introduced misconfigurations.
* Security weaknesses associated with insecure settings.
* Potential vulnerabilities resulting from configuration choices.

These descriptions serve as the ground truth for evaluating the security issues identified by the LLMs.

2. Raw Configuration Files

The raw configuration files contain the actual configuration content submitted to the LLMs during evaluation.

These files:

* Represent configuration settings for their respective technologies.
* Include secure and potentially insecure configuration parameters.
* Are used as the input for the models running through Ollama.
* Allow the same configuration scenarios to be evaluated across different models.

The separation between ground-truth descriptions and raw configuration files enables systematic comparison between the expected security findings and the issues detected by each model.

⸻

🧠 Evaluated Large Language Models

Three LLMs were selected to evaluate their ability to perform security analysis on configuration files.

Model	Evaluation Task	Runs per Configuration
Qwen3-Coder	Security Misconfiguration Detection	10
DeepSeek-Coder	Security Misconfiguration Detection	10
Gemma 4	Security Misconfiguration Detection	10

All models were executed using Ollama, which enables local inference of large language models.

The evaluation focuses on their ability to identify security-relevant issues within configuration files without relying on traditional rule-based configuration scanners.

⸻

🔬 Evaluation Methodology

The experimental methodology consists of four main stages.

Step 1: Dataset Preparation

Configuration files were collected or prepared for multiple infrastructure and application technologies.

Each dataset includes documented secure settings and security misconfigurations, providing a reference for evaluating model predictions.

Step 2: LLM-Based Configuration Analysis

Each raw configuration file was submitted to the three evaluated LLMs through Ollama.

The models were tasked with analyzing the configuration content and identifying potential:

* Security misconfigurations
* Insecure configuration settings
* Security weaknesses
* Potential vulnerabilities

Step 3: Repeated Evaluation

To investigate the consistency and reliability of the models, each configuration file was evaluated 10 times with each model.

For a dataset containing (N) configuration files, the experimental design produces:

[
\text{Total Evaluations} = N \times 3 \times 10
]

Where:

* N = Total number of configuration files.
* 3 = Number of evaluated LLMs.
* 10 = Number of evaluation runs per configuration file per model.

This approach enables the analysis of variations in model responses across repeated evaluations of identical inputs.

Step 4: Results Collection and Analysis

The outputs generated by each model were collected and organized according to the corresponding LLM.

The results were subsequently summarized to facilitate comparisons across:

* Different LLMs
* Configuration technologies
* Individual configuration files
* Repeated evaluation runs

Aggregated results and visualizations are provided to support further analysis of model performance.

⸻

📈 Results

The Results/ directory contains the experimental outputs generated during the evaluation.

Individual Model Results

Each model has a dedicated directory containing the results of its evaluation runs.

These files provide access to the individual model responses, allowing researchers to examine the detected security issues and analyze differences between repeated executions.

Summarized Results

Two additional files provide aggregated evaluation data.

summarized_results.xlsx

An Excel workbook containing summarized experimental results and charts.

It enables visual analysis and comparison of the models’ detection performance across the evaluated technologies.

summarized_results.json

A JSON representation of the summarized experimental results.

This format facilitates programmatic access to the evaluation data for further statistical analysis, visualization, or integration into other research workflows.

Analysis Opportunities

The provided results can be used to investigate questions such as:

* Which LLM identifies the greatest number of security misconfigurations?
* How does detection performance vary across configuration technologies?
* How consistent are the models across repeated evaluations?
* Which types of security weaknesses are more frequently detected?
* What differences exist between the security findings reported by each model?

Note: The number of reported security issues does not necessarily indicate detection accuracy. A model may report incorrect or unsupported findings. Accurate performance assessment requires comparison against the documented ground truth.

⸻

🔁 Reproducibility

The repository provides the datasets and recorded model outputs necessary to inspect and analyze the experimental results.

The original evaluations were performed using Ollama.

Researchers interested in reproducing or extending the experiments can use the provided raw configuration files as inputs for the evaluated models.

Requirements

* Ollama
* Access to the evaluated LLMs
* Sufficient computational resources to run the selected models

General Reproduction Procedure

1. Install and configure Ollama.
2. Download the required LLMs.
3. Select a raw configuration file from the dataset.
4. Submit the configuration content to the selected model using the evaluation prompt.
5. Repeat the evaluation 10 times for each configuration file and model.
6. Collect and store the generated responses.
7. Compare the detected security issues against the corresponding ground-truth descriptions.
8. Analyze and aggregate the results.

For exact experimental reproduction, the original model versions, inference parameters, prompts, and execution conditions should be preserved.

⸻

🔍 Potential Research Applications

This repository can support research in several areas, including:

* LLM-based security analysis: Investigating the effectiveness of language models for identifying insecure configurations.
* Automated misconfiguration detection: Exploring LLMs as potential tools for security configuration auditing.
* LLM benchmarking: Comparing security analysis capabilities across different language models.
* Model reliability: Studying the consistency of security findings across repeated executions.
* Infrastructure security: Analyzing security issues in web servers, containers, databases, and application environments.
* Security tool development: Supporting the development and evaluation of AI-assisted configuration auditing systems.

⸻

⚠️ Limitations

Several considerations should be taken into account when interpreting the experimental results.

LLM-generated findings may be inaccurate. Models can produce false positives, overlook existing misconfigurations, or incorrectly interpret configuration parameters.

Detection performance may vary across runs. Repeated evaluations can produce different responses, even when the same configuration file is provided.

Configuration context matters. Some security settings depend on deployment requirements, application architecture, and operational constraints. A configuration considered insecure in one environment may be appropriate in another.

Results are model-specific. The findings reflect the evaluated models and experimental conditions and should not be generalized to all LLMs or model versions.

LLM analysis does not replace security auditing. Model-generated findings should be validated using appropriate security tools, documentation, and expert review.

⸻

🔐 Security Disclaimer

The configuration files included in this repository are intended for research, educational purposes, and security evaluation.

Some files intentionally contain insecure settings, weaknesses, or security misconfigurations.

Do not deploy these configurations in production environments without reviewing and validating their security implications.

The purpose of this dataset is to support research into automated security misconfiguration detection and the capabilities of Large Language Models.

⸻

🤝 Contributions

Contributions that improve or extend the dataset and evaluation results are welcome.

Potential contributions include additional configuration technologies, new security misconfiguration scenarios, evaluations using other LLMs, and improved analysis or visualization methods.

⸻

📄 License

Please refer to the repository’s LICENSE file for information regarding usage, distribution, and modification permissions.

⸻

📚 Citation

If you use this dataset or the experimental results in academic research, please cite the associated repository or publication.

Citation information can be added here when available.

⸻

📬 Contact

For questions, suggestions, or research collaboration, please open an issue in this repository.