# Property B: second check, of `property-B-proof-side.md`

Referee report, 23 December 2026. Sections, steps and theorem numbers are those of the manuscript. B, A, J, SZ, SA as there; T: every compact Hausdorff space of size at most c is sequentially compact.
I followed the proofs line by line; nothing here has been compiled in Lean.

## 1. Verdicts, errors first

| Item | Verdict |
|---|---|
| 2a, main lemma, step (2) | **CORRECT AFTER REPAIR.** One inference is not justified as written (2.1 below). The statement is true. |
| 2a, main lemma, steps (1), (3), (4), (5) | CORRECT |
| **Theorems 2.1, 2.2, 2.3; "MA(aleph1) and OCA(aleph1) imply B"** | **CORRECT** (with that repair). Full proof for Lean in section 3. |
| Section 2, SA and J imply B | CORRECT |
| Theorem 3.1 and 3.2 (Souslin tree, t > aleph1, SA) | CORRECT; one normalisation should be stated (2.2) |
| Theorem 4.1 (h > aleph1) | CORRECT AFTER REPAIR of notation and of two unstated points (2.3) |
| 5.1, 5.2, 5.3 | CORRECT |
| Lemma 5.4a | CORRECT AFTER REPAIR (trivial, 2.4) |
| Theorem 5.4 | CORRECT |
| Theorem 6.2 (1), (2) | CORRECT AFTER REPAIR (2.5), **relative to a published iteration theorem** which I also know only from its statement in Golshani, arXiv 2304.03953, 1.3 and 1.4 |
| Theorem 7.1, and "T5 compacta contain no copy of beta omega" | CORRECT |
| 7.2, PID and p > aleph1 imply SZ (used in 2.2) | CORRECT |
| Theorem 6.1 (Mahlo) | not asked; read once, no error seen, **not certified** |
| 7.3, section 8 (with 8.3.1, 8.5.1) | not checked |

No item is a GAP or FALSE.

## 2. Repairs and remarks

### 2.1 Step (2) of the main lemma
*The problem.* F_1 is the union over all x of the families F^x = (f^x_v), v < omega1. The text says: if q(C_x) is metrizable, countably many coordinates in F_1 separate its points, "and then these would determine all f_v on C_x", against the choice of the f^x_v. But those countably many coordinates may belong to F^y with y != x. The choice of f^x_v says only that f^x_v is not determined by the *earlier members of F^x*. So there is no contradiction yet.

*Repair.* Let q_x be the map given by F^x alone. If q(C_x) is metrizable, so is q_x(C_x), a Hausdorff continuous image of the compact metrizable space q(C_x). Now countably many coordinates *in F^x* separate the points of q_x(C_x). They are among the f^x_u, u < v, for some v < omega1, and so determine f^x_v on C_x, a contradiction.

*Better.* In the colouring use for the index x only functions of F^x. Then the union F_1, the family R and the map q are not needed, and step (5) contradicts the choice of F^x directly. Metrizability disappears from the whole proof. This is done in section 3.

### 2.2 Theorem 3.1
* Say that K is a name, and that g is taken through the condition t at which the recursion stops. The argument contradicts "all of S forces that K is countably tight".
* In 3.2 the tree must have at least two immediate successors at each node (pass to a normal subtree). The points x_v must be distinct.
* An uncountable subsequence of a free sequence is free; this is used when countably many z_x are left out.
* The infinite set a_x needs p > aleph1 for the sets {n in b : e_n|F_1 in O}, O in a base at z_x of size aleph1. These sets are infinite because z_x is not one of the e_n|F_1.

