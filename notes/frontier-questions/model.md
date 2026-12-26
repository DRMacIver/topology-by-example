# How the selection model was fitted

For each of three pilots we used three fresh Codex sessions (GPT-6, OpenAI).
Each session saw a disjoint batch of signed property names and definitions
with shuffled identifiers. Each question had one reader. A reader
could propose a construction, a refutation or a two-sided independence argument,
or return UNSOLVED. The training label is whether the reviewer proposed an
answer. It measures a particular attempt. Correctness is a separate question.

For each signed literal we record two bits. One records its presence in
the question and the other its presence in the exact propositional
closure. We append the arity, closure size and positive and negative
closure counts. We standardise those four counts within each training fold.
An L2 logistic regression (`C=0.1`) predicts a proposed resolution. Five
stratified folds supply out-of-fold logits. A one-dimensional logistic
regression (`C=1`) fits the Platt slope and intercept to these logits. We
refit the base model on all eligible pilot items and absorb this affine
map into its weights and intercept. The selection score is one minus the
resulting probability. The pilots and release use different sampling
distributions, so calibration on one can fail on another.

## Pilot checks

The three pilots used the earlier library with fingerprint
`2dc5f41dad1b35b0`. They shared no exact propositional closures. We
screened them with bounded queries, without the full operator witness
search used for release. The first drew on 500 candidates at each arity
from three through six. We selected 60 at each of the first three arities
and 24 at arity six. The second used 1,250 candidates at each arity
and selected 480 across arities. The third focused on questions the
first model scored highly. It used the top 5,000 distinct closures
from a broader candidate sample and selected 300 after screening.
The draw seeds were 177326, 177327 and 177330.

| Pilot | Questions | YES | NO | INDEPENDENT | UNSOLVED |
| --- | ---: | ---: | ---: | ---: | ---: |
| First | 204 | 140 | 32 | 2 | 30 |
| Second | 480 | 304 | 82 | 3 | 91 |
| High scores | 300 | 130 | 14 | 0 | 156 |

Before pooling the first two pilots, we used the first model to predict
the second. Ordered by increasing predicted probability of UNSOLVED, the
five groups of 96 gave 3, 8, 14, 25 and 41 UNSOLVED responses. The area
under the ROC curve was 0.761.

On the third pilot, the first model had little power to distinguish
questions within its high-scoring tail (AUC 0.464). Before using any of
the third pilot's responses in a fit, we scored those 300 questions with
the model trained on the first 684. It predicted 50.7% UNSOLVED overall.
The five groups of 60 yielded 12, 27, 37, 39 and 41 UNSOLVED responses
(AUC 0.694).

## Frozen coefficients

The release uses the later library with fingerprint `95d8da2a26dfa79e`.
The predicates and their order were unchanged. The enlarged pool gave
witnesses for two pilot questions. We omitted those two from fitting and
excluded all 984 questions from selection. We recomputed all 984 closures
on the updated clauses and checked them independently with CaDiCaL.
They were still satisfiable and distinct.

Of the 982 retained responses, 572 were YES, 128 NO, 5 INDEPENDENT and
277 UNSOLVED. The pooled out-of-fold ROC AUC was 0.859. This measures how
well the scores rank UNSOLVED responses above proposed answers. The fitted
Platt slope was 0.981960 and the intercept was 0.007479. We split by
question, mixing readers and sampling designs across folds, including the
adaptively selected third pilot. These numbers describe the pilot mixture.
They cannot establish calibration on the release or the correctness of
any proposed answers. The release audit uses fresh questions and fresh
readers and records proof acceptance separately.

[model.json](model.json) supplies the fitted coefficients.
[holdout.json](holdout.json) identifies the pilot questions in the pinned
property order. Code `2*i` is positive and `2*i+1` is negative, starting at
index zero. Selection removes the entire strongly connected component of
any candidate with the same closure as a pilot question. Individual
judgements and proof attempts are kept out of the release and the
repository.

## Fitting on a separate set of attempts

[frontier_calibration.py](../../tools/frontier_calibration.py) pins its
dependencies. For a fit on another set of attempts, supply two JSON arrays
with one entry per question. An item has an integer `blind_id` and a
`lits` array of signed codes. A rating has the same `blind_id` and one
of the four `answer` strings in the table. The five folds require at least
five UNSOLVED responses and five proposed answers. Omit any verification
field for an informal pilot. Use the knowledge base and pool for these items.

```sh
OPENBLAS_NUM_THREADS=1 uv run tools/frontier_calibration.py \
  --items items.json --ratings ratings.json --out fitted.json fit \
  --kb kb.json --pool pool.bin --seed 1773
```

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
