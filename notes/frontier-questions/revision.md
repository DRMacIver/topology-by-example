# Revising the Frontier Questions selection

This is a record of an [abandoned proposal](README.md). The smaller
selection was never released or evaluated on a fresh trial.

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

In pilot A there were five same-space implications involving eight
questions, each implication joining questions assigned to different
readers. No implication joined this pilot to an earlier or later
pilot. In the reader comparisons below, whenever we leave out a
reader we also remove from the fit every question comparable to
one of that reader's questions. We exclude all eight from reuse.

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
0.5, 0.21, 0 and 0 gave a Brier score of 0.194 and an AUC of 0.758.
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

### Pilot D

Of the 60,000 candidates used to plan pilot C, 42,508 survived
the construction sweep. We removed all earlier attempts together
with comparable formulations. From the 38,536 left we selected
1,600 by decreasing forecast, taking at most 144 per property,
19 per pair, seven per triple and three per signed deletion.
The forecast averaged three fits on the first 360 responses.
It gave 65% weight to the third update, 20% to the corresponding
fit with independent sign effects and 15% to a fit using just
the original score and the counts. We sampled 24 per fifth with
seed `17732605`.

While the readers worked, we refitted the third update with and
without the extra features for both signs, including pilot C in
the training data. All these predictions preceded the opening
of the responses.

| Forecast on pilot D | Predicted unanswered | Observed | Brier score | ROC AUC |
| --- | ---: | ---: | ---: | ---: |
| Original | 74.0% | 55.8% | 0.265 | 0.651 |
| Weighted mean used for the draw | 63.2% | 55.8% | 0.215 | 0.724 |
| Third update refitted on 480 attempts | 62.9% | 55.8% | 0.211 | 0.734 |
| Same fit with both signs | 63.1% | 55.8% | 0.209 | 0.738 |

The counts by fifth were 8, 7, 18, 16 and 18. In total readers left
67 of 120 unanswered. The three readers left 27, 26 and 14 unanswered
out of 40 each. Since the readers received different questions, we
cannot tell how much of this variation came from the questions.
Questions using additional predicates and those restricted to the
old vocabulary had almost identical rates, 48 of 86 and 19 of 34.
This time predictions were too high for both groups.

For the [fourth update](fourth-update.json) we used the first
600 attempts, including pilot D, with the original score as an
offset and `--support --correlate --both-signs --scales 0.5 0.2 0.48 0.02`.

As a retrospective check, we fitted this model to all the earlier
attempts before each of pilots B, C and D. We used this sequence of
fits to predict each pilot in turn. No training question was comparable
to a question in the next pilot. The Brier score over these 360
predictions was 0.202 and the AUC was 0.756. For the 112 predictions
of at least 70%, the model expected 89.7 unanswered and readers left
80 unanswered. This comparison uses features chosen during development,
including work after pilot B. It is distinct from the forecasts
recorded before opening each pilot.

### Pilot E

How would selecting just 1,000 questions change the difficulty? We
tried a preliminary selection from the first five searches and the
first expansion, after the construction sweep but before the full
screening of the expansion. We removed previous attempts and related
formulations as before. This left 102,907 candidates from the first
five searches and 220,386 from the expansion.

For the ranking we averaged four predictions fitted to the first
480 attempts. We gave the model with both signs 60% of the weight,
the version without the extra features 15%, the one with independent
sign effects 15%, and a more strongly regularised fit with both signs
10%. We took questions in decreasing order of score, skipping those
comparable by implication on the same space with any already chosen.
We required distinct property sets. The limits per property, pair,
triple and signed deletion were 90, 12, four and two respectively.
Of the 1,000 selected, 361 came from the first five searches.

We drew 24 questions from each fifth with seed `17732606`. The
draw included 44 from the first five searches and 76 from the
expansion. For 51 questions at least one predicate came from outside
the original vocabulary.

| Forecast on pilot E | Predicted unanswered | Observed | Brier score | ROC AUC |
| --- | ---: | ---: | ---: | ---: |
| Original | 76.4% | 71.7% | 0.203 | 0.536 |
| Weighted mean used for the draw | 78.6% | 71.7% | 0.194 | 0.681 |
| Fourth update | 78.1% | 71.7% | 0.193 | 0.680 |

The fourth update also uses pilot D. We recorded its forecast
after the draw, while the readers were working, before opening
their responses. The original score came closest to the mean.
The two updated forecasts were better at distinguishing which
questions would go unanswered.

Readers left 12, 16, 16, 22 and 20 unanswered in successive fifths.
The total was **86 of 120**. The counts by reader were 33, 26 and
27 out of 40 each. The first five searches contributed 34 unanswered
questions out of 44 and the expansion 52 out of 76. The [fifth
update](fifth-update.json) refits the fourth model to the 720
attempts through pilot E.

