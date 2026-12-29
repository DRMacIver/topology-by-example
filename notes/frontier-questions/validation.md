# Validation protocol for Frontier Questions 1.0.0

The selection model predicts whether a reader will leave a question
unanswered. A reader can propose an incorrect answer. We therefore record
the reader's response and the outcome of proof checking separately.

## Decision rule for the revised selection

The [first prerelease trial](https://github.com/DRMacIver/topology-by-example/blob/065cdcfc7b7d1d745c8bceaf2c7705445edca91f/notes/frontier-questions/audit.md)
used seed `17732601`. Readers left 40 of 120 questions unanswered.
This falls short of the goal of more than half. Treat these observations
as development data for the next selection. All further pilots are also
development data. Keep the reader instructions, allocation and sample
size unchanged for evaluation.

For each revised selection, record the predictor, selection procedure,
ordered questions and archive checksum before drawing the sample.
Exclude the training and pilot questions, including the first trial.
Apply the same two directions of implication on one space as for the
original pilot exclusions. Use three fresh readers.

The first revised selection uses seed `17732701`. It passes if **at least
61 of 120** first responses are UNSOLVED. Count a proposed answer as
an attempt at a solution even if it later fails review or proof checking.
Neither the predicted rate nor the fraction lacking a checked proof
determines success.

Run one trial per selection. If a selection falls short, report that
result, move its sample into the development set and revise the method
before another trial. Increase the seed by one for each such revision.
Never redraw a sample on the same selection. Report all evaluation
rounds, including unsuccessful ones. Crossing the observed threshold
does not establish a population rate above half.

## Draw

Freeze the 10,000 questions, including their order, before anyone sees a
validation packet. Use `tools/frontier_calibration.py draw` with the seed
for the round. Sort by increasing predicted probability of an UNSOLVED
response, breaking ties by release order. In each consecutive group of
2,000, draw 24 questions uniformly without replacement. Give eight to
each of three fresh Codex sessions (GPT-6, OpenAI). Each reader gets 40
questions, with no overlap between readers or with the pilot closures.
Reconstruct the draw from the standalone release and compare both the
key and the three packets. Resolve any discrepancy before reading.

## First attempts

Give readers the signed property names and definitions, with random
identifiers. Withhold the scores, ranks, search results, other readers'
work and selection criteria. Give everyone the same brief.

> Work from the supplied definitions and your own mathematical knowledge.
> For each question decide whether a topological space exists satisfying
> all the conditions at once. A tilde negates the whole property. Allow
> the empty space. Assume no separation axioms beyond the conditions.
> Give each question a serious attempt without consulting outside material,
> running a solver or searching the library. Check each sign against the
> definition. Return YES with a construction, NO with a contradiction,
> or INDEPENDENT with relative consistency arguments in both directions.
> If you cannot give a complete argument, record UNSOLVED and the obstacle.
> Record whether the argument was immediate and give your reasoning.
> Count only a direct example with routine checks or a short deduction from
> the definitions or elementary facts as immediate. A substantial theorem,
> specialised example or construction requiring a new argument counts as
> non-immediate.

Lock these responses before review or proof development. The first
outcome is the fraction of all 120 responses marked UNSOLVED, even if
a proposed answer is later challenged. The immediate fraction describes
the readers' experience. Have a separate reader check the arguments
against the definitions, including all proposed immediate resolutions.

## Proof checking

For each proposed answer, seek a Lean term proving the stated direction.
In this phase the library and its proofs are available. Check reviewed
terms with `frontier_dataset verify-answers` against the signed questions
in the archive. A witness must prove the released proposition, a
refutation its negation, and an independence submission the library's
two-model certificate. A term for a different question or the other
direction earns no credit. Record missing proofs separately from rejected
proofs. The second outcome is the fraction of all 120 questions without
an accepted proof. An accepted term establishes the Lean target. The
checker does not translate a Lean proof into a derivation in ZFC.

## Reporting

Each question has inclusion probability 24/2,000. The overall means
therefore give equal weight to each sampled question. Report counts by
score stratum and reader, and pooled Wilson intervals as descriptive
summaries. These intervals ignore reader effects and correlations
between related questions. Use the raw responses for calibration. For
the optional recalibration check, fit on two readers and predict the
third in turn. Keep the selection fixed for the entire trial.

A failed attempt or a missing Lean proof cannot establish exceptional
difficulty, novelty or the status of a problem in the literature. Keep
the key, individual attempts, reviews and proof terms outside the
repository and the archive. Publish aggregate results only.

## Checking and summarising the attempts

Keep the first attempts in `ratings.json`, a JSON array with one
`blind_id`, `answer` and Boolean `immediate` per question. Use `false` for
UNSOLVED. Make a separate copy `submissions.json` with the same identifiers
and answers, adding a `lean_proof` string wherever there is a reviewed
term. Lean can execute code while elaborating a term. Review submissions
before checking them and use an isolated environment for untrusted code.
Run the following from the repository root with `private` set to
the local audit directory and `release` to the archive path.

```sh
uv run python -m topology_by_example.frontier_dataset verify-answers \
  --questions "$release" --key "$private/key.json" \
  --ratings "$private/submissions.json" --out "$private/checks.json"
OPENBLAS_NUM_THREADS=1 uv run tools/frontier_calibration.py \
  --items "$private/key.json" --ratings "$private/ratings.json" \
  --out "$private/summary.json" audit --verification "$private/checks.json"
```

The second command checks that both files give the same answer for every
identifier. The counts of missing and rejected proofs concern proposed
answers only. Adding those counts to UNSOLVED gives the number without
a verified resolution. Only the checker supplies verification flags.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
