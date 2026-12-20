# TBE-J-00098 claim map

For the independent reader. The six subject modules are under
`lean/TopologyByExample/Theorems/TargetSums*.lean`. Unqualified declarations
in this table are in `TopologyByExample.CoverGames`. The proof works with
arbitrary topological spaces, in independent universes for the two factors.

| Place | Formal support and scope |
| --- | --- |
| §1 conventions | `Kind.target`, `Legal`, `Covers`, `Memory.sees`, `Size.allows` and `Wins` in CoverGames. `Quota`, `Quota.allows`, `Rule`, `Rule.wins`, `Rule.countable` in TargetSums. `Rule.schedule`, `Rule.lindelof` in TargetSumsTransfers. Countable replies mean at most countably many. A legal offer is always nonempty, including on the empty point space. `Rule` requires agreement on all inputs and success on legal plays. One may replace illegal offers by a fixed legal one when available and otherwise give a constant reply. `Rule.typed` in TargetSumsTree proves this equivalence for point games. |
| Theorem 1.1(i) | `Rule.sum_iff_prod`, `Rule.summands`, `Rule.prod_factors`. The product comparison and reflection require nonempty factors. Reflection on sums does not. All three quotas are included. |
| Theorem 1.1(ii) | `Rule.sum_guard`, `Rule.prod_guard`, `TargetTransfers.schedule_sum`. The hypotheses on the second factor are Markov wins of the same bounded quota and kind. No regularity or countability is assumed here. |
| Lemma 2.1 | `Targets.Upper`, `Targets.box`, `Targets.Space`, `Rule.upper`, `Rule.transfer` and `Quota.image`. The whole-space and vacuous-offer branches are explicit in `Rule.upper`. |
| Lemma 2.2 | `Rule.map`, `Rule.surj`. The condition is written directly using open neighbourhoods, so its orientation does not depend on a specialization-order convention. |
| Proposition 2.3 | `Targets.sumHomeomorph` and its private trace and union maps, `Targets.compact`, `Targets.rect`, `Targets.continuous_rect`, `Targets.of_rect`, `Targets.to_rect`. Padding empty coordinates is in private `Targets.pad`. The product formation uses Mathlib's `generalized_tube_lemma`. The applications are `Rule.sum` and `Rule.prod`. |
| §3 common specializations | `CommonSpecializations`, `Targets.common`, `Targets.empty`, `Targets.union` in TargetSumsGuard and TargetSumsUpper. The empty set is a finite subset here. |
| Lemma 3.1 | `Rule.Frequent`, `Rule.frequent` (private `late` proves the missed-point step), `Rule.frequent_of_shift`. Shift stability is only used for the finite-choice part. |
| Definition 3.2 and Lemma 3.3 | `Rule.Region`, `Rule.regions`, `Rule.increasing` (private `dominates` for the single-choice case). The second conclusion is stated as eventual membership and the proof supplies the increasing initial unions. |
| Lemma 3.4 | Private `horizontal` and `covers_rect` and public `Rule.Region.prod` in TargetSumsGuard. The vertical empty side is always admissible, and an empty horizontal intersection is the whole space. |
| Theorem 3.5 | `Rule.Frequent.guard`, with the special case `Rule.guard`. The only extra assumption on the right for single selections is common specializations. |
| Corollaries 3.6 and 3.7 | `TargetTransfers.cofinal`, `TargetTransfers.sum_hemi`. For arbitrary reflexive shift-stable observation relations, `Rule.finite_guard_of_shift` composes `Rule.frequent_of_shift` with `Rule.Frequent.guard`. The four standard memories are covered by `Rule.finite_guard`. For two Markov wins use `Rule.markov_prod`. For the failure with two last-two factors see `TopologyByExample.Fortissimo.twoMarkov` and `TopologyByExample.FortissimoSquare.not_twoMarkov`. |
| Theorem 4.1 | `Rule.tree` in TargetSumsTree. Its private `vertical` gives the single-step cover construction. `states`, `states_zero`, `states_step`, `states_agree` implement recursion on addresses, using `Nat.pair` and `Nat.unpair`. `branch` and `cover_of_branch` check the play along successors. The countable enumerations may have filler entries and every selected entry has an index. `Quota.biUnion` controls combined replies. `Rule.prod_tree` and `Rule.sum_tree` transfer to the stated target spaces. |
| §4 consequences | `TargetTransfers.sum_history_iff`, `prod_history_iff`, `sum_selection`, `prod_selection`, `sum_countable`, `prod_countable`, `prod_lindelof` in the same namespace. |
| §5 inherited Fortissimo assertions | The neighbourhood description follows in both directions from `TopologyByExample.Fortissimo.isOpen_iff` in SparseTwin046. Article 71 gives `pairSchedule`, `pairSchedule_spec`, `two_iff_finite_visibility`, `WinsWith.two`, and in `TopologyByExample.Fortissimo` the declarations `twoMarkov`, `power_not_markov` with a one-element index, `pairSchedule_factor`, `not_twoMarkov_targets`. |
| Theorem 5.1(i) | `TargetTransfers.cylinder_point`, `Rule.finite_guard`, `not_rothberger_of_interval` via the scaling onto $[0,5]$. |
| Theorem 5.1(ii) | `TargetTransfers.cylinder_omega` and `cylinder_not_omega`. `markovOmega_of_sigmaRelative` in CoverPairs contains the compact finite-target induction in the private `catches` lemma with $s=I$ and therefore $W=I$. `TopologyByExample.ForbiddenTriples.k13_4` applies `TopologyByExample.SelectionPrinciples.rothberger_of_sOne_omega_omega` and the block lemmas in TinyBundle006. |
| Theorem 5.1(iii) and reuse | `TargetTransfers.cylinder_compact`, `fortissimo_prod`, `schedule_iff` and `schedule_sum`. The finite-choice reuse conclusion is quantified over all causal finite schedules, even ones omitting the current turn. |
| Abstract and web essay | Theorem 1.1, Corollary 3.7 and Theorem 5.1 respectively. Vertical intervals in a compact-cover offer are compact targets, as products of a singleton and the unit interval. The direct tube argument is also the compact-factor step in `Targets.continuous_rect`. |

