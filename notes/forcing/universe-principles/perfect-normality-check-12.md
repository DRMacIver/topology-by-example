# Perfect normality, check 12: independent reading of `perfect-normality-9.md`

Marks: READ (where), MEMORY (not looked up), MINE (my own argument, no second reader).
L was read in `lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/Definitions.lean`: every perfectly
normal compact Hausdorff space `X : Type` is separable. "L fails" thus means: some perfectly normal compact
Hausdorff space is not separable. The space of Theorem A lies in 2^{aleph1} and has at most c points.

## 1. Verdicts

No step is FALSE and none has a GAP. Two statements outside the proof of Theorem A are limited (last two lines).

| Step | Verdict |
|---|---|
| Table claim "cell 11 or 11P" for Theorem A | E and Pa are not decided: the model realises one of four rows, not a named one (section 5) |
| 5.5 the poset Q_S | CORRECT; three details added in 3.3 |
| 4.3 copies | CORRECT; one detail added in 3.2 |
| 4.1 no new branches | CORRECT; one detail added in 3.2 |
| 3.1 ground model | CORRECT AFTER REPAIR (small: choice of q_{sn}, 3.1) |
| 1, report on part 8, 3.1 | CORRECT, with its two added clauses |
| 1, report on part 8, 3.4 | CORRECT AFTER REPAIR; repairs (i)-(iv) are right and suffice; (i) written out in 3.4 |
| 2.2, 2.3, 2.4, 2.6 | CORRECT |
| 5.1-5.4 | CORRECT |
| 6, iteration | CORRECT, given the standard theorems on countable supports (MEMORY) |
| **Theorem A** | **CORRECT** (after the small repair to 3.1) |
| 2.5 | CORRECT for posets as described; not used for Theorem A |
| 7.2 (cell 11 with ~Pa) | a sketch, as its author says; not confirmed here |

## 2. Attempts to refute

**A model with the hypotheses in which L holds.** Theorem A is an existence statement, so such a model would not
contradict it; it would contradict a stronger reading, "d=aleph1 < non(M) and SH refute L". I know none. In the
tables every recorded model of L has d > aleph1 (READ, `values-perfect-normality.yaml`), and the row tool lists
no value of L for the four rows concerned.
While this report was being written the author's `perfect-normality-12.md` appeared (only its section 0 and part of
section 1 READ, not checked). It claims a model with d=aleph1 < non(M) = c = 2^{aleph1} = aleph2 in which L
holds, by iterating a similar poset with traces of points in place of chains. If right, this agrees with Theorem A:
that poset is aimed at K, and the proof of 4.3 does not transfer to it, because 4.1 and 4.2 use that S is a tree
to which the box posets add no branch, while a box poset adds a point of K whose trace may be uncountable.

**Does the method prove too much?** Four tests, all passed.
1. *Random forcing.* By part 8, 3.5, a measure algebra destroys a compact L-space with a strictly positive
   measure of nonseparable support, while 2.4 says that property K posets keep (O^m). So a space with (M) and (O)
   can carry no such measure. This is consistent: T has countable levels, as for a Souslin line.
2. *Total properness.* Part 8, 3.3, gives a totally proper poset that destroys K. It must break (O), and it does.
   Q_S is not of that kind: it adds reals, and 5.5 uses the many successors of a node.
3. *Cohen-like posets.* The posets B(v) add a point of K outside T, so by part 8, 2.7, an unbounded real. They are
   used only inside the proof of 4.3 and are never iterated, so d=aleph1 is not threatened.
4. *S=T.* Specialising T makes T a countable union of antichains. (O^1) asks only for agreement on a finite set,
   not for comparable nodes, so there is no conflict. The step that would conflict is 4.1, if a box added a
   branch to T; (T5) excludes this.

## 3. The proof, step by step

**3.1 Ground model.** Repair: when q_{sn} is chosen by (T5), the finite set must contain, besides alpha and
alpha_n, the coordinates on which U_s depends and those which separate q_s from U_{s0},...,U_{s(n-1)}. Then
q_{sn} is in U_s, outside the earlier sets, and different from q_s, and U_{sn} can be chosen clopen around it.
The points q_{sn} converge to q_s, so N_d is closed. A point of N_d given by a branch x is not in T_d: if it were
t_j, then t_j=q_{x|n} for all n>j, but q_{sn} differs from q_s. The inductions for (T5), (T7) and the two-case
diamond argument for (O^m) are right. In the latter, o* -> o holds since the tuple of o* is a restriction of
that of o and a_{o*} is contained in ht(o*).

**2.2.** After thinning and adding h_b, o'->o'' forces h_{b'} < ht(o''), so o'' is the later object. This
contradicts the choice of D. **2.3.** E* is computed in N[G_{a_n}]; if no member of E* lies above the task, p_n
already forces that no member of the named set does.

**3.2 Section 4.**
*4.1.* (O^{2m}) gives o->o* for two indices without saying which is smaller. That is enough: the tuple of o*
lies in both boxes, so they meet, and the relation "the boxes meet" is symmetric. Call the smaller index c.
The product of the two boxes is again a member of B(v), since it is nonempty.
*4.3.* Let G be the set of (r,a), r above u, such that r has k witnesses with pairwise incomparable second
parts and with finite sets contained in a. If r is good and of height >= d, 2.2 for G gives (r*,a*) in N with
r=r* on a*. By elementarity r* has witnesses in N with finite sets inside a*, and these lie below r as well. So
goodness at heights >= d depends on r|d, and "there is c such that goodness at heights >= c depends on r|c"
reflects to N. Take c also at least the height of u. The rest is as written: ccc gives uncountably many boxes in
one generic filter; the second parts can be thinned to a disjoint family, as they avoid S_{<b}; 4.1 and 4.2 in
the extension give k indices; the common box is a condition; (T7) puts into it a tuple of T of a height above
all k finite sets. Being good is absolute, so this contradicts the choice of v.

