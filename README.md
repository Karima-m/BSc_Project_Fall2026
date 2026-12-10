
# Assigning Edge Weights in a Wikipedia Biography Network 

## Description
This project examines how accurately different NLP models can assign edge weights in a network of Wikipedia biographies. The weight of an edge is the number of times a person is mentioned in another person's biography, which is difficult to estimate in ambiguous cases where people share a name, such as Napoleon I and Napoleon III. To evaluate this, we created a manually annotated ground truth of 449 edges of Napoleon I from English Wikipedia, covering 46 incoming and 403 outgoing edges. We compare two spaCy NER pipelines, DBpedia Spotlight and two ReLiK entity linking models against this ground truth, both on their overall performance and on the ambiguous cases.

## Installing 
- To reproduce the results, create an environment using `environment.yml`.

## Reproduce the Results

The final predicted weights, as well as the ground truth, are saved in `data/weight_files/all_weights.csv`.

Run the notebook `notebooks/07_analysis.ipynb` to compute:
- Basic statistics of the ground truth.
- Spearman and log Pearson correlation coefficients.
- MSE and RMSE on log values.
- Classification metrics, such as precision, recall, and F1-score.

Run the notebook `notebooks/08_plots.ipynb` to produce the following plots:
- The distribution of ground truth edge weights (`gt_weight_distribution.pdf`)
- Distribution of previous Spotlight weights, coloured by quantiles used for sampling (`sample_distribution.pdf`)
- Log scatter plots of the predicted vs. ground truth edge weights (`log_scatter_plot_1.pdf` & `log_scatter_plot_1.pdf`)

## Model Versions
To get our results we used the following model versions: 


### spaCY

| Model | Model Name| Model Download |
|----------|----------|----------|
| LG | en_core_web_lg| https://github.com/explosion/spacy-models/releases/download/en_core_web_lg-3.7.1/en_core_web_lg-3.7.1-py3-none-any.whl |
| TRF | en_core_web_trf  | https://github.com/explosion/spacy-models/releases/download/en_core_web_trf-3.7.3/en_core_web_trf-3.7.3-py3-none-any.whl |


### Spotlight 
- **Spotlight:** `dbpedia-spotlight.jar` version 1.1 (Generated 2021-03-07)
- **Model:** English (`en`), built 2022-07-16 (model format 1.0)

### ReLiK
| Model | Model Hash |Default Parameters
|----------|----------|----------|
| sapienzanlp/relik-entity-linking-base| 43bdc348b00238eb566d5112180e50e741304aa7 | top_k: 100; window_size: 32; window_stride: 16 |
| relik-ie/relik-cie-small    | aefb0ec0a58c493a9d981d47eec4a10341ff15b3 |top_k: 100; window_size: 64; window_stride: 32 |

We used the default parameters for the models which can also be found at 
https://huggingface.co/sapienzanlp/relik-entity-linking-base/blob/main/config.yaml and 
https://huggingface.co/relik-ie/relik-cie-small/blob/main/config.yaml. 


## Authors

Karima Mahdaoui, kmah@itu.dk

Felicia Sørensen, feso@itu.dk 

## Use of AI
Generative AI, specifically *Claude Opus 5.5*, was used for generating and revising code.