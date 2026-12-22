# Compact traces and the ordinary selection problem

## Where the four arguments meet

For a sequence in a compactly coherent k-Menger space, the
[compact trace lemma](../../content/theorems/compact-traces-analytic.md)
identifies analyticity with countable generation by inclusion. The proof
uses the [Ramsey property](../../content/theorems/compact-traces-ramsey.md)
and two trees, one supplied by an analytic parametrisation and one by
the selection game. For a countable space an enumeration detects
hemicompactness. In particular a winning strategy in the k-Menger game
[forces hemicompactness in this countable case](../../content/theorems/countable-k1-strategic-k-menger-hemicompact.md).

The two examples illustrate different obstructions.

* The [countable trace fan](../../content/spaces/trace-fan/index.md)
  under CH admits single selections from compact covers. Its compact-finite
  sets fail the P-ideal property and every enumeration has nonanalytic
  traces. Countability already gives a Markov strategy in the ordinary
  Menger game by attending to one point per round.
* The [finite-pool ladder space](../../content/theorems/stationary-escape-k-menger.md)
  under stationary escape and 𝔟 < 𝔡 admits finite selections from compact
  covers. Under the additional assumption cov(ℳ) > ℵ₁ it admits single
  selections. All sequences have countably generated compact traces.
  Even so, an open ω-cover has no groupable subcover. The P-ideal
  dichotomy would give [σ-compactness](../../content/theorems/compact-traces-analytic-dichotomy.md)
  here. In fact [stationary escape rules out the dichotomy](../../content/theorems/stationary-escape-dichotomy.md)
  before any assumption about 𝔡. The [Cohen-model certificate](cohen.md)
  gives the [finite observation hypothesis](../../content/theorems/cohen-finite-tests.md)
  together with cov(ℳ) > ℵ₁. It supplies the assumptions for the
  [single-selection example at ℵ₁](../../content/theorems/stationary-escape-k-rothberger.md).
  The [iterated random model](model-a/research.md) supplies the same
  hypotheses together with non(ℳ) > ℵ₁ and the absence of Luzin sets.

Requiring each compact set to be caught at all sufficiently late rounds
makes a difference. This [gives groupability](../../content/theorems/eventual-compact-groupable.md)
without further hypotheses. With compact coherence it also gives the
[P-ideal property](../../content/theorems/eventual-compact-p-ideal.md),
equivalently an [open exhaustion](../../content/theorems/compact-finite-p-ideal-exhaustion.md)
for each sequence of compact-finite sets in the Lindelöf case.
With the dichotomy this gives [σ-relative compactness](../../content/theorems/eventual-compact-dichotomy.md),
hence a [Markov strategy](../../content/theorems/sigma-relatively-compact-implies-markov-menger.md)
for ordinary covers.

## The sharp threshold and the remaining problem

In a k-Lindelöf space a cofinal family of compacta of size below 𝔟
suffices for eventual selections, below 𝔡 for finite selections and
below cov(ℳ) for single selections. In particular a bad ω-cover forces
the size of every cofinal family to reach 𝔟. Either diamond or stationary
escape [attains this lower bound](../../content/theorems/ladder-compact-cofinality.md).
These thresholds concern different conclusions. The ladder argument
shows sharpness for groupability.

The unconditional existence of a compactly coherent k-Menger example
without groupable ω-subcovers remains unsettled here, as does existence
from 𝔟 < 𝔡 alone. The [scale filter investigation](thinning/research.md)
gives common lower labels for prescribed approximations, with a sharp
simultaneous bound. When membership of each coordinate in the label is
an open condition, requiring all such injective sequences to converge
would contradict k-Menger, even if the requirement applied only within
each class of a partition into fewer than 𝔟 pieces.
A construction valid in the presence of the P-ideal
dichotomy would have to combine the global failure of groupability with
a failure of the P-ideal property for compact-finite sets. It would have
to have a countable subset whose compact traces need at least 𝔟 cofinal
bounds. The fan has the local obstruction, while the ladders have the
global one.

## Effect on the upper bound

For the 312 properties at revision `2ea99423c`, the countable strategy
implication excludes 1,294,206,575,316 assignments in the ZFC count and
895,985,645,236 in the count imposing all the conditional clauses.
The baseline snapshot for that revision records 6,367,284,662,327,396,132
and 961,941,808,065,885,149 assignments respectively. The reductions
are about 0.0000203% and 0.0000931%. The theorem gives a small numerical
change to the upper bounds. These figures count candidate truth assignments.

To reproduce, take the two unprojected clause lists from
`profile_dag.extract_theory_cnf` at that revision. Use its ZFC clauses
for the first list, appending all contexts in `conditional_clauses` for
the second. There are respectively 27,470 and 27,532 clauses. In each
case add the four unit clauses countable, compactly coherent,
strategically k-Menger and nonhemicompact. Count all 312 variables
with pyganak 2.11.0. Removing the new implication from the resulting
theory recovers the same two input lists. The other results in this
series are general theorems or examples.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
