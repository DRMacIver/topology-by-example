# Parcel compact-convergence: T, A, B, J, V, I

* T: every compact Hausdorff space of size at most c is sequentially compact (negation of TBE-OP-4944).
* A: every countably tight compact Hausdorff space is sequential (Moore-Mrowka; negation of 1340).
* B: every completely normal compact Hausdorff space is sequentially compact (negation of 1343).
* J: every separable completely normal compact Hausdorff space is countably tight.
* V: every separable sequentially compact compact Hausdorff space has size at most c (negation of 4999).
* I: every infinite compact Hausdorff space contains beta N, a point of countable pi-character or a nontrivial convergent sequence (0562).

## 0. Conventions

**Labels for claims.**
* PROVED HERE: a complete informal proof is given below. PROVED HERE, CHECKED: in addition a second reader reconstructed the proof on paper
  (named in each case). No proof here is a Lean proof.
* PUBLISHED (read): I read the statement, and the proof where I say so. PUBLISHED (not read): known from memory, an abstract or a citation.
* LEAN: the named declaration was read (not compiled) and states what is claimed.
* GUESS: no proof. HEURISTIC: a reason for an expectation; no value or rule depends on it.

**Labels for models.** REALISED-LEAN: the model is built in Lean and the value proved there. REALISED: the model is built in Lean, or is a named
forcing over a model built in Lean, and the value is proved on paper. LEAD: the model needs an axiom or construction not in Lean; what would have to
be formalised is said. Large cardinals are allowed; model 12 (PFA from a supercompact) is in Lean, PFA(S)[S] is not.

**Readers.** "Reader 1" is the referee of `compact-convergence-check.md`, "reader 2" that of `compact-convergence-check-2.md`. Where a proof
originates with reader 2 (sections 2.6, 2.7, 4.2, 4.3, 7.1), I have checked it in detail and count as its second reader.

**Abbreviations.** MHD = Moore, Hrusak, Dzamonja, *Parametrized diamond principles*, arXiv math/0608641 (read: Definitions 4.2-4.4, Proposition 5.1,
Theorem 5.2 with proof, Theorems 6.1 and 6.6 with proofs, 6.15-6.16 statements). h is the distributivity number of P(omega)/fin; n = n(omega*) the least number
of nowhere dense sets covering omega*. All spaces are Hausdorff. Lean paths are under `lean/TopologyByExample/`.

**Codes** (from `notes/forcing/universe-properties.yaml` and `universe-principles.yaml`; the last five are proposed here):
BN = CH; X = 2^aleph1 > c; D = (s = aleph1); Hu = (b > aleph1); C = (t > aleph1); E = no uncountable Q-set; Co = MA(aleph1); O = Souslin's hypothesis;
TC = (t = c); C2 = (c = aleph2); O1 = OCA(aleph1); NT, NS = an NSV tower, a sigma-centred NSV tower. New: **DP** = diamond(s^omega) (4.1);
**LS** = the splitting principle of 4.2; **NB** = there is no tower of length omega2 (2.6); **SC** = splitting columns with 2^{<c} = c (3.3);
**NM** = Martin's axiom for aleph1 dense sets for the restricted NSV posets of a sigma-centred NSV tower (5.5).

## 1. Table (numbered library models)

`+` holds, `-` fails, `?` not settled. Model 8a is `exists_ctm_oca_ma_aleph1` (`Forcing/OCAZFC/Model.lean`: OCA, MA(aleph1), c = 2^aleph1 = aleph2,
no NSV tower; over L, no large cardinal).

| Model | T | A | B | J | V | I |
|---|:-:|:-:|:-:|:-:|:-:|:-:|
| 1 | + | - | - | + | - | + |
| 2 | - | - | - | + | + | - |
| 3 | - | - | - | + | + | - |
| 4 | + | ? | ? | ? | - | ? |
| 5a | + | - | - | + | - | + |
| 5b | + | - | - | + | - | - |
| 6 | + | ? | ? | - | - | ? |
| 6b | + | ? | ? | - | - | ? |
| 7a | + | ? | ? | ? | - | ? |
| 7b | + | - | ? | + | - | ? |
| 8 | + | ? | ? | + | - | ? |
| 8a | + | ? | ? | + | - | ? |
| 9, 9b | - | - | - | + | ? | - |
| 9d | - | - | - | + | - | - |
| 9a, 9c, 9e | + | - | - | + | - | - |
| 10 | - | ? | ? | ? | ? | - |
| 11 | - | - | ? | + | ? | - |
| 11a | + | - | ? | + | - | - |
| 12 | + | + | + | + | - | ? |
| 13 | - | - | ? | + | + | - |
| 13a | + | - | ? | + | - | - |
| A | - | - | - | + | ? | - |
| A1 | + | - | - | + | - | - |
| B | - | - | ? | + | + | - |
| B1 | + | - | ? | + | - | - |

Reasons.
* **T.** `+` from 2^aleph1 > c or t = c; `-` from s = aleph1 and 2^aleph1 = c. LEAN, `Theorems/TopologicalAlternatives.lean`:
  `continuumSizeSequences_of_lt_two_pow_towerNumber`, `ContinuumSizeSequences.lt_two_pow_splittingNumber`. Model 10: 2.4. 8a: t = c = aleph2 by MA(aleph1).
* **A.** `-` in 1, 5a from diamond (LEAN, award file of 1340, `op1340_of_diamond`); in 2, 3, 5b, 9-9e, A, A1 from LS (4.3) and also from DP (4.1);
  in 11, 11a, 13, 13a, B, B1 from DP (4.1); in 7b from the sub-Ostaszewski space (4.4). `+` in 12 (LEAN, `not_op1340_of_pfa_tower`; supercompact).
* **B.** `-` in 1, 5a from diamond (LEAN, 1343, `fedorchuk-compactum`); in 2, 3, 5b, 9-9e, A, A1 from LS (4.2, 4.3). `+` in 12 (LEAN, `CompactOpposingModels.not_op1343`).
* **J.** `+` in the plain models from E (5.2), using the values of E in `universe-properties.yaml`; in the power models from 2^aleph1 > c (LEAN,
  `compact_t2_separable_completelyNormal_countablyTight_of_not_two_pow_aleph_one_eq_continuum`); in 8 and 8a from OCA(aleph1) (5.3; 8a has full OCA).
  `-` in 6 and 6b from the NSV towers (LEAN: `NsvGammaNCompact.Space`, `NsvGammaNCompactSigmaCentred.Space`).
* **V.** `-` wherever 2^t > c (3.1), in particular t = c; `+` in 2, 3 (3.3) and 13, B (3.4). Model 2 also by LEAN (`FrontierConsequences.not_op4999`). `-` in 9d by Theorem 1.1 of `compact-convergence-2.md` (a T-algebra built in the ground model 7a, where t = c, survives the random reals).
* **I.** `+` under CH; `-` when s = aleph1 and CH fails (LEAN, `OpenProblems/Resolved/MultiCatLayer045.lean`, TBE-OP-0562); `-` in 10 (7.1).

Models 9b and 9d are the plain random extensions of `exists_ctm_random_over_cohen` and `exists_ctm_random_over_large_bounding`.
Values in the row-realising models `realised_*` are listed in `values-compactness.yaml`, with the reasons given in the sections below.

## 2. T

h is the least height of a shattering matrix of MAD families. t <= h <= s and h <= b (Balcar, Pelant, Simon 1980; PUBLISHED, not read; only these standard facts are used).

### 2.1 Theorem (PROVED HERE, CHECKED by reader 1). T implies c < 2^h.
There are MAD families M_a (a < h), each refining all earlier ones, that together shatter: every infinite C meets two members of some M_a in infinite sets.
Let B be the subalgebra of P(omega) generated by the union of the M_a and the finite sets, and X its Stone space.
*Size.* A nonprincipal ultrafilter u on B contains at most one member of each M_a, and if it contains a member of M_a it contains the member of each
earlier family that almost contains it. So the levels met by u form an initial segment b of h, and u is determined by a chain through them, a sequence
(A_a)_{a in b} with A_a in M_a and A_{a'} almost contained in A_a for a < a'. There are at most the sum over b <= h of c^|b|, that is 2^h, of them.
*Not sequentially compact.* For infinite C some member of some M_a splits C, so (n)_{n in C} does not converge in X. If 2^h = c, X refutes T. QED
A chain through all h levels is a *cofinal branch*. A cofinal branch has no infinite pseudointersection (a pseudointersection C would be split by some
M_a, but is almost contained in the member A_a of M_a and so almost disjoint from all other members), so it is a tower of length h.

### 2.2 Corollaries (PROVED HERE, CHECKED by reader 1)
* If h = aleph1 (in particular if b = aleph1), then T <=> 2^aleph1 > c.
* **c < n implies T.** If (x_k) has no convergent subsequence in X, then for each x the set N_x of p in omega* with p-lim x_k = x is closed nowhere dense,
  and these |X| sets cover omega*; so |X| >= n. (Dow remarks this bound after Proposition 2.1 of *Compact C-closed spaces need not be sequential*; PUBLISHED, read.)
* **If c <= aleph2, then T <=> (2^aleph1 > c or n > c).** Only the case c = aleph2 = 2^aleph1, n <= c, needs proof. If h = aleph1 use the first point. Otherwise
  h = c = aleph2. Let N_a (a < c) be nowhere dense sets covering omega*. Build the matrix of 2.1 so that also no member A of M_{a+1} has A* meeting N_a (possible
  as N_a is nowhere dense). A chain through all levels would give an ultrafilter outside every N_a; so all chains have length < c, there are at most c^aleph1 = c of them, and T fails.
* If h = c = 2^{<c}: T holds iff every shattering refining matrix of height c has a cofinal branch (same proof). Compare Nyikos, *Sequential extensions of
  countably compact spaces*, Theorem D (PUBLISHED, read the statement in the author's version).

### 2.3 T after forcing with a Souslin tree (PROVED HERE, CHECKED by reader 1)
**Let V satisfy t = c = 2^aleph1 = aleph2 and let S be a Souslin tree. Then T holds in V[S].** Work below a node forcing the assumptions. List a compact X of
size at most c in V[S] as x_a (a < c) and let (z_k) have no convergent subsequence. D_a = {A : x_a is not a cluster point of (z_k)_{k in A}} is open dense under
almost inclusion. Let D'_a be the set of A in V forced into D_a by every node. It is dense: given A, go through the aleph1 nodes s of S, at each step shrinking A (at limits
using t > aleph1) and choosing t >= s which forces the current A into D_a; a pseudointersection of all the steps is forced into D_a by a dense set of nodes, so by all of S.
As t = c, recursion gives a decreasing sequence A_a (a < c) with A_a in D'_a. The cluster sets of (z_k)_{k in A_a} are nonempty, closed and decreasing, and their
intersection contains no x_a. Contradiction. (S is ccc, adds no reals and keeps c and 2^aleph1.) QED
Applications: model 7a and `realised_largeTowerNumber_tree` (`exists_ctm_model7a_st_ma_sigma_centred`: t = c = aleph2 = 2^aleph1); `realised_all_large`
(`exists_ctm_sigmaCentred_souslinPair`: MA(sigma-centred), c = 2^aleph1 = aleph2, followed in `realised_of_pair` by forcing with one tree of the pair);
`realised_all_large_noTree` (`CoherentTree.exists_ctm_noSouslin_noQSet`: forcing with a coherent Souslin tree over a model of MA(sigma-centred) with c = 2^aleph1 = aleph2).
So T holds in cell 1 plain T and plain S (REALISED).

### 2.4 Model 10 (PROVED HERE, CHECKED by reader 1)
Model 10 is a finite-support ccc iteration of length aleph_{omega+1} over L (`LargeMAModel.lean`), so c = aleph_{omega+1} = 2^aleph2. It adds aleph2 Cohen reals by an early stage.
For q in a poset of size aleph1 and a name for a closed nowhere dense K, the set of ground reals forced by q into K is closed nowhere dense; at limits of cofinality omega use for each
earlier stage the set of reals which that stage forces into K. So every meagre set contains at most aleph1 of those Cohen reals and non(M) <= aleph2. MA(aleph1) gives t >= aleph2.
So t = h = s = aleph2, 2^s = c, and T fails.

### 2.5 Rows
T holds in the power rows and under CH, and fails in cells 3 to 12P, plain and Q (cells 5-12P: s = aleph1; cells 3, 4: b = aleph1, so h = aleph1). With t > aleph1 and c = aleph2 it holds (t = c).

### 2.6 No towers of length omega2 (PROVED HERE by reader 2, CHECKED by me)
**Rule.** c = aleph2 = 2^aleph1 and no tower of length omega2 (NB) imply not T. If h = aleph1, use 2.2. If h = aleph2, a shattering refining matrix of height omega2 has
no cofinal branch (a branch is a tower, 2.1). Then the sets D_a = union of A*, A in M_a, are dense open in omega* (M_a is MAD), and a point in all of them is an ultrafilter
meeting every level, which gives a cofinal branch. So aleph2 nowhere dense sets cover omega*, n <= c, and T fails by 2.2.

**Theorem.** Let V satisfy CH and let P be a countable-support iteration of length omega2 of proper posets of size aleph1, each of which *keeps omega1-towers* (every omega1-tower of the
model where it is used remains a tower). Then V[G] has no tower of length omega2.
* *Standard facts used* (PUBLISHED, not read; e.g. Shelah, *Proper and improper forcing*): P has the aleph2-chain condition and the intermediate models V[G_a], a < omega2,
  satisfy CH; a real of V[G] lies in some V[G_a]; at a limit d of cofinality omega1 no new reals are added; the tail P_{d,omega2} is in V[G_d] a countable-support
  iteration of proper posets of the same kind; for countable N elementary in H(theta) and a < a' in N, an N-generic condition for P_a which forces r|a into G_a for a name
  r of an element of P_{a'} cap N extends to an N-generic condition for P_{a'} forcing r into G_{a'}.
* *Preservation of omega1-towers by P_w, by induction on w.* Successor steps: the iterand keeps towers of V[G_u]. Limits of uncountable cofinality: no new reals. Limit w of
  cofinality omega: let T = (T_x) be an omega1-tower of V, p in P_w and C a name for an infinite set. Take countable N elementary, containing p, C, T, P, with d = N cap omega1,
  and w_0 < w_1 < ... in N cofinal in sup(N cap w). Build q_n in P_{w_n}, N-generic, with q_{n+1}|w_n = q_n, and names rho_n (rho_0 = p) for elements of P_w cap N with
  rho_{n+1} <= rho_n, such that q_n forces rho_n|w_n in G_{w_n}. In V[G_{w_n}], N[G_{w_n}] is elementary and T is still a tower (induction), so no infinite set of N[G_{w_n}] is almost
  contained in T_x for all x in N, hence (T decreasing) none is almost contained in T_d. In N[G_{w_n}] choose a decreasing sequence in the quotient below rho_n which decides C;
  the decided set C' is infinite and lies in N[G_{w_n}]. Pick k > n in C' \ T_d and the member r of the sequence forcing k in C; r is in N (N[G] cap V = N by N-genericity).
  Let rho_{n+1} name r and extend q_n to q_{n+1} by the extension fact. The union q of the q_n forces each rho_n into G_w (each rho_n has support in N, below sup(N cap w)),
  hence forces infinitely many k outside T_d into C. So C is not almost contained in T_d, and T stays a tower.
* *Reflection.* Let b = (b_x)_{x<omega2} be a tower in V[G]. By the aleph2-chain condition and CH at the intermediate stages there is a club of d < omega2 such that, for d of cofinality
  omega1: the sequence b|d is in V[G_d] (each b_x has a name over some P_e, and d is closed under x -> e), and every infinite C in V[G_d] fails to be almost contained in some b_x with x < d
  (V[G_d] has aleph1 reals, all in earlier stages, and d is closed under C -> least such x). Take such a d. A cofinal omega1-subsequence of b|d is an omega1-tower of V[G_d]. The tail
  keeps it, but b_d is an infinite pseudointersection in V[G]. Contradiction. QED
* *Iterands that keep omega1-towers* (PROVED HERE, CHECKED). (a) Posets adding no reals: clear. (b) Cohen forcing: if p forces C almost contained in all T_x, then one p' and one m force
  C \ m into T_x for uncountably many x; the set of k > m which some extension of p' forces into C is infinite, in the ground, and contained in those T_x, hence almost contained in all.
  (c) Mathias forcing, which is P(omega)/fin followed by the Mathias-Prikry forcing of the generic ultrafilter U (Ramsey, and the first step adds no reals). Suppose (s,B) forces C almost contained in
  every T_x. For uncountably many x the same s' and m and some B_x in U have (s',B_x) forcing C \ m into T_x. Let c_k be the k-th element of C \ m. If for every k some pure extension (s',B'_k)
  decides c_k, the decided values form a ground set contained in uncountably many T_x: contradiction. Otherwise fix k with c_k not decided at s'. Rank the nodes t extending s': rank 0 if some pure
  extension (t,B') decides c_k, and rank at most a if U-many n give t^n rank below a. Every node has a rank (otherwise, as U is Ramsey, a set B'' in U with all nodes in it of undefined rank contradicts that some
  extension of (s',B'') decides c_k). Descending from s' through members of B_x reach a node t_x of rank exactly 1 (from rank b > 1 choose n with 1 <= rank(t^n) < b; such n form a set in U, since
  the set of n of rank 0 is not in U). For n in a set Z in U the node t_x^n decides c_k with a value f(n) not depending on x (two decisions by pure extensions are compatible). One t serves uncountably many x.
  f is not constant on a set in U (otherwise a diagonal intersection of the deciding sets makes t of rank 0), so, U being Ramsey, f is one-to-one on some W in U. For n in Z cap B_x above max t,
  (t^n, ...) extends (s',B_x) and forces c_k = f(n) in T_x; so f^{-1}(T_x) is in U for uncountably many x, hence (f being one-to-one on W and T decreasing) for all x. In the ground, f is in V (no new reals),
  and the set of conditions B of P(omega)/fin which either make f constant on some infinite subset, or have f[B] \ T_x infinite for some x and then are shrunk to {n in B : f(n) not in T_x}, is dense,
  because T is a tower. Each such condition forces that the situation above fails. Contradiction.

### 2.7 T in the plain rows of cells 2B and 1 (PROVED HERE by reader 2, CHECKED by me)
* *The final steps add no cofinal branch.* (i) **Forcing with a Souslin tree Q** (ccc, size aleph1, no new countable sequences): the matrix is still a shattering refining matrix (no new reals).
  If a node forced a name b to be a cofinal branch, then for each level a a node below it decides b(a); one node s decides aleph2 values, which cohere (s forces them all), so they lie on a chain through
  cofinally many levels; refinement extends it to all levels in the ground. (ii) **The collapse of 2^aleph1 to aleph2** (`Forcing/PowerCollapse/Collapse.lean`: partial functions of size at most aleph1
  from omega2; unions of increasing sequences of length at most omega1 are conditions), over a model with 2^aleph1 >= aleph3 and c = aleph2: it adds no reals, so the matrix stays one.
  If p forced b to be a cofinal branch, which is not in the ground, every condition below p has two extensions deciding different members of some level. Build p_f for f in 2^{<omega1} and, by the
  closure, for f in 2^{omega1}, with p_{f0}, p_{f1} deciding different members at a level a_f. Each f in 2^{omega1} has its levels a_{f|x} bounded by some a(f) < omega2; aleph3 many f share a bound a,
  and extensions of the p_f deciding b(a) give aleph3 different members of M_a (two of them separate at a node below a), while |M_a| <= c = aleph2. Contradiction.
* **Cell 2B plain T** (`realised_mathias`): `exists_ctm_mathias_souslinPair` is the countable-support Mathias iteration of length omega2 over a GCH model (`Forcing/Mathias/Model.lean`),
  c = 2^aleph1 = aleph2; `realised_of_pair` then forces with one Souslin tree of a pair. By 2.6 there is no omega2-tower before the last step, and by (i) the matrix (if h = aleph2) has no cofinal
  branch after it. So **T fails** (REALISED). Independently, Dow, *Tree pi-bases for beta N - N in various models*, Lemma 2.17 (PUBLISHED, not read; quoted by Fischer-Koelbing-Wohofsky,
  read) gives a base matrix without cofinal branches in the Mathias model over CH.
* **Cell 2B plain S** (`realised_mathias_noTree` = `realised_noSouslin_mathias false`): by `realised_souslinFree` the countable-support iteration of length omega2 alternating Mathias forcing and the tree poset R
  (`Forcing/TreePoset`; it adds no countable sequences, LEAN `TreePoset.sequence_mem`) over a CH model with 2^aleph1 > aleph2 (`exists_ctm_ch_large_power`), then the collapse of
  `realised_withoutTree_of_power`. 2.6 applies before the collapse, (ii) after it. **T fails** (REALISED).
* **Cell 1 plain S, not T**: the same collapse applied to the model of `realised_mathias_cohen_noTree_power` (Mathias, Cohen and R alternating; c = aleph2, 2^aleph1 > c, no Souslin tree, cell 1).
  `realised_withoutTree_of_power` gives a model of cell 1 plain S. If h = aleph1 there T fails by 2.2, otherwise by 2.6 and (ii). **T fails** (REALISED: Lean builds the model, the value is on paper).
  With 2.3 (`realised_all_large_noTree`, T holds) both values of T are realised in cell 1 plain S.

## 3. V

### 3.1 Theorem (PROVED HERE, CHECKED by reader 1, ZFC). There is a separable, sequentially compact compact Hausdorff space with at least 2^t points.
So **V implies 2^t = c**; each of CH, t = c, MA(sigma-centred), p = c and 2^aleph1 > c refutes V.
For s in 2^{<t} choose infinite A_s: A_s is the disjoint union of A_{s0} and A_{s1}, and for s of limit length A_s is a pseudointersection of the A_{s|a} (it exists, the length being below the regular t).
For s extending r, A_s is almost contained in A_r; for incomparable s, r they are almost disjoint. Let X be the Stone space of the algebra generated by the A_s and the finite sets. omega is dense. Each f in 2^t gives a
nonprincipal ultrafilter containing all A_{f|a}; different f give different ones.
*Sequential compactness.* Let (x_n) be distinct points and E_s = {n : x_n in [A_s]}. For s extending r, E_s is almost contained in E_r; for incomparable s, r they are almost disjoint. It suffices to find an
infinite C almost contained in or almost disjoint from each E_s. Suppose none exists. Put C_0 = omega. Given C_n take s_n with C_n meeting E_{s_n} and its complement in infinite sets, and let C_{n+1} = C_n cap E_{s_n};
s_{n+1} properly extends s_n. Let s be the union of the s_n. Pick distinct c_n in C_n \ (E_{s_n} u E_s). C = {c_n} is almost contained in each E_{s_n} and disjoint from E_s. Every node r is an initial segment of some s_n,
incomparable with some s_n, or extends s, so no E_r splits C. Contradiction. QED

### 3.2 (PROVED HERE, CHECKED by reader 1). V implies 2^k = c for every infinite k < s.
2^k is compact, separable for k <= c, and sequentially compact for k < s (LEAN, `seqCompactSpace_of_basis_lt_splittingNumber`).

### 3.3 V in Cohen models (PROVED HERE, CHECKED by reader 1 and reader 2)
**Suppose V satisfies CH, at least aleph2 Cohen reals are added by the product, and in the extension 2^{<c} = c (hence c is regular). Then V holds.** This covers models 2 and 3.
Fix an enumeration of the reals of length c and let C_i be its first i members. Let X be compact with dense set D = omega and |X| > c. For x in X let L(x) be the filter generated by the sets U cap D, U a neighbourhood of x.
*Choice of x.* There are x not in D and, for each i < c, y_i != x with L(x) and L(y_i) agreeing on C_i: otherwise x -> (i, L(x) cap C_i) is injective on X \ D into a set of size 2^{<c} = c.
As x is not in D and D is dense, L(x) is free and contains the cofinite sets. Take A_i in L(x), B_i in L(y_i) with disjoint closures.
*Names.* Choose in V, by recursion on v < omega2, names i_v, A_v, B_v (for i_v, A_{i_v}, B_{i_v}) and countable sets S_v of coordinates containing the supports of A_v and B_v, such that i_v is forced to exceed the
indices of all reals of V[G restricted to the union of the S_w, w < v] (at most aleph1 reals, by CH in V; c is regular above aleph1). By CH pass to aleph2 indices v for which the S_v form a Delta-system with root R,
the names are isomorphic over R, and R lies in the union of the S_w for w below the least v used. Let W = V[G restricted to R].
*Pseudointersection.* For p a condition of the countable Cohen poset on the common pattern of the sets S_v \ R, let A*_p (in W) be the set of n for which some extension of the copy of p forces n in A (the copy for any v; the
names being isomorphic, this is the same set), and B*_p likewise. For each p there are unboundedly many v with the copy of p in G. For such v, A_v is a subset of A*_p, so A*_p is in L(x); B_v is a subset of B*_p, so B*_p is in
L(y_{i_v}), and as B*_p is in W, hence in C_{i_v}, it is in L(x). So these countably many sets of W lie in L(x), and W has an infinite pseudointersection M0.
*No convergent subsequence.* Let M be an infinite subset of M0. For all but countably many v the sets S_v \ R avoid the support of M. Over W[M] such a copy is generic, and the sets {p : p forces some n > j of M into A} (and into B)
are dense, as M is almost contained in A*_p and B*_p. So M meets A_v and B_v in infinite sets, whose closures are disjoint; (x_n)_{n in M} does not converge. QED

**SC (splitting columns).** 2^{<c} = c, and for some increasing sequence (C_i)_{i<c} of sets of reals of size < c with union all reals: for every free filter L containing the cofinite sets, filters L_i agreeing with L on C_i,
and A_i in L, B_i in L_i (i < c), there is an infinite M0 such that every infinite M contained in M0 meets some A_i and B_i in infinite sets. **SC implies V** (take L = L(x), L_i = L(y_i)). The proof above shows SC in models 2 and 3.
I do not know whether the 2^{<c} = c clause can be dropped, and I have not compared SC with the library's two-column `Hypothesis`.

### 3.4 V in the Sacks and Miller models, 13 and B (PROVED HERE, CHECKED by reader 1 and reader 2)
*Property (*).* P has (*) if for every countable N elementary in H(theta) with P in N, every p in P cap N, and countably many dense subsets D_j of P cap N (not necessarily in N), some q <= p forces G to meet every D_j.
The sets E cap N, E dense and in N, are always included among the D_j, so this includes N-genericity.
* *Sacks.* Build p_0 = p, p_1, ... in N. At step j, for each of the finitely many nodes s just above the j-th splitting level of p_j, replace the cone p_j|s by a member of D_j below it; the union is in N, being finite.
  The fusion q forces that G contains one of finitely many members of D_j, for each j.
* *Miller.* Pass to the cone at an infinitely splitting node of p. Choose t in D_0 below it with first splitting node a. For each successor a^n in t choose t_{a^n} in D_1 below the cone of t at a^n, and continue. The choices are made one at a
  time, each in N; the tree of choices need not be in N. Let q consist of the nodes surviving all choices. A splitting node of a chosen tree keeps all its successors, so q is a Miller tree. Each branch of q passes through a chosen tree of
  level j whose cone in q lies below it, so q forces G to meet D_j.
* *Iterations.* Let P_z be a countable-support iteration in N, each iterand forced to have (*). For w < w' in N cap (z+1), D dense in P_{w'} cap N and r in P_{w'} cap N put
  D[w,r] = {d|w : d in D, d <= r} u {s in P_w cap N : s incompatible with r|w}. It is dense in P_w cap N: if s_0 is compatible with r|w take s_1 in N below both, then d in D below s_1 followed by r on [w,w'); then d|w <= s_0.
  Close the D_j under D -> D[w,r]; this gives countable families F_w of dense subsets of P_w cap N.
  *Claim (induction on w' in N).* Let w < w' be in N, q_w in P_w force that G_w meets every member of F_w, and q_w force that rho denotes an element of P_{w'} cap N with rho|w in G_w. Then some q in P_{w'} with q|w = q_w forces rho in
  G_{w'} and forces G_{w'} to meet every member of F_{w'}.
  - *w' = u+1.* Take w = u. In V[G_u], N[G_u] is elementary in H(theta)[G_u]. For D in F_{u+1} let D/G_u be the set of d(u)[G_u] with d in D, d|u in G_u. It is dense in Q_u cap N[G_u]: an element is the value of a name r' in N, and
    as G_u meets D[u,(1,r')], some d in D with d|u in G_u has d(u)[G_u] below it. Apply (*) for Q_u to N[G_u], rho(u)[G_u] and these sets.
  - *w' limit.* Take w = w_0 < w_1 < ... in N cofinal in sup(N cap w'), and list F_{w'} as D_0, D_1, .... Build q_n in P_{w_n} with q_{n+1}|w_n = q_n and names rho_n (rho_0 = rho) for elements of P_{w'} cap N such that q_n forces
    rho_n|w_n in G_{w_n} and G_{w_n} meets F_{w_n}. In V[G_{w_n}], G_{w_n} meets D_n[w_n,rho_n] but not in an element incompatible with rho_n|w_n, so some d in D_n has d <= rho_n and d|w_n in G_{w_n}; let rho_{n+1} name it, and apply
    the induction hypothesis to w_n < w_{n+1}. Let q be the union of the q_n. It forces rho_n in G_{w'}: strengthening q to decide rho_n = r, q|w_m is below r|w_m for every m, and the support of r is below sup(N cap w'). So G_{w'} meets each D_n.
  With w = 0 this is (*) for P_z; it also applies in V[G_i] to the tail of the iteration.

*Theorem.* Over L, the countable-support iterations of length omega2 of Sacks or Miller forcing (`Forcing/Sacks/Tree.lean`, `Forcing/Miller/Tree.lean`) satisfy V. All intermediate models have CH, and c = 2^aleph1 = aleph2 at the end.
Let C_i be the reals of V[G_i].
* Fix in V names for X, the dense set omega, x, and y_i, A_i, B_i as in 3.3. For i of cofinality omega1, A_i and B_i become names for the tail P_{i,omega2} in V[G_i]. Let N_i and an enumeration of it be chosen in V[G_i] by names fixed in V.
  The real t_i coding the transitive collapse of N_i with the images of the tail and of the two names depends only on G_i, and by properness lies in V[G_{i'}] for some i' < i.
* Pressing down in V[G], and CH in the V[G_h], give h and t in V[G_h] with T = {i : t_i = t} stationary. Whether i is in T is decided in V[G_i].
* *Genericity.* Let d >= h and let q in P_{d,omega2} force T stationary. Its support is bounded by some e < omega2. Extend q to q' forcing i in T for some i > e; then q'|i already forces it, so q'|i may be followed by any condition of the
  tail P_{i,omega2}. Hence in V[G], for every p of the collapsed poset there are unboundedly many i in T with the copy of p in G.
* Define A*_p, B*_p in V[G_h] from t. If the copy of p is in G and n is in A_i, some condition of G below the copy forces it, so by elementarity n is in A*_p. So A_i is a subset of A*_p, and A*_p is in L(x); likewise B*_p is in L(y_i), and,
  lying in C_i, in L(x). So these sets have a pseudointersection M0 in V[G_h].
* Let M be an infinite subset of M0 in V[G_d], d >= h. For i > d in T the sets of p in P_{i,omega2} cap N_i forcing some n > j of M into A_i (or into B_i) are dense in P_{i,omega2} cap N_i. They are in V[G_i], not in N_i.
  By (*) in V[G_i] some condition of the tail forces G to meet all of them, and by the genericity argument this happens for some i in T above d. Then M meets A_i and B_i in infinite sets, so (x_n)_{n in M} does not converge. QED
SC holds in 13 and B by the same proof.

## 4. A (the Moore-Mrowka statement)

### 4.1 diamond(s^omega) refutes A and N (PROVED HERE from MHD, CHECKED by reader 1 and reader 2)
s^omega is the invariant (infinite subsets of omega, partitions of omega into infinitely many infinite pieces, "is split by every piece"). MHD Theorem 5.2 (read with proof): diamond(s^omega) gives a space on omega1 which is locally
compact, locally countable (countable compact open sets form a base), has open initial segments, is countably compact and not compact, and in which every closed set is compact or co-countable. It is hereditarily separable: if D has
noncompact closure, a countable D cap d is dense in a final segment of that closure, and a set with compact closure is countable.
*Not A.* The one-point compactification is hereditarily separable, hence countably tight. The space is countably compact, so no sequence of it converges to the added point, and first countable; so it is sequentially closed and not closed.
**N fails** for the same space.
MHD Proposition 5.1: s^omega lies below non(M) and non(N) in the Borel Tukey order (in their proof the map on infinite sets should send A to the complement of the set printed). So diamond(non(M)) or diamond(non(N)) suffices.
* **Cohen (2, 3, 5b).** MHD 6.1 (proof read; no hypothesis on the ground): aleph1 Cohen reals give diamond(non(M)); adding k >= aleph1 by the product is adding k and then aleph1.
* **Random (9, 9a-9e).** MHD 6.1: aleph1 random reals give diamond(non(N)) over any ground; the measure algebra on k >= aleph1 coordinates factors the same way.
* **Sacks, Miller, Laver (B, B1, 13, 13a, 11, 11a).** MHD 6.6 (proof read): for a proper countable-support iteration of length omega2 of Borel posets each equivalent to its product with P(2)+, diamond(A,B,E) holds iff the invariant is at
  most aleph1. non(M) = aleph1 in B, B1, 13, 13a (library). In the Laver models non(N) = aleph1 (Judah-Shelah, *The Kunen-Miller chart*; PUBLISHED, abstract read: old reals keep outer measure one); the perfect-normality parcel gives a direct proof that s^omega = aleph1 there.
* **A and A1.**
  - *The iteration.* In Lean the iterand is a copy of random forcing given by an enumeration (`FSRandomStageWith`); the iteration is equivalent to the finite-support iteration of the random forcing of each stage.
  - *Subiterations.* For S a subset of omega2 let P_S use only the stages in S, with the random forcing of the P_{S cap a}-extension at stage a. P_S is a complete suborder, because random forcing is Suslin ccc and a countable maximal antichain of
    the smaller random algebra stays maximal (Judah-Shelah, *Souslin forcing*; PUBLISHED, not read). P_S is isomorphic to the iteration of length the order type of S.
  - *Codes.* Let D name a subset of omega1. By ccc there are S of size aleph1, a bijection e: omega1 -> S, and for each x < omega1 a hereditarily countable P_{S_x}-name for "x in D", with S_x a countable subset of S. Code the order that e
    induces on omega1 and these names by a subset of omega1, using CH. For club many d, S_x lies in e[d] for all x < d, and the code up to d determines the order type g < omega1 of e[d] and a P_g-name for D cap d.
  - *Partitions.* P_g is an initial segment of the iteration, so `fsRandom_ground_bound` (LEAN: every new function g has a ground b bounding all ground functions eventually below g) applies. For a P_g-name Y of an infinite set, ccc gives countably many
    possible bounds for its next-point function and one ground b above them all. Take b strictly increasing with b(n) > n, cut omega into intervals whose right ends exceed the value of b at their left ends, and colour them so that each of infinitely many
    colours occurs infinitely often. If Y met colour k finitely, the next-point function of the complement of colour k would be eventually below that of Y, hence eventually below b; it exceeds b at the left ends of the intervals of colour k. So every piece splits Y.
  - *Construction.* The ground has diamond: L for A; for A1, the ground of `exists_ctm_ch_large_power` is model 5a, whose theorem `exists_ctm_model5a_full` includes `DiamondIn`. At a limit d decode the guess; if it is a name for a subset of d, let Y name the set
    F(d, B|d, D cap d) of MHD 5.2 (or omega where that set is not infinite) and use the partition of the previous step as g(d).
  - *In the extension.* Stationary sets stay stationary and compactness of countable open sets is absolute. If D does not have compact closure, then D cap d does not have compact closure in d for club many d (otherwise, by pressing down, D is countable with compact
    closure). So at some d the guess is right, D cap d accumulates at every d+n, and as in MHD the closure of D is co-bounded. The space is as in 4.1, and A fails.

### 4.2 The principle LS, and a completely normal compactum which is not sequentially compact (PROVED HERE by reader 2, CHECKED by me)
**LS.** There are reals c_t in 2^omega, t in 2^{<omega1}, each taking both values infinitely often, and a relation **E** between hereditarily countable sets z and countable sets E of nodes (read "E is an exceptional set for z"), such that:
(existence) every hereditarily countable z has some E with (z,E) in **E**;
(main) if (z,E) is in **E** and t is not in E, then c_t takes both values infinitely often on every infinite subset of omega in M(z,t) = L[z, t, (c_{t|b})_{b<|t|}, (e_b)_{b<=|t|}], where e_b are fixed surjections of omega onto the countable ordinals b (and onto 1 for b = 0);
(monotone) if (z',E) is in **E** and z is in L[z'], then (z,E) is in **E**;
(club) for every function H from omega1 to hereditarily countable sets, for club many d there is E inside 2^{<d} with (H|d,E) in **E**.
Below, "E_z" denotes any E with (z,E) in **E**, chosen once for each use; the proofs use only these four clauses.

**Theorem. LS implies that there is a compact Hausdorff space X which is completely normal and hereditarily separable (so countably tight) and in which no nontrivial sequence of the dense set omega converges.** So LS refutes A and B (X is not sequentially compact, and a sequential compactum is sequentially compact).

*Construction.* X_g = omega u 2^g (g <= omega1). X_0 = omega u {0} is the convergent sequence. Suppose X_g is compact, zero-dimensional and first countable, and for each s in 2^g let V^s_0 = X_g and let V^s_{n+1} be V^s_n minus the integer n and minus the points outside C^{s(b)}_{s|b}, b = e_g(n)
(for g = b+1 or larger; the sets C are defined at earlier steps and are clopen). These are clopen and decrease to {s}: an integer m is removed at step m+1; a node x != s first differs from s at some b, and is removed at the step n with e_g(n) = b. So they form a base at s.
For x != s let g_s(x) be the n with x in V^s_n \ V^s_{n+1}. X_{g+1} replaces each s in 2^g by s0, s1: let C^i_s = {x : x|g != s, c_s(g_s(x|g)) = i} u {si}. Give X_{g+1} the topology generated by the preimages of open sets of X_g and the sets C^i_s.
It is the closure of the image of omega in X_g x 2^{2^g} under the obvious map; over a point s the only possible values are the two points s0, s1 (the other coordinates are locally constant near s), so X_{g+1} = omega u 2^{g+1} is compact Hausdorff.
A base at si is {si} together with the lifts of the annuli V^s_n \ V^s_{n+1} of colour i, n >= m: so X_{g+1} is first countable (for g < omega1), and si is not isolated because c_s takes the value i infinitely often. At limits take inverse limits; X = X_{omega1}.
*Remark.* For a node x != s of 2^g, g_s(x) depends only on s and o(x,s), the length of the common initial part (induction on g: whether x is in C^{s(b)}_{s|b} is decided by b < o, b = o, or by c_{s|b}(g_{s|b}(x|b)) for b > o). So g_s is computed in M(z,s) from s and o(.,s).

*(a) No convergent sequence of integers.* Let an infinite B in omega converge to x. x is not an integer. Take g with x|g not in E_B (E_B is countable). In X_g, B converges to s = x|g, so N = {g_s(k) : k in B} is infinite; N is in M(B,s); c_s takes the value 1 - x(g)
infinitely often on N, so infinitely many k in B lie outside the neighbourhood C^{x(g)}_s of x|(g+1). Contradiction.

*(b) Basic step.* Let D be a countable subset of X_g, s in 2^g \ E_D, and s in the closure of D \ {s}. Then {g_s(x) : x in D, x != s} is infinite, lies in M(D,s), and is split by c_s. So s0 and s1 are limits of every subset of X_{g+1} mapping onto D \ {s}.

*(c) Uniform step.* Let Y0 be a countable subset of X whose members have distinct restrictions to g0, let z code Y0|g0, and let g* >= g0 exceed the lengths of all nodes in E_z. If y is in 2^{omega1} and y|g* is in the closure of (Y0|g*) \ {y|g*}, then y is in the closure of Y0.
Drop the at most one x in Y0 with x|g0 = y|g0 (this does not change accumulation at y|g*). For g >= g* and x in Y0, o(x|g, y|g) = o(x|g0, y|g0) < g0, so by the remark the levels g_{y|g}(x|g) are computed from z and y|g, and y|g is not in E_z.
By (b) (with E_z in place of E_D, by monotonicity) and induction on g >= g* (limits: neighbourhoods in an inverse limit come from earlier levels), y|g is a limit of Y0|g for all g, so y is a limit of Y0.

*(d) For g < omega1, X_g is hereditarily separable and its closed sets are G_delta.* Induction. Successor g+1 with projection p: let Y be a subset of X_{g+1} and D a countable subset of Y with p(D) dense in p(Y). Every y in Y with p(y) not in E_{p(D)} u p(D) is in the closure of D by (b).
The other y lie over countably many nodes, each with two preimages; add them to D. If F is closed with countable dense set D, then p(F) is the closure of p(D), and by (b) p^{-1}(p(F)) \ F lies over E_{p(D)} u p(D), so it is countable; points are G_delta (first countability),
p(F) is G_delta by induction, so F is G_delta. Limit g: take a countable D_b in Y with p_b(D_b) dense in p_b(Y) for each b < g, and use their union; F is the intersection of the p_b^{-1}(p_b(F)).

*(e) X is hereditarily separable.* Suppose Y = {y_x : x < omega1} is left separated; drop the integers.
Case 1: Y|g is uncountable for some g. Thin Y so that the y_x|g are distinct. By (d) there is x0 with {y_x|g : x < x0} dense in Y|g; let Y0 = {y_x : x < x0} and z code Y0|g. Only countably many y_x extend a node of E_z of length >= g (their restrictions to g are distinct).
Any other y_x with x >= x0 has y_x|g in the closure of (Y0|g) \ {y_x|g}, and y_x|h not in E_z for h >= g; the induction of (c) gives y_x in the closure of Y0. Contradiction.
Case 2: every Y|g is countable. If some r in Y has uncountably many values o(y,r), y in Y, pass to a subsequence without r on which o(y_x,r) strictly increases; for club many d then o(y_x,r) < d for x < d and o(y_x,r) >= d for x >= d. Otherwise sup{o(y,y') : y != y'} < omega1 for each y' in Y,
and for club many d, o(y_x,y_{x'}) < d whenever x' < d <= x. In both cases, for club many d (also closed under first occurrences of the countably many elements of each Y|b), with Y_d = {y_x : x < d}: every y = y_x with x >= d has y|d not in Y_d|d and y|b in Y_d|b for all b < d, so y|d
is a limit of (Y_d|d) \ {y|d}. Let H(e) be the indexed sequence (y_x|e)_{x<e}; then H|d determines Y_d|d. By (club), for club many d the nodes of E_{H|d} have length below d. For such d, by the remark and the induction of (c) from level d, y is a limit of Y_d. Contradiction.

*(f) X is completely normal.* Let H, K be separated, H0 and D0 countable dense subsets of H and K, P = cl H cap cl K and P0 a countable dense subset of P. P contains no integer (an integer of P would lie in H and K) and is disjoint from H u K. Take g0 at which the members of
H0 u D0 u P0 have distinct restrictions and g* as in (c) for each of H0, D0, P0. **Then P is the preimage of its image under p = p_{g*}.** Let y have y|g* in p(P), which is the closure of P0|g*. If y|g* is a limit of other points of P0|g*, then y is in cl P0, contained in P, by (c).
If y|g* = p'|g* for some p' in P0, then p' is in cl H0 \ H0, and p'|g* is not in H0|g*, so p'|g* is a limit of points of H0|g* other than itself; by (c), y is in cl H0, and likewise in cl D0. So y is in P.
By (d) p(P) is a G_delta, so P is a G_delta and X \ P is sigma-compact and regular, hence normal. cl H \ P and cl K \ P are disjoint closed subsets of X \ P containing H and K; open sets separating them in X \ P are open in X. QED

*Remarks.* X has weight c, as it must by 11.1 below. Its countable tightness agrees with J in these models. I found no statement in the literature that a space of this kind is completely normal; Dow (*Set-theoretic update on topology*, Theorem 4.4, read by reader 2) gives the space with hereditary separability and no convergent sequences after random reals.
The search was short; I do not claim that (f) is new.

### 4.3 Where LS holds (PROVED HERE by reader 2, CHECKED and completed by me)
*Support lemma.* In each case below there is a notion of countable support S, with sub-extensions V[G_S], such that every hereditarily countable set of the extension lies in V[G_S] for a countable S, and such that for a countable N_0 elementary in H(theta)^V containing the forcing,
every hereditarily countable set computed from G cap N_0 and objects of V lies in V[G_{N_0 cap k}]. For the product of Cohen forcing and for the measure algebra this is standard (conditions in N_0 have support in N_0). For the finite-support iteration of random forcing it uses the
Suslin ccc subiterations P_S of 4.1: by induction on the stage, a condition in N_0 has each coordinate a nice name (countable, as the iteration is ccc) whose conditions are in N_0, so P cap N_0 is contained in P_{N_0 cap omega2}.
* **Cohen and random reals** (PROVED HERE). Let k^omega = k (k uncountable), k >= c^V, and add k Cohen reals by the product or k random reals by the measure algebra; c = k in the extension. List all nice names for nodes as t_a (a < k), so that the restrictions of t_a are named by
  names of smaller index (possible since k^omega = k), and let a(t) be the least index of t. Let S_a in V be a countable support for t_a, its restrictions and their indices, and A_a the countable set of possible indices of its restrictions; a is not in A_a.
  Choose in V an injection j : k -> k with j(a) not in S_a (recursion: S_a u j[a] has size below k). Let c_t = r_{j(a(t))}, the Cohen or random real at that coordinate, and E_z = {t : j(a(t)) in S(z)} for a countable support S(z) of z; E_z is countable.
  If t is not in E_z, then z, t, the indices of the restrictions of t and the reals c_{t|b} = r_{j(a(t|b))} all lie in V[G restricted to S(z) u S_{a(t)} u j[A_{a(t)}]], which does not contain the coordinate j(a(t)), so c_t is Cohen or random over a model containing M(z,t) and splits its infinite sets.
  The relation **E** is: (z,E) is in **E** iff E = {t : j(a(t)) in S} for some countable set S of coordinates that supports z. Existence and main: as just shown. Monotone: a support of z' supports every z in L[z']. Club: let N be countable elementary in H(theta) of the extension, containing H, its name, the names t_a and j, and let N_0 = N cap V, d = N cap omega1. H|d is computed from G cap N_0, so it has a support inside N_0;
  if j(a(t)) is in N_0 then a(t) and t are in N, so |t| < d.
* **Followed by forcing with a Souslin tree Q of the extension W** (`realised_of_pair`; PROVED HERE by reader 3, CHECKED by me). The reals c_t must be chosen after Q is absorbed into the ground.
  Let W = V[G] be the Cohen or random extension on k coordinates and Q in W a Souslin tree on omega1. The relation of Q has a support J of size aleph1; put V' = V[G restricted to J]. Then W is the extension of V' by the Cohen poset, or the measure algebra of V', on the remaining coordinates;
  in V' one has k^omega = k and k >= c (nice names over countable sets of coordinates). Construct LS in W over V' as above, so that Q is in V'. Q adds no countable sequences, so hereditarily countable sets and the main clause are unchanged.
  For the club clause let N be countable elementary in H(theta)^{W[b]} containing H, a Q-name of H and the objects above, N_0 = N cap V', d = N cap omega1. N cap W is elementary in H(theta)^W and b is (N cap W, Q)-generic. H|d is computed from the relation {(q,e,v) : q forces H(e) = v} restricted to N, which is computed from G cap N_0 over V', and from the set of predecessors of the node of b at level d; that set is an object of V' once the node (an ordinal) is given. So H|d has a support inside N_0 and the argument above applies.
  For the finite-support iteration of random forcing, Q lies in V[G_a] for some a < omega2 (ccc); take V' = V[G_a], which satisfies CH, and over which the tail is the same iteration of length omega2.
  (Without this step the club clause is not proved: a tree of W may code reals c_t with |t| >= d into the branches at level d.) The values for A and B of the models listed below that end with a tree step rest on this.
* **Followed by the collapse of `realised_withoutTree_of_power`**: it adds no sequences of length omega1, so every H is in the ground and LS is unchanged.
* **Finite-support iteration of random forcing (A, A1).** Let c_t(n) be the first bit of the random real of stage w.a(t) + n, where (by bookkeeping in V) a(t) is the least index a such that the a-th listed P_{w.a}-name denotes t and a > a(t|b) for b < |t|; so a(t), t and the sequence of
  a(t|b) are computed in V[G_{w.a(t)}]. Property of c = c_t over a model M not containing the block: for every sequence (I_k) of disjoint finite sets in M, c contains infinitely many I_k and misses infinitely many. It holds for M = V[G_{w.a}] (c is Cohen there: a condition can decide the finitely many
  first bits it constrains, and the remaining bits can be prescribed by sets of measure 1/2). It passes from M to M[r] for r random over M[c]: given a name for (I_k), boundedness of random forcing gives disjoint finite J_k in M (intervals) such that J_k contains some I_j with probability at least 1 - 2^{-k}; c contains
  J_k for an infinite set K of k (K in M[c]); by Borel-Cantelli in M[c], r makes the events "J_k contains some I_j" true for all but finitely many k in K. Missing is the same. At limits of cofinality omega a name for (I_k) is interpreted, above a stage beyond the support of a given condition, by a decreasing
  sequence of conditions of the tail chosen without c, which decides sets I'_k in the earlier model; c contains some I'_k with k large, and the condition deciding it is compatible with the given one, which therefore did not force the failure. So for a countable S of stages missing the block of t,
  c_t splits every infinite set of V[G_S] (passing through S in order; stages of S after the block are random over a model containing c). E_z = {t : the block of t meets S(z)}; the club clause is as for Cohen reals, using the support lemma; the tree and collapse steps are as above.

*Models.* LS, hence not A and not B, holds in: model 2 (Cohen over L), 3 (aleph_omega Cohen reals over L, below), 5b (Cohen over 5a), 9, 9a-9e (random reals over grounds with c <= aleph2, or the measure algebra on a cardinal kappa >= c with kappa^omega = kappa, `exists_strong_limit`), A and A1; and in the row-realising models
`realised_cohen`, `realised_cohen_power`, `realised_random`, `realised_random_power`, `realised_random_cohen`, `realised_random_cohen_power`, `realised_random_bounding`, `realised_random_bounding_power`, `realised_random_martin`, `realised_random_martin_power`, `realised_random_keeping`,
`realised_random_keeping_power`, `realised_fsRandom`, `realised_fsRandom_power`, whose constructions I read (`randomAleph2` or `randomPoset` over the named grounds, `cohenPoset`, then possibly `realised_of_pair` or the collapse).
*Model 3* (aleph_{omega+1} Cohen reals over L; here k^omega = k holds but the number of nodes of countable support sets is handled more simply as follows; I give the argument of reader 2). Use almost disjoint countable sets a_i, i < aleph_{omega+1}, in aleph_omega such that every initial segment of length aleph_omega can be made pairwise disjoint by removing
finite sets (ADS at aleph_omega; from square at aleph_omega, which holds in L; PUBLISHED, not read). A countable set meets only countably many a_i in an infinite set (aleph1 of them, made disjoint, would give aleph1 disjoint infinite subsets of it). Read c_t from the Cohen reals along a_{j(a(t))}, where j is chosen
by recursion so that a_{j(a)} is almost disjoint from the countable set carrying t, its restrictions and their reals, and E_z = {t : a_{j(a(t))} meets S(z) in an infinite set}. For the club clause take a continuous chain N_d (d < omega1) with W_d = {i : a_i cap N_d infinite} in N_{d+1}; for club many d, W_d is the union of the W_e (e < d),
since otherwise pressing down a point of a_{i_d} cap N_d, for stationarily many d and pairwise distinct i_d (made disjoint), gives two equal points. Then the argument above applies.
*Not covered:* LS implies s = aleph1 (any aleph1 of the c_t form a splitting family), so it fails in all models with s > aleph1. In the Sacks and Miller models some ultrafilter has a base of aleph1 sets (u = aleph1; PUBLISHED, not read), and aleph2 of the c_t would then fail to split one base set, so LS fails there. In the Laver model I decided nothing.

### 4.4 Sub-Ostaszewski spaces; A fails in 7b (PROVED HERE, CHECKED by reader 2)
A *sub-Ostaszewski* space is a locally compact space on omega1 with countable open initial segments in which every uncountable set has co-countable closure (perfect-normality parcel, section 3; such spaces are hereditarily separable).
**Lemma.** Its one-point compactification aX is countably tight; aX is sequential iff X has no closed, noncompact, countably compact subset; and such a subset is perfectly normal, countably compact and not compact. So **N implies that aX is sequential for every sub-Ostaszewski X.**
Proof. Points have countable compact neighbourhoods, so X is first countable and only sequences converging to the added point matter. A closed S has that point in its closure iff S is not compact, and no sequence of S converges to it iff S is countably compact.
Closed sets of X are countable or co-countable, and a countable closed countably compact set is compact; so closed subsets of S are compact or co-countable in S. Co-countable closed sets are G_delta; a compact set lies in a countable compact open metrizable set, so is G_delta;
of two disjoint closed sets one is compact, so they can be separated. QED
**7b.** The perfect-normality parcel (section 6, Theorem G) gives in 7b a countably compact, noncompact sub-Ostaszewski space; by the lemma A fails there. In 6b and 7a, N holds (t > aleph1), so this route gives nothing.

### 4.5 A reduction under p > aleph1 (PROVED HERE)
**Theorem.** If X is compact and countably tight, and every point of every separable closed subspace has character below p, then X is Frechet-Urysohn, hence sequential.
Proof. Let x be in the closure of A. By countable tightness x is in the closure of a countable C contained in A; if x is in C we are done. Let Y be the closure of C and B a base at x in Y of size below p. The sets U cap C (U in B) are infinite and closed under finite intersections, so they have an infinite pseudointersection D
(p is the least size of a family with the strong finite intersection property and no infinite pseudointersection). D converges to x. QED
So in models with p = c (4, 6, 6b, 7a, 8, 8a; MA(sigma-centred) gives p = c) a counterexample to A contains a separable closed subspace with a point of character c = aleph2, and in model 10 (p = aleph2 < c) one with a point of character at least aleph2.
In particular no compactum of weight aleph1 refutes A there, whatever its construction.

### 4.6 Leads for A
* **PFA(S)[S] gives A** (LEAD). Todorcevic proved Moore-Mrowka from PFA(S)[S] (supercompact cardinal); Tall, *PFA(S)[S]: more mutually consistent topological consequences of PFA and V = L* (arXiv 1607.04370), p. 7, reports this, notes a fixable gap, and points to a stand-alone proof in Dow,
  *On the consistency of the Moore-Mrowka solution* (PUBLISHED: Tall read; Todorcevic and Dow not read). The model has t = aleph1, no uncountable Q-set (MHD 6.15-6.16), 2^aleph1 = c = aleph2, and b, s, d, cov(M) equal to aleph2, so it lies in cell 1 plain (S if it has no Souslin tree; I have not settled this).
  *To formalise:* PFA(S) for a coherent Souslin tree, its consistency from a supercompact, the forcing with S, and the proof of A there.
* **CH with A** (LEAD). Dow-Eisworth, *CH and the Moore-Mrowka problem* (PUBLISHED, read abstract and introduction; no large cardinals). The CH row (with or without a Souslin tree) is not determined by me. *To formalise:* their countable-support iteration of proper posets adding no reals.
* **MA + c = aleph2 with not A** (LEAD). Dow, *Generalized side-conditions and Moore-Mrowka*, Theorem 0.1(1) (PUBLISHED, read the statement): a separable countably tight compactum of size 2^c with MA + c = aleph2, hence not sequential. *To formalise:* Dow's side-condition forcing.
* **b = c does not give A.** Dow, Pichardo-Mendoza, *Efimov's problem and Boolean algebras*, Theorem 6.2: a countably tight Efimov space in the Hechler model over CH (PUBLISHED, read the statement).

## 5. J

### 5.1 Exact translation (PROVED HERE, CHECKED by reader 1; LEAN for one direction)
**J fails iff there is an increasing omega1-tower A with gamma(A) completely normal.** If J fails, LEAN gives the tower: `exists_compact_t2_separable_completelyNormal_with_onePointOmegaOne_of_not_countablyTight` and then
`exists_completelyNormal_gammaN_of_compact_t2_separable_with_onePointOmegaOne` (`Theorems/CompactHausdorffBatch13NSVOCA.lean`), without axioms. Conversely let gamma(A) be completely normal and Y its one-point compactification. Let H, K be separated in Y. If the added point is in H,
it is not in the closure of K, so K lies in a compact open countable metrizable C; separate K and H cap C inside C by disjoint open U, V; then U and V u (Y \ C) separate K and H. If the added point is in neither, separate in gamma(A). So Y is separable and completely normal and
contains omega1 + 1, so it is not countably tight.

### 5.2 Theorem (PROVED HERE, CHECKED by reader 1). A completely normal gamma(A) gives an uncountable Q-set; so E implies J.
For a successor e = a+1 let a_e = A_{a+1} \ A_a, an infinite set converging to e; these are almost disjoint. For a set S of successors, S and Succ \ S are separated (closures of sets of successors add only limits). Disjoint open sets around them give B in omega almost containing a_e for e in S
and almost disjoint from a_e otherwise. Relative to Z = {a_e}, {a_e : e in S} = {z : z \ n is a subset of B for some n}, an F_sigma set. So Z is an uncountable Q-set. QED
So **J holds in all CH, power and plain rows**.

### 5.3 OCA(aleph1) implies J (PROVED HERE, CHECKED by reader 1 and reader 2; now also LEAN)
The rules `O1 => J`, `E => J`, `X => ~V` and `TC => ~V` are in Lean: `O1_imp_J` (`OpenProblems/Resolved/UniverseProperties/PrincipleRules.lean`) and `E_imp_J`, `X_imp_not_V`, `TC_imp_not_V` (`OpenProblems/Resolved/UniverseProperties/Rules.lean`); I have not read these declarations, they are reported by reader 3. The paper proof:
In `Theorems/CompactHausdorffBatch13NSVOCA.lean`, `oca_compact_t2_separable_completelyNormal_countablyTight` passes the hypothesis to `oca_not_completelyNormal_gammaN` (`Spaces/CompactHausdorffBatch10NSVGammaN.lean`) after reductions without axioms. That theorem applies OCA once, to
S = range (tripleCode A), indexed by omega1; `oca_half1_contradiction` and `oca_half2_contradiction` use only the resulting set H or cover C. To use `SetTheory.OCAAleph1` (subsets of omega^omega of size aleph1, colourings open in the whole square): an injection of Bool^3 into omega gives a closed
embedding j of omega -> Bool^3 into omega^omega; for the colouring U, the set {(x,y) : x, y not both in the range of j} u (j x j)[U] is open, symmetric, and agrees with U on j[S]. Apply OCA(aleph1) to j[S] and pull back. So J holds in 8 (`exists_ctm_model8_oca_aleph1_ma_aleph1`) and in 8a.
*Consequence used in 11.3.* The two halves show that an uncountable K0-homogeneous H, or a countable cover by K1-homogeneous sets, of range (tripleCode A) is incompatible with complete normality of gamma(A); both are upward absolute, so once one of them exists, gamma(A) is not completely normal in any further extension preserving omega1.

### 5.4 Failures
MA(aleph1) with an NSV tower, or MA(sigma-centred) with a sigma-centred NSV tower, refutes J (LEAN; models 6, 6b).

### 5.5 The sigma-centred NSV tower persists; the principle NM (PROVED HERE)
For an increasing omega1-tower A and a club C, P(A,C) (`nsvPoset`) consists of pairs of finite sets of triples (x,a,k) with x < a and (x,a] disjoint from C, ordered by inclusion, two conditions being compatible iff their union is a condition (a disjointness requirement on the basic sets, which depends only on A).
**Lemma.** If A is a sigma-centred NSV tower (P(A,C) sigma-centred for every club C) and V[G] is a ccc extension (so that every club of V[G] contains a club of V; LEAN `ccc_club_contains_ground_club`), then A is a sigma-centred NSV tower in V[G].
Proof. Being an increasing tower is absolute. Let C be a club of V[G] and C0 a club of V inside C. A triple avoiding C avoids C0, so P(A,C) is a subset of P(A,C0), with the same compatibility. The countably many centred pieces of P(A,C0) in V remain centred (compatibility is union, which is absolute) and cover P(A,C). QED
(The library's model 6b uses the same observation: `Forcing/Examples/SuslinNSVModel.lean`, item 3 of the module documentation.)
*The lemma fails for proper forcing* (reader 3, CHECKED by me). Force over model 6b with Add(omega1,1) (countable partial functions from omega1 to 2): countably closed, so proper, no new reals, and CH holds after it. Under CH no increasing omega1-tower A is a sigma-centred NSV tower.
P(A,C) is sigma-centred iff a countable family Z of subsets of omega separates every condition (the pieces are given by the finitely many members of Z used). For Z and x there is b > x such that Z does not separate the pair (A_b \ A_x, A_{b+1} \ A_b): otherwise one z in Z serves two b < b', and then z almost contains the infinite set A_{b+1} \ A_b (by b') and is disjoint from it (by b).
Under CH list the countable Z as Z_v (v < omega1) and take a club C whose consecutive members c < c' exceed the least such b for (Z_v, c), v < c; then no Z_v separates P(A,C). The new club contains no club of the ground.
**NM:** there is a sigma-centred NSV tower A such that, for every club C and sets S0, S1 of triples, Martin's axiom for aleph1 dense sets holds for the poset Q(A,C,S0,S1) of conditions of P(A,C) whose first and second coordinates use only triples from S0 and S1 respectively.
**NM implies not J** (PROVED HERE from the Lean proof). The proof of `completelyNormalSpace_gammaN_of_maSigmaCentred` (`Spaces/CompactHausdorffBatch13SuslinNSV.lean`) uses its Martin's axiom hypothesis once, at aleph1, for such a poset Q (with C, S0, S1 defined from the two separated sets), and the sigma-centredness of Q follows from that of P(A,C).
Each Q(A,C,S0,S1) is sigma-centred, by the pieces of P(A,C).

### 5.6 Not J in cell 8 with an uncountable Q-set (PROVED HERE)
**Variant 8Q-NSV** (PROVED HERE; the proof of the nonmeagre property is reader 3's, CHECKED by me). Let V0 be model 6b (`exists_ctm_model6b_st_ma_sigma_centred_nsv`: a Souslin tree, MA(sigma-centred), c = 2^aleph1 = aleph2, a sigma-centred NSV tower A) and **fix in V0** a set X of aleph1 reals.
Add aleph1 Cohen reals c_b (b < omega1). Then iterate omega2 times with finite supports, the stages being, by bookkeeping: (i) the posets of "making one ground set a Q-set" (`universe-combinations.md`) for the subsets Y of X in the current model; (ii) Cohen forcing; (iii) the posets Q(A,C,S0,S1) for all clubs C and sets of triples S0, S1 of the current model;
and, for the Q S version, (iv) forcing with each Souslin tree of the current model. Every iterand is ccc, so the iteration is ccc of length omega2 with iterands of size aleph1, and c = 2^aleph1 = aleph2 at the end.
(X must be chosen in V0: an uncountable Q-set is meagre, since after removing countably many points it is dense in itself and its complement of a countable dense subset is a countable union of relatively closed sets missing a dense set; so X cannot contain uncountably many of the c_b, which are to stay nonmeagre.)
* *The Cohen reals stay nonmeagre.* A *code* is a set z of pairs (v,s) of finite binary sequences; for y in 2^omega let O(z,y) be the union of the [v] with (v,s) in z and s an initial segment of y. Say an extension V1 of V0[(c_b)] has **Esc** if for every code z in V1, for all but countably many b,
  c_b lies in O(z,y) for every y in V0 cap 2^omega with O(z,y) dense. Taking z = {(v,empty) : [v] misses F} for a closed nowhere dense F, Esc says that F contains only countably many c_b; so Esc gives non(M) = aleph1, hence s = b = t = aleph1.
  1. V0[(c_b)] has Esc: a code has a countable support, and for b outside it c_b is Cohen over a model containing z and every O(z,y), y in V0.
  2. A Souslin-tree stage adds no reals, hence no codes.
  3. Stages (i)-(iii): the poset Q is a subset of a set Q0 of V0 of finite objects, and compatibility in Q is a relation R0 in V0 (for (i): finite sets of requirements "[s] in U_n" and "x not in U_n" with x in X, which is where X in V0 is used; for (iii): the disjointness of basic sets, which depends on A only; for (ii): clear).
     Let z' be a Q-name of a code over V1 with Esc. For each (v,s) take a maximal antichain deciding "(v,s) in z'"; their union Sigma is countable and, V1 being a ccc extension of V0, contained in some {q_n : n < omega} listed in V0. For q in Q0 let e(q) = {n : R0(q,q_n)}, a real of V0.
     Let z be the code in V1 of the pairs (v,(s,t)) such that, for some n, t(n) = 1, q_n is in Sigma and q_n forces (v,s) into z' (finite information about a pair of reals being coded as finite information about its code). Take b outside the countable exceptional set for z.
     If q forces "O(z',y) is dense and c_b is not in O(z',y)" for some y in V0, then O(z,(y,e(q))) is dense: for basic u an extension of q forces some (v,s) into z' with [v] inside u and s an initial segment of y; it is compatible with the member q_n of the antichain for (v,s), which therefore forces (v,s) into z', and q_n is compatible with q, so e(q)(n) = 1.
     By Esc in V1, c_b lies in some [v] with q_n forcing (v,s) into z', s an initial segment of y and q_n compatible with q; a common extension forces c_b into O(z',y). Contradiction. So V1[H] has Esc.
  4. Limits of cofinality omega: for a code z' in V0[G_l] and l_n cofinal in l, let z_n in V0[G_{l_n}] be the set of (v,s) that some condition of the tail forces into z'. Take b outside the exceptions of every z_n. If p in G_l forces "O(z',y) dense, c_b not in O(z',y)" with y in V0, p has support below some l_n; then O(z_n,y) is dense in V0[G_{l_n}], so c_b lies in some [v] with (v,s) in z_n, s an initial segment of y, and the tail condition forcing (v,s) into z' is compatible with p. Contradiction.
  5. Limits of uncountable cofinality add no codes. So Esc holds at the end. (This is the property `EscapeData.Escapes` of `Forcing/QSetIteration/Escape.lean`, there over a GCH ground with a stronger hypothesis on the iterands.)
* *NM holds at the end.* Each C, S0, S1 (sets of size aleph1) and each family of aleph1 dense sets of Q(A,C,S0,S1) appears at a stage below omega2; the bookkeeping forces with Q(A,C,S0,S1) after that stage. The poset is the same set later, and it stays sigma-centred because A stays a sigma-centred NSV tower (5.5: the iteration is ccc). So **J fails** (NM => ~J).
* *X is a Q-set*: every subset of X in the final model, including those added by tree stages, appears at a stage and is made relatively G_delta later.
* *Other values.* Cohen reals at cofinally many stages give cov(M) = d = c = aleph2. In Q T (without (iv)) the Souslin tree of 6b survives, each iterand being sigma-centred. In Q S every Souslin tree of the final model is Souslin at a stage where it appears and is given a branch later, so there is none.
So the variant without (iv) lies in **cell 8, Q T**, and with (iv) in **cell 8, Q S**; J fails in both. (REALISED as a forcing over a Lean model; the values on paper.)

## 6. B
* **A and J give B** (LEAN: `compact_t2_completelyNormal_sequentiallyCompact_of_tightness_and_mooreMrowka`): a failure of B gives a separable completely normal compactum which is not sequentially compact; under J it is countably tight, and sequential compacta are sequentially compact.
  Hence A and E give B, and A with OCA(aleph1) gives B.
* Diamond refutes B (Fedorchuk's compactum, LEAN); LS refutes B (4.2); PFA gives B (model 12).
* LEADS: PFA(S)[S] gives B (by A there and E; Tall, arXiv 1104.3471, Theorem 7.2, read by reader 2); Dow-Eisworth's model of CH with A gives B (CH gives J). *To formalise:* as in 4.6.
* Further work on B is in the parcel `property-B.md`.

## 7. I
CH gives I; s = aleph1 with not CH refutes it (LEAN). Equivalent form (LEAN, 0562): if a compact space without nontrivial convergent sequences has a closed subspace mapping onto 2^{omega1}, it has one mapping onto 2^c.
### 7.1 I fails when s < c and s < aleph_omega (PROVED HERE by reader 2, CHECKED in `property-I.md`, section 1)
`OpenProblems/Conditional/EfimovSplittingTower.lean` builds, when s <= k < c and [k]^omega has a cofinal family of size k, a compact space without nontrivial convergent sequences whose subspaces all have pi-character at most k; adding one label with empty set of earlier coordinates at every stage
gives clopen sets determined by free bits at cofinal stages, and then no point has countable pi-character. So I fails; with 2.4, **I fails in model 10**. Further work on I is in `property-I.md`.

## 8. Rules (ZFC)
1. `~X, ~Hu => ~T` (2.2). Known: `X => T`, `TC => T`, `~X, D => ~T`.
2. `NB, C2, ~X => ~T` (2.6).
3. `E => J` (5.2); `O1 => J` (5.3); `NM => ~J` (5.5).
4. `A, J => B` (LEAN), hence `A, E => B`.
5. `X => ~V`, `TC => ~V` (3.1); `SC => V` (3.3).
6. `DP => ~A`, `DP => ~N` (4.1).
7. `LS => ~A`, `LS => ~B`, `LS => D` (4.2, 4.3).
8. N => the one-point compactification of every sub-Ostaszewski space is sequential (4.4).
9. Compact, countably tight, and character below p in separable closed subspaces => sequential (4.5).

## 9. Principles proposed
* DP: diamond(s^omega) (MHD). Holds in the Cohen, random, Sacks, Miller, Laver models and A, A1 (4.1).
* LS (4.2). Holds in the Cohen and random models and A, A1 (4.3); implies s = aleph1.
* NB: no tower of length omega2. Holds after countable-support iterations of length omega2 over CH of tower-keeping proper posets (2.6).
* SC (3.3).
* NM (5.5). Holds in 6, 6b (MA(aleph1) or MA(sigma-centred) with a sigma-centred NSV tower, or an NSV tower with MA(aleph1); for 6 via `completelyNormalSpace_gammaN_of_maAlephOne_ccc`, which uses MA(aleph1) for the same restricted posets) and in the variant 5.6.
* n(omega*) > c (2.2).

## 10. Unsettled values: attempts

Log (UTC, from `date`, 2026-12-22): verification of the second report and the attempts below, 23:39-23:55; writing this text and the values file, 23:55-00:00. Together far less than 30 minutes per item and side: nothing here is put forward for the open-problem list, and each item is unfinished work.

### 10.1 A in 4, 6, 6b, 7a, 8, 8a, 10
By 4.5 a counterexample needs a separable closed subspace with a point of character at least aleph2 (equal to c except in 10). The constructions of 4.1-4.4 have weight at most c with points of character aleph1 only along levels below omega1, or need s = aleph1 or not N, so none applies.
* *Attempt 1 (toward A): reflection along a chain of submodels.* Let X = cl C be a counterexample, C contained in a sequentially closed S, x in cl C \ S, and M_a (a < omega2) a continuous chain of elementary submodels of size aleph1. The quotients X_a given by the continuous functions in M_a have weight aleph1, so are Frechet by 4.5,
  and give D_a, a subset of C converging to x modulo M_a. One would like a decreasing choice of the D_a with x in the closure of each D_a in X, and then a pseudointersection by t = aleph2 at limits of cofinality omega1. *Where it fails:* D_a converges to x modulo M_a but its cluster points in X need not include x; at the next step the closure
  of D_a in X_{a+1} need not contain x, and no D in M_a converges to x modulo M_a in X at all (by elementarity it would converge in X). This is the step that PFA proofs replace by a proper poset with side conditions. *Next:* check whether the side-condition poset of Dow's MA model can be made ccc for spaces of weight aleph2, or whether MA(aleph1) gives the needed reflection for countably tight compacta of character aleph2.
* *Attempt 2 (toward not A): a long inverse limit.* Build X as an inverse limit of length omega2 of compacta X_a of weight aleph1 along a ccc iteration, so that a point x has no convergent sequence from C: the sequences converging modulo X_a would have to form a tower of length omega2, which exists under MA with c = aleph2. *Where it fails:* the Stone space of such a tower (the obvious candidate) is not countably tight: the top point is not in the closure of any countable set of the
  points p_a. Countable tightness of an inverse limit of length omega2 has to be secured at limits of cofinality omega1, which is what Dow's side-condition forcing achieves and ccc iterations of length omega2 do not obviously allow. *Next:* read Dow's *Generalized side-conditions* construction and test whether its poset has a ccc dense subset under CH at intermediate stages.
* *Attempt 3 (toward not A in 6b, 7a): the Souslin tree.* A Souslin tree gives compacta of weight aleph1 (the compact Souslin line, the space of paths of the tree); by 4.5 they are Frechet when countably tight. Fails for the same reason.
* For 4 and 10, whose constructions treat all ccc posets of size aleph1 with unspecified bookkeeping, a value in a variant would also answer the question for that variant only; both values of the row are realised or led to (12 +, Dow's model a lead for -).

### 10.2 V in 9, 9b, 9d, 10, 11, A
In these models 2^t = c and 2^k = c for k < s, so 3.1 and 3.2 give nothing.
* *Attempt 1 (toward V in the random models): the method of 3.3.* The Delta-system gives names A_v, B_v which over W are independent copies with a common law mu. For infinite M, all but countably many copies are independent of M, so the events "M meets A_v and B_v infinitely" are independent with a common probability q(M), and V follows if some infinite M0
  has q(M) > 0 for all infinite M contained in M0 (PROVED HERE). *Where it fails:* the filter condition (all A_v in L(x), so finite intersections of independent copies are infinite) allows mu with P(n in A) = p_n independent, p_n -> 0 and the sum of p_n^k infinite for every k (p_n = 1/log(n+2)). Then every infinite M0 has an infinite subset M with the sum of p_n over M finite,
  and M meets every A_v finitely (Borel-Cantelli). So no M0 exists for such names, and the method of 3.3 cannot prove V in the random model without using several patterns of names at once. *Next:* use the freedom in the choice of y_i and of A_i, B_i (for instance shrink A_i so that its law has p_n bounded below on a set in L(x)), or show that such names arise and build not V from them.
* *Attempt 2 (toward not V with s = aleph1, all of 9, 9b, 9d, 11, A).* A separable sequentially compact X does not map onto 2^{omega1} (images are sequentially compact, 2^{omega1} is not when s = aleph1), so by Sapirovskii's theorem (PUBLISHED, not read) every closed subspace has a point of countable pi-character, while |X| > c = 2^aleph1. Stone spaces of algebras with an independent family of size aleph2 are excluded for the same reason,
  and trees of almost disjoint sets give at most 2^aleph1 = c branches (height omega1) since there are no towers of length omega2 to extend them in the random model (GUESS for the random model; 2.6 does not cover measure algebras). *Where it fails:* I know no construction of a separable compactum of size above 2^aleph1 that does not map onto 2^{omega1}, other than from 2^t > c. *Next:* search for bounds |X| <= 2^{pi-character or tightness} for separable compacta not mapping onto 2^{omega1}.
* *Attempt 3 (model 10: c = aleph_{omega+1}, t = p = aleph2).* Toward V: by MA(aleph1) the filter L(x) restricted to any C_i of size aleph1 has a pseudointersection M0, so every infinite M contained in M0 converges to x relative to C_i; the missing step is a choice of i (depending on M) for which A_i and B_i are both met infinitely, which needs the names at later stages to be generic over M, and the stages of model 10 are not isomorphic, so no Delta-system argument applies.
  Toward not V: the tree of 3.1 has 2^aleph2 = c branches. Neither side settled.

### 10.3 J in 4, 7a, 10 and in the Q rows
* *Models 4 and 10.* The constructions treat all ccc posets of size aleph1 with a bookkeeping the theorems leave unspecified; the value of J depends on it. Variants: model 6 (NSV tower first, then MA(aleph1)) has not J, model 8 (bookkeeping that also forces OCA(aleph1)) has J. For c = aleph_{omega+1}: the variant
  "model 6b, then the finite-support iteration of all ccc posets of size aleph1 of length aleph_{omega+1}" has not J (PROVED HERE: the sigma-centred NSV tower persists by 5.5, and MA(aleph1) with an NSV tower refutes J by `completelyNormalSpace_gammaN_of_maAlephOne_ccc`); it has MA(aleph1), s = aleph2 < c by 2.4, hence not T and not I. J in a model of MA(aleph1) with c = aleph_{omega+1}:
  *attempt*: for each tower A, force with the poset of finite K0-homogeneous subsets of range (tripleCode A) for the colouring of 5.3, which by 5.3 kills complete normality of gamma(A) permanently once it adds an uncountable homogeneous set. *Where it fails:* this poset is ccc only after the preparation used in OCA proofs, which in model 8 needs CH at intermediate stages; with c >= aleph2 at intermediate stages I have no ccc version. *Next:* the work of Gilton and Neeman on OCA of Abraham-Rubin-Shelah with c = aleph3 (PUBLISHED, not read) for a ccc treatment of sets of size aleph1.
* *Model 7a.* Its bookkeeping treats sigma-centred posets whose product with the tree is ccc; whether it adds a sigma-centred NSV tower is not fixed by the theorem. In the row of 7a (t > aleph1 with a Souslin tree) both values are realised: not J by 6b, and J by the variant `axioms-oca-souslin-tree` of the parcel `axioms.md` (OCA(aleph1) with a Souslin tree; I have not checked that construction), with 5.3. The value in 7a itself depends on its bookkeeping.
* *Q rows, not J.* Done for cell 8 Q T and Q S (5.6). For cells 1, 3, 5, 7 (cov(M) > aleph1) the same stages can be added, but the cell values s = aleph1 or b = aleph1 must then be kept without the nonmeagre argument (non(M) > aleph1 there); posets of finite homogeneous sets can make ground unbounded families bounded (that is how OCA gives b > aleph1), so a specific preservation lemma for the posets Q(A,C,S0,S1) is missing. In cells with cov(M) = aleph1 these sigma-centred posets cannot be used (they add Cohen reals).
* *Q rows, J.* With b = aleph1 OCA(aleph1) is not available (it gives b > aleph1, by the argument for OCA; PUBLISHED, not read for the aleph1 form). *Attempt:* in the iteration making one set X a Q-set, show that no Z(A) (5.2) becomes a Q-set, using that Z(A) is almost disjoint and X can be chosen as a set of Cohen reals (pairwise with infinite intersections), so Z(A) meets X in at most one point.
  *Where it fails:* a set of size aleph1 that injects continuously into X is a Q-set, and I could not exclude continuous injections of Z(A) into X coded at later stages. *Next:* a preservation argument of the kind used in `universe-combinations.md` ("Cohen reals and Souslin trees") for sets which do not inject continuously into X.

## 11. Further facts used above
### 11.1 Countably tight compacta in Cohen extensions (PROVED HERE from Dow, CHECKED by reader 2)
Let V[G] add k Cohen reals by the product, and K a countably tight compactum of weight lambda < k. Then K is sequentially compact. Dow, *Compact C-closed spaces need not be sequential*, Corollary 2.3 (proof read): if K is a countably tight compact subset of [0,1]^I in a ground W, then after adding more than |I| Cohen reals the closure of K is sequentially compact.
Apply it with W = V[G restricted to J], where K is the closure of a dense set of size at most lambda with names on a set J of lambda coordinates; the closure K' of that set in W is countably tight in W, since an uncountable free sequence of K' in W stays free in V[G] (disjoint compact sets of W are separated by finite unions of basic boxes with disjoint closures).
So the space of 4.2 in models 2 and 5b must have weight c, which it has.

## 12. The 101 rows
Rows: 5 special rows (CH with a Souslin tree; CH with Souslin's hypothesis; MA(aleph1); t > aleph1 with a Souslin tree; t > aleph1 with Souslin's hypothesis and without MA(aleph1)) and 16 cells x 6 columns. "Decided": fixed in ZFC by the rules. "Realised": by a model built in Lean (value in Lean or on paper); leads are listed separately.

| | decided | both realised | one realised | unknown |
|---|---|---|---|---|
| T | 86: + in 32 power and 2 CH rows; - in 52 rows of cells 3-12P plain and Q | 2: MA(aleph1) (8 +, 10 -); cell 1 plain S (2.3 +, 2.7 -) | 5: + in cell 1 plain T and the two t > aleph1 rows; - in cell 2B plain T and plain S | 8: cell 1 Q (2), cell 2 plain and Q (4), cell 2B Q (2) |
| A | 0 | 0 | 23: + in MA(aleph1); - in CH with tree, cell 1 power T (7b), cells 6 and 9 power and plain T and S (8), cells 6B, 7, 8, 10, 11P, 12P power T and plain T (12) | 78 |
| B | 0 | 0 | 16: + in MA(aleph1); - in CH with tree, cells 6 and 9 power and plain T and S (8), cells 7, 8, 11P power T and plain T (6) | 85 |
| J | 66: + in CH, power and plain rows | 2: MA(aleph1) (8 +, 6 -); t > aleph1 with tree (6b -; + in the variant `axioms-oca-souslin-tree` of `axioms.md`, OCA(aleph1) with a Souslin tree, by 5.3) | 2: - in cell 8 Q T and Q S (5.6) | 31: the other 30 Q rows and the row t > aleph1 without MA(aleph1) |
| V | 34: - in power and CH rows | 0 | 6: - in MA(aleph1) and both t > aleph1 rows; + in cells 8, 10, 12P plain T | 61: the other 29 plain rows and the 32 Q rows |
| I | 68: + in 2 CH rows; - in 66 rows of cells 5-12P | 0 | 1: - in MA(aleph1) (model 10) | 32: cells 1, 2, 2B, 3, 4 (30) and the two rows with t > aleph1 |

Sums: each line has 101 rows. These counts were recomputed with `tools/universe_rows.py undecided` (level paper) with `values-compactness.yaml` and the other values files of `` loaded. Leads (not counted): A in a CH row and in cell 1 plain (Dow-Eisworth; PFA(S)[S]); not A in MA(aleph1) (Dow); B in a CH row and in cell 1 plain (Dow-Eisworth; PFA(S)[S]).
Cell 2 (four rows) and cell 6 Q (two rows) have no model, so their entries are only "decided" or "unknown".

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
