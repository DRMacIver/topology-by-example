# Universe principles, axioms parcel, round 6: not Tr in the remaining rows

Codes, cells, labels as in `axioms.md` to `axioms-5.md`. PROVED HERE = proof below, no second reader. Nothing here is claimed to be new; no literature search was made in this round.

## 0. The rows and the result

Rows (`trrows2.py`, 02:15:48) in which `Tr = False` had no model: 17 with only True (cell 8 Q S, Q T, plain S; cells 7, 5, 3: Q S, Q T, plain S, plain T; cell 1 Q S, Q T)
and 29 with no value (11P Q S, Q T, plain S, power S; 10 Q S, Q T; 9 plain S, power S, power T; 8 power S; 7, 5, 3 power S, power T; 1 power S; cells 2 and 6, six rows each).

| Method | Rows obtained (Tr false) | Rests on |
|---|---|---|
| Section 1, localisation | 9 power T, power S, plain S; 11P power S, plain S, Q T, Q S | library iterands, `axioms-check-9.md` 2 and 7 |
| Section 2, Cohen-type extension | 8 plain S | proof here, notes for the invariants |
| Section 3, P-point of character aleph1 | 10 Q T, Q S | proof here; one step uses the library's fusion for the coding posets |
| Section 4, Theorem Z | 7 power T, plain T, plain S, Q T, Q S; 3 power T, plain T, Q T, Q S | proof here; cell 3 also the Lean lemma for ultrafilter posets |

Not obtained (section 5): 8 Q S, Q T, power S; 7 and 3 power S; 3 plain S; all rows of cell 5; 1 Q S, Q T, power S; cells 2 and 6.

There are **four** methods, not one. No single preservation property covers both the Laver-type and the finite-support rows: 4 keeps Cohen reals and unbounded families, 1 excludes them.

## 1. Localisation over a CH ground

**Form used.** (Loc) *There are w, b in V, b(n) above 2^(2^(k w(n))) eventually for each k, such that each function of W below b lies in a slalom of V of width w.*
If V satisfies CH and W has the same omega1, (Loc) refutes Tr (`axioms.md` 3.2.1; LEAN `StoneCechRemainder.exists_homeomorph_not_map_of_oneBoundLocalization`, statement read). No automorphism has to be extended.
For a countable-support iteration it is enough that each iterand localises for the class `Bound`, `widths` (LEAN `localizesIn_iteration`).
Such iterands: Laver property (Sacks, Laver, Miller, Mathias, promise posets, Judah-Shelah coding `codePoset_slalom`), posets without new reals (`slalom_of_totallyProper`; so R = `treePoset` and Souslin trees), the splitting posets F, the poset Q0 of `axioms-check-9.md` 7.

### 1.1 Cell 9, power T, power S, plain S (PROVED HERE, assembled from the library)
Ground: CH, 2^aleph1 = aleph3, a Souslin tree (`exists_ctm_ch_large_power`). Iterate with countable supports, length omega2, constant bookkeeping: F with the empty task cofinally often and Miller forcing cofinally often; for the S rows also R cofinally often.
This is the pattern of `axioms-check-5.md` 3.2 with Miller forcing in place of the promise poset.
- *Properness, aleph2-c.c.:* all iterands satisfy the isomorphism condition (F; Miller, used in `isPartner_miller`; `isPicIn_treePoset`). So c = aleph2, 2^aleph1 = aleph3.
- *cov(M) = aleph1, not Tr:* localisation. *non(M) > aleph1:* the stages F. *d > aleph1:* Miller reals.
- *s = b = aleph1:* the sets of intervals closed under shrinking are preserved by F and by Miller forcing (`CreatureModel/Iteration.lean`, header, and its use in `CreatureModel/Model.lean`); R adds no reals.
- *T:* F, Miller keep Souslin trees. *S:* a Souslin tree of the last model is in some V[G_eta], and the next R destroys it.
- *Plain rows:* the <omega2-closed collapse of 2^aleph1 to c (`Forcing/PowerCollapse`): no new subsets of omega1, so nothing else changes, E stays true, and Tr stays false (Lemma A).

### 1.2 Cell 11P, power S, plain S, Q T, Q S (PROVED HERE, relative to Q0)
These are the rows that `axioms-check-9.md` 7 calls EXPECTED. The one new ingredient is Q0. The facts about it that are used: proper, omega^omega-bounding, fusing in the sense of `PartitionTight.Fusing`, isomorphism condition, makes the ground reals meagre, keeps Souslin trees, localises. They are proved for the P1 poset in `axioms-5.md` 1 with the repairs of `axioms-check-9.md` 2. Statements below marked LEAN were read, not rebuilt.
- *Partition:* a fusing poset preserves the lines of the 12P partition (LEAN `preservesLines_of_fusing`), and so do posets that add no reals (LEAN `preservesLines_of_totallyProper`, `supplies_treePoset_preservesLines`) and the coding posets (LEAN `withCodes_preservesLines`, for any backdrop whose posets preserve lines). So Pa holds at the end.
- *Power S:* alternate Q0 with R over CH, diamond, 2^aleph1 = aleph3 (LEAN pattern `souslinFree_closedPartitionIn`). *Plain S:* collapse.
- *Q T:* `withCodes` with Q0 as backdrop. `IsBackdrop` asks for the isomorphism condition, bounding and small names; Q0 consists of reals. The Q-set is the one of `PartitionQSet/Uniformity.lean`, where wide trees are the backdrop and only bounding is used for it. *Q S:* add the tree stages (LEAN `supplies_tree_slalom`).
- In all four d = aleph1 (bounding), hence s = b = cov(M) = aleph1; non(M) > aleph1 by Q0; Tr fails by localisation: `codePoset_slalom`, Q0, trees, R.

