# Revising the Frontier Questions selection

In the [first prerelease trial](https://github.com/DRMacIver/topology-by-example/blob/065cdcfc7b7d1d745c8bceaf2c7705445edca91f/notes/frontier-questions/audit.md)
the model predicted that readers would leave 57.6% of the sample unanswered.
They left 40 of 120 unanswered (33.3%). Predictions were too high in
every fifth of the sample. The highest fifth still had 16 unanswered
questions out of 24, compared with two in the lowest fifth.

We used these observations to revise both the model and the search.
The [validation protocol](validation.md) specifies the decision rule
for a fresh sample. All pilots described here are for development. They
use the same instructions and three new readers per 120 questions.
The label is the response on the first attempt. Proof checking plays
no part in forming it.

The revised target is **1,000 questions**. This reduces the need to
extrapolate from the highest scores to a much larger collection. The
blind trial still has 120 questions. An unanswered development question
may be selected for the archive. The trial excludes all previous
attempts, including equivalent formulations and both directions of
implication on one space. We record the archive before the draw.

## What generalised to different questions?

We kept the [original model](model.md) as a starting point. The
[first update](first-update.json) fitted a correction to the 120
responses in the first trial. The [second](second-update.json) did
the same on the pooled 240 responses from the first trial and pilot A.
Both start from the same projected model. The four regularisation
scales were 0.5, 0.2, 0.45 and 0.17.

Pilot A sampled the five previous searches. We removed questions
comparable by implication on the same space to a question in the first
trial, chose the highest scoring representative of each remaining
eligible component and ranked these by decreasing original score.
The first five bands ended at ranks 3,000, 9,000, 18,000, 33,000 and
62,000. We sampled 24 per band with seed `17732602`. The counts of
UNSOLVED responses in that order were 16, 14, 11, 7 and 7.

| Model on pilot A | Predicted unanswered | Observed | Brier score | ROC AUC |
| --- | ---: | ---: | ---: | ---: |
| Original | 64.2% | 45.8% | 0.259 | 0.683 |
| First update | 42.4% | 45.8% | 0.254 | 0.646 |

The correction improved the mean prediction but made the ordering
worse. In particular, the lowest fifth under the correction had eight
unanswered questions for a prediction of about two.

We then examined [counts of examples](model.md#counting-examples).
On the pooled 240 questions, leaving each of the six readers out of
the fit in turn, adding the eight counts to a correction with scales
0.5, 0.21, 0 and 0 gave a Brier score of 0.193 and an AUC of 0.759.
These were exploratory comparisons. We had used these data to choose
features, so testing generalisation required a further pilot.

### Pilot B

We tried to build a better set of 10,000 from the existing reserves.
We excluded the first trial and pilot A, ranked by a weighted mean of
three predictions, and penalised questions comparable with many others.
We used the original frequency caps and rejected repeated property
sets and comparable questions as we went. We divided the resulting list
into fifths by predicted probability and drew 24 from each with seed
`17732603`.

| Forecast on pilot B | Predicted unanswered | Observed | Brier score | ROC AUC |
| --- | ---: | ---: | ---: | ---: |
| Original | 56.5% | 35.0% | 0.243 | 0.732 |
| Weighted mean used for the draw | 39.5% | 35.0% | 0.181 | 0.764 |
| Example counts with independent sign effects | 39.7% | 35.0% | 0.183 | 0.768 |
| Example counts with correlated sign effects | 39.6% | 35.0% | 0.181 | 0.776 |

The last two forecasts use [counts and correlations](model.md#counting-examples)
with scales 0.5, 0.2, 0.57 and 0.035, and 0.5, 0.2, 0.48 and 0.02
respectively. All predictions were made before opening the responses.
The differences among the updated fits are small. The Brier score for
the weighted mean improved over the original for each of the three
readers.

Readers left 3, 6, 3, 11 and 19 questions unanswered in successive
fifths. In all, 42 of 120 were unanswered. Even with a useful ranking,
the original searches supplied too few high-scoring questions to make
up a set of 10,000. We had already started a wider search to test the
model on properties absent from the original training set.

For the [third update](third-update.json) we used the original model
as the offset and fitted a correction to all 360 first responses with
`--support --correlate --scales 0.5 0.2 0.48 0.02`. The named examples
and the full collection of profiles gave similar predictive performance
when used separately. We kept the previously tested combination of both.

### Pilot C

The next pilot tested transfer beyond the original vocabulary. We
sampled from 60,000 candidates in an early version of the first
expansion below, before the construction sweep. We excluded earlier
attempts. A weighted average of models fitted to the first trial and
pilot A ranked the candidates. These models used different subsets
of the signed conditions, their consequences, profile counts and
counts of examples for single deletions. We chose 2,400 questions in
decreasing order of score, limiting repeated properties and groups
of properties. We drew 24 from each fifth with seed `17732604`.

| Forecast on pilot C | Predicted unanswered | Observed | Brier score | ROC AUC |
| --- | ---: | ---: | ---: | ---: |
| Original | 73.1% | 57.5% | 0.260 | 0.621 |
| Weighted mean used for the draw | 58.2% | 57.5% | 0.220 | 0.689 |
| Third update | 58.4% | 57.5% | 0.232 | 0.648 |
| Third update refitted with both signs | 59.6% | 57.5% | 0.225 | 0.671 |

Readers left 7, 12, 15, 16 and 19 questions unanswered in successive
fifths, or 69 of 120 in all. At least one predicate from outside the
original vocabulary appeared in 81 questions, of which 43 went
unanswered. The other 39 questions had 26 unanswered. The agreement
between the overall forecast and the outcome conceals errors of
opposite signs in these two groups.

The subsequent construction sweep found examples for eight of the
120 questions. Seven of those eight had received proposed answers.
Of the 112 questions surviving that sweep, 68 went unanswered.
The pilot results count all 120 first attempts.

### Sparse records and rare signs

Low counts can reflect gaps in our knowledge of individual examples.
We added [counts for both signs](model.md#how-much-do-we-know-about-the-opposite-sign)
of each property to distinguish this case from a property whose
opposite is well documented. We kept the regularisation scales of
the third update. Both fits used the preceding 360 attempts. We
recorded the predictions before opening the responses to pilot C.
Including both signs improved the Brier score for each of the three
readers, though the weighted mean used for the draw did better
overall.

We then compared these two fits over the first 480 attempts. For
each of the twelve readers we refitted on the other eleven and
scored the reader we had left out. We repeated this with whole
groups of 120 left out together.

| Left out | Brier score | With both signs | ROC AUC | With both signs |
| --- | ---: | ---: | ---: | ---: |
| One reader | 0.191 | 0.181 | 0.775 | 0.798 |
| One group | 0.194 | 0.182 | 0.767 | 0.797 |

These comparisons informed feature selection. The choice among
several variants used the responses themselves, so we test transfer
on further questions.

## Extending the search

All 394 predicates are available for the new searches. The original
pilots had used only 313. The search inputs are the
[lists of signs](additional-anchors.sh) and the first two corrections.
The following choices concern the order of search. The full tests for
admission still apply.

* For the first expansion we kept the 290 signs from the old vocabulary
  that scored best on a combination of average original score and
  frequency among high-scoring questions. We allowed both signs of
  every additional predicate. We chose anchors that recurred in highly
  ranked questions, avoiding the previous anchors and limiting the use
  of any one property. We used 44 single signs, 248 pairs and 396 triples
  to search at arities four, five and six respectively.
* For the second expansion we scored partial assignments by the two
  models available after pilot A. We favoured assignments with many
  examples, including named examples, and combinations uncommon in the
  first expansion. We used 300 pairs and 720 triples, with 439 signs
  available in total. Of these anchors 273 pairs and 691 triples had
  never occurred in the first 350,000 retained questions.

| Expansion | Four signs | Five signs | Six signs | Distinct | After removing earlier lists | Retained |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| First | 140,294 | 781,998 | 596,912 | 1,519,204 | 1,486,831 | 350,000 |
| Second | — | 323,888 | 241,951 | 565,839 | 565,673 | 111,200 |

For each expansion we remove exact repeats from the five original
searches and, for the second, from the first retained list. To rank
these large sets cheaply, we approximate consequences by unit propagation.
The first expansion uses the first update and the second expansion the
second update. We round these preliminary probabilities to millionths to
break near ties consistently. Ties favour fewer conditions, then fewer
negations, then the lexicographically earlier signed codes. We keep at
most one representative with a given set of propagated signs. We limit
occurrences of a property and a pair of properties to 37,000 and 4,900 in
the first expansion and to 34,000 and 4,000 in the second. A missed
implication at this stage can let a question through to the exact tests.

The two expansions share a construction sweep. The
[commands](revised.sh) take the working directory of the five original
searches as their first argument and a fresh directory as their second.

### Three and four conditions

We also [search without restricting the vocabulary](short.py). With four
conditions, each sign needs at least three supporting profiles and at
least one recording its opposite. Indeed, each of the three other
deletions has a witness recording this sign. No two of these witnesses
can coincide, since then a profile would supply all four signs.

The search partitions the eligible signs by increasing frequency into
groups of at most 32. For each group, take each sign as an anchor in
turn and exclude all earlier groups. Every possible question belongs
to the first group it meets. We take the union within a group since a
question can meet it more than once.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
