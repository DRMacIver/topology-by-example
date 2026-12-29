Can a topological space satisfy all the conditions in a given list?
Frontier Questions contains 10,000 such problems. Each has three to six
conditions. Drop any one and there is a known example satisfying all
the others and reversing just the condition you dropped.

The archive gives the questions in English, as lists of signed
properties and as Lean propositions. It includes a glossary and no
answer key. The problems survived the searches described below. A solution may
already appear in the literature.

## Trying the questions

A tilde negates the whole property that follows it. All conditions
refer to the same space. Allow the empty space and assume no separation
axioms beyond those implied by the conditions. Use the definitions in
`properties.json`, especially when a name has several conventions.

* For **YES**, construct a space in ZFC and check every condition.
* For **NO**, derive a contradiction in ZFC.
* For **INDEPENDENT**, establish relative consistency in both directions.
* Use **UNSOLVED** if you have no complete argument. Record what
  remains to be proved.

To reproduce a sample, give the version and the range of `order_rank`
in `questions.jsonl` or `questions.csv`. The order is shuffled and starts
at 1. When comparing attempts, give the time and tools available, how
you chose the questions and how you checked the answers.

## How the questions were chosen

We searched 72,680 partial descriptions of spaces. For a question
asking for $A$, $B$ and $\neg C$, we required examples with each
of the following three combinations.

$$
\begin{gathered}
A \land B \land C, \\
A \land \neg B \land \neg C, \\
\neg A \land B \land \neg C.
\end{gathered}
$$

A natural place to look for a solution would be an example known
to have $A$ and $B$ whose behaviour with respect to $C$ is unknown.
We checked that every description in the pool that records
$A$ and $B$ also records $C$. We applied the same test to each
condition in turn.

For 7,655 of the questions we could find a named example for every
single reversal.

We looked for constructions, contradictions and links to catalogue
problems. Among the remaining candidates, we favoured questions that
a model fitted to earlier attempts predicted would go unanswered.
The selection uses 285 properties. No two questions have the same
set of properties, even if we ignore signs. No path in the computed
graph of implications and constructions leads from one selected
question to another. Other reductions may exist.

The [search and verification instructions](https://github.com/DRMacIver/topology-by-example/blob/42b181ace7a19e85262222ab014f6de578239cf4/notes/frontier-questions/README.md) give the precise
tests. All 10,000 Lean propositions were checked against the signed
predicates at the [library revision](https://github.com/DRMacIver/topology-by-example/tree/42b181ace7a19e85262222ab014f6de578239cf4) used for this release.
This checks the formulation of each question and leaves its answer
to the reader.

We [compared these questions](https://github.com/DRMacIver/topology-by-example/blob/6fa2d96d0a55b4217c1208230506bf3cfc5c99de/notes/frontier-questions/model.md#optional-comparison-with-earlier-public-questions)
with 110,193 distinct lists of conditions from earlier datasets,
experiments and studies. Of the 10,000 questions, 24 repeat an earlier
list up to ordering. Nine more have exactly the same consequences as
an earlier list under the property implications used in the search.
The comparison used only the questions.

## What happened in the blind trial

Three fresh Codex sessions using GPT-6 each tried 40 different questions
from the frozen release. They saw the conditions and definitions and
worked without outside material, solvers or library searches. We drew
24 questions at random from each fifth of the score distribution.

Readers left 40 of 120 questions unanswered (33.3%). The selection
model had predicted 57.6% for this sample. It overestimated the rate in
every group. The scores helped distinguish the two ends of the range.
Readers left 2 of 24 unanswered in the lowest group and 16 of 24 in
the highest.

With access to the library, we then sought formal proofs of the proposed
answers. Lean checked 66 proofs of existence and 13 refutations. One argument
for independence lacked the required certificate. In all, 41 of the
120 questions (34.2%) had no accepted proof in this trial. The
[trial report](https://github.com/DRMacIver/topology-by-example/blob/0afb77424e0e9965b9f1d9edff174d0d4b2f9bfc/notes/frontier-questions/audit.md)
gives the counts by reader and score group, the independent review
and the calibration results.

The [validation protocol](https://github.com/DRMacIver/topology-by-example/blob/42b181ace7a19e85262222ab014f6de578239cf4/notes/frontier-questions/validation.md) was fixed before selection. A failed
attempt or a missing formal proof cannot establish exceptional difficulty.
The rates describe this trial and need not carry over to another reader,
model or time budget.

Gemini (Google) and Codex (OpenAI) contributed to this evaluation under
the direction of David R. MacIver.
