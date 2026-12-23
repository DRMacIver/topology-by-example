# Second reading of the repairs in section 3 of `property-B-proof-side-10.md` (label trees, 9 Q and 4 Q), and of `one-sided-lean-plan.md` on 9 Q, 4 Q, 11 Q

Material: file 10, section 3; check 20, sections 4, 5; the Lean plan; file 7, sections 1-3. Lean: statements and definitions read, no build. READ means read there today.

**Result.** All repairs are CORRECT. No error which touches a value; small slips in section 1. There is a simpler argument: L_Y is `RowPreservingFor` every relation with rows of bounded size, so for `pairRows p`, by a proof with one case instead of two, and the recursion b_k, e_k, U^k of 3.3 is not needed. For all relations it is false. The claim for wide trees (11 Q) is TRUE; proof in section 4.

## 1. Slips, most serious first
1. **3.6 (b), early windows.** The colour bounds, the thresholds and l_m >= t*(k_{m+1}) hold for late m only. In the early windows leave p unchanged. The claim is about late i, so nothing is lost.
2. **3.4 (a), the first levels.** "Not fine" successors are chosen with prescriptions only from the length L_0 on, but the choice must begin at t. Between |t| and L_0 choose without prescriptions (F empty).
3. **3.1:** the library's bound for the fixed points is 2 m_j, not m_j (READ `Big.card_fixed`). The widths allow it.
4. **3.3:** T_n(p,L,F) must be defined for all p in E, L, F, since U^k is a union over all of them. Where the rule does not apply (L too small, or in 3.4 (a) a fine node of length L in p) put T = p.
5. **Plan, section 4, 9 Q and 4 Q:** the simplification is not literally "read along pure zeros". No single choice plays the part of the zeros. It is replaced by "for every demand z" (section 3).