### 1.3 What localisation cannot do
(Loc) implies cov(M) = aleph1 (the functions of a CH ground below b have aleph1 slaloms, and a Cohen real is in none). So it is useless for cells 1, 3, 5, 7, 8. The coding posets of cell 10 and random forcing do not localise.

## 2. Extending an automorphism step by step

### 2.1 The property
Let M satisfy CH, N an extension of M satisfying CH with the same omega1, A = P(omega) cap M, Phi an automorphism of A/fin. For x in N and a subalgebra D of P(omega) cap N, the *type* of x over D is the pair of ideals I0 = {d in D : d almost inside x}, I1 = {d in D : d cap x finite}. If Phi : D -> D' is an isomorphism mod fin, x -> z extends it to D(x) -> D'(z) iff z has the type Phi(I0), Phi(I1).

**Weakest form (W).** *For every countable extension Phi' : A(Y) -> A(Y') of Phi inside N and every x in N, the type of x over A(Y), moved by Phi', is realised in N; the same for the inverse.* By a recursion of length omega1, (W) gives an extension of Phi to N; conversely (W) for the restrictions of one extension is necessary for that extension.
(W) depends on Phi. A sufficient condition that does not mention Phi:

**(E).** (E1) *For every x in N, {a in A : a almost inside x} is generated mod fin by countably many sets.* (E2) *For every countable Y in N there is c in N Cohen over M[Y].*

