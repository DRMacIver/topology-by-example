# Blind trial of Frontier Questions 1.0.0

The three readers left 40 of 120 questions unanswered (33.3%).
The [selection model](model.md) predicted 57.6% for this sample and
57.8% for the whole release. It overestimated the rate in every score
group. Readers left two questions unanswered in the lowest group and
sixteen in the highest.

## Design

We fixed the [protocol](validation.md) before selection and froze the
order and archive before drawing any questions. We used the
[source revision](https://github.com/DRMacIver/topology-by-example/tree/42b181ace7a19e85262222ab014f6de578239cf4)
and archive SHA-256
`b7f923d16913db4f7d5057e601f7b3bac1fea8d6d11e12db7031725d355d68c4`.
The [two ways of replaying the draw](README.md#replaying-the-validation-draw)
with seed `17732601` produced identical packets and keys.

We sorted all 10,000 questions by increasing predicted probability of
an UNSOLVED response. From each successive group of 2,000 we drew 24
questions without replacement, eight for each reader. No question went
to more than one reader. Every question had the same chance of inclusion.

The readers were three fresh Codex sessions (GPT-6, OpenAI). Each
received the same brief, signed property names and the relevant
definitions, with no scores, ranks, search results or access to the
other readers' responses. The brief ruled out outside material, library
searches and solvers. Each reader worked through 40 questions without
a fixed time limit per question. We locked the responses before
independent review and proof development. Nothing in the trial changed
the release.

## Results

The prediction is the mean predicted probability of an UNSOLVED
response among the questions drawn in each group. The next four
columns classify the initial responses. Immediate counts the arguments
readers regarded as routine. Checked counts the questions for which a
subsequent Lean proof established the proposed direction.

| Group | Drawn | Prediction | YES | NO | INDEPENDENT | UNSOLVED | Immediate | Checked |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Quintile 1 | 24 | 37.2% | 20 | 2 | 0 | 2 | 0 | 22 |
| Quintile 2 | 24 | 45.5% | 15 | 4 | 0 | 5 | 2 | 19 |
| Quintile 3 | 24 | 56.2% | 16 | 2 | 1 | 5 | 1 | 18 |
| Quintile 4 | 24 | 68.1% | 9 | 3 | 0 | 12 | 0 | 12 |
| Quintile 5 | 24 | 80.9% | 6 | 2 | 0 | 16 | 1 | 8 |
| Reader 1 | 40 | 57.7% | 20 | 4 | 0 | 16 | 0 | 24 |
| Reader 2 | 40 | 57.0% | 22 | 3 | 0 | 15 | 2 | 25 |
| Reader 3 | 40 | 58.0% | 24 | 6 | 1 | 9 | 2 | 30 |
| All | 120 | 57.6% | 66 | 13 | 1 | 40 | 4 | 79 |

| Outcome | Count | Rate | Wilson interval |
| --- | ---: | ---: | ---: |
| Reader left the question unanswered | 40 | 33.3% | 25.5% to 42.2% |
| Reader judged the argument immediate | 4 | 3.3% | 1.3% to 8.3% |
| No proof accepted | 41 | 34.2% | 26.3% to 43.0% |

These pooled 95% Wilson intervals describe the trial. They ignore
reader effects and correlations between related questions. The
readers saw different questions, so differences between their rates
cannot be attributed to the readers alone.

## From proposed answers to checked proofs

Separate reviewers checked all 80 proposed answers against the definitions.
They supported 78 arguments and found gaps in two. They agreed with
all four judgements of immediacy and also counted one more argument
as immediate. The table keeps the original judgements.

In the proof phase we could search the library and change the argument
while retaining the proposed answer. We independently reviewed the
terms before running [the checker](../../docs/verification.md#interpreting-a-checked-answer)
on the signed questions in the frozen archive. Lean accepted 66 proofs
of existence and 13 refutations, including proofs for both proposals
where the reviewers had found gaps. All four immediate answers had
checked proofs.

One proof was missing and none was rejected. An argument for opposite
answers under different hypotheses fell short of the required
independence certificate. That certificate requires two countable
transitive models of ZFC that disagree on a closed sentence. A reviewer
must also check that the sentence expresses the question in those
models. A Lean proof of agreement in the ambient universe alone cannot
ensure this. No independence certificate was submitted.

The checks establish the Lean statements. They do not translate proofs
into ZFC derivations. We used the library at the release revision,
with ordinary imports and five explicit `import all` directives for
proofs. A replay with the original checker in two batches and a
[single run](https://github.com/DRMacIver/topology-by-example/commit/c0e6e0431539cd3b7cebe0a7337217436342d4fb)
using Lake's import plan accepted the same terms. The import lists
are recorded with the private attempts.

## Predicting first attempts

The target for calibration was the original UNSOLVED response. The
model predicted about 69 such responses on the draw. Its mean score
exceeded the observed rate by 24.2 percentage points. We paired each
unanswered question with each question for which a reader proposed an
answer. The unanswered question had the higher score in 2,428 of the
3,200 pairs (ROC AUC 0.759). No scores were tied.

We also tried recalibrating the probabilities. The [audit program](../../tools/frontier_calibration.py)
works with the complementary event, a reader proposing an answer.
On the whole sample, logistic regression with `C=1` gave a slope of
1.248 and an intercept of 1.247 on the predicted log odds of that
event. To test transfer to another reader we fitted on two readers
and predicted the third, taking each reader in turn.

| Predictions | Brier score | Log loss |
| --- | ---: | ---: |
| Original model | 0.2411 | 0.6807 |
| Recalibrated and scored on the same responses | 0.1795 | 0.5415 |
| Recalibrated on the other two readers | 0.1879 | 0.5642 |
| Constant rate from the other two readers | 0.2297 | 0.6531 |

Both measures are averages over 120 questions and smaller is better.
Log loss uses natural logarithms. The last line is an extra comparison
chosen after seeing the results. It predicts the fraction unanswered
among the other 80 responses for every question given to the held-out
reader. The original probabilities gave higher losses than this
constant prediction. Recalibration lowered both losses averaged
across the held-out readers. The experiment covered only three
sessions of one model.

The [aggregate output](audit.json) gives the audit program's unrounded
results. The extra comparison and the reviewers' judgements are reported
only here. The key, attempts, reviews and proof terms remain private.
These results cannot establish the difficulty or literature status of
any particular question.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
