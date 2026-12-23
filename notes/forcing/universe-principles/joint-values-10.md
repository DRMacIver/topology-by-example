# Mp => ~Tr, Mp => J, C => B, Co => B: unfinished work

Codes as in `notes/forcing/universe-properties.yaml` and `universe-principles.yaml`.

## 0. Limits

* **All four implications stay undecided.** No value, rule or universe is claimed; `values-joint-10.yaml` is empty.
* The search was stopped early, when the project was being wrapped up. The 30 minutes on each side were reached for
  **none** of the eight sides, so there are **no entries for the open list**.
* Only Mp => J was worked on, for a few minutes and mostly by reading. For the other three questions there was no
  attempt; section 2 only collects what the existing notes give.
* Section 1 is a plan. Its steps (a) to (d) have not been proved. No second reader.

## 1. Mp => J: a plan for refuting it (Mp with ~J, cell 10 Q)

**Starting points.**
* `j-and-t-2.md`, Theorem 7: ~J in cell 10 Q, by a countable-support alternation of Miller forcing with coding posets
  Q(C,(h_x)). `j-and-t-check-2.md` rates it correct *after repair*. Its E1: the condition built in Lemma 20 need not
  lie in Q. Its E2: properness of the iterands is not proved. I read only the head lines of these two points, not
  the repairs in detail; any proof along this plan must start from the repaired version.
* `menger-alpha-3.md`, Theorem 9: Mp with an uncountable Q-set in cell 10 Q, by MR, MG and MA*.
* MR, MG, MB => Mp is in Lean (`menger_product_of_miller`,
  `lean/TopologyByExample/Theorems/MillerProduct.lean`; statement and proof read).

**Plan.** Run the iteration of Theorem 7 with coding tasks only at successor stages and Miller forcing at limit
stages, and prove MR, MG and MB (called MA* in the notes) in the extension. Needed:

* (a) *MR.* Q(C,(h_x)) preserves a P-point U of the ground model. Idea: merge the fusion of Lemma 20, whose tests need
  to be met only infinitely often, with Prop. 7 of `menger-alpha-3.md`. Conditions branch only at levels in the sets E_i,
  so a name x can be decided on a long interval using finitely many nodes, each with an interpretation of x.
  Not checked: that values depending on nodes at E_i-levels inside a block do no harm, and that one can always pass to
  x or to its complement.
* (b) *MB.* The posets preserve good systems jointly with the tests: infinitely often the test is met by an m whose
  finite set of reals is m-good. This joint notion also has to pass Miller stages, limits and, in the case with a
  Souslin tree, the tree.
* (c) *MG.* By `menger-alpha.md` 2.11 (Miller forcing cofinally often). Its hypotheses were not checked here.
* (d) *Limits.* For P-points the Lean results `csIter_generates`, `millerIter_pPoint_succ` and
  `TotallyProper.preservesPPoints` are the candidates; whether they apply to this iteration was not checked.

**Where it stopped.** Before (a) was written out. No obstruction was found, and no proof either.
The other side (a proof of Mp => J) was not tried.

**Fallback, not tried.** Put the tower or club codes into the light-slalom posets of `Forcing/RandomGuess`.

## 2. The other questions: reductions from existing notes, no attempt

**Mp => ~Tr.** By the recorded rules, Mp with c = aleph2 gives MR and Me, hence PT, hence ~Tr. So a universe with Mp
and Tr has c >= aleph3; by `joint-values-2.md` 5.1 it also has r = u >= aleph2, u < d and a P-point with fewer than d
generators. With Hu or R it falls under open combinations already listed ('Mp, Hu'; 'Mp, ~Hu, R').
What is left is Mp, ~Hu, ~R, ~MR. There, `menger-alpha-8.md` (Theorem R) leaves only the case
add(Menger) > max{b, g}, since u < g gives b = u. The recorded failure of a proof of ~Tr (`joint-values-2.md` 5.2)
remains: extending a coherent sequence of permutations past length omega1 needs pseudointersections of
omega1-sequences.

**C => B and Co => B.** Nothing tried. Earlier attempts are in `property-B-4.md` A.12 and `property-B-proof-side.md`
section 8. The agent working on A => B and K => B was not contacted about Co => B.

## 3. Log (UTC, 23 December 2026)

| from | to | question, side | content |
|---|---|---|---|
| 06:28:08 | 06:31:30 | all four | reading; no attempt |
| 06:35:15 | 06:37:12 | Mp => J, realise ~J | reading MR, MG, MB and the Lean product theorem; the plan of section 1 not carried further |

Between 06:31:30 and 06:35:15 the plan was put together; that time was not logged as an approach.
Writing after 06:37:12 is not counted.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
