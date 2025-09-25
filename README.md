# pMTnet
Deep learning neural network prediction tcr binding specificity to peptide and HLA based on peptide sequences. Please refer to our paper for more details: 'Deep learning-based prediction of T cell receptor-antigen binding specificity.'(https://www.nature.com/articles/s42256-021-00383-2) Lu, T., Zhang, Z., Zhu, J. et al. 2021.
![preview](https://github.com/tianshilu/pMTnet/blob/master/example_pic/pic1.png)
## Online prediction
The online tool for prediction is available here : https://dbai.biohpc.swmed.edu/pmtnet/index.php
## Dependencies
python(version>3.0.0) ; 
tensorflow (version>1.5.0) ; 
numpy (version=1.16.3) ; 
keras (version=2.2.4) ; 
pandas (version=0.23.4) ; 
scikit-learn (version=0.20.3) ; 
scipy (version=1.2.1)
## Guided Tutorial
Command:
```
python pMTnet.py -input input.csv -library library -output output_dir -output_log test/output/output.log
```
* input.csv: input csv file with 3 columns named as "CDR3,Antigen,HLA": TCR-beta CDR3 sequence, peptide sequence, and HLA allele. \
![Input_file_example](https://github.com/tianshilu/pMTnet/blob/master/example_pic/input_file_example.png)
For more details about CDR3 encoding, please refer to https://github.com/jcao89757/TESSA.
* library: diretory to the downloaded library with trained models, hla sequences, background TCR sequences, and Atchley Factors table.
* output_dir : diretory you want to save the output
* output_log : local directory to log file with CDR, Antigen, HLA information and predicted binding rank.\


## Example 
The example input file is under test/input/.\
Comand :
```
python pMTnet.py -input test/input/test_input.csv -library library -output test/output -output_log test/output/output.log
```
The output for test_input.csv is under test/output.

## Output file example
pMTnet outputs a table with 4 columns: CDR3 sequences, antigens sequences, HLA alleles, and ranks for each pair of TCR/pMHC. The rank reflects the percentile rank of the predicted binding strength between the TCR and the pMHC with respect to the 10,000 randomly sampled TCRs against the same pMHC. A lower rank considered a good prediction. The sequences of 10,000 background TCRs can be fold under https://github.com/tianshilu/pMTnet/tree/master/library/bg_tcr_library. 
![Output file example](https://github.com/tianshilu/pMTnet/blob/master/example_pic/output_file_example.png)


## Docker Setup

An initial docker setup has been created to allow running the above example
in a docker container.

To build docker image:

```bash
## WARNING: this container is running ubuntu 16.04.3 which
##          reached end of standard support in April 2021
##          https://documentation.ubuntu.com/project/release-team/list-of-releases/
docker build -t pmtnet .
```

This container is running an old version of ubuntu because of difficulties
installing tensorflow 1.5.0 in newer base images.

To run example calculation:

```bash
mkdir example_results
docker run  --rm \
   -v ./example_results:/app/example_results \
   -v ./test/input:/app/test/input:ro \
   pmtnet
```

WARNING: the results from the calculation have different column order
and output from `test/output/predictions.csv`. Were the results
in `test/output/predictions.csv` generated with a different version of the code?

For reference, here are the installed python packages in the image:

```bash
tfuser@f2296b79bb47:/app$ python --version
Python 3.5.2
tfuser@f2296b79bb47:/app$ pip freeze
absl-py==0.1.9
bleach==1.5.0
cycler==0.10.0
decorator==4.2.1
entrypoints==0.2.3
futures==3.1.1
h5py==2.7.1
html5lib==0.9999999
ipykernel==4.8.0
ipython==6.2.1
ipython-genutils==0.2.0
ipywidgets==7.1.1
jedi==0.11.1
Jinja2==2.10
jsonschema==2.6.0
jupyter==1.0.0
jupyter-client==5.2.2
jupyter-console==5.2.0
jupyter-core==4.4.0
Keras==2.2.4
Keras-Applications==1.0.8
Keras-Preprocessing==1.1.2
Markdown==2.6.11
MarkupSafe==1.0
matplotlib==2.1.2
mistune==0.8.3
nbconvert==5.3.1
nbformat==4.4.0
notebook==5.3.1
numpy==1.14.0
pandas==0.23.4
pandocfilters==1.4.2
parso==0.1.1
pexpect==4.3.1
pickleshare==0.7.4
Pillow==5.0.0
prompt-toolkit==1.0.15
protobuf==3.5.1
ptyprocess==0.5.2
pycurl==7.43.0
Pygments==2.2.0
pygobject==3.20.0
pyparsing==2.2.0
python-apt==1.1.0b1
python-dateutil==2.6.1
pytz==2017.3
PyYAML==5.3.1
pyzmq==16.0.4
qtconsole==4.3.1
scikit-learn==0.19.1
scipy==1.0.0
Send2Trash==1.4.2
simplegeneric==0.8.1
six==1.11.0
sklearn==0.0
tensorflow==1.5.0
tensorflow-tensorboard==1.5.0
terminado==0.8.1
testpath==0.3.1
tornado==4.5.3
traitlets==4.3.2
wcwidth==0.1.7
webencodings==0.5.1
Werkzeug==0.14.1
widgetsnbextension==3.1.3
```