**3.3 Section 5.**
*5.1(b)* needs n+1 pairwise incomparable sets against n chains, and 5.5 has M_i+1 against M_i.
*5.3*: later omissions cost j+1 at level h_j, so h_j must be so large that the old norms there exceed n+j+1.
*5.5.* Details to add. (1) The task tuple t is not in N. The search for p* is done outside N, among members of
N; only finitely many p* are used at a step, so p_{i+1} is in N. (2) In X the end node w is strictly above s, so
replacing w by roots keeps the root function of s. (3) A condition r below q' gives a node v with all norms
above v at least M_i and pi(v) above level h_i, because pi is unbounded on branches.
*Claim.* The finite tree lies in one p_j, whose functions there are those of q. The set E is in N since it
mentions p_j, w, M_i and the name, not q. For a touching r, ht(o) >= d and the new part of the root function
avoids S_{<d}, which are the hypotheses of 4.3. The copies avoid S_{<alpha_{p_j}}, as the order requires.
*Norms after thinning.* At a node of level in [h_j,h_{j+1}) an unsuccessful s of level h_i costs less than M_i,
since the node is not in C_s. If the s of level h_j is successful, what is left is at least M_j minus the sum of
the M_i with i<j, hence at least that sum plus j-1. If not, it is at least M_{j+1} minus the sum up to j, hence
at least that sum plus j. For j=0 this is 2 in the first case. So nothing becomes empty and the norms tend to
infinity.
*Conclusion.* A touching r cannot pass through an unsuccessful s, as pi(v) would be in C_s. For ordinal names
every r below q' has a touching extension, so all s of level h_i in q' are successful, the fronts are finite,
and the finitely many values are in N. This is properness and bounding. For pairs one gets the conclusion of 2.2
for the name, which gives (O^m) since an uncountable set of objects has members of height >= d.

**3.4 Part 8.** *(i) written out.* Let mu be a Radon measure on a compact HL space with nonseparable support;
pass to the support K, so that mu is strictly positive. K has a dense set {y_c : c<aleph1} (clear for weight
aleph1; in general by a theorem of Shapirovskii on compact HL spaces, MEMORY). Let E_c be the closure of the
first c points. K is first countable, so the union of the E_c is closed, and it is K. The numbers mu(E_c)
increase, so they are constant from some c on. K\E_c is open and nonempty, hence of positive measure, and it is
covered by the aleph1 null sets E_d\E_c. Each E_d is a closed G_delta, so it depends on countably many
coordinates, and all of them on aleph1 coordinates together. In the image in these coordinates a positive set is
covered by aleph1 null sets, for a measure of Maharam type at most aleph1. This contradicts
cov(N_{omega1})>aleph1 (by Maharam's theorem, MEMORY). *(iii)* is needed exactly as
stated: the freeness of t depends only on Z and e, which p_n and h(p_n) share, so both tuples can be kept free
by one application of (1) to the concatenated tuple. (ii) and (iv) are right.

## 4. The two points where I looked hardest
The order "exists" in 5.5: success is decided at stage i with threshold M_i, but a failure is used only at the end,
for q. This is legitimate because a counterexample over q yields a p* below p_i^s, not below p_{i+1}^s.
The absoluteness in 4.3: the k indices are found in an extension by B(v), but the pairs belong to the ground model.

## 5. Which rows
Proved: ~BN, ~X, D, ~C, ~Hu, ~Me, ~R, M, ~Co, O, ~L. The rules add ~Z and ~K
(closure computed with `tools/universe_rows.py`). **E and Pa are undecided**, so the model lies in one of exactly four rows:
11 S and 11P S, each in the column plain (E) or Q (~E). Theorem A shows that ~L is realised in at least one of
them and does not say in which. No single row may be marked as realised.

*Leads, MINE, not checked by anyone, and not entered.* (a) E: run 5.5 with the tasks "the value of a name at x",
and hope for finite sets of values depending on x inside N, as in `property-B-check-10.md`, section 5; random
forcing behaves similarly. This would give the plain column. (b) ~Pa: the sketch in 7.2, with a cone formed at
step n given all tasks up to n. For 11P one must show that Q_S and random forcing keep a partition.

## 6. Entry made
One entry in `values-perfect-normality.yaml`, id `special-trees-bounding-compact-l-space`,
without E and Pa, `checked: true`. The tool reads the copy in `notes/forcing/universe-principles/`, which does not
have the entry yet. Tested on a scratch copy of that directory with the edited file put in, at the levels
`checked` and `paper`: it loads without conflict; ~L and L both remain allowed in each of the four rows; it is the only
model with d=aleph1<non(M), SH and a value of L.

## 7. Reading
READ in full: parts 8 and 9; the values file (some long lines only in part). Not looked up: the paper on specialising with norms that part 9
quotes, the iteration theorems, Rothberger's inequality (MEMORY). Start 03:20:56, end of the reading 03:28:52, 23 December 2026 (`date`).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