### How often could one construction work?

A single truth assignment satisfying the unconditional clauses could
answer **356 of those 1,000 questions** positively. This does not
show that a space with that assignment exists. It does show that
limiting the frequency of individual properties and pairs gives
little control over shared witnesses.

Before opening the responses to pilot E, we tried an additional rule.
Build groups of questions in which each pair forces opposite signs of
some property. A space can witness at most one question from each
group. Place a question in the first group it fits, opening another
group if needed. Once the limit is reached, skip questions that fit
none of the groups.

We recomputed the selection with three limits. For each we found
the largest number of questions that could simultaneously hold in
one truth assignment satisfying the clauses, using the [independent
check](crosscheck.py).

| Group limit | Maximum in one assignment | Distinct properties | Forecast unanswered |
| ---: | ---: | ---: | ---: |
| None | 356 | 248 | 78.3% |
| 150 | 147 | 249 | 75.6% |
| 125 | 123 | 260 | 74.6% |
| 100 | 100 | 268 | 73.4% |

We chose 100 groups. This bounds the share that one space could
witness by a tenth, close to the proportion in the first selection
of 10,000. The two provisional selections with and without the
limit shared 540 questions. Applying the limit to future selections
leaves the pilot draw unchanged.

Of the 120 questions in pilot E, 66 belonged to both selections.
Readers left 52 of those 66 unanswered, and 34 of the other 54.
All 24 questions in the highest fifth belonged to both selections.
These counts tell us little about the 460 replacement questions,
none of which the pilot sampled.

### Calibrating on successive pilots

Fitting the same model each time to the preceding attempts and
predicting the next pilot gave a Brier score of 0.200 and an AUC
of 0.754 over pilots B through E. The original model gave 0.243
and 0.689. The revised forecasts still ran high. For 201 predictions
of at least 70%, readers left 149 unanswered against a forecast
of 164.4.

We tested a logistic correction for this bias. To predict C, we
first fitted the model to the initial trial and A. We used the
predictions on B and the responses to B to estimate a slope and
intercept. We applied these to the logits for C, which came from
the model refitted through B. To predict D and E we repeated the
procedure, adding each successive batch of 120 predictions and
responses to the data for the correction.

| Pilot | Unanswered | Before | After | Brier before | Brier after |
| --- | ---: | ---: | ---: | ---: | ---: |
| C | 57.5% | 59.6% | 54.8% | 0.225 | 0.228 |
| D | 55.8% | 63.1% | 58.2% | 0.209 | 0.205 |
| E | 71.7% | 78.1% | 72.8% | 0.193 | 0.189 |
| Combined | 61.7% | 66.9% | 62.0% | 0.209 | 0.207 |

We made this comparison after seeing the results. The correction
made the predictions worse on C. To assess it prospectively we
recorded both forecasts for a further pilot F. The correction
estimated on B through E multiplies the log odds of UNSOLVED by
0.90824 and subtracts 0.23366. This preserves the ranking. We
decided to use the correction in the final fit if it reduced
all three of the following on pilot F.

* Mean squared error of the individual forecasts (Brier score).
* Mean logarithmic loss.
* Absolute error in the mean forecast.

In the calibration tool, `--forward-calibration 240 120`
uses 240 initial examples and successive blocks of 120 in the
order of the items. Each block must be free of comparisons by
same-space implication with its training data. Each fit standardises
counts using its own training data. The tool stores the slope and
intercept for the log odds of **proposing an answer**, so the
intercept has the opposite sign to the one above. The coefficients
already include this adjustment.

### Pilot F

We used the [second additional shortlist](further-shortlist.sha256)
after the construction sweep, while the bounded search was in progress.
We excluded earlier attempts and comparable questions, repeats of
historical questions and failures of the tests on the later library.
There were 7,723 candidates with three or four conditions and 6,754
with five or six.

We sorted each list by decreasing score under the fifth update.
We took turns between the two lists, visiting a shorter question
first at equal positions. We required mutual incomparability,
distinct property sets, the frequency limits used in pilot E and
at most 100 groups of pairwise conflicting questions. We took
500 from each list, using 287 properties in all.