**Lemma X (PROVED HERE).** Let N be as above, A any subalgebra of P(omega) cap N containing the finite sets, Phi an automorphism of A/fin. Suppose (E1) for A, and (E2'): for every countable set Y of reals of N there is c in N Cohen over a model containing A and Y. Then Phi extends to an automorphism of P(omega)^N/fin.
*Proof.* Back and forth of length omega1. At a step D is generated by A and countably many y's, similarly D'. Let x be in N. If y is an atom of a finite algebra generated by the y's, then a cap y is almost inside x iff a is almost inside x cup (omega minus y); by (E1) countably many sets g cap y generate these. There are countably many y, so I0, I1 are countably generated, and so are Phi(I0), Phi(I1): let p_n, q_n be increasing generating sequences of the images, p_n cap q_m finite.
Let M* contain A, the generators of D', and the sequences p, q. Take an increasing h : omega -> omega and e in 2^omega, jointly Cohen over M*. For j let n be least with j >= h(n) and j in p_n cup q_n; put j into z if j is in p_n minus q_n, not if j is in q_n minus p_n; if both hold or there is no such n, decide by e(j).
*p_n is almost inside z:* for large j in p_n the least index m is at most n, and j is not in q_m, as p_n cap q_m is finite. In the same way q_n cap z is finite.
*Nothing else:* let d in D' be in none of the p_n mod fin. Given a condition fixing h(0..l) and e below k, take j in d minus p_l, j > k, j >= h(l). If j is in q_l then j is outside z: let m be least with j >= h(m) and j in q_m; as p_m is inside p_l, j is not in p_m. Otherwise extend with h(l+1) > j and e(j) = 0. So d minus z is infinite. The same for the q's.
So z has the right type, and x -> z defines an extension, since (d cap x) cup (d' minus x) is finite iff d cap x is finite and d' is almost inside x. The inverse direction is the same. At limits nothing is needed. QED

### 2.2 The named forcings
| Forcing over M | (E1), (E2) | Consequence |
|---|---|---|
| Cohen, Add(omega, omega1) | both hold: the sets y_s = {j : s forces j in x}, s in the countable part used by the name, generate; proved in 2.3 | every Phi extends (for one Cohen real: Brian-Dow, read in an earlier round) |
| posets without new reals (Souslin trees, R) | nothing to do | Phi stays an automorphism |
| random | (E1) fails (`axioms-4.md`, Lemma G) | some Phi does not extend at all (Corollary N there) |
| Hechler | (E1) fails: for x = the region under the dominating real d, the trace is generated by all ground functions, and no countable set of them is cofinal | (W) not decided. This one type is harmless: the trace is {a : a meets each column finitely}, and is moved by Phi to the same thing for the columns Phi(C_n) |
| Laver, Mathias | (E1) fails: x = the region under the generic function | (W) not decided, and not needed: section 1 |
| Miller | (E2) fails: no Cohen reals. (E1) not examined | not needed: section 1, or section 3 |
| finite-support or countable-support limits | 2.3 for finite supports; for countable supports (E1) at cofinality omega is not proved, and it is false for the full-support product of omega Cohen posets | see 5.3 |

### 2.3 Theorem K (PROVED HERE)
**Theorem K.** Let V satisfy GCH. Let P be a finite-support iteration of length omega2 with iterand Add(omega, omega1) at the even stages, and at each odd stage a ccc poset of size at most aleph1 that adds no reals. Then Tr fails in V[G].
*Proof.* Let W_delta = V[G_delta]; CH holds there for delta < omega2, and all reals of V[G] are in some W_delta.
**(E1) between stages:** *if gamma < beta and x in W_beta, then {a in W_gamma : a almost inside x} is countably generated by sets of W_gamma.* Induction on beta. Odd steps add no reals. Even step beta = delta + 1: x has a name using a countable Q inside Add(omega, omega1). If s in G forces a minus m inside x, with a in W_delta, then a minus m is inside y_s = {j : s forces j in x}, y_s is in W_delta, and y_s is inside x. So countably many y_s generate the trace over W_delta; by the hypothesis each has a countably generated trace over W_gamma.
Cofinality omega1 (or more): x is in an earlier model. Cofinality omega: let beta_k increase to beta, gamma < beta_0. Let y_k = {j : the trivial condition of P_beta/G_(beta_k) forces j in x}, a set of W_(beta_k) inside x. If a in W_gamma is almost inside x, some p in G forces a minus m inside x; p is in P_(beta_k) for some k, and then a minus m is inside y_k. So the traces of the y_k together generate. QED (E1)

**The recursion.** For even delta let A_delta be the union of P(omega) cap W_gamma, gamma < delta, if delta is a limit, and P(omega) cap W_delta otherwise. We build automorphisms Phi_delta of P(omega) cap W_(delta+1), increasing with delta; the odd steps change nothing. Given their union Phi on A_delta: (E1) holds for A_delta and N = W_(delta+1), as A_delta is a union of at most countably many P(omega) cap W_gamma, or equals P(omega) cap W_delta (cofinality omega1).
(E2'): countably many reals of N use countably many coordinates of Add(omega, omega1), and another coordinate is Cohen over W_delta with them. By Lemma X Phi extends to Phi_delta. We start the back and forth with x = c_0, z = c_1, two Cohen coordinates: both have the trivial type over A_delta.
**Not trivial.** Let e in V[G] be a map of omega to omega; e is in W_delta for some even delta. Phi_delta(c_0) =* c_1, but c_1 is Cohen over W_delta[c_0], so c_1 is not e[c_0] mod finite. So e does not induce the union of the Phi_delta. QED

**Row: cell 8 plain S.** Use as odd iterands all Souslin trees, with bookkeeping (each is ccc without new reals). By "Cohen reals and Souslin trees" in `notes/forcing/universe-combinations.md` (Lean model `SouslinFree/Model.lean`; there each Cohen stage adds one real, and its arguments use only that Cohen forcing is locally countable): the first aleph1 Cohen reals stay nonmeagre, cov(M) = c = 2^aleph1 = aleph2, no Souslin tree and no uncountable Q-set. So Tr is false in cell 8 plain S.

## 3. P-points of character aleph1

**Theorem U (PROVED HERE).** If there is an ultrafilter U on omega with a base (U_xi : xi < omega1) decreasing mod finite, then Tr fails. (A published result of this kind (Baumgartner, through the survey arXiv 2201.11618) is quoted in `axioms.md`, PUBLISHED (not read). The proof here is self-contained.)
*Proof.* Let a_xi = omega minus U_xi, so a_xi is almost inside a_eta for xi < eta; we may assume a_(xi+1) minus a_xi infinite. The dual ideal J consists of the X almost inside some a_xi, and each X is in J or its complement is.
*Claim.* There are involutions e_xi of a_xi (onto a_xi, fixed points allowed) such that e_eta =* e_xi on a_xi for xi < eta, and e_(xi+1) moves every point of an infinite subset R'' of a_(xi+1) minus a_xi and fixes every point of another infinite subset R'.
Successor: e_(xi+1) is e_xi at the points j of a_xi with j and e_xi(j) both in a_(xi+1), a fixed-point-free involution on R'', and the identity elsewhere. Limit eta: let xi_n increase to eta, b_n = a_(xi_n) minus the union of the a_(xi_m), m < n. As e_(xi_n) =* e_(xi_m) on a_(xi_m), it maps b_n onto itself mod finite; so b'_n = {j in b_n : e_(xi_n)(j) in b_n} is cofinite in b_n and invariant.
Let e_eta be e_(xi_n) on b'_n cap a_eta, restricted to the points whose image is also in a_eta, and the identity elsewhere on a_eta. On a_(xi_n), which is almost covered by b'_0, ..., b'_n, it is =* e_(xi_n).
*Automorphism.* For X in J, X almost inside a_xi, let Phi(X) = e_xi[X cap a_xi]; mod finite this does not depend on xi. It is an automorphism of the ideal J/fin, of order 2. Every element of P(omega)/fin is in this ideal or is a complement of an element of it, so Phi extends uniquely to an automorphism, with Phi(omega minus X) = omega minus Phi(X).
*Not trivial.* Suppose e induces Phi. Then e =* e_xi on a_xi for all xi. Let F = {n : e(n) = n}. If F is in U, some U_xi is almost inside F; but e moves almost all points of R'', an infinite subset of U_xi. Otherwise some U_xi is almost disjoint from F, while e fixes almost all points of R', an infinite subset of U_xi. Contradiction. QED

**Consequence.** If a P-point with a base of size aleph1 of a CH model still generates an ultrafilter in the last model, Tr fails there. Miller forcing preserves P-points (LEAN `IsPPointIn.extend_miller`), so do countable-support iterations at limits (LEAN `IsPPointIn.csIter_limit`), and posets without new reals.

### 3.1 The coding posets of cell 10 preserve P-points (PROVED HERE, given the fusion step of the library)
Definition read (`RandomGuess/Tree.lean`, `IsCond`): trees T of sequences s with s(j) in 2^(k_j), k_j = (j+1)^2; a node is *big* if it has two successors; one light set S of the ground model contains, from some level on, the successors of all nodes that are not big and the missing successors of all big nodes; and there are demands at the points x_l (l < omega1). Every node is below a big node. Conditions are ordered by inclusion.
*Fusion step (F)* (headers of `CodeStep`, `CodeSelect`, `CodeGeneric`, `CodeFusion` read, not their proofs): for a suitable countable N and a suitable light S, one builds a condition below a given p in N by countably many steps. A state is a finite tree whose end nodes u v carry conditions in N with that stem. In a step an end node is given any stronger condition of N out of a set of conditions dense in N, then it is prolonged to a big node, and all its successors (except some that lie in S) become new end nodes, with the conditions restricted to them. The dense set may be chosen anew at each step.

**Proposition Q.** Let U be a P-point. If A' is a name of a subset of omega and p a condition, there are q <= p and B in U with q forcing B inside A' or B disjoint from A'.
*Proof.* An *interpretation* of A' at a condition r is a decreasing sequence r = r_0 >= r_1 >= ... with r_k deciding A' cap k; its value is the union of the decided parts. If some p' <= p has no r <= p' with an interpretation whose value is in U, replace p by p' and A' by its complement; now every r <= p has interpretations with value in U. Otherwise the r with an interpretation with value in U are dense below p. So in both cases we may assume density of such r.
Let N be as in (F), with U, A', p in N. Number the conditions of N; fix in N an interpretation, with value V_r in U, for each r in the dense set. Call the finite trees with conditions on their end nodes *states*. Fix one way to carry out each step of (F) from each state, ending with conditions that have interpretations.
Let phi : omega -> omega be increasing such that, for conditions r with number at most m: the member of the interpretation of r that decides A' cap m has number at most phi(m); and a step from a state all of whose conditions have numbers at most m, with at most m end nodes, gives a state with numbers and number of end nodes at most phi(m). There are finitely many such states.
As U is a P-point and N is countable, some B_0 in U is almost inside V_r for all r in N. Choose k_0 < k_1 < ... with k_(i+1) > phi(k_i) and B_0 minus k_(i+1) inside V_r for all r with number at most k_i. One of the six sets "union of the [k_i, k_(i+1)), i = c mod 6" is in U; renumbering we take c = 5. Let B be its intersection with B_0.
*Invariant* for i = 0 mod 6: all conditions r of the state, and the number of end nodes, are at most k_(i+3); each r decides A' cap k_i. Then B_0 minus k_(i+4) is inside V_r and B is empty on [k_i, k_(i+5)), so B minus k_i is inside V_r.
*Step.* Replace each r by the member of its interpretation deciding A' cap k_(i+6); it decides A' cap k_(i+6) = V_r cap k_(i+6), which contains B cap [k_i, k_(i+6)). The numbers are below k_(i+7). One step of (F) gives a state with numbers below k_(i+8). The invariant holds for i+6. In the end q forces B minus k_0 inside A'. QED

*The use of (F), checked against Lean (statements read, 02:45).* `exists_advance` (`CodeStep.lean`) gives one step for an arbitrary condition G of N, a node, a requirement K definable over N and dense below G, and the fixed set S. So G and K may depend on the state. S is fixed before phi is defined, so phi may be defined from S.
Not in Lean: `exists_fusion` is stated for a sequence of requirements fixed in advance, so a formal proof must repeat its recursion with requirements that depend on the state.

### 3.2 Cell 10, Q T and Q S: Tr false
Take the library's iteration (`RandomGuess/Final.lean`, `realised` rows of cell 10 with a Q-set): countable support over GCH, coding posets, Miller forcing, for S also Souslin trees. Let U in V be a P-point with a base decreasing mod finite of length omega1 (CH). It generates an ultrafilter at the end: successors by Proposition Q, `extend_miller`, or no new reals; limits by `csIter_limit`; "P-point" itself is preserved since the base of length omega1 is decreasing and countable sets of members have indices bounded below omega1. Theorem U refutes Tr. Values: those of the library's rows.

## 4. Theorem Z: finite supports with Shelah-Steprans towers

The automorphism here is not extended by back and forth; a generic permutation is added at club many stages. So any ccc iterand is allowed at the other stages. What has to be shown is that the tower posets keep the witnesses for b = aleph1 or s = aleph1.

### 4.1 The iteration
C is a club in omega2 with 0 in C, and omega2 minus C unbounded. For xi in C let xi+ be the next member of C. A tower: pairs (A_xi, F_xi), xi in C, A_xi an infinite subset of omega, F_xi a permutation of omega that maps [m,n) to itself for m < n in A_xi; for xi < eta A_eta is almost inside A_xi, and F_eta(B) =* F_xi(B) for **all reals B of V[G_(xi+)]** (block by block for almost all blocks of A_eta).
At eta in C, eta > 0, the iterand is Q(S_eta) (Shelah-Steprans, math/0011166, Definition 2.1, read): conditions (a, f, alpha, E): a finite stem with height k = max a in A_alpha, f a permutation of k respecting a, alpha in C cap eta, E a finite subalgebra of P(omega) (promises) inside the union of the V[G_(xi+)], xi in C cap eta. Extension: the stem grows by points of A_alpha, f permutes the new blocks such that f(B cap block) = F_alpha(B cap block) for B in E cap V[G_(alpha+)], alpha may grow if from the new stem on the blocks of A_alpha' and F_alpha' agree with alpha for these B, E may grow.
At the other coordinates ("free") there are ccc posets. (The change against the paper: B_xi = P(omega) cap V[G_(xi+)] in place of P(omega) cap V[G_xi].)

**Not Tr.** Let Phi(B) = F_xi(B) for B in V[G_(xi+)]. This is an automorphism (F_xi^(-1) gives the inverse: for y in V[G_(xi+)] the set F_xi^(-1)[y] is in V[G_(xi+)]). If psi induces Phi, psi is in V[G_xi] for some xi in C. By density (their Lemma 2.11, read; it only uses that the promises form a finite algebra) F_xi(n) differs from psi(n) for infinitely many n; so there is an infinite Z in V[G_(xi+1)] with F_xi[Z] cap psi[Z] empty. Z is in V[G_(xi+)], so Phi(Z) = F_xi[Z]. Contradiction. QED
**non(M) > aleph1.** For xi < eta in C, the reals B of V[G_(xi+)] satisfy F_eta(B cap I) = F_xi(B cap I) for almost all blocks I of A_eta. As F_eta differs from F_xi on infinitely many blocks (density again), this is a meagre set.

### 4.2 The merging lemma
P* is the dense set of conditions p where all coordinates in C cap supp(p) = {g_1 < ... < g_m} have actual stems of one height k, p(g_(i+1)) has index alpha = g_i, and a promise of p(g_j) that lies in V[G_(g_i +)], i < j, is also a promise of p(g_(i+1)) (their Lemmas 2.5, 2.6, read; the same proof with xi+ for xi).

**Lemma 4.1 (PROVED HERE).** Let eta in C be a limit of C, mu in C cap eta, V' = V[G_(mu+)]. Let r and p be in P*_(eta+1) over V', both with top coordinate eta and with chains starting at mu: {mu} < supp(r) below eta < supp(p) below eta. Let k be the height of p, n' >= k that of r, k, n' in A_mu. Suppose r(eta) has, above k, a stem that is legitimate for p at the level mu: its new points are in A_mu and its permutation g on [k,n') satisfies g(B cap I) = F_mu(B cap I) for its new blocks I and all level-mu promises B of p; and that p(eta) and r(eta) have the same stem up to k. Then p and r have a common extension.
*Proof.* First lengthen all stems of p to the height n' by adding the new points and the permutation g of r(eta), the same at every coordinate of the chain of p. This is an extension: at the first coordinate above mu it is the hypothesis; at the later ones the index is the previous coordinate of the chain, which now has the same g and the same new points, so the demand f(B cap I) = F_alpha(B cap I) holds trivially.
Now all stems have height n'. Let the merged chain be mu, supp(r) cap C, supp(p) cap C, eta. Give each coordinate gamma its own stem, as index the previous coordinate of the merged chain, and as promises all promises of r and p at coordinates <= gamma, all level-mu promises of both, and those promises of r(eta) and p(eta) that lie in V[G_(sigma+)] for some sigma < gamma of the merged chain. The free coordinates keep their conditions.
By induction this is a condition below both. The index of a coordinate changes only at the first coordinate of p (from mu to the last coordinate of r) and at eta (for r(eta), from the last coordinate of r to that of p). In both cases the coordinates that are passed carry the promises B in question, so along the merged chain F_sigma(B cap I) agrees with F_(sigma-)(B cap I) for all blocks above n', and the new A_sigma is inside A_(sigma-) above n'. QED

The same for finitely many p's with successive supports, each with the same hypothesis.
**ccc.** By induction on the length. At eta with a largest element theta of C cap eta: conditions with index theta (dense) and the same stem are compatible, so Q is sigma-centred. Cofinality omega: countably many indices, the same. Cofinality omega1: given p_xi in P*, thin to one height k, one top stem, a Delta-system with root below mu in C, successive supports above mu; add mu to the chains (their p<mu>, with the level-mu promises). By ccc of P_(mu+) uncountably many are in G_(mu+). Apply Lemma 4.1 with n' = k. QED

### 4.3 What is preserved
Let L be a set of labels: finite sequences from a fixed set X of reals, with the product topology (countable base). Let w = (w_xi : xi < omega1) be reals and N(l,M) sets of reals, decreasing in M; l ranges over any index set. For Y inside omega1 x L, unbounded in omega1:
**(Pr)** *there are (zeta,y) in Y and l such that for every neighbourhood O of y, every M and every gamma < omega1 there is (xi,y') in Y with xi > gamma, y' in O, w_xi in N(l,M).*
w *has (Pr)* in a model if (Pr) holds for all such Y in it.

**Theorem Z (PROVED HERE).** Suppose w has (Pr) in V[G_beta], and each free iterand from beta on keeps (Pr). Then w has (Pr) in V[G_alpha] for all alpha >= beta.
*Proof.* Induction on alpha. Let q force that Y' is a name of an unbounded Y. In each case we find p_xi <= q and (e_xi, y_xi), e_xi strictly increasing, with p_xi forcing (e_xi, y_xi) in Y'. We look for q* <= q forcing one member (e_zeta, y_zeta) into Y' and an l such that for r <= q*, O, M, gamma some p_xi with e_xi > gamma, y_xi in O, w at e_xi in N(l,M) is compatible with r. That suffices.
*(a) Limits.* Cofinality omega: uncountably many p_xi are in one P_(alpha_n); work in V[G_(alpha_n)] with the xi with p_xi in G. Cofinality omega1: Delta-system with root below some gamma_0 and successive supports; in V[G_(gamma_0)] apply (Pr) to the (e_xi,y_xi) with p_xi|gamma_0 in G; q* = p_zeta. Given r, choose xi with support beyond that of r. Cofinality omega2: Y is in an earlier model.
*(b) Q(S_eta), C cap eta with largest element theta.* Work in V[G_eta], which contains all promises (they are allowed: reals of V[G_(theta+)] = V[G_eta] when theta+ = eta). Thin out: one stem (a,f) of height k, index theta, E_xi given by a map h_xi : omega -> n. Apply (Pr) to Y = {(e_xi,y_xi)}: we get zeta, l. For O, M, gamma let K(O,M,gamma) be the closure in n^omega of the h_xi with e_xi > gamma, y_xi in O, w in N(l,M). These are nonempty, compact and directed downwards. Let h* be in all of them.
Let q* be the common extension of p_zeta with (a,f,theta,h*). Let r <= q* have height n'. Choose xi for O, M, gamma with h_xi = h* below n'. The stem of r is legitimate for h*, hence for h_xi, so r and p_xi are compatible.
*(c) Cofinality omega.* Conditions with their promises lie in V[G_(theta+)] for some theta in a cofinal sequence. Going back to names, for uncountably many xi the condition s_xi in P_eta that decides p_xi, and p_xi itself, belong to one theta; so in V[G_(theta'+)], theta' >= theta in the sequence, there is an uncountable set of xi with (e_xi,y_xi,h_xi) known, and h* is found there. So h* is an allowed promise. The rest is as in (b).
*(d) Cofinality omega1.* Work with P_(eta+1). Thin out p_xi in P* as in the proof of ccc, with mu. In V' = V[G_(mu+)] the set of xi with p_xi|mu+ in G is uncountable; let h_xi be the level-mu promises of p_xi. (Pr) holds in V'; find zeta, l, h* as in (b). Let q0 have top coordinate (a,f,mu,h*) and otherwise the trivial condition, and let q* be a common extension of q0 and p_zeta (Lemma 4.1 with n' = k). Given r <= q*, r in P* with height n', its top stem is legitimate above k for h* with respect to F_mu. Choose xi with support beyond supp(r) below eta, h_xi = h* below n', and the demands O, M, gamma. By Lemma 4.1 p_xi and r are compatible. QED

**Lemma 4.2 (free iterands that keep (Pr); PROVED HERE).** (i) Countable posets: one condition works for uncountably many xi. (ii) *Q-set posets for X:* conditions (u,e), u a finite set of requirements [s] inside U_n, e a finite set of requirements x not in U_n, x in X minus Y0, consistent. Thin to one u and one pattern of the n's in e; put the points z_xi of e_xi into the label. (Pr) gives zeta, l; q* = p_zeta. If r <= p_zeta, its finitely many [s] miss the points of z_zeta at the same n, so they miss the points of all z in a neighbourhood O' of z_zeta. Take xi for O x O', M, gamma: then r and p_xi are compatible.
(iii) *Posets that add no reals and keep omega1*, if the index set of l is countable. For Y in the extension let H_gamma be the set of (l,M,O) (O basic) such that no (xi,y') in Y with xi > gamma, y' in O has w_xi in N(l,M). H_gamma increases with gamma and is constant, = H, from some gamma_0 on. H is a real, hence in the ground model. If (Pr) fails for Y, every (zeta,y) in Y has for each l some (l,M,O) in H with y in O. Let Y* be the set of all (xi,y), xi > gamma_0, with this property and with w_xi not in N(l,M) whenever (l,M,O) in H, y in O. Y* is in the ground model and contains almost all of Y, so (Pr) holds for it: we get (zeta,y), l; take (l,M,O) in H with y in O; some (xi,y') in Y* has y' in O, w_xi in N(l,M). Contradiction. QED

### 4.4 Cell 7
Take a Cohen real a_xi in 2^omega for each xi < omega1 (added at the first free coordinates). N_i(l,M) = {a : a is constantly i on [l,M)}, i = 0, 1.
*(Pr) after adding them, with labels from the ground model or countably many added ones:* for Y and conditions p_xi forcing (e_xi,y_xi) in Y, thin to a Delta-system with a fixed root condition and with p_xi(e_xi) of one length l. (L is second countable, so all but countably many y_xi are limits of uncountably many others; take such a zeta.) Given r <= p_zeta and O, M, gamma, pick xi beyond with y_xi in O and extend a at e_xi by i on [l,M). QED
*(Pr) for N_0 and N_1 gives s = aleph1:* if x is infinite and split by no a_xi, then for some i, m and uncountably many xi, x minus m is inside {j : a_xi(j) = i}. Take l from (Pr) for N_(1-i) and M beyond an element of x above l and m. Contradiction.
*(Pr) gives b = aleph1:* let g_xi(j) be the least j' > j with a_xi(j') not equal to a_xi(j). If g bounds uncountably many g_xi beyond m, take l from (Pr) for N_0, l' = max(l,m), M > g(l') + 1, M > l': some a_xi is constant on [l',M), so g_xi(l') >= M > g(l'). Contradiction.
cov(M) = c by the Cohen reals, non(M) = c by 4.1, so d = c.
- **Power T:** ground CH, 2^aleph1 = aleph3, a Souslin tree T0; free coordinates Cohen. T0 stays Souslin: let b0 be a branch generic over V. In V[b0] there are the same reals and the same countable sets of ground sets, so P is the same iteration there (names of reals are countable), and by 4.2 it is ccc in V[b0]. So P x T0 is ccc. **Plain T:** collapse as in 1.1.
- **Q T, Q S:** ground GCH with T0, X the set of reals of the ground; free coordinates Cohen, the Q-set posets for all subsets of X, and for S all Souslin trees (Lemma 4.2; the index set of l is omega). For T: the Q-set posets are sigma-centred, so the argument for T0 applies.
- **Plain S:** ground GCH, free coordinates Cohen and all Souslin trees. No uncountable Q-set: let {x_xi : xi < omega1} be a set of reals of a stage V[G_beta]. By CH there choose an uncountable A inside omega1 such that each closed set of V[G_beta] that contains x_xi for uncountably many xi contains x_zeta for some zeta not in A.
  Let the property be (Pr) without labels, w = (x_xi : xi in A), l ranging over omega1 minus A, N(l,M) = the 2^(-M)-ball at x_l. It says: for uncountable B inside A some x_zeta, zeta not in A, is a limit of each tail of {x_xi : xi in B}. In V[G_beta] this holds: the closures of the tails are eventually constant. Theorem Z applies; (iii) of Lemma 4.2 needs another argument, as the index set is uncountable: if B is new, let K be the eventual closure of its tails, coded in the ground model; {xi in A : x_xi in K} contains almost all of B, so K contains some x_zeta, zeta not in A.
  At the end, if {x_xi : xi in A} were a relative F_sigma set in {x_xi}, one of the closed sets would contain uncountably many of its points and hence some x_zeta, zeta not in A.

### 4.5 Cell 3
Here s > aleph1. Take w = (c_xi : xi < omega1) in omega^omega, increasing mod finite and unbounded, and N(l,M) = {c : c(j) >= M for some j <= l}. (Pr) without labels gives b = aleph1 directly.
**Lemma 4.3 (PROVED HERE).** For such an increasing family, (Pr) in a model N with labels from X is equivalent to `LabelledUnbounded` of `Forcing/CanjarQSet/Labelled.lean` in N.
*Proof of the direction needed (<=).* Suppose (Pr) fails for Y. Let H_gamma be the set of (l,(M,O)) such that no (xi,y') in Y with xi > gamma, y' in O has c_xi(l) >= M. It is eventually constant, = H. For (zeta,y) in Y and each l there is (l,(M,O)) in H with y in O; so the relation of H at the label y is total. `LabelledUnbounded` gives rho such that for all these y the function c_rho, hence each c_xi with xi >= rho, is infinitely often above the relation at y. Take (xi,y) in Y with xi > rho and beyond the point where H_gamma is constant: c_xi(l) >= M for some (l,(M,O)) in H, y in O. Contradiction. QED
The converse is the implication LabelledUnbounded => CatchesLabelled => LabelledUnbounded of the library (`catches`, `of_catches`), with (Pr) => CatchesLabelled obvious.
**The ultrafilter posets.** Under CH, if the family is `LabelledUnbounded` in a stage model there is a preserving ultrafilter U, and the poset of (s,A), A in U, keeps `LabelledUnbounded` (LEAN: `In.exists_preserving`, `LabelledStage.keep`, `unbounded_succ`; statements read). It is sigma-centred and adds an unsplit set. So it is a free iterand that keeps (Pr).
- **Q T, Q S:** the ground and the family of `CanjarQSet/Ground.lean`; free coordinates Cohen, the ultrafilter posets, Q-set posets for X, for S all Souslin trees. Values: s = c by the ultrafilter posets, cov(M), non(M) as in 4.4, b = aleph1.
- **Power T:** ground CH, 2^aleph1 = aleph3, T0; no labels; free coordinates Cohen and ultrafilter posets (size aleph1 under CH, sigma-centred, so T0 is kept). **Plain T:** collapse.

## 5. Where the methods stop (unfinished work)

### 5.1 Cell 3 plain S
Without a Q-set and without 2^aleph1 > c one must kill Q-sets by the property with A of 4.4. Theorem Z keeps it through the towers. Missing: an ultrafilter poset that keeps it.
*Attempt.* For p_xi = (s,D_xi), xi in B, the cluster set K of the pairs (D_xi,x_xi) is closed, and one needs zeta not in A and D in U with every finite t inside D contained in some E with (E,x_zeta) in K. For a fixed D the set of x with this property is closed; so if it contains uncountably many x_xi, xi in A, it contains some x_zeta, zeta not in A. But the D_xi differ with xi.
*Second attempt.* Fix K at the stage. If some zeta not in A and some (E,x_zeta) in K have E cap D_alpha infinite (D_alpha the tower built so far), put E cap D_alpha into U: the task is done. Otherwise Z = {x : some (E,x) in K has E cap D_alpha infinite} misses all x_zeta, zeta not in A. Z is analytic, not closed. If one function f bounds the growth of E_xi cap D_alpha for uncountably many xi in A, the corresponding part of Z is compact and (A) gives a zeta: contradiction.
So the bad case is that of witnesses with unbounded growth. One could ask (A) for all analytic sets instead of closed ones: such an A exists at a CH stage, and Cohen forcing and posets without new reals keep it, but at limits of cofinality omega the set of x forced into an analytic set by the tail is no longer analytic, and I have no proof there.
*Next:* choose D in D_alpha that makes all but countably many growths bounded, as the library does for unbounded relations in `exists_promises`; or a recursion of length omega1 as for `Preserving`, with one task (K,A) at each step: either a D for some zeta not in A, or a promise that excludes all but countably many xi in A.

### 5.2 Cell 5 (all six rows), cell 1 Q T, Q S: Hechler forcing together with towers
A dominating real destroys (Pr) for runs. The weaker property needed is about splitting only:
**(T3)** *for each compact hereditary K inside P(omega) such that no omega minus j is a union of two members of K, all but countably many a_xi and their complements are outside K.* (With K = {A : A cap x = empty} it says that late a_xi split x.)
**Proposition (PROVED HERE).** Q(S_eta) keeps (T3) if C cap eta has a largest element. *Proof.* Fix a stem and the number n of classes; let K' be the set of A such that some condition with these data forces A in the named K. It is hereditary; it is compact, since for A cap j in K' for all j a cluster point of the conditions forces A in K; if omega minus j were a union of two members of K', the two conditions would be compatible and force this for K. So late a_xi are not in the countably many K'. QED
At cofinality omega a cluster point need not be an allowed promise; with a dominating real over the earlier reals one can define (A_eta,F_eta) without forcing. Cofinality omega1 was not carried out.
*Hechler forcing.* K_t = {A : some condition with stem t forces A in K} is hereditary and has no two members covering a tail, but it is not compact. Its closure can cover. With the usual rank argument the step goes through at a node t if for every j infinitely many successors t^m decide that some finite part of omega minus j is not covered.
It stops at nodes where the least j that works grows along the path. Example of such a name: triangles {i, y_i, z_i} with i small and y_i, z_i given by the generic; in that example (T3) can be shown by treating the finite trace of a_xi first, but I found no general argument.
If b > aleph1 holds in the stage model the step is trivial (uncountably many conditions have a common lower bound), but all stage models satisfy CH. *Next:* prove that Hechler forcing keeps (T3) for the family of Cohen reals over the first model, or find a name that refutes it. For cell 1 the same question arises for the library's property of the narrow sequence.

### 5.3 Cell 8, Q T, Q S and power S
non(M) = aleph1 excludes towers (4.1), so the automorphism must be extended through each iterand.
- *Q rows.* The Q-set poset for Y inside X violates (E1). Example: for the first open set U_0 let x be the set of basic s not put into U_0. The trace of x contains the branches b_y = {s : y in [s]} for all y in X with a requirement available, uncountably many almost disjoint sets. In general the trace of a name is generated by sets X_K(y) = {j : y in K_j}, y a finite tuple from X, (K_j) a sequence of closed sets of the stage model. So Phi would have to satisfy: for each (K_j) there is (K'_j) with Phi(X_K(y)) =* X_K'(y) for all y in question.
  A trivial Phi has this; I do not see how to keep it in the back and forth, which has countably much freedom at a time. *Next:* build Phi together with a map K -> K', by a back and forth for the algebra of the functions y -> X_K(y).
- *Power S.* The library uses countable supports with Cohen forcing and R. The steps are fine (2.2). At limits of cofinality omega the proof of (E1) breaks: a condition with infinite support can force a inside x, and the sets y_k of 2.3 do not suffice.
  *(E1) is false for the full-support product of omega Cohen posets (PROVED HERE).* Let x = {(n,j) : c_n(j) = 1}, R_h = {(n,j) : j < h(n)}. For each h in M the conditions deciding all c_n below h(n) are dense, so x cap R_h is in M, and it is in the trace of x. A member of the trace has finite columns (a Cohen real contains no infinite ground set), so it is inside some R_h, h in M.
  Given countably many members, their h's are covered by a countable set of M (the product is proper), so one h in M dominates them; by density x contains infinitely many points of R_(h + id) minus R_h, so x cap R_(h + id) is not almost inside any of them. QED
  This does not settle the *iteration*: there p(n) is a name, and conditions deciding all c_n below h(n) in M are not dense. *Attempt:* let the first Cohen real choose the steps of the fusion that decides x, so that a inside x must be forced by one of countably many conditions. It stops because the condition needed at a step may have to decide the digits of the first real that make the choice. Finite supports are impossible, as aleph3 trees must be killed and R is not ccc. *Next:* decide (E1) for the countable-support iteration of length omega of Cohen forcing; if it fails, see whether the types that occur can still be transported (W).
- *Power S of cells 3, 7 (and 5, 1):* the same obstacle for Theorem Z: towers with countable supports are not defined.

### 5.4 Cells 6 and 2
Cell 6 non-Q rows are random models: the question of `axioms-4.md` 4 with the referee's sharper form (does a non-identity automorphism fix all ground sets?). For cell 6 Q rows and cell 2 no model of the cell is known, whatever Tr is.

### 5.5 Status
The rows of 5.1 to 5.4 are unfinished work. The attempts on them in this round shared the time below and had less than 30 minutes per row; no literature search was made. None is proposed as an open problem.

## Log (UTC, 23 December 2026, from `date`)
- 02:15:48-02:22:22 list of rows; reading the library and Shelah-Steprans; start of Theorem Z.
- 02:22:22-02:31:25 Theorem Z, labels, (T3), Hechler forcing (4, 5.2).
- 02:31:40-02:33:26 localisation: cells 9 and 11P (1).
- 02:33:32-02:37:14 Theorem K, Theorem U, coding posets (2, 3).
- 02:38:02-02:41:00 writing; the first proof of Theorem U was wrong (it used omega x 2) and was replaced.
- 02:41:05-02:42:36 repairs from `axioms-check-7.md`, `axioms-check-9.md`; yaml and checkers. Not counted for this question.
- 02:45:05-02:45:38 Lean statements of the fusion step; (E1) for full supports (3.1, 5.3).
- 02:45:43-02:46:43 ultrafilter posets and property (A) (5.1, second attempt).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