## 2. Verdict for each repair
| Repair | Verdict | What was tested |
|---|---|---|
| 4.1, (ii*) by branches | CORRECT | Kept by cones, finite changes, finite joins. The remark "q inside p: enough that q fixes in only where p does, at almost all nodes" is right, because branches of q are branches of p. The coding for i not in Y works from the cone of a node given by (ii*) |
| 0.4, 4.2, threshold depending on F n N; t* to infinity; recursion | CORRECT | U^k is in the current model, not in N; (A) is used there. b_{k+1} uses only b_k, e_k. L_n is chosen after p_n, k_n, F_n. For late n all of n, k_n, the index of p_n and L_n are <= j, so x_i(j) is outside S_T(j) |
| 3.3, second form | CORRECT | p_{n+1} is a finite change of r, so its thresholds are those of r. (ii*) for i in F \ Y comes from r, since T has x_i(j) fixed out wherever r did not fix it in. For i >= b nothing is fixed at x_i, late |
| 4.3, 3.4 (a), both signs | CORRECT | Loss 2 in all, not per step, as each T is taken from p_t. A later colouring cannot undo a prescription. In and out never collide: x_i(j), i in F, are different from L_n on |
| 4.3, 3.4 (b), loss 3 | CORRECT | For fixed n, p, F n N the map L -> T is in N; the union over L <= j is a narrow slalom in N, avoided by i >= N n omega1 |
| 4.4, "possible under z", f and 2f | CORRECT | z, z_F are not fixed out at any node of their level, so z u z_F can be prescribed. Passing from z u z' to z keeps the same subtree, so nothing is lost. W' does not mention F, so it is in N. The subtree keeps z_F and the points of F n N in all its labels, so rule (2) holds |
| 4.5, use of 3.3 | CORRECT | Values of the rule are in E; the rule itself is in the current model |
| 4.6, 3.6 (a) | CORRECT | The extra point exists: fixed points + 2C^n <= 2m < P. No new fixed points by `RichOff.fixed_subset` |
| 4.6, 3.6 (b), windows | CORRECT, with slip 1 | No circle: p, l_m, then e_k, U^k, t*, then k_m. The first colouring of window m+1 depends on F_{m+1} only, so R(m,F,F') is well defined. It is needed although the second colouring is finer: it breaks the dependence on all later windows |
| 5, s = b = aleph1 in 9 Q | CORRECT | Also in the library: `rowPreservingOn_intervals` for proper bounding posets, `rowPreserving_miller` for all relations (READ, `CreatureModel/LocalTests`, statement; both are used in `PartitionLocalization/SplittingMiller`). Use these |
| 5, pairs in 4 Q | CORRECT, given the Lean statements | `exists_decision` has no loss and takes finitely many values. `exists_step` needs a class closed under operations (`ev_opClosed` for members of N) and an open property reached with the same stem; it does not ask that this property be in N |

The entries `label-trees-miller-Q-noTree-B` and `label-trees-good-families-Q-noTree-B` stand as they are.

## 3. The simpler argument for L_Y
**3.1 Theorem.** *Let (A) hold, and let e be a relation whose rows are nonempty with at most K elements. Then L_Y is `RowPreservingFor` e.* With K = 2: `pairRows p`, hence J by `CatchesRows.preserved` (stated for one e, READ) and `not_separatesSteps`.

**3.2 One bound outside N.** N, d = N n omega1, E = L_Y n N as before. H meets each member of N which meets all rows. Let T(n,p,L,F) in E be the rule of 3.4 below (n < omega, p in E, F a finite set of countable ordinals). For fixed (n,p,F) let U_{n,p,F}(j) be the union of the S_T(j), L <= j. It has at most W_j points, so by (A) all i above some countable ordinal avoid it at almost all j. There are countably many (n,p), so there is a countable b >= d such that for all finite F inside b all i >= b avoid U_{n,p,F} at almost all j. *(Close d under countably many functions on finite sets.)*
There are countably many triples (n,p,F) with F inside b. By `Avoiding.exists_uniform` (READ; its width condition is `mul_W_le`) one function g on the triples satisfies: for each i >= b, for almost all triples c, x_i avoids U_c from g(c) on. Fix an injection e' : b -> omega and put F_n = {i < b : e'(i) <= n}. In the fusion take L_n >= g(n,p_n,F_n) and above the other thresholds of 3.3.
* i >= b: the triples are different for different n, so for late n x_i(j) is not fixed in the part of q between L_n and L_{n+1}.
* i < b: i is in F_n for late n; as in 3.3.
So b_k, e_k, k_n, t* are not needed. This is step (d) of section 2 of the plan: the bound b is chosen outside N, after the reading.

**3.3 Where b = d is enough.** In 3.4 (a), 3.4 (b) and 3.6 (b) the rule can be taken in a submodel, with F inside d. Then all i >= d avoid by elementarity, as in the library's `exists_fusion_param`. For 3.6 (b): exhaust d by finite E_0, E_1, ... (increasing); F_m = E_{k_m}, k_m growing by at most 1 at a time and so slowly that l_m is above the thresholds for p of the i in E_{k_m} and above g at the pairs (E_k,E_k), (E_k,E_{k+1}), k = k_m. Only 3.1 needs b > d.

**3.4 The step, with one case.** Given n, p in E, L, F, and the n-th table D in N (a name for a set meeting all rows). As in 3.5 of file 10 there is in N, depending on n, p, L, F n N only, a p^3 inside p with the same nodes up to L such that: x_i(j) is prescribed in for i in F n N n Y; long nodes are in the n-th dense set; for each m there is a length l(m) such that each node u of this length has an element i of row m which p^3_u puts into the set.
Let f = |F|, t a node of p^3 of length L. A *demand* z consists of at most f points at each level from L on, none fixed out in p^3_t. An i in row m is *possible under z* if some subtree of p^3_t up to l(m), exponents smaller by at most 2, has z in all its labels, and all its end nodes put i into the set.
*Claim: each row m has an element i which is possible under every demand z.* If not, choose for each i in row m a demand z_i under which i is not possible. Prescribe all z_i together (at most K f points per level; they are all of one sign) and colour from l(m) down to L with K colours. This gives an i in row m possible under the union of the z_i, so under z_i. Contradiction.
Let W_t be the set of all i which are possible under every demand, for some row. W_t is in N and meets all rows. So there is **i in H n W_t**. The points x_a(j), a in (F \ N) n Y, form a demand for L above the thresholds. So i is possible under it. Take this subtree at t and p^3 above it; do this at each t. The result T is a finite change of p^3, so it is in E. It forces H to meet the set, and rule (2) of 3.3 holds. QED
Now the two cases "m in a \ W'" and "m in b n W'", and the pair (a,b), have disappeared.

