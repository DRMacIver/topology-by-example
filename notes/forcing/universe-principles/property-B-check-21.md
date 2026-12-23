# Check 21: `property-B-check-18.md`, sections 3 to 6

Second reading, 23 December 2026 (UTC). Notation of the text; [9] = `property-B-9.md`, [C17] = `property-B-check-17.md`. Labels: PROVED HERE (no further reader), READ (where), MEMORY. Sections 1 and 2 of the text were read only as far as sections 3-5 use them (1.1, 1.2, 1.4, 1.6: agreed).

## 0. Errors first
1. **3.2: the step "(elementarity)" is wrong as written.** The claim denies a condition q *in N*; from this it does not follow that K' = x_p|F u K is in Y, as K' is not in N and a q outside N with x_q|F in K' is not excluded. The lemma is true. Repair T1: use the sets x_p|F u (A n K), which are in N.
2. **5.1: the Lean theorem quoted is for another notion.** `rowPreserving_of_totallyProper` is about `IndexedRows.RowPreserving`. The count of non(M) uses `RowHitting.RowPreserving`; its version is `TotallyProper.rowPreserving`. With the right names nothing in 5.1 rests on memory. T3.
3. **3.5, last sentence:** "by genericity" needs one line. T2.
4. **4.1: "covers" must be read as in Lean,** for all points of all extensions. For points of W alone the proof would fail. T4.

| Step | Verdict |
|---|---|
| 3.1 with (P) | CORRECT |
| 3.2 | CORRECT AFTER REPAIR (T1) |
| 3.3 | CORRECT |
| 3.4 | CORRECT, for Shelah's condition with the clause on N n N' |
| 3.5 | CORRECT AFTER REPAIR (T2) |
| 3.6: 12 S power | CORRECT |
| 4.1 | CORRECT, with T4 |
| 4.2: 12P S plain, power | CORRECT |
| 5.1 | CORRECT, with T3 now relative to Lean |
| 5.2 | CORRECT |
| 5.3: 10 S plain, power | CORRECT |
| 6 | all five proposed entries stand |

## 1. The poset R*
**(P).** If no piece is cofinal, take a bound A of the countably many witnesses; A is almost contained in some L of some piece, and so is the witness for this piece. Contradiction. F is finite, so almost inclusion on F x omega1 is almost inclusion in each coordinate, and I_F is directed for countable subfamilies.

**T1. Lemma 3.2** (PROVED HERE). Let Y be the set of the L in I_F with x_p|F contained in L such that no q <= p in D has x_q|F contained in L. Y is in N. Suppose no q in D n N, q <= p, has x_q|F contained in K' = x_p|F u K. Let A be in I_F n N. A minus K is finite, so A n K is in N, and so is L_A = x_p|F u (A n K). It is contained in K'. If L_A were not in Y, elementarity would give a q <= p in D n N with x_q|F contained in L_A, so in K'. So L_A is in Y, and A is almost contained in L_A. Hence N, and so V, satisfies that Y is cofinal. Now go on as in the text: p' = (x_p, S_p with (F,Y)) is a condition, since every member of Y contains x_p|F; a q <= p' in D has x_q|F contained in some L in Y. Contradiction. QED
More than one coordinate makes no difference: all sets are subsets of F x omega1.

**3.3. CORRECT.** The order of the steps was the point to attack.
* Promises of p_n are in N, their F is a finite subset of N, so F is in some F_m; it waits until then. Its cofinal set at that time is {L in Y : x_{p_m}|F in L}, which is cofinal as p_m is a condition.
* The set of the L in it which almost contain K|F is cofinal, since a bound of K|F and any A is below some L. (P) for the countably many finite exceptions gives one e.
* A new coordinate j gets K_j when it enters. What p_n has put into x(j) before is in N and in I_j. After that x_q(j) is contained in x_{p_n}(j) u K_j. K only shrinks, by finite sets, so it keeps almost containing the members in N.
* For a promise treated at step m all later points in F x omega1 are in K|F minus e. So x_q|F lies in cofinally many members of Y.
* All dense sets in N are met inside N. So q is a lower bound of a generic sequence, and R* is totally proper also in the sense of Lean (`RowHitting.TotallyProper`, READ).

