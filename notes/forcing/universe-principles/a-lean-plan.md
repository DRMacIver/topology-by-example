# Lean plan for A (countably tight compacta are sequential)

Written 23 December 2026. Sources: `property-A.md` 1 and 6, `property-B-proof-side-3.md` 2.3, `property-A-Q.md` (unread by a second person).
Marks: BUILT = compiled with `--wfail`; READ = the Lean declaration was read; PAPER = my proof, no second reader; GUESS.

## 0. State
`Wip/CompactPoints` (469 lines, BUILT; axioms propext, Classical.choice, Quot.sound):
* `Principle.lean`: `SeqCompactPointsFull` (called P here), `sequentialSpace_of_seqCompactPointsFull`, `sequentialSpace_of_freeSequences`.
* `Internal.lean`: `SeqCompactPointsFullIn M`, `.exists_sentence`, `seqCompactPointsFullIn_univ_iff`.
* `Rule.lean` (the only one importing OpenProblems): `A_of_seqCompactPointsFull : P -> SA -> A`, `A_of_freeSequences : P -> FP -> A`,
  `A_of_freeSequencesIn`.
No model of P is in Lean yet, so A is still not proved in any row.

## 1. The principle P
*R a far relation on the subsets of omega; y_x, x a subset of omega, ultrafilters such that every n is a point of the family and every
sequence of indices has a subsequence whose points converge (in the sense of R) to a point of the family. Then each ultrafilter z has
the same point as some y_x, or R has a free sequence of pairs of length omega1.*

Choices:
1. **No codes in the principle.** The iterated limits are used once, in the rule: the points obtained from u : N -> K are given by a W-type of
   countable trees, which has size at most c, so they can be indexed by reals. The family is then one more relation between reals.
2. **A sequence of indices is any set s of pairs (n,m)** (the n-th index is {m : (n,m) in s}). So all witnesses in the reflection are reals.
3. **P speaks about sequentially compact families, not about triples (X,z) under CH**, so it has a meaning in the last model.
4. PAPER (ZFC): A <=> SA and P. (<= is the rule. => A gives SA. Given R without free sequence, K_R is a ct compactum [file 6, 2.2.1], so
   sequential by A; the points y_x form a sequentially compact, hence closed, set, and it is dense.) So nothing is lost by using P. The Lean proof
   of => would need K_R as a space (about 300 lines, GUESS); it is not needed for rows.

## 2. The poset
Work in V with CH, R, y, z a counterexample to P (no free sequence, z not a point of the family). k = a list of the y_x in type omega1.
`In k xi W`, `Inside`, `NoFree`, `Positive`, `Around` as in `Wip/FarRelationRows`.

**2.1 First step P_1.** Conditions: countable sets S of numbers of points such that z is in the closure of S. S' <= S if each member of S' is in the
closure of S. Countably closed (PAPER): for S_n decreasing let D be the set of the xi in all closures; each neighbourhood of z has points of D by sequential
compactness; NoFree (tightness) gives a countable S in D with z in cl S. Under CH there are aleph1 conditions.
The generic filter gives sets A_a, a < omega1, of numbers of points, decreasing, closed in the family, such that
 (close) if H (in the extension) meets all A_a, some countable c in H has closure containing some A_a;
 (away) each point has a neighbourhood W and an A_a with a set b, R(W,b), b in all points of A_a;
 (inter) A_a at limits a, and all countable intersections, are nonempty.
Analogue in Lean: `InfStage` (`exists_close`, `exists_supplied`, `exists_tower`; READ, statements only).