**3.5 Limits of this.**
* *All relations: false.* L_Y makes the old reals meagre. The proof needs K f <= C_L^{n-1} and K <= C_L, for all rows m at once with one L; for rows of unbounded size this fails.
* *Two signs:* the union of the z_i, or the demand from F \ N, may be contradictory. So the library's poset is not covered, as it must be, since there a tower is uniformised.
* *The reading p^3 cannot be left out* in this proof: a decision made separately for each m would have thresholds for F \ N depending on m, and m is found only after L.

## 4. 11 Q: wide trees are `RowPreservingFor` rows of two elements
Poset: `IsWide` (READ): the number of successors tends to infinity with the length of the node. `Good V D T k t`: some wide U inside T through t, with at least k successors at each node from t on, has all its late cones in D.
**Lemma.** *Let T be wide with at least 2k successors at each node from t on, k >= 1, and let D_0, D_1 be open sets whose union is dense below T. Then t is good for D_0 or for D_1, with k.*
Proof. By `good_of_succs` a node which is not good for D_c has fewer than k successors which are good for D_c. So a node which is good for neither has at least s - 2(k-1) >= 2 successors good for neither, s the number of its successors. If t is good for neither, the nodes above t all of whose predecessors from t on are good for neither form a wide tree S, as s - 2(k-1) tends to infinity. Some extension of S is in D_0 or D_1; by `good_of_mem` it has a node, long enough, which is good for this set. Contradiction. QED
**Theorem.** *Wide trees are `RowPreservingFor` e if the rows of e have one or two elements.*
Proof. Let T in N have at least 2k successors from the length m on, D a table and B a dense set, both in N. For i < omega let D_i be the set of the wide trees below a member of B and below some c with (c,i) in D. For a node t of length m let W_t = {i : t is good for D_i, with k}. W_t is in N; by the lemma it meets all rows, as for i_0, i_1 in a row the union of D_{i_0} and D_{i_1} is dense. So there is i in H n W_t, and a witness for it in N. Glue the finitely many witnesses (`exists_glue`). The result is in N, has the nodes of T up to length m, k successors from there on, and late cones in the union of the D_i, i in H. This is the hypothesis `hstep` of `Different.exists_fusion` (READ) with K = the wide trees in N, with the same loss from 2k to k; the table of requirements there may be outside N. QED
So in Lean only `exists_bad` has to be repeated for two sets; `exists_reduced` and `exists_fusion` stay. For rows with at most K elements replace 2k by Kk; then the hypothesis of `exists_fusion` has to be changed also.
The other iterands of 11 Q are row preserving (plan, section 4), and wide trees are bounding, so the tower is kept.

## 5. For Lean, 9 Q and 4 Q
* 9 Q: Miller forcing needs nothing new (`rowPreserving_miller`). For L_Y: the poset with (ii*) in the form with L, L'; 3.4 (a), (b); 3.1 above; 3.6 (a), (b).
* 4 Q: `FiniteNorm` is `RowPreservingFor` rows of at most K elements: let W be the set of the i which some extension of the part, with the same stem, puts into the set. By `exists_decision`, applied to each row, W meets all rows, and W is in N. So some i in H n W serves; then `exists_step`, with genericity as in `FiniteNorm/Proper`. No norms are counted.
* The same short proof replaces file 7, 3.3 everywhere.
Nothing here is compiled.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