## Precedents checked

Read Dias and Scheepers, arXiv:1405.4929v1 §§4–5, including Proposition
5.1 and Corollaries 4.6, 4.9, 5.4 and 5.5. Read Caruvana, Clontz and
Holshouser, arXiv:2403.19789v1 Theorems 4.3, 4.5, 4.25, 4.27 and 4.32,
Corollary 4.19 and their discussion of productivity and questions about
selection-only factors. Their Theorem 4.5 supplies the equivalence of
strategic point and finite-target wins used to compare the Dias and
Scheepers product results. Corollary 4.19 covers both ordinary Markov
products. Read Caruvana and Holshouser, arXiv:2012.06668v2 Definitions
14–15 and Theorem 16. Read Clontz, DML-CZ 146790, especially Theorem
2.4 and Proposition 5.12. Articles 71 and 72 provide the Fortissimo
and upper-space background. The mixed strategic result assumes one
strategic factor throughout and does not settle the question about
two selection-only factors. No claim of priority or resolution of a
catalogued problem is made.

## Verification

The independent report led to an explicit formal composition for
Corollary 3.7 and revisions to the article and game pages. The additional
declaration `Rule.finite_guard_of_shift` is in TargetSumsGuard.
The fixed catalogue verifier checked all 42 claims from the 35 relevant
theorem pages and all 76 paper declarations against the compiled
TargetSumsCylinder, StrategicMenger and TargetSumsGuard modules
with no failures. The journal manifest loads under the directory name
00098-target-games-on-sums-and-products. Three pdflatex runs yielded seven
pages with no warnings or overfull or underfull boxes on the final run.
The rendering was checked visually.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