**3.4. CORRECT.** *The clause.* That h is the identity on N n N' is part of the published definition: Definition 1.3, clause 8, of arXiv math/9812133, as read in `normality-check-3.md` (READ there). I did not open the paper. If j is in N and h(j) is in N, then h(j) is in N n N', so h(h(j)) = h(j) and h(j) = j. So the coordinates of N are either common and fixed, or moved out of N; two different coordinates do not get the same image, and no moved coordinate meets one of N.
*Promises with a common and a moved coordinate.* Let r be the union of all p_n and h(p_n). On a common coordinate the two parts are equal, because countable sets of ordinals below d are fixed. So r|F = x_q|F for each finite F in N, and r|h(F) is the copy of x_q|F. The promise (F,Y) is served by q alone. The promise (h(F),h(Y)) asks that this copy is in cofinally many members of h(Y): K_j is chosen in I_j n I_{h(j)}, which is possible because both ideals are closed under subsets and have the same members in the two models; the exceptions are found by (P) in I_{h(F)} for the set h({L in Y : ...}). Two finite sets are removed instead of one. No other interaction occurs, as a promise sees only its own F. QED
*Use with other posets.* `IsPicIn` in Lean has no such clause, so it is the stronger condition; the Sacks, Miller and promise posets have it (`isPicIn_sacks`, `promisePoset_isPicIn`), so they have Shelah's. The iteration theorem (MEMORY) is applied on paper to all of them. The text says rightly that the Lean iteration does not take R* as it stands.

**T2. 3.5** (PROVED HERE). *A countable subset s of X_j is in I_j.* s and a sequence of conditions p_n in the generic filter with s contained in the union of the x_{p_n}(j) are in the ground model. Below any condition which decides this sequence take q as in 3.3 for a model N which contains it. q decides that p_n is in the filter, p_n is in N, and q is below a sequence of members of N which decides this; so q <= p_n for all n and s is contained in x_q(j). By density this occurs in the filter. QED
The rest is correct: Z is orthogonal to I_j. If an infinite y in I_j were contained in Z, one finite set would be excluded for a cofinal part, and a point of y outside it would not be in Z. Countably many promises of p give countably many countable Z.

**3.6. CORRECT.**
* *Every tree is treated.* A Souslin tree of W[B(omega1)], replaced by a special tree outside the condition which forces it, has a name of size aleph1, so a name in some V_a; it is Aronszajn there with value 1, since a branch would stay. The next R* has I_T among its ideals. I_T has the three properties by [9] 4.4 with R5 of [C17]. X_T stays uncountable, and "almost surely finite" is absolute. So T is not Souslin.
* *Size.* |J| <= 2^aleph1 at the stage, and there are 2^aleph1 sets Y. So a dense set has size 2^aleph1 = aleph3 (aleph2 in the plain rows). This is harmless with the pic. 2^aleph1 is as stated.
* *No partition.* `PromiseStages.avoiding` (statement READ) needs CH in the ground, the pic and a cofinal set of stages with the poset with promises. The mathematical proof uses the pic for the aleph2-chain condition, properness and CH, so the weaker form of the pic serves. Then [9] 5.2, 5.3.
* *cof(N) = aleph1 in W:* `slalom_iteration_of_proper` (statement READ) asks properness and the slalom property of the iterands. R* has it, as it adds no reals.

## 2. The partition
**T4. "Covers".** `Line.Covers` (`PartitionTight/Ground.lean`, READ) quantifies over *all* functions x : N -> Bool, not over those of the model. The lines come from the ground model with this property (`exists_ground`, conclusion `hℓ.covers`, READ in use). In words for ZFC: in every extension each point which almost always leaves the sets on the line within the bounds is in some C_b. If one knew it for points of W only, 4.1 would not follow: W has cov(N) = aleph1, so 2^omega is there a union of aleph1 null sets C_b, and "almost every r in W has y(r) in some C_b" is no contradiction. With the strong form it is one, because y is evaluated at the random real.
**4.1. CORRECT.** Checked:
* "y in some C_b" has a truth value, which is the sum of countably many positive ones, as the C_b are disjoint. Below its complement P(y in C_b) = 0 for *each* b.
* S is defined from y and the measure, so it is in W, though the random real is not. S contains the empty node and is closed under initial segments. Given b, m: the clopen sets of strings outside the tree of C_b cover the complement of C_b, so finitely many have probability > 1 - 2^{-j}; the list is not empty; the mark is free. So S is positive in the sense of `Positive`.
* `Meets` gives arbitrarily long nodes; for each level j >= j_0 one of them has a label at j. Nodes for different j need not be comparable, and this is not used. A string in a label has a code below the label (`le_of_mem_strs`), so within the bound.
* Borel and Cantelli: the sum of 2^{-j} converges. So almost surely y is as required for almost all j.
* `closedPartitionIn_of_covered` (READ) applies to any transitive model, here W[B(k)]: Omega has size aleph1, disjointness is absolute. No bound on k is used.
**4.2. CORRECT.** *Positive trees of W.* Let S be one with a name in N. `preservesLines_iterate` gives, below any condition of N, a condition which forces `Fast` for the reals of N[K]: every positive tree of N[K] meets the line of N (READ in the proof of `covered_iterate`; the point enters only in the last lines). By density S meets a covering line of the ground model. `preservesLines_of_totallyProper` holds for every totally proper poset and all parameters (statement and proof READ), so for R*; `covered_iterate` asks properness of the iterands and no pic. Sacks forcing has the slalom property. d = aleph1 from cof(N) = aleph1. The rest is as for 12 S.

