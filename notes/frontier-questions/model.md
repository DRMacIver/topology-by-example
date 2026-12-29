# How the selection model was fitted

The [revision notes](revision.md) compare predictions with the readers'
first attempts and explain how we updated this initial fit. The
[reproduction guide](README.md#reproducing-the-search) specifies which
fit to use at each stage.

## Initial fit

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

The fit used the later library with fingerprint `95d8da2a26dfa79e`.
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
repository. The pilot scores and fit statistics above are recorded
results. The published coefficients suffice to replay selection.
Refitting the original model would also require the individual responses.

## Applying the model after the library expanded

The search uses fingerprint `fe99f4c4868dff6c`. The library now
has 394 predicates and their order has changed. The first five shortlists
used only the original 313 as the vocabulary for questions. The original
pilots did not cover the other 81. We use all 394 when deriving
consequences, checking consistency and looking for witnesses. The
original model counts positive and negative consequences only on the
313 predicates it saw in training. This keeps the units of the fitted features. New
implications between the original predicates can still change a score.
No coefficient was refitted.

[vocabulary.json](vocabulary.json) records the property identifiers in
the order exported at `be84f56b1fa626ab32eba6b52304b66269cc307f` and
the SHA-256 of the JSON array of their Lean expressions. After building
the pool, run `python notes/frontier-questions/prepare.py WORK --long-targets`
with `kb.json`, `extra_pool.json`, `pool.bin` and `pool.json` in `WORK`.
It checks those expressions, maps
each signed pilot condition by identifier, and writes the projected
model, the names to omit from mining and the exclusions for selection.
On the first expanded library (`fa4eac76a372187d`), 15 pilots became
inconsistent. The next batch of theorems (`ef36ca6a0689575f`) ruled
out three more. Updating to the release library changed the consequences
of 32 pilot questions without changing which ones are satisfiable.
The 18 inconsistent questions cannot pass the satisfiability test.
The other 966 have 963 distinct closures, all excluded. The independent
[CaDiCaL check](crosscheck.py) covers both the conflicts and the closures.

The file `exclusions.json` adds the satisfiable catalogue targets with
two to six conditions to the pilot holdout. Of 5,507 distinct signed
targets, 4,863 are satisfiable with 4,639 distinct closures. No catalogue
target contributes a training label.

The mining limit of six conditions suffices for exact matches. It
does not suffice for implications. A longer question can imply a
shorter one, and a few conditions can force many others. The `prepare`
stage of [the search](search.sh) passes `--long-targets` to include
the generated targets in `extra_pool.json` and the existence questions
in `kb.json` with seven to fifteen conditions. The two sources give 998
additional conjunctions. Of these, 936 are satisfiable with 929 distinct
closures, eight already present among the shorter catalogue targets.

This writes `extended-exclusions.json` with 6,523 distinct satisfiable
closures across both groups and the pilots. The first four shortlists
and first width calculation use their original inputs. The fifth and
subsequent shortlists use these extended exclusions.

We exclude one-way implications. A construction for a stronger
question would answer a weaker one. Conversely, a refutation of the
weaker question would refute the stronger one. For each satisfiable
pilot or catalogue target, we therefore exclude any candidate whose
closure contains the target, and any candidate contained in the target's
closure. Here both conjunctions refer to the same space. This criterion
does not test for every possible reduction using other spaces.

For the final selection, `prepare.py WORK --revision OUT` extends the
exclusions into `OUT/policy.json`. Three groups of signed conditions
govern the choice.

* `incomparable_to` rules out both directions of implication. It
  includes the original pilots, catalogue targets and development
  questions reserved for training only.
* `only_as_written` applies the same rule with one exception. The
  exact signed conditions of an unanswered development question
  may reappear. The other exclusions still apply. Both methods of
  [drawing the sample](README.md#replaying-the-validation-draw)
  remove all such questions before stratifying.
* `exclude_equivalent` rules out equal closures with earlier public
  questions and questions that failed the checks on the later library.
  It allows strict implications. A plain JSON array as the entire
  file applies this last test alone.

If a candidate is excluded, we withhold its whole component in the
implication graph. We use the same policy during verification and
replay. The [independent check](crosscheck.py) with
`--revision OUT --bundle DIR` checks the closures and all three
conditions again on the unpacked questions.

When comparing configurations with `tbe-frontier sweep`, pass the same
`--holdout` file used for `select`. The sweep derives the excluded graph
components once and applies them to every configuration. If a configuration
already lists excluded components, they must agree with the supplied file.

## Comparison with earlier public questions

We checked how often the shortlists repeat earlier public questions.
[previous.py](previous.py) compares signed conditions from the retired
triples release, the [earlier experiments](https://github.com/DRMacIver/topology-by-example/pull/1754)
and the studies it lists under `notes/`. It uses no responses. There
are 110,193 distinct nonempty conjunctions in those sources. On the
pinned library 105,249 are satisfiable and give 72,039 distinct sets of
consequences. Different lists, even of different lengths, can have the
same consequences.

Of the 149,058 questions in the five pinned shortlists, 267 occur
verbatim up to the order of the conditions. Including other equivalent
formulations brings the count to 572, with 501 distinct closures.
[previous.json](previous.json) records one earlier question per shared
closure using the signed codes of the release pool.

Of the 572 questions, 419 pass both implication tests against the targets
in `extended-exclusions.json`. They have 348 distinct closures. Applying
both tests again with those closures as targets would also exclude 3,758
other shortlisted questions that pass the first two tests. These counts
precede the bounded search and the graph exclusions.

Of the 10,000 questions in the initial trial population, 24 repeat an earlier list of
signed conditions up to order. A further nine have the same consequences
as an earlier question under the 8,033 unconditional clauses. The
comparison uses only the questions, so these 33 matches say nothing
about whether an answer was available.

For a separate selection from just these five shortlists that excludes
historical repeats, run
`uv run python notes/frontier-questions/prepare.py WORK --history`.
Use `--holdout WORK/history-exclusions.json` throughout that selection
and its replay. The `incomparable_to` array still covers every satisfiable
pilot and catalogue target, including the longer ones. The additional
`exclude_equivalent` array tests only for repeats from the earlier lists.
As with the other exclusions, selection withholds a graph component
if any of its members passes this test.
Use `crosscheck.py WORK --history --bundle DIR` to verify both rules
with CaDiCaL on an unpacked selection of 10,000 questions.

To rebuild the index, start with a full checkout of this repository,
fetch the earlier experiments and use the five pinned shortlists in
`WORK`. For a direct count on a tarball, the last command needs only the
rebuilt `kb.json` and `pool.json` in `WORK`. It uses CaDiCaL to compare
against all the earlier questions independently of the index and
reports totals without identifying any release item.

```sh
git fetch origin refs/pull/1754/head
uv run python notes/frontier-questions/previous.py WORK
cmp WORK/previous.json notes/frontier-questions/previous.json
uv run python notes/frontier-questions/previous.py WORK --archive "$archive"
```

### Two more shortlists and a second library snapshot

Of the 36,000 questions on the two further shortlists, seven repeat
an earlier list of signed conditions. A further 28 have the same
consequences as an earlier list. These 35 questions give 29 distinct
closures, of which 25 also occur on the first five shortlists. This
brings the number of historical closures to exclude from 501 to 505.
Use the same checkout as above, with `OUT` the directory of the
additional searches.

```sh
uv run python notes/frontier-questions/previous.py WORK --additional \
  OUT/expanded-short.bin OUT/further-short.bin
cmp WORK/revision-previous.json notes/frontier-questions/revision-previous.json
```

The library grew during development. We also checked all seven
shortlists against a snapshot with 94,775 profiles and 8,090
unconditional clauses. It combines the library on this branch at
`b5d42322d06a810500154ad739637d9be99be6e7` with the additions on
`main` through `fc5cb05587b64e777f2eac67f93e047c7d94f10e`. The
394 properties have the same order and Lean expressions in both
snapshots. The fingerprint of the later one is `d6c1d115a62379d1`.

The [comparison](later.py) repeats the tests for satisfiability,
witnesses, deletions and explicit opposite signs described
[below](#checking-diversity-and-later-library-changes). Of the
185,058 questions, 3,818 fail at least one of these tests.
The counts overlap.

| Test on the later library | Questions |
| --- | ---: |
| Some profile with at least 340 known signs has no opposing sign | 3,452 |
| A deletion has a witness leaving the omitted sign unknown | 566 |
| The unconditional clauses rule out the question | 151 |
| A profile witnesses the question | 6 |
| A deletion lacks a witness | 0 |

We also run the construction sweep on the larger pool. The
`sweep-queries` command accepts a JSON object giving the fingerprint
of that library, the ordered property identifiers and the signed lists
to check. It returns the surviving lists. Only the conditions transfer
from the earlier search. A question can cease to be a minimal gap when
the pool changes.

More clauses can also reveal a relation between two questions without
settling either of them. We therefore repeat the historical comparison
and the implication tests for reserved questions in the later library.
An inconsistent reserved question in that library has no satisfying
assignment to compare. We keep all exclusions from the original library.

Finally, consider the remaining candidates. If the later clauses show
that every space witnessing one question would also witness another,
we check whether the original clauses already show this. If so, the
graph already prevents selecting both. Otherwise we exclude the
stronger question. When both implications are new, this can remove
both questions. This conservative rule lets us keep the graph with
its original construction edges. The later comparison of implications
uses only consequences for the same space.

For each failure, we compute the closure of the question under the
**original** 8,033 clauses and exclude all candidates with that closure.
[The additional exclusions](later.json) give one representative
per closure, omitting those already in the [historical
index](revision-previous.json). Thus both exclusion lists work
with the original scoring model and graph even if the later clauses
make some of the questions inconsistent.

To rebuild the additional exclusions, use the integration of those
two commits in a separate checkout. The only conflict is in
`tests/test_full_cubes.py`, outside the inputs. Build the release
binary there and run the following with `LATER` an absolute path
to a fresh directory.

```sh
bash notes/frontier-questions/search.sh LATER inputs
```

Back in the release checkout, after the historical comparison, run

```sh
uv run python notes/frontier-questions/later.py WORK OUT LATER
cmp WORK/later.json notes/frontier-questions/later.json
uv run python notes/frontier-questions/later.py WORK OUT LATER --archive "$archive"
```

The last command uses CaDiCaL to check the release independently.
It checks the profile tests, historical repeats, implications between
selected questions and separation from earlier attempts and catalogue
targets. It does not need the computed list of additional exclusions.

## Side conditions on constructions

Some equivalences require nonempty arguments, but a separate Lean proof
establishes the forward implication for every argument. The
[exporter](../../src/topology_by_example/query_kb.py) records the conditions
of each direction separately using
[`clause_conditions`](../../src/topology_by_example/content.py).
The [Rust index](../../rust/tbe-query-core/src/kb.rs) also requires the
conditions on the whole theorem. This can miss consequences for inputs
whose nonemptiness is unknown.

The independent [joint image check](images.py) applies the conditions
of each direction. It tests whether a single assignment of signs to
the input properties admits all the requested images simultaneously.
The images may have different signs. An assignment passing this test
need not come from an actual topological space.

## Checking diversity and later library changes

The `sweep-all` stage of [the search](search.sh) collects distinct
operator outputs from the whole sweep. For a lower memory peak, use
`sweep-stream` in its place. This runs `sweep-mined --stream` on the
same inputs. It discards each block of 65,536 images after checking
every remaining question against it. A question survives exactly when
it survives every block, so the same file hashes apply. The streaming
count includes images that recur in later blocks. Use `sweep-all` for
a count of distinct images.

The search uses `--no-any-1miss` so every profile witnessing a
one-condition deletion explicitly contradicts the omitted condition.
Keep both coverage checks in a replay. The initial filter
`filter-mined --zero-compat-cov 340` requires every profile with at least
340 known signs to contradict at least one condition explicitly. The
selector's `--max-compat-cov 339` counts a profile as compatible only
when its signs and the question extend to a model of the unconditional
clauses. These tests can differ. A clause can rule out the conjunction
even if the profile records none of the opposite signs. The independent
release check repeats the stricter, explicit test.

The frequency limits apply during selection, replacement and verification.
The property, pair and triple limits count occurrences regardless of sign.
The `--face-cap` limit counts signed lists left after removing one condition.
For example, a cap of one prevents two questions from differing in only
one condition, even when the two conditions occupy different positions.

Two further limits control repetition.
`--distinct-property-sets` permits at most one question per set of
properties, ignoring signs. With `--max-near-jaccard-pct 90`, the
intersection of any two sets of near witnesses can have at most 90% as
many members as their union. This is an exact test. For each question
take the profiles witnessing a one-condition deletion. If any of these
profiles leave the omitted condition undecided, use just those profiles.
Otherwise use all the deletion witnesses. In particular, the latter
case applies to questions mined with `--no-any-1miss`.

For the 1,000 questions, `--max-witness-groups 100` also limits
the number of questions a single space can witness. The selector
[builds groups](revision.md#how-often-could-one-construction-work)
as it goes. It preserves the group assignments through shuffling
and checks every pair in each group.

The [independent check](crosscheck.py) with `--bundle` recovers the sets
of deletion witnesses from the pool and reports their maximum Jaccard
similarity as an exact fraction. It recomputes the largest MinHash
bucket from the profile indices and seed 1773, with no access to the
original bucket assignments. It checks that the property sets are
distinct and bounds the number of questions that one example can answer positively.
It groups the questions so that every pair in a group forces opposite
signs of at least one property. A single space can therefore witness at most one
question in each group. The checker then uses these groups to
[compute the exact maximum](README.md#how-many-questions-can-share-a-witness)
for one assignment satisfying the unconditional clauses. This gives
an upper bound on the number of questions one space can answer positively.

To compare a release with another version of the library, build
`tbe-frontier` in release mode and set `archive` to the tarball path.
Use a fresh directory for the inputs.

```sh
bash notes/frontier-questions/search.sh work/frontier-comparison inputs
uv run python notes/frontier-questions/crosscheck.py work/frontier-comparison --compare "$archive"
```

This maps properties by identifier and checks that their Lean expressions
agree. It counts questions witnessed by a profile and questions ruled out
by the unconditional clauses. Among the remaining questions, it counts
how many have each of the following features. The counts can overlap.

* At least one list obtained by dropping a single condition has no witness.
* A witness to a deletion leaves the omitted sign undecided.
* A profile with at least 340 known signs records no sign opposite to a
  condition in the question.

The last test uses only recorded signs. For example, a profile may record
$C$ and leave $A$ and $B$ undecided. It records no sign opposite to
$A$ or $B$ even if the clauses rule out $A \land B \land C$.

Adding a partial profile can disqualify a question from
a fresh search while leaving its answer unknown. The comparison reports
only totals. It omits the operator sweep and bounded queries.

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

## Updating a fit after a trial

The [first trial](https://github.com/DRMacIver/topology-by-example/blob/065cdcfc7b7d1d745c8bceaf2c7705445edca91f/notes/frontier-questions/audit.md)
gave fewer UNSOLVED responses than predicted in every fifth of the
sample. The ranking still carried information. For the next search we
use the old log odds of a proposed answer as a starting value and
estimate a correction from new first attempts. The trial used for this
correction becomes development data. The [protocol](validation.md)
requires separate questions and readers to assess the revised selection.

Let $z$ be the original log odds of a proposed answer and $y$ the indicator
that a reader proposed one. For the update, form a row $x$ from

* $z$ centred at its training mean,
* four standardised counts, namely the negative and positive consequences
  across all 394 predicates, the number of conditions and the number of
  negative conditions,
* the signed indicators for the question, and
* the signed indicators for its exact closure.

Multiply the four groups of features by the four scales in the command
below. Fit an intercept $b$ and coefficients $w$ by minimising

$$
\sum_i \bigl(\log(1+\exp(u_i))-y_i u_i\bigr) + \tfrac12 \|w\|^2,
\qquad u_i=z_i+b+x_i w.
$$

Smaller scales penalise changes to the corresponding coefficients more
strongly. In particular, the prior slope is pulled towards one. A zero
scale suppresses that correction. The resulting prediction of UNSOLVED
is $1/(1+\exp(u))$.

For example, to update the first fit on a separate set of attempts
with the same input format as above, run

```sh
OPENBLAS_NUM_THREADS=1 uv run tools/frontier_calibration.py \
  --items items.json --ratings ratings.json --out updated.json fit \
  --kb kb.json --pool pool.bin --prior scoring.json --scales 0.5 0.2 0.45 0.17
```

The prior here is the projected model from `prepare`. The command
expands each count into its signed indicators and incorporates centring
into the intercept. The prior still counts closure signs on its own
vocabulary. The correction can learn effects of additional properties.
The tool checks the combined log odds on every training question before
writing the coefficients. It uses only first attempts and ignores
subsequent proof verdicts.

## Counting examples

The frequency of a sign measures how often we have examples with that
property or its negation. A different count measures how often we have
examples with all the other signs of the question. These frequencies
depend on the collection of examples and on which of their properties
we know.

Adding `--support` to the update command appends eight features to the
group of standardised counts. In each case count profiles, counting a
profile with several names once. Apply $n \mapsto \log(1+n)$ to each
count **before** taking the indicated summary over the conditions.

| What a profile has to record | Which profiles count | Summaries |
| --- | --- | --- |
| One signed condition | All | Minimum and maximum |
| One signed condition | With a named representative | Minimum and mean |
| All remaining conditions after deleting a positive one | All | Minimum, or zero if there is no positive condition |
| All remaining conditions after deleting any one | With a named representative | Minimum, maximum and mean |

For a negative condition the first two rows count profiles recording
the negation. An unknown value contributes nothing. On a question that
passes the gap tests, every profile counted in either of the last two
rows records the opposite of the condition dropped.

Training and selection use the same pool. The fitted model carries
its digest, since even on a fixed theory a different pool could change
these counts. The weights with prefix `w:` multiply the summaries in
the table. The fit absorbs their centring and scaling into the
coefficients and intercept. [The independent check](crosscheck.py)
reconstructs the counts directly from the recorded profiles.

### How much do we know about the opposite sign?

A property might be recorded as true for just five profiles. It matters
whether the other profiles are counterexamples or have no recorded value.
To distinguish these cases, add `--both-signs` to `--support`. For each
condition let $a$ count profiles recording it and $b$ count profiles
recording its opposite. A profile with neither sign contributes to
neither count. For a negated condition $a$ counts negative records.

| Measure | Value for one condition |
| --- | --- |
| Smoothed log odds among known values | $\log((a+1/2)/(b+1/2))$ |
| Number of known values on a logarithmic scale | $\log(1+a+b)$ |
| Support for the rarer sign on a logarithmic scale | $\log(1+\min(a,b))$ |

Take the minimum, mean and maximum of each measure over the conditions.
Do this once on all profiles and once on those with a named representative.
The resulting 18 features use the same standardisation and regularisation
as the original eight counts. They measure the distribution of records
in this collection. They say nothing about a frequency among all
topological spaces.

## Sharing information between signed conditions

Some predicates appear in very few attempts. We can learn something
about them from predicates which occur on similar examples. Add
`--correlate` to `--support` to use this information in fitting the
coefficients of the conditions as stated.

Make one indicator column for each sign. An entry is one exactly when
the profile records the sign. Unknown values give zeros in both columns
of a predicate. Centre the columns, divide each nonconstant column by
its Euclidean norm and leave constant columns at zero. Take the Gram
matrix $R$ of these columns for all profiles and repeat the calculation
on just the named profiles to obtain $R_N$. Each matrix can be computed
from the numbers of profiles recording each pair of signs, including a
sign paired with itself.

Let $L$ be the lower triangular Cholesky factor of

$$
LL^\mathsf{T} = 0.3 I + 0.7 (0.6 R + 0.4 R_N).
$$

The identity term keeps this positive definite even when two signs
always occur together. If $X$ records the signed conditions of the
questions in the training set, replace $X$ by $XL$ in the correction,
using the same scale for this block. The original model and the
coefficients of logical consequences keep their previous treatment.
For fitted coefficients $b$ of the transformed block, the correction
can be evaluated as $X(Lb)$. The exported model therefore uses ordinary
signed coefficients. No matrix computation is needed during selection.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