### 2.3 Theorem 4.1
* *Step 3.* The name b_{x+1} is used twice: for the set which decides y_x, and for the restriction made at stage x+1. Write b_x for the restriction at stage x and c_x, almost contained in b_x, for the set which forces "y_x is in H". The recursion hypothesis at x is b^- almost contained in all c_v, v < x. Nothing else changes.
* *Step 7.* The models in conditions contain K, d, U, w, but not by definition E, which the use of (D_E) inside M_i needs. It holds: E is in N and in H(theta), so in N_0, and N_0 is contained in M_i. For the C_i to have names in H(theta), theta must be larger than 2^(|K| + |E|).
* *Step 8 (c).* Step 7 is applied to every extension p' of p, each of which contains N_0. So the dense set is predense below p in V1[g], and the generic G meets it. One needs that G is generic over V1[g], which is the product lemma.
* K need not be compact in V1. The proof uses compactness only in V (b' is not empty for b in V) and countable tightness only in V. I checked every use.
* Checked and right: (P), (D), (D_E), transitivity of the order, the local property in Step 6, and that s is a condition below q and p. Without the clause "x_M is in N for M in N" the last would fail.

### 2.4 Lemma 5.4a
K_0 must be disjoint from the diagonal (replace it by K_0 minus the diagonal, which is open in the square). Then O_k^0 and O_k^1 can be taken disjoint, so b^0 != b^1 in the final step.

### 2.5 Theorem 6.2
* The set F has size at most c = aleph1, so F and the k_i are in H(aleph2). F should be named in the structure A*, because (D_E) is evaluated inside its elementary submodels.
* The definition quoted by Golshani does not say that the isomorphism pi fixes the poset. That is needed for pi(r) to be a condition; assume that the poset and the well-order of H(theta) are parameters fixed by pi, as in the manuscript. On N_0 cap N_1 cap omega2, a common initial segment, pi is the identity.
* In case (2) the tree S must be closed under finite changes (or the map which exchanges two nodes of one level must be an automorphism of the two cones). Say so where "S coherent" is used.
* The bookkeeping posets have size aleph1. They satisfy the condition because N_0 and N_1 have the same intersection with omega1, so pi is the identity on the part of the poset in N_0.
* I checked (I), (S), the main lemma, the condition s, properness, the lifting of pi to N_i[U], and the reflection to SA_E. In (S) one step suffices: if M_2 = h_{M'N'}(M_1) is in M, then h_{MN}(M_2) = h_{M'N}(M_1) by (I).
* The result needs no large cardinal. The published theorem should be formalised before the result is recorded as anything but a paper result.

### 2.6 What Theorem 2.2 does not depend on
Its external ingredients are all in the library: Malykhin's theorem on finite powers (`pi_fin_countablyTight_of_compact_t2`), the Delta-system lemma, Booth's lemma. The other papers cited by the manuscript are used for attributions, for the forcing sections and for 6.2. Dow's survey, Theorem 3.1, does use the colouring (a cap d) u (c cap b) for OCA, as the manuscript says (read).

## 2a. Attempts to break the main claim
1. **Is the colouring open in a separable metric topology?** Yes. A point is coded by three subsets of omega: a code of x, and the sets a, b. "The codes of x and y differ" and "some k is in (a cap d) u (c cap b)" are each witnessed at one integer. The colouring is symmetric.
2. **Are the sets of size aleph1?** Yes: aleph1 indices x, aleph1 functions for each, countably many pairs of rationals. The library form `OCAAleph1` is for subsets of omega^omega of size at most aleph1 and gives a *countable cover* in the second case, which is what is used.
3. **Pairs with the same x** get colour 1. So they do no harm in the second alternative, and members of a 0-homogeneous set have different x.
4. **Is p > aleph1 used uniformly?** It is used separately for each y, for a family of at most aleph1 sets of integers. No coherence between the a_y is needed: C_y is contained in V_y and misses each V_x, and these follow for each y alone.
5. **Is T5 used only once?** Yes, for one pair of separated sets, in (4). There the uniform bound n is found by counting: uncountably many x, countably many triples (n, a_x cap n, b_x cap n).
6. **Step (5).** The choice of y excludes one index for each pair (n,k), so countably many. Without the coordinate x the step is false: b could meet P_n in a point coming from the same x.
7. **Without J?** The proof does not assume countable tightness; countable spread gives it. So J is not needed as a separate hypothesis.
8. **Known models.** Of the models recorded in `values-B.yaml` with B false, none is recorded there with MA(aleph1). Under diamond, CH holds and OCA(aleph1) fails. Dow's model of MA + c = aleph2 with a countably tight compactum which is not sequential (*Generalized side-conditions and Moore-Mrowka*, 6.3, 6.4 and 7.1, read) is not a counterexample: there the example is a compactification of a first countable, countably compact space, and nothing is said of T5.
   A web search found no model of MA with a T5 compactum which is not sequentially compact. If there is one, OCA(aleph1) fails in it. The results found in print for B are from diamond (false), PFA and PFA(S)[S] (true), which agree with 2.2.
9. **Test on non-T5 spaces.** The compactum beta omega has a relatively discrete family of aleph1 nonmetrizable closed sets of this kind in every model. For it the lemma gives sets A, B, separated from each other but without disjoint neighbourhoods. This is true, so the lemma proves nothing false there.

## 3. Self-contained proof of B from MA(aleph1) and OCA(aleph1), for Lean

### 3.0 Conventions
X is a compact Hausdorff space, in any universe, d : N -> X. No injectivity is assumed, and N is not a subspace. For b contained in N let
**L(b)** = {z : for every open O containing z the set {k in b : d_k in O} is infinite}.
"d has no convergent subsequence" means that d o phi converges for no strictly increasing phi.
`OmegaOne` is the library's omega1; `#OmegaOne = ℵ₁` is `TodorcevicStrongSSpace.cardinality`.

### 3.1 Cluster sets
**Lemma 1.** Let b be infinite where this is needed.
(a) L(b) is closed. If b minus c is finite, L(b) is contained in L(c).
(b) If F is closed and {k in b : d_k not in F} is finite, then L(b) is contained in F.
(c) If b is infinite, L(b) is not empty.
(d) If b is infinite and L(b) is contained in {z}, some subsequence of d converges to z.
*Proof.* (a) The complement is open by definition; removing a finite set keeps infinite sets infinite. (b) If z is not in F, the complement of F is an open set containing d_k for finitely many k in b only. (c) Otherwise each point has an open neighbourhood containing d_k for finitely many k in b; finitely many of these cover X, so b is finite.
(d) Let O be open and contain z. If c = {k in b : d_k not in O} were infinite, L(c) would be nonempty by (c), contained in the complement of O by (b), and in L(b), so in {z}, by (a). This is a contradiction. So c is finite for all O; use `exists_strictMono_tendsto_of_finite` (`Theorems/Compactness.lean`). QED

**Lemma 2.** *Let d have no convergent subsequence, b be infinite and G a countable set of continuous functions X -> R. There are a continuous h : X -> R and s, t in L(b) with g(s) = g(t) for all g in G and h(s) != h(t).*
*Proof.* Let P : X -> R^G be the map given by G. P(X) is a compact subset of a metrizable space, so there is an infinite c contained in b, the range of a strictly increasing sequence, along which P(d_k) converges to a point w. For z in L(c) one has P(z) = w: otherwise z has an open neighbourhood O with P(O) disjoint from a neighbourhood of w, and only finitely many k in c have d_k in O.
By Lemma 1(c), (d) the set L(c) has two different points s, t. They are in L(b), and P(s) = P(t). Urysohn's lemma gives h. QED

**Lemma 3 (recursion).** *Let T be a type and Q a relation between countable subsets of T and elements of T, such that every countable S has some t with Q(S,t). There is g : omega1 -> T with Q({g_u : u < v}, g_v) for all v.*
*Proof.* Well-founded recursion (`wellFounded_lt.fix`), with `OmegaOne.countable_Iio`. QED

**Corollary 4.** *Let d have no convergent subsequence and b be infinite. There are continuous f_v : X -> R and s_v, t_v in L(b), v < omega1, with f_u(s_v) = f_u(t_v) for u < v and f_v(s_v) != f_v(t_v).*
*Proof.* Lemma 3 with T the set of triples (f,s,t), and Lemma 2. QED

### 3.2 The colouring axiom, without topology
**Lemma 5.** *Assume OCA(aleph1). Let I be a set of size at most aleph1, p : I -> omega1, and a_i, b_i subsets of N (i in I). One of these holds.*
*(H) There is an uncountable H in I such that for different i, j in H: p(i) != p(j), and (a_i cap b_j) u (a_j cap b_i) is not empty.*
*(C) I is the union of sets X_n, n in N, such that for i, j in X_n with p(i) != p(j) the set a_i cap b_j is empty.*
*Proof.* Let e : omega1 -> (N -> Bool) be injective (`Spaces.Incidence.Axes.Omega.code`). Code i by the function c(i) : N -> N, c(i)(k) = 4 e(p(i))(k) + 2 [k in a_i] + [k in b_i], so c(i) determines p(i), a_i and b_i. Let K_0 be the set of (x,y) in (N -> N)^2 such that x(k) div 4 != y(k) div 4 for some k, and for some k
the "a-digit" of x(k) and the "b-digit" of y(k) are 1, or the same with x and y exchanged. K_0 is symmetric. It is open, since evaluation at k is continuous into a discrete space. Apply `SetTheory.OCAAleph1` to the range of c, which has size at most aleph1 (`mk_range_le`).
In the first case choose for each member of the homogeneous set one i with this code; these i form H. In the second case let X_n be the set of i with c(i) in C_n: if i, j are in X_n and p(i) != p(j), then c(i) != c(j), so the pair is not in K_0, and a_i cap b_j is empty. QED
(The coding in `restricted_coloring`, `Theorems/CompactSequenceClosure.lean`, is a model for this proof.)

**Lemma 6.** *In case (C), if also a_i cap b_i is empty for all i, there are y < omega1 and P_n contained in N such that a_i is contained in P_n and b_i is disjoint from P_n, for all n and all i in X_n with p(i) = y.*
*Proof.* Let P_n be the union of the a_i, i in X_n. For given n, k call x the *sole source* of (n,k) if k is in a_j for some j in X_n with p(j) = x, and p(j) = x for all j in X_n with k in a_j. There is at most one sole source of (n,k). So some y is not a sole source of any (n,k).
Let i be in X_n, p(i) = y, and suppose k is in b_i cap P_n. If k is in a_j with j in X_n, then p(j) = y, because otherwise a_j cap b_i is empty. So y is the sole source of (n,k), a contradiction. QED
(The hypothesis a_i cap b_i = empty is not used in this proof; drop it.)

### 3.3 The second alternative is impossible
**Lemma 7.** *Let C be a compact subset of X, f_v : X -> R continuous and s_v, t_v in C, v < omega1, with f_u(s_v) = f_u(t_v) for u < v and f_v(s_v) != f_v(t_v). There is no sequence of open sets W_n, n in N, with the property*
*(\*) if s, t are in C and f_v(s) != f_v(t) for some v, then some W_n contains s and not t.*
*Proof.* Suppose there is. Let D be the set of (s,t) in C x C with f_v(s) != f_v(t) for some v. For finite S, S' contained in N put E(S,S') = (C \ union of W_n, n in S) x (C \ union of W_n, n in S'). This is compact.
*Claim: each (s,t) in D is in some E(S,S') which is contained in D.* Let f_v(s) != f_v(t), say f_v(s) < m < f_v(t); the other case is the same with the inequalities reversed. For w in C with f_v(w) >= m the pair (w,s) is as in (\*), so some W_n contains w and not s. By compactness there is a finite S such that the W_n, n in S, cover {w in C : f_v(w) >= m} and do not contain s.
In the same way there is a finite S' such that the W_n, n in S', cover {w in C : f_v(w) <= m} and do not contain t. So (s,t) is in E(S,S'). If (s',t') is in E(S,S'), then f_v(s') < m < f_v(t'), so (s',t') is in D.
There are countably many pairs (S,S'), so D is a countable union of compact sets and is Lindelof (`Set.Countable.isLindelof_biUnion`, `IsCompact.isLindelof`). The open sets {(s,t) : f_v(s) != f_v(t)}, v < omega1, cover D, so countably many of them do. Take v above all their indices (`OmegaOne.bddAbove_of_countable`, `exists_gt`). The point (s_v,t_v) is in D and in none of them. Contradiction. QED

### 3.4 Main lemma
**Lemma 8.** *Assume OCA(aleph1). Let X be compact Hausdorff and completely normal, and let d have no convergent subsequence. There are no infinite sets a_x contained in N and open sets V_x, x < omega1, such that L(a_x) is contained in V_x, and L(a_x) is disjoint from V_y for y != x.*
*Proof.* Suppose there are. For each x take f^x_v, s^x_v, t^x_v (v < omega1) from Corollary 4 for b = a_x. Let I be the set of i = (x,v,r,r',o), with x, v < omega1, r < r' rational, o in Bool; p(i) = x; |I| <= aleph1. For o = true put
O_i = {f^x_v < r}, O_i* = {f^x_v > r'}; for o = false exchange the two sets. O_i and O_i* are open with disjoint closures. Put a_i = {k in a_x : d_k in O_i}, b_i = {k in a_x : d_k in O_i*}. Then a_i cap b_i is empty; L(a_i) is contained in cl O_i, and L(b_i) in cl O_i*, by 1(b), so they are disjoint; both are contained in L(a_x). Apply Lemma 5.

*Case (H).* Let A be the union of the L(a_i) and B the union of the L(b_i), i in H. For i in H with p(i) = x the open set V_x \ L(a_i) contains L(b_i). It misses A: it misses L(a_i), and for j != i in H it misses L(a_j), which is contained in L(a_{p(j)}), because p(j) != x. So B is disjoint from cl A. In the same way A is disjoint from cl B.
By complete normality there are disjoint open G containing A and G* containing B. Let i be in H. The set {k in a_i : d_k not in G} is finite: otherwise it has a point z in its cluster set, by 1(c), which is in L(a_i), so in G, and is in the closed complement of G by 1(b).
The set {k in b_i : d_k in G} is finite: otherwise it has a cluster point in L(b_i), so in G*, and in the closed complement of G*. Let n_i be larger than all elements of these two finite sets.
H is uncountable and there are countably many triples (n, u, w) with u, w contained in {0,...,n-1}. So there are different i, j in H with the same n = n_i = n_j, a_i cap n = a_j cap n, b_i cap n = b_j cap n. Let k be in a_i cap b_j. If k >= n, then d_k is in G, as k is in a_i, and so k < n_j = n, as k is in b_j; contradiction. If k < n, then k is in a_j cap b_j, which is empty.
So a_i cap b_j is empty, and by symmetry a_j cap b_i is empty. This contradicts (H).

*Case (C).* Take y and P_n from Lemma 6. Let W_n be the union of all open O such that every k in a_y with d_k in O is in P_n. W_n is open. *Property (\*) of Lemma 7 holds for C = L(a_y) and the functions f^y_v.* Let s, t be in C and f^y_v(s) != f^y_v(t). There are r < r' rational and o in Bool such that for i = (y,v,r,r',o) the point s is in O_i and t in O_i*. Let i be in X_n.
Then a_i is contained in P_n, so O_i is one of the open sets in the definition of W_n, and s is in W_n. If t were in W_n, there would be an open O containing t such that every k in a_y with d_k in O is in P_n. As t is in L(a_y), there is k in a_y with d_k in O cap O_i*. Then k is in P_n and in b_i, a contradiction.
C is compact, and s^y_v, t^y_v are in C. This contradicts Lemma 7. QED

### 3.5 Countable spread
**Theorem 9.** *Assume OCA(aleph1) and p > aleph1. Let X be compact Hausdorff and completely normal, and let d have no convergent subsequence. Then K = cl{d_k : k in N} has countable spread.*
*Proof.* K is contained in L(N) u {d_k : k in N}: a point z of K outside L(N) has an open neighbourhood O which contains d_k for finitely many k only, and then z is one of these d_k. So if K has an uncountable discrete subset, L(N) has one; let z_x, x < omega1, be different points of it.
For each x there is an open V_x containing z_x such that cl V_x contains no z_y, y != x (discreteness and regularity). Fix y. Choose an open U containing z_y with cl U contained in V_y. Consider the sets {k : d_k in U} and {k : d_k not in cl V_x}, x != y. For finitely many of them the intersection is {k : d_k in O} with O an open neighbourhood of z_y, so it is infinite, as z_y is in L(N).
There are at most aleph1 of them. By `CardinalCharacteristics.hasPseudoIntersection_of_mk_lt` there is an infinite a_y almost contained in all of them. By 1(b), L(a_y) is contained in cl U, so in V_y. For x != y almost all k in a_y have d_k in the closed set X \ V_x, so L(a_y) is disjoint from V_x. Lemma 8 gives a contradiction. QED

### 3.6 Szentmiklossy's theorem (SZ from MA(aleph1))
**Theorem 10.** *Assume MA(aleph1). A countably tight compact Hausdorff space X of countable spread is hereditarily Lindelof.*
*Proof.* Suppose it is not. There are x_a in X and open U_a containing x_a, a < omega1, with x_b not in U_a for a < b. Choose open U'_a containing x_a with cl U'_a contained in U_a, and for b < a an open W_{a,b} containing x_a with x_b not in cl W_{a,b}. For a finite set e of ordinals below a let B(a,e) be the intersection of U'_a and the W_{a,b}, b in e.
A condition is a finite function q which gives to each a in its domain a finite set q(a) of ordinals below a, such that x_b is not in cl B(a,q(a)) for b < a in dom q. Conditions are ordered by extension.
*ccc.* Let A be an uncountable antichain. For each finite domain there are countably many conditions. By the Delta-system lemma and thinning out there are q_z in A, z < omega1, which agree on a common root, with the other parts of the domains {g(z,0) < ... < g(z,m-1)}, above the root and with all g(z,i) < g(z',j) for z < z'.
If z < z', then q_z and q_{z'} are incompatible, so their union is not a condition, and there are i, j with x_{g(z,i)} in cl B_{z',j}, where B_{z',j} = B(g(z',j), q_{z'}(g(z',j))). (A failure within one of the two conditions is impossible, and the elements of the later part are larger than all those of the earlier condition.) So m >= 1.
Let w_z = (x_{g(z,i)})_{i<m} in X^m. By compactness there is w in the closure of {w_z : z >= z_0} for every z_0. X^m is countably tight by Malykhin's theorem, so there is a countable Z contained in omega1 with w in cl{w_z : z in Z}. Take z' above Z.
All w_z, z in Z, are in the closed set {u : u_i in cl B_{z',j} for some i, j}, so w is in it, and so in the open set {u : u_i in U_{g(z',j)} for some i, j}. Hence there is z'' > z' with w_{z''} in this open set: x_{g(z'',i)} is in U_{g(z',j)}, although g(z',j) < g(z'',i). Contradiction.
*Dense sets.* For c < omega1 the conditions with some a >= c in the domain are dense: given q, take a >= c above dom q and put q(a) = dom q. The new requirement x_b not in cl B(a, dom q), b in dom q, holds, and there is no other.
*End.* MA(aleph1) gives a filter which meets these aleph1 dense sets. Let S be the union of the domains; it is uncountable. For a in S let B_a = B(a,q(a)), which is the same for all q in the filter with a in the domain. If b < a is in S, some q in the filter has a and b in its domain, so x_b is not in B_a. If b > a, then x_b is not in U_a, which contains B_a.
So {x_a : a in S} is discrete, and the x_a are different. This contradicts countable spread. QED

**In the library this proof exists almost entirely.** `CompactHausdorff.maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal` (`Theorems/CompactHausdorffBatch7LitTheorems.lean`, Part 3) has it for hereditarily separable spaces. The chain condition there, `szentCond_ccc`, assumes only `CountablyTightSpace`. Hereditary separability is used twice: for `CountablyTightSpace X`, and in the last ten lines, for the countability of `x '' S`. The change needed is small:
state the theorem with `[CountablyTightSpace X] [CountableSpread X]` and conclusion `HereditarilyLindelofSpace X`; at the end use `CountableSpread.out (x '' S)`, with `isDiscrete_iff_discreteTopology`; derive the old theorem from it with `countableSpread_of_hereditarilySeparable` and `hereditarilySeparable_countablyTight`. Check that the import of `Theorems/CountableSpread.lean` there makes no cycle; if it does, put the new theorem in a new file with `import all`, as `Theorems/SubOstaszewski/FillingSpaces.lean` does.

### 3.7 Conclusion
**Theorem 11.** *OCA(aleph1), p > aleph1 and SZ imply B. So MA(aleph1) and OCA(aleph1) imply B.*
*Proof.* Let X be a T5 compactum and d a sequence without convergent subsequence. By Theorem 9, K = cl{d_k} has countable spread. So K is countably tight (3.8, item 9). By SZ it is hereditarily Lindelof. A hereditarily Lindelof compactum is sequentially compact, so d has a convergent subsequence. Contradiction. MA(aleph1) gives p > aleph1 (Booth) and SZ (Theorem 10). QED

### 3.8 Order and statements in Lean
Suggested file: `Theorems/OpenColouring/CountableSpread.lean` (items 1-8 and 10); the rules go to `OpenProblems/Resolved/UniverseProperties/TopologicalPrinciples.lean`. Names marked * are new; the signatures are proposals and have not been compiled.

```lean
variable {X : Type*} [TopologicalSpace X]
def clusterSet (d : ℕ → X) (b : Set ℕ) : Set X :=                                  -- *
  {z | ∀ O, IsOpen O → z ∈ O → {k ∈ b | d k ∈ O}.Infinite}
def NoConvergentSubsequence (d : ℕ → X) : Prop :=                                  -- *
  ∀ (z : X) (φ : ℕ → ℕ), StrictMono φ → ¬Tendsto (d ∘ φ) atTop (𝓝 z)

-- 1. Lemma 1 (four statements)
-- 2. Lemma 2
theorem exists_not_determined [CompactSpace X] [T2Space X] {d : ℕ → X}
    (hd : NoConvergentSubsequence d) {b : Set ℕ} (hb : b.Infinite) {G : Set C(X, ℝ)}
    (hG : G.Countable) : ∃ h : C(X, ℝ), ∃ s ∈ clusterSet d b, ∃ t ∈ clusterSet d b,
      (∀ g ∈ G, g s = g t) ∧ h s ≠ h t
-- 3. Lemma 3
theorem exists_omegaOne_sequence {T : Type*} (Q : Set T → T → Prop)
    (h : ∀ S : Set T, S.Countable → ∃ t, Q S t) : ∃ g : OmegaOne → T, ∀ v, Q (g '' Iio v) (g v)
-- 4. Lemma 5
theorem colouring_of_ocaAleph1 (h : SetTheory.OCAAleph1) {I : Type} (hI : #I ≤ ℵ₁)
    (p : I → OmegaOne) (a b : I → Set ℕ) :
    (∃ H : Set I, ¬H.Countable ∧ ∀ i ∈ H, ∀ j ∈ H, i ≠ j →
      p i ≠ p j ∧ ((a i ∩ b j) ∪ (a j ∩ b i)).Nonempty) ∨
    ∃ C : ℕ → Set I, ⋃ n, C n = univ ∧ ∀ n, ∀ i ∈ C n, ∀ j ∈ C n, p i ≠ p j → Disjoint (a i) (b j)
-- 5. Lemma 6
theorem exists_index_separated {I : Type} (p : I → OmegaOne) (a b : I → Set ℕ) (C : ℕ → Set I)
    (h : ∀ n, ∀ i ∈ C n, ∀ j ∈ C n, p i ≠ p j → Disjoint (a i) (b j)) :
    ∃ y, ∃ P : ℕ → Set ℕ, ∀ n, ∀ i ∈ C n, p i = y → a i ⊆ P n ∧ Disjoint (b i) (P n)
-- 6. Lemma 7
theorem not_countably_separated {C : Set X} (hC : IsCompact C) (f : OmegaOne → C(X, ℝ))
    (s t : OmegaOne → X) (hs : ∀ v, s v ∈ C) (ht : ∀ v, t v ∈ C)
    (h : ∀ u v, u < v → f u (s v) = f u (t v)) (hne : ∀ v, f v (s v) ≠ f v (t v))
    (W : ℕ → Set X) (hW : ∀ n, IsOpen (W n)) :
    ¬∀ x ∈ C, ∀ y ∈ C, (∃ v, f v x ≠ f v y) → ∃ n, x ∈ W n ∧ y ∉ W n
-- 7. Lemma 8
theorem no_separated_family (h : SetTheory.OCAAleph1) [CompactSpace X] [T2Space X]
    [CompletelyNormalSpace X] {d : ℕ → X} (hd : NoConvergentSubsequence d)
    (a : OmegaOne → Set ℕ) (ha : ∀ x, (a x).Infinite) (V : OmegaOne → Set X)
    (hV : ∀ x, IsOpen (V x)) (haV : ∀ x, clusterSet d (a x) ⊆ V x)
    (hdis : ∀ x y, x ≠ y → Disjoint (clusterSet d (a x)) (V y)) : False
-- 8. Theorem 9
theorem countableSpread_closure_range (h : SetTheory.OCAAleph1)
    (hp : ℵ₁ < CardinalCharacteristics.pseudoIntersectionNumber) [CompactSpace X] [T2Space X]
    [CompletelyNormalSpace X] {d : ℕ → X} (hd : NoConvergentSubsequence d) :
    CountableSpread (closure (range d))
-- 9. Theorem 10
theorem hereditarilyLindelofSpace_of_countableSpread_of_maAlephOne
    (h : SetTheory.MartinsAxiomKappa ℵ₁) [CompactSpace X] [T2Space X] [CountablyTightSpace X]
    [CountableSpread X] : HereditarilyLindelofSpace X
-- 10. rules
theorem Co_imp_SZ (h : Co) : SZ
theorem O1_and_C_and_SZ_imp_B (h : O1) (hc : C) (hz : SZ) : B
theorem Co_and_O1_imp_B (h : Co) (ho : O1) : B
```

Library declarations to use (all found by search):
* Item 1: `IsCompact.exists_clusterPt_of_frequently` (Mathlib), `exists_strictMono_tendsto_of_finite` (`Theorems/Compactness.lean`).
* Items 3, 4: `OmegaOne.countable_Iio`; `OmegaOne.bddAbove_of_countable` with `exists_gt` (the lemmas `omegaOne_exists_gt_of_countable` are private); `TodorcevicStrongSSpace.cardinality`; `Spaces.Incidence.Axes.Omega.code : OmegaOne ↪ (ℕ → Bool)`; `SetTheory.OCAAleph1` (`Axioms/ProperForcingAxiom.lean`).
* Item 6: `Set.Countable.isLindelof_biUnion`, `isLindelof_iUnion`, `IsCompact.isLindelof`, `IsLindelof.elim_countable_subcover`.
* Item 8: `CardinalCharacteristics.HasSFIP`, `hasPseudoIntersection_of_mk_lt` (`Axioms/PseudoIntersectionAlephOne.lean`); `CountableSpread` (`Theorems/CountableSpread.lean`, field `out`).
* Item 9: 3.6; the private lemmas `exists_rightSeparated_of_not_hereditarilyLindelof`, `szentCond_ccc`, `pi_fin_countablyTight_of_compact_t2`.
* Item 10: `Co_imp_MA1` (`Rules.lean`); `C_iff : C ↔ ℵ₁ < towerNumber` (`Translations.lean`); `aleph_one_lt_pseudoIntersectionNumber_of_lt_towerNumber` (`Theorems/TowerPerfectlyNormal.lean`); `aleph_one_lt_pseudoIntersectionNumber_of_maAlephOne`. For `C` from `MA1` use the last with p <= t, as `Theorems/TopologicalAlternatives.lean` (near line 215) does.
  Countable spread gives countable tightness by the three lines in the proof of `SR_imp_J` (`CompactRadialLayers.tight_of_closed`, `OmegaClosed.compact_inter`). The end is that of `SR_and_SZ_imp_B`, with `SequenceLimits.compactHL`. `SR_and_SZ_imp_B` itself does not apply: Theorem 9 gives countable spread only for closures of sequences without convergent subsequences, not SR.

The hardest item is 7, then 9 (editing), then 6. No forcing is needed. Item 7 is best split into its two cases.

*A version without MA(aleph1).* `O1_and_C_and_SZ_imp_B` also covers "OCA(aleph1), PID, p > aleph1", since 7.2 is correct: PID for ideals of countable subsets of omega1 and p > aleph1 imply SZ.

## 4. The other sections, briefly why they are correct
* **SA and J imply B.** The closure of a sequence without convergent subsequence is a separable T5 compactum; J makes it countably tight, and SA gives a convergent subsequence.
* **Theorem 3.1.** The recursion along S uses only t > aleph1. The passage to aleph1 coordinates keeps the free sequence, since each of the aleph1 separations uses finitely many coordinates. Separation by finitely many coordinates with a positive distance is absolute, so the sequence lifts to K in V[g]. J there follows from 3.2 (`E_imp_J`, with `E_iff`).
* **Theorem 5.1.** Countable traces are used only at limits, to list the conditions of E in countably many classes, and for this d = N cap omega1 is in the club, which is in N. (i)-(iii) are right.
* **Theorem 5.4.** E_0 and E_1 are ccc because each e_x is finite-to-one, so for the finitely many new x only finitely many v are decided by the Cohen condition. H_0 x H_1 has the antichain ({x},{x}). OCA posets: 5.4a. Trees: 5.3, where E_i x E_i isomorphic to E_i is used correctly. Sigma-centred posets keep both.
  All iterands have size aleph1, so CH holds at each stage before omega2, as 5.4a needs. So t > aleph1, Souslin's hypothesis, OCA(aleph1) and not MA(aleph1) are consistent together, relative to ZFC only. By 3.7 B holds there if SZ does; I do not decide SZ there.
* **Theorem 6.2 (2).** For E = S the hypothesis "countably tight after forcing with S" is really used, in (D). So one gets only SA_E in V[G]. This is enough for L in V[G][g], because L is an image of a closed subspace of K there and S is homogeneous. The values of the row (Souslin's hypothesis, no uncountable Q-set) use the axiom for posets P with P x S ccc, which the bookkeeping gives.
* **Theorem 7.1.** Silver's theorem for analytic sets is applied to {m : some x in B alternates on m}, which is analytic. The parity trick with m_{3i}, m_{3i+1}, m_{3i+2} is right. For different S the closures are disjoint, so the d_{g_i} are different and the closure is beta omega. The recursion over fewer than t analytic sets and one last pseudointersection use exactly the definition of t.
  T5 is used only to exclude beta omega; the subspace A x (omega+1) without (p,omega) is not normal, as shown.

## 5. Does the method give A or T under MA(aleph1) and OCA(aleph1)?
**A: no, not by this method.** Complete normality is used in case (H) of Lemma 8, to separate A from B, and nothing replaces it. For an arbitrary compactum the same proof gives only this: *under OCA(aleph1), if there is a family as in Lemma 8, there is an uncountable set of pairs (a_i,b_i) such that the unions A and B of their cluster sets satisfy cl A cap B = A cap cl B = empty and have no disjoint neighbourhoods.* That is no contradiction for a countably tight space.
MA(aleph1) alone does not prove A (Dow, Corollary 6.4, read). His final model does not decide the question with OCA(aleph1) added: the iteration there starts from a model of c = aleph2, while the ccc posets for OCA (Lemma 5.4a) need CH at the stage where they are used. For SA the method also stops at the same step. So A and SA in models 8 and 8a stay without a value from this work.

**T: not by this method, but true in these models for a cardinal reason.** The library has `continuumSizeSequences_of_lt_two_pow_towerNumber`: c < 2^t implies T. MA(aleph1) gives t > aleph1; if also c = aleph2, then t = c (`C2_and_C_imp_TC`) and c < 2^c = 2^t. So T holds under MA(aleph1) and c = aleph2, without OCA. If c > aleph2, the present proof says nothing on T, because a compactum of size at most c need not be T5.

## 6. Records which this check supports
* Rules, paper, checked: `Co, O1 => B`; `C, O1, SZ => B`; `Co => SZ`; `SA, J => B`.
* B holds in 8 and 8a (`exists_ctm_model8_oca_aleph1_ma_aleph1`, `exists_ctm_oca_ma_aleph1`).
* Variants without large cardinals: from 5.4, `C, ~Co, O, O1, J, C2, TC`; from 6.2, relative to the published iteration theorem, `Co, O1, C2, J, B` and cell 1 plain S with `B`, `J`, `SA`.
* Nothing from 6.1 on the strength of this report.

## 7. Sources read for this check
The manuscript; `property-B-3.md` sections 1-4; Lemma 8.1 of `perfect-normality.md`; parts of `property-B-4.md`; the Lean files named above. Golshani, arXiv 2304.03953, 1.1-1.4 (statements). Dow, *Generalized side-conditions and Moore-Mrowka*, introduction and sections 6, 7. Dow, *Set-theoretic update on topology*, Theorem 3.1 with proof and the first part of the proof of 3.3.
Not read: Shelah's book, chapter VIII (I know the theorem only through Golshani); Silver's theorem and the theorem of Baumgartner, Malitz and Reinhardt are used as standard facts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
