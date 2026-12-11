# Reusing theorems across the open-problems catalogue

The 11 December 2026 campaign settled three catalogue questions. A previous proof about
Hausdorff paratopological groups settles **2851** after a separation-axiom implication.
Adjoining a countable dense subgroup to a Σ-product settles **4956**. The metrizable
witness for 5264 settles **5171** by perfect normality. The campaign also
proved seven obstructions for individual candidate spaces and reduced three pseudo-arc
questions to a single geometric problem. These latter results leave the corresponding
catalogue entries open.

The [tools guide](../../docs/agents/tools.md#mining-the-theory-behind-the-catalogue)
gives the commands for all six approaches below. The
[earlier audit](reuse-audit-2026-12-11.md) covers a separate batch of fifteen solutions.
Counts below describe the indicated runs. The checkout and its list of pending solution
IDs changed during integration. The initial scans excluded 266 unrecorded IDs reserved by
PR #379. The final scans used its merged results.

## 1. Construction profiles

The baseline search considered 80 generated existence questions. It started with 552
named spaces and 544 distinct profiles. For each of sum, product and wedge it tried all
295,936 ordered pairs of base profiles. It also tried nine unary operations and extended
180 intermediate profiles. Including the base evaluations, 1,482,396 evaluations yielded
339,105 distinct profiles and 475 reported near misses. Lean accepted 56 of 60 suggested
auxiliary signatures. No recipe supplied every required fact for a remaining question.

The limit of 180 applies to the deeper search. Two spaces with the same observed profile
can behave differently under constructions for which the transfer theory is incomplete.
After the three solutions were recorded and #379 merged, the same named construction
search tried 96 auxiliary signatures and verified 92. It examined 349,523 distinct
profiles against the remaining 79 rows. It returned zero complete candidates and 440
near misses on 295 representative recipes spanning 78 questions. The near-miss cap
was 800 in both runs.

After recording 5171, we also used all 463 proved generated existence rows as operands.
Each theorem supplied a profile without requiring a name for its witness. One of those
profiles coincided with one of the 544 named profiles. For each of product, sum and wedge
we tried all 717,187 ordered pairs with at least one recorded-row profile. We also tried the
nine unary constructions on every such profile. The 2,155,728 evaluations produced
440,858 distinct output profiles. None matched all the requirements of any of the 79
remaining generated rows. This pilot covered one construction step and used only the
properties inferable from each source statement.

## 2. Which one or two lemmas would suffice?

The ranker gives a rule credit once per catalogue question, even when several recipes could
witness it. Two rules can earn additional credit when their conclusions fill different
gaps in the same recipe. On the final set of 440 leads, the ranker excluded 148 because
a checked fact or the canonical theory contradicted the proposed witness profile. It
considered 2,296 candidate rules and found counterexamples to 328. The resulting scores
count distinct open questions conditional on proving the proposed missing rules.

For example, attributing an H-space structure to the real projective plane would appear to
answer 4970, 4971 and 4975 at once. The same missing assertion occurs in all three recipes.
Three proposed single rules earned this score. None was proved. A pair of rules concerning
the Euler characteristic of a product and H-space structures on simply connected spaces
would add 4970 through a product of spheres. The existence of a high-scoring conditional
recipe gives a concrete way to check whether a proposed rule is worth pursuing.

## 3. Applying parameterized theorems to concrete gaps

The full baseline tried 7,062 concrete applications on the 475 reported near misses.
Lean independently checked all 221 successes and their standard axioms. These comprised
109 distinct signed facts on 59 recipes from 107 declarations. A requested literal was
proved on 66 entries spanning 43 problem IDs. On 60 entries spanning 38 IDs, the opposite
of a required literal was proved. Both outcomes can occur on a two-literal gap.
No baseline recipe acquired every required literal.

Perfect normality of countable spaces under the lemma's separation hypotheses supplied
a missing fact on seven recipes spanning eleven questions. Complete metrizability from
metrizability and weak local compactness applied to ten recipes spanning eight questions
requesting that sign. The follow-up tried 734 applications from the merged sweep, accepting
ten proofs of seven already established signed facts. Passing previously proved facts to
sixteen further applications gave three more proofs, including a dimension bound that
rules out the proposed witness for 5486.

On the final 440 leads, the combined pass replayed 205 earlier successful applications,
tried 345 applications on 135 additional signed recipe/property pairs, and tried 15
dependent applications. Lean checked 211 proofs giving 99 distinct signed facts. No
recipe supplied all the required literals of a remaining problem.

## 4. Trying witnesses on literature questions

Seven existing constructions were instantiated against the eligible one-carrier ZFC
questions in three catalogue domains. We included the group from 4956 in this run.
A premise match means the witness satisfies the initial premises of the universal
question. A counterexample still requires a proof that the conclusion fails.

| Domain | Unclaimed literature questions | Distinct questions attempted | Witness attempts | Premise matches |
| --- | ---: | ---: | ---: | ---: |
| Function spaces | 566 | 262 | 409 | 47 |
| Topological groups | 762 | 284 | 770 | 31 |
| Continua and dimension | 915 | 200 | 374 | 20 |

The 1,553 attempts gave no further unconditional solution. The seven source answers
were replayed as independent signed declarations. Their axiom reports listed
`propext`, `Classical.choice` and `Quot.sound`.

* Sakai's space meets the hypotheses of 0076. A counterexample would require the square
  of its Lindelöf pointwise function space to fail to be Lindelöf.
* For 1494, the order automorphism group of the interval meets the topological group
  hypotheses. To refute the question one must rule out every balanced group homeomorphic
  to its underlying space. Failure of balance for the original multiplication cannot
  supply that conclusion.
* Both the double sine continuum and the disc with a spiral meet the metric continuum
  hypothesis of 0486. A counterexample must distinguish the fixed-point property of its
  subcontinuum hyperspace from that of its Vietoris hyperspace.

## 5. Consequences of either answer

Of 4,222 Type A literature propositions examined, 3,818 had quantifiers and connectives
in the comparison fragment. The original comparison found 171 implications and ten
incompatible or exhaustive pairs. Comparing premises and conclusions using the canonical
property theory proposed 75 additional implications. Lean accepted 53, bringing the
total to 224. This found the proof transfer from 1495 to 2851.

With contraposition, these implications and dual pairs gave 468 directed edges on signed
answers involving 407 questions. Positive answers to each of 0013, 0712 and 1270 would
decide four further unrecorded questions. Propagating the recorded answers through this
graph yielded no additional solution. After the intervening solutions merged, the final run
checked 633 proposed implications and 14 proposed dual relations without exclusions. This
included 381 speculative one-premise comparisons and the two named pseudo-arc implications.
The clean Lean replay accepted 252 implications and ten dual relations. The resulting
524 directed edges cover 439 questions. The same three hubs remained highest, and closure
of the recorded answers yielded no further solution.

A separate comparison passed entire generated existence statements through the canonical
property theory. It compared 462 proved rows and ten disproved rows with 80 unrecorded
targets. This includes witnesses described only by an existence theorem. Exactly one
candidate emerged, the implication from 5264 to 5171, and its Lean proof compiled.

## 6. Mathematical pilots

* **2851.** In a regular T₁ paratopological group, a compact Gδ subset is dyadic. The space
  is Hausdorff, so Lucas Wiman's theorem for 1495 applies with the same subset and its two
  hypotheses. [Lean proof](../../lean/TopologyByExample/OpenProblems/Solutions/TbeOp2851.lean)
* **4956.** In a cube of two-point groups indexed by ℕ × ℝ, adjoin a countable dense
  subgroup to the subgroup of countably supported points. The result is separable.
  Countably many translates cover it and preserve countable extent. Continuous real-valued
  functions factor through countably many coordinates. A diagonal argument supplies an
  omitted point whose coordinate open cover has no countable subcover. Instantiating the
  resulting existential theorem against 254 other group questions gave 12 premise matches.
  Lean checked that normality of this group would suffice for 4957.
  [Construction and factorization](../../lean/TopologyByExample/OpenProblems/Solutions/CountableSupportExtension.lean)
* **5171.** Lucas Wiman's witness for 5264 is a σ-compact metrizable space that is locally
  connected and fails local path connectedness. Metrizability supplies perfect normality,
  the fourth property required by 5171. The proof extracts a space and its properties from
  the earlier theorem, so it can use the iterated pseudo-arc construction without unfolding it.
  [Transfer proof](../../lean/TopologyByExample/OpenProblems/Solutions/TbeOp5171.lean) ·
  [Source theorem](../../lean/TopologyByExample/OpenProblems/Solutions/TbeOp5264.lean)
* **Seven obstructions.** Bing's Example H, its complete arc space and its complete
  Bernstein space each fail weak local compactness and countable compactness. The four conclusions for the edge constructions also specialize Lucas Wiman’s
  general arc-space and Bernstein-space obstructions from #379. The concrete signatures
  expose these facts to the named-profile search. On the compact lexicographic Hilbert cube, failure
  of the countable chain condition rules out perfect normality. These negative facts
  eliminate proposed witnesses. [Lean proofs](../../lean/TopologyByExample/OpenProblems/Solutions/CandidateSpaceBounds.lean)
* **Three pseudo-arc questions.** The existing construction interchanges two points in
  different composants. Proving the same for two points in a single composant is equivalent
  to bihomogeneity of the pseudo-arc (5697). It would also imply bihomogeneity of the
  countable power (5586), and supply a totally path disconnected bihomogeneous Polish
  space failing countable dense homogeneity (5382).
  [Reduction and implications](../../lean/TopologyByExample/OpenProblems/Solutions/PseudoArcSwaps.lean)

## Validation

The integrated library passed `lake build --wfail`. Environment lint passed on the core
and all five changed solution modules. Every public mathematical declaration added here
passed `assert_standard_axioms`. Full pytest passed 1,590 tests with the optional π-Base
reimport test skipped because the source clone was absent. The focused mining suite
also passed all 24 tests.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