## 3. Cell 10
**T3. 5.1 from Lean.** `csIter_meagreUniformityEqAleph1In` (`SouslinFree/Countable/Meagre.lean`, statement READ): *a countable support iteration, of any length, over a model of CH, whose iterands have `RowPreserving` at their stages, satisfies non(M) = aleph1.* No pic is asked and no value of 2^aleph1. The iterands: `rowPreserving_miller` (`Countable/MillerStep.lean`) and `TotallyProper.rowPreserving` (`Countable/ProperStep.lean`, for every totally proper poset, READ). So 5.1 holds for the alternation of Miller forcing with R*, by theorems of the library, once R* is known to be totally proper.
*It is the property of the text.* Take for e the relation "string t extends string s" and for H the initial segments of c. "H meets each W in N which meets every row" says that c is Cohen over N; the conclusion says the same for N[G].
**5.2. CORRECT.** A name g(n) for a number is a measurable function, so it agrees with a locally constant one off a set of measure < 2^{-n}. H^omega is a copy of omega^omega, and W has aleph1 members which meet each member infinitely often (Bartoszynski, MEMORY). Almost surely h_n(r) = g(n) for almost all n, so f(n)(r) = g(n) infinitely often. Each function of W[B(omega1)] is in W[G|a] for a countable initial segment a; aleph1 times aleph1 functions suffice. This needs exactly omega1 coordinates.
**5.3. CORRECT.** The Miller reals are unbounded over earlier stages, so d = aleph2 in W, and random forcing is bounding. non(M) = aleph1 gives s = b = aleph1; the first omega1 random reals are not null, so cov(M) <= non(N) = aleph1. Here cof(N) = aleph2, so 1.2, 1.3 of the text are not available, and they are not used. DP needs only 1.1, which holds over any W.

## 4. Values, and search for a contradiction
* *Exact values.* 12: d = non(M) = aleph1, no partition; 12P: the same with one; 10: d > aleph1, the others aleph1. ~Z from b = aleph1. ~Co from cov(M) = aleph1. E: X in the power rows, `property-B-8.md` 1.2 in the plain ones (READ, the coordinates i_u are fresh, correct). C2 as Sacks, Miller or promise reals appear cofinally and random reals add none beyond aleph2.
* *DP* (definition READ, `ConvergenceModels/SplittingDiamond.lean`): g is chosen after F, so the use of h(d), which depends on F, is allowed. DP => ~A, ~N, D are rules proved in Lean.
* *~FG* follows by the rules from O (FG gives a Souslin tree) at all four levels, so it is not an extra claim.
* *Tool.* I closed the five entries at the levels lean, ordinary, checked and paper. No contradiction; each gives exactly one of the 101 rows. J = true and K = false follow; B and SA are not decided.
* *Models of the same rows with A.* `sacks-noTree-A-B` and `miller-noTree-A-B` have A, and so ~DP. They are iterations with posets which force A and have no random reals at the end. omega1 random reals give DP over any model, so they destroy A. No conflict, and the rows do not decide A.
* *Models with N:* `gently-*` have N and ~DP in all these rows. The same remark applies.
* *CH and Souslin's hypothesis.* R* adds no reals, is totally proper, and one step of it kills all Aronszajn trees of the model from being Souslin. This is known to be possible under CH (Jensen; Abraham and Todorcevic, MEMORY).

## 5. Entries and times
Added to `values-B.yaml` with `checked: true`: `omega1-random-over-promises-noTree-power`, `omega1-random-over-sacks-noTree`, `-power`, `omega1-random-over-miller-noTree`, `-power`. Nothing else was changed there. 12 S plain has its entry already; by section 1 above it no longer depends on Hirschorn's paper if R* replaces his poset, but I left its source line as it is.
Relative to: the iteration theorem for the pic (Shelah, MEMORY), Bartoszynski's characterisation of non(M) (MEMORY), and the library's theorems named above (statements READ, nothing built).
Times (`date`): 04:35:14 to Wed Dec 23 04:40:39 UTC 2026.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