Using seed `17732607`, we drew 12 from each fifth of each list.
The 120 questions comprised two triples, 58 with four conditions,
42 with five and 18 with six. We recorded both forecasts before
sending the packets to the readers. The [rule for choosing
between them](https://github.com/DRMacIver/topology-by-example/blob/ac4fdf3552c86872a6d0ea1248262fb86e5232de/notes/frontier-questions/revision.md#calibrating-on-successive-pilots)
was in place before the shortlist was complete.

The implication checks used the same 8,033 unconditional clauses as
the rest of the search. Before reading the responses, we repeated
the checks with [the later library](model.md#two-more-shortlists-and-a-second-library-snapshot).
This gave two implications within F, three from earlier development
questions to F and seven from F to the initial pilots or catalogue
targets. Six questions in F participate in at least one such link.
We [specified a second comparison](https://github.com/DRMacIver/topology-by-example/blob/49c228444b169189b6712d2d73031ede62c2bd0f/notes/frontier-questions/revision.md#pilot-f)
on the other 114. The decision rule above uses all 120. For the
final selection we check for overlap in both libraries.

Readers left **75 of 120 unanswered (62.5%)**. The counts by
reader were 23, 26 and 26 out of 40. From the lowest fifth to the
highest they were 11, 9, 16, 19 and 20 out of 24.

| Forecast on pilot F | Predicted unanswered | Brier score | Log loss | ROC AUC |
| --- | ---: | ---: | ---: | ---: |
| Original | 68.8% | 0.229 | 0.662 | 0.639 |
| Fifth update | 67.9% | 0.210 | 0.605 | 0.707 |
| Fifth update with calibration | 62.1% | 0.206 | 0.597 | 0.707 |

Calibration reduced all three errors. The absolute error in the
mean fell from 5.4 to 0.4 percentage points. The same decision
would follow from the 114 questions with no link in either library.
Of those, 71 went unanswered (62.3%). Calibration changed the
forecast from 68.2% to 62.4%, the Brier score from 0.210 to 0.206
and log loss from 0.606 to 0.597.

The two halves of the sample behaved differently. The calibrated
model predicted nearly the same rate for short and long questions.
Readers left more of the short questions unanswered. Calibration
made all three errors worse for that half of the sample.

| Conditions | Unanswered | Fifth update | With calibration | Brier before | Brier after |
| --- | ---: | ---: | ---: | ---: | ---: |
| Three or four | 41/60 (68.3%) | 67.8% | 61.8% | 0.182 | 0.186 |
| Five or six | 34/60 (56.7%) | 68.1% | 62.3% | 0.238 | 0.227 |

### Final fit

We fitted the [selection model](revised-model.json) on all 840
attempts from the first trial and pilots A through F. These came
from 21 readers. There were 434 unanswered questions, with 840
distinct sets of consequences in the original library. We used the
same features and scales as in the fourth and fifth updates.

How well did this choice generalise within the development data?
We compared the original model with the updated fit **before**
the final calibration step. We fitted the latter anew for each
comparison, removing questions comparable to any left out under
the original clauses. The comparisons are retrospective. We used
these pilots when choosing features and regularisation.

| Left out | Attempts | Original Brier | Updated Brier | Original AUC | Updated AUC |
| --- | ---: | ---: | ---: | ---: | ---: |
| One reader at a time | 840 | 0.243 | 0.186 | 0.704 | 0.789 |
| One group of three readers at a time | 840 | 0.243 | 0.188 | 0.704 | 0.786 |
| Each of B through F, training only on earlier attempts | 600 | 0.240 | 0.202 | 0.678 | 0.747 |

We also repeated the last comparison after removing 13 predictions
with a link in the later library. For each pilot we checked links
within that pilot and to earlier attempts and catalogue targets.
On the other 587 questions the Brier score fell from 0.241 to 0.202
and the AUC rose from 0.677 to 0.748.

We used the 600 forecasts in the last row to fit a slope and
intercept for calibration. This multiplies the log odds of an
unanswered question by 0.90996 and subtracts 0.23035. The
[training command](../../tools/frontier_calibration.py) uses the
same projected original model as the earlier updates. For a private
replay, supply the items and ratings in chronological order, beginning
with the original trial.

```sh
uv run tools/frontier_calibration.py --items "$private/items.json" \
  --ratings "$private/ratings.json" --out "$private/revised-model.json" fit \
  --kb WORK/kb.json --pool WORK/pool.bin --prior WORK/scoring.json \
  --support --correlate --both-signs --scales 0.5 0.2 0.48 0.02 \
  --forward-calibration 240 120
```

An independent calculation from the profiles and the five successive
fits agreed on the probabilities to within 0.000006 and on the slope
and intercept to within 0.000002. Predicting
each of C through F with the calibration estimated up to that point
gave 62.0% on average, against 67.2% before calibration and 297 of
480 (61.9%) observed. The Brier score fell from 0.209 to 0.207.
Only the comparison on F was specified before seeing the responses
for that pilot.

For the [blind trial](validation.md) we will score the same fresh
questions with the original and final models. This separates the
comparison of forecasts from the effect of choosing a different set
of questions. The threshold concerns the readers' first responses.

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
Of the 350,000 retained questions from the first expansion, 248,120
survived. Of the 111,200 from the second, 30,684 survived.
Applying the exact tests left 266,313 of the combined 278,804
candidates before removing equivalent formulations. We chose
18,000 in order of the third update, limiting each property to
2,000 appearances and each pair to 250. We kept at most one
question with any given set of consequences. We recorded
[checksums](expanded-shortlist.sha256) for the inputs to the bounded search.

An independent check of the 18,000 questions found 1,960 with four
conditions, 11,666 with five and 4,374 with six, using 301 properties
in all. It recomputed each closure and the witnesses to every deletion.
Applying the same tests to a later library disqualified 164 of them.
Its clauses contradicted nine. For 73 questions, some witness to a
deletion left the omitted sign unknown. For 82, a profile recording
at least 340 signs had none opposed to the question.

The bounded search found opposite answers under different hypotheses
for 28 of the 18,000, and a further 320 with conditional results. It
finished without timeouts or errors. All 17,652 remaining questions
passed the tests for possible images under the 626 operator programs.
This count precedes the exclusions for development, previous datasets
and changes to the library.

### Searching for promising completions

Which partial assignments are likely to admit a high-scoring extension
by three signs? We studied 162,702 unlabelled candidates from the first
five searches and an early sample of the first expansion. We scored them
with fits using the first trial and pilot A. For each pair or triple of
signs we counted its occurrences in high-scoring questions, giving
partial credit on a smooth scale around a forecast of 61%.

We estimated this count from the properties, their consequences
and the examples witnessing them using gradient-boosted trees.
We split the pairs into thirds, fitting on two to predict the third,
and did the same for triples. We combined the estimate with the
scores of the partial assignments themselves and a penalty for
frequent appearances in the previous candidates. These estimates
served only to choose where to search.

The resulting [lists](completion-anchors.sh) use 384 signs of 280
properties, including 76 properties outside the original vocabulary.
Of 1,450 pairs and 3,100 triples, 1,028 and 2,659 respectively had
no occurrence among the 162,702 candidates. Completing the pairs
gave 658,372 questions with five conditions. Completing the triples
gave 398,305 with six. We use the third update for the preliminary
ranking, with limits of 340,000 overall, 36,000 per property and
4,700 per pair.
Removing the preceding lists left 1,051,112 candidates. The preliminary
ranking and frequency limits retained 198,844.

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

The search gave 12,361 questions with three conditions and 3,818,578
with four. A separate check of the 3,830,939 signed lists found no
duplicates. It recomputed the three or four deletions of every question
from the profile bits, including the test for an unknown omitted sign
and the exclusion of high-coverage profiles with no opposing sign.
It also checked that each four-condition question belonged to the
right group. All 274,784 inputs of these arities to the earlier
construction sweeps appeared in this search.

Removing the earlier inputs left 3,556,155 candidates. We used the
third update for the preliminary ranking, keeping at most 34,000
per property, 4,200 per pair and 310,000 overall. We put these
310,000 and the 198,844 results of the search for completions through
the same construction sweep as the first two expansions.

| Source | Conditions | Survived |
| --- | ---: | ---: |
| Short questions | 3 | 2,144 |
| Short questions | 4 | 282,832 |
| Completions | 5 | 48,847 |
| Completions | 6 | 34,613 |

Of these 368,436 questions, 347,575 passed the exact tests before
deduplication. We kept 18,000 in order of the fourth update, with
the same frequency and equivalence limits as for the first two
expansions. This [second shortlist](further-shortlist.sha256)
contains 220 triples, 8,793 questions with four conditions, 5,974
with five and 3,013 with six. The two new shortlists together
contributed 36,000 distinct lists of conditions.

The independent check of the second shortlist found 350 distinct
properties and verified the witnesses to every deletion. Checking
the 18,000 questions against the later library disqualified 121.
The clauses now ruled out 31. Of the rest, 14 had a deletion with
a witness leaving the omitted sign unknown, and 78 had a profile
with at least 340 known signs and no opposing sign. Two questions
failed both tests.

### Combining the searches

The bounded search on the second shortlist found nine witnesses,
35 questions with opposite answers under different hypotheses and
377 further conditional results or matches. It finished without
errors or timeouts.
Among the 17,579 remaining candidates, one had a contradiction
under a construction. We keep such questions in the graph so that
the contradiction can also exclude other questions leading to them.

| Outcome | First five shortlists | First additional | Second additional | Total |
| --- | ---: | ---: | ---: | ---: |
| Input | 149,058 | 18,000 | 18,000 | 185,058 |
| Witness | 389 | 0 | 9 | 398 |
| Opposite answers under different hypotheses | 675 | 28 | 35 | 738 |
| Other conditional results or matches | 9,823 | 320 | 377 | 10,520 |
| Further links to catalogue problems | 5,821 | 0 | 0 | 5,821 |
| Entered the graph | 132,350 | 17,652 | 17,579 | 167,581 |
| Of these, contradictions under constructions | 139 | 0 | 1 | 140 |

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