**2.2 Second step.** The poset of `Poset.lean` with "xi in A_b" in place of `In k xi (apply B b)`: condition = (countable set of points, b, countable set
of promises), the points inside some W with R(W,b'), b' in all points of A_b.
**The proof does not need Shapirovskii's theorem** (PAPER). Its use in file 3, 2.3 (b) was: *f a promise with bound b < d, O open meeting all A_a, a < d;
then some O' in O, still meeting them, and a < d are such that the points of A_a in O' lie in f(x) for a large set of x.*
Proof with what is in Lean: let J be the set of the K for which some a < d has no xi in A_a with K in xi. Take p in all A_a, a < d, inside O. The members of p
are not in J, so `FarRel.exists_family` (GoodSets, BUILT there for an arbitrary J, reads literally) gives a countable family C of O' inside O, positive for J, such that for each W
around p some O' in C has O' \ W in J, that is, for some a < d each point of A_a which contains O' contains W. p is inside f(x) for a large set of x;
one pair (O',a) serves for a large part of them. QED
One change against FP: `exists_point` gives here a point p in all A_a with O around p (not K in p): take points in A_{a_n} containing K, a convergent subsequence, and a set
between O and K.
*Bounds of promises* (`Promise.exists_bound`) use only `Close`. *Total properness, pic* (`Proper.exists_master`): R, k, A, z are parameters in the
conditions, so isomorphisms fix them; as before. *Free sequence* (`FreeSequence.hasFreeSequenceOver`): uses (away) and that points can be added.

**2.3 One generic poset.** Best form: a structure `PointSetting V R k I` where I is a set of pairs (xi,b) ("xi in A_b"), with the fields close, away, inter. The
FP poset is the instance I = {(xi,b) : B_b in y_xi}. Then Promise, Poset, Dense, Proper, FreeSequence are written once. As the FP files are finished and used by
rows, I propose: write the generic files as new ones in `Wip/CompactPoints`, and let the FP files become an instance only at integration. (Owner of the FP files to be asked.)

## 3. The iteration: one theorem for FP + P
READ: `guessChoice Psi B` (`FarRelationRows2/GuessForm`) is an iterand for any pure formula Psi(x), x = ((omega1, reals), F), F the guessed relation;
`guess_of_poset`: Psi holds after the stage if some totally proper pic poset of small conditions forces it. `Anticipates` guesses every relation between reals with any
definable closure property. `withFree B A`: limits: infinite sets; next stage: FP. `withTree B A`: third stage: trees. `atStages_withTree`, `freeSequences_profile` (`FarRelationRows4/Stages`): each property
of totally proper posets which copies of A have holds at all stages, and the values of the row follow.
So:
1. *Coding.* The triple (R,y,z) as one relation F: {(A+1,B+1) : R(A,B)}, {({0} u (A+1), B+1) : B in y_A}, {(A+1, {0} u (A+1)) : A in z}. The three parts are disjoint and Delta0-definable from F.
2. *Two formulas.* Psi_1: "the decoded R has a free sequence, or there is I with close, away, inter for the decoded triple". Psi_2: "the decoded R has a free sequence". Both are pure formulas.
3. *Stages.* `withPoints B A` = mix (guessChoice Psi_1) (mix (guessChoice Psi_2) A) at the fourth and fifth stages after a limit a; the guess is that of the stage a.
   The library's `guessChoice` reads the guess two stages back (sUnion twice). It needs a parameter: a definable function of the stage; `val_guessName_later` is already general.
   All stages between a and a+4 are totally proper (infinite sets, FP, trees, P_1), so they add no reals: the triple stays a triple, CH and the pic hypotheses hold by `stage_facts`; if a free sequence has appeared, nothing remains to be done.
4. *Theorem.* `freeSequences_and_points_withFree`: over GCH and a `Book`, for each iterand A with the pic and small conditions the last model of
   `withFree B (withTree B (withPoints B A))` satisfies FP and P. As all new iterands are totally proper, `freeSequences_profile` gives the values of the row with the same hypotheses on A.
   **So each row with FP by `freeSequences_profile` gets A at the cost of a few lines.**

## 4. Reflection (`Reflect.lean`)
R, y, z in the last model, no free sequence, z not a point. Closure property Q(rho,gamma) for `Anticipates`, all witnesses reals appearing before gamma:
 (i) as in `exists_stage_far`, the set between two far sets; (ii) for n the index x of `dense`; (iii) for a set s of pairs of numbers of the stage rho the b and x of `sequences`;
 (iv) for an index x a pair (A,B) in R, A in z, B in y_x.
At a stage a of cofinality omega1 closed under Q the traces are a counterexample to P there: the statement in (iii) is "for all pairs of R", so it passes to the smaller relation;
the number k in it is absolute. No free sequence: one for the trace is one for R, omega1 being the same (`HasFreeSequenceOver.lift`).
For (iii) `Appears S G X a rho` is used with X = omega x omega (its parameter is any small set of the ground model; READ in `appears`, `appears_iff` as used, not their proofs).

## 5. Files, sizes, order
| File (Wip/CompactPoints) | Content | Lines (GUESS) |
|---|---|---|
| Principle, Internal, Rule | section 1 | 469, BUILT |
| Setting | `PointSetting`, common points, families for J | 300 |
| Promise, Poset, Dense, Proper | 2.2, adapted from 1373 lines of FP | 1300 |
| FreeSequence | as FP (335) | 330 |
| Descend | P_1: closed, dense sets, `PointSetting` in the extension | 550 |
| Code | coding, the two formulas | 300 |
| Reflect | section 4 | 300 |
| Stage | `guessChoice` with a parameter, `withPoints` | 350 |
| Model | theorem of 3.4 | 300 |
| Rows, RowRule | A in the rows of FarRelationRows3 and 4 | 150 |
Together about 3900 lines to write. Order: Setting and Promise first (they test 2.2, the point where the paper proof was changed); then Descend (the other new mathematics). Code, Reflect and Stage are independent of
these and can go to a second worker. Poset, Dense, Proper, FreeSequence are adaptation. Model and Rows last.
Risks: (a) close for H in the extension by P_1 (names; `exists_monotone_relation` helps); (b) Proper if the FP proof uses that B_b is a set of numbers in more places than I saw.

## 6. Rows
* At once after Model: the plain rows whose model comes from `freeSequences_profile` or the same iteration: in `FarRelationRows3/Row` (Cohen) and `FarRelationRows4/Rows` (Miller, Sacks). Then every row whose iterand A has the pic, small conditions and
  the copies property.
* Q rows (`property-A-Q.md` 1.1): the same `withPoints`, if the iterand which codes subsets of the Q-set satisfies the hypotheses on A. Not checked in Lean.
* Power rows and plain 1, 2B, 5, 6B: need the joint poset for all triples of a stage, 2^aleph1 > aleph2 excludes the diamond used by `Book`. Later; compare `joint-far-lean-plan.md`.

## 7. For the second reader
2.2 (exists_family in place of a pi-base), 2.1 (countably closed; close), 1 item 4, and in 4 that (iii) is stated for the trace of R.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
