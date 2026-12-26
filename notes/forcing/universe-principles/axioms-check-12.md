# Hostile check of `axioms-6.md`, methods 1 to 3, and of P2 in `axioms-check-9.md`, 5.1 and 5.6

Labels: LEAN = declaration found in the library (statement read, not rebuilt; "proof read" is said where it applies); PROVED = proof given here; STANDARD = textbook fact.
Tr is `UniverseProperty.Tr`: every self-homeomorphism of `BetaNatRemainder` satisfies `IsTrivialBetaNatAutohomeo`, i.e. is induced by a bijection between two cofinite sets. Method 4 was not examined.

## 0. Errors first, and verdicts

**E1 (`axioms-6.md` 3.1, Proposition Q; a real gap).** The step "Replace each r by the member of its interpretation deciding A' cap k_(i+6)", followed by one application of (F), does not work. The end nodes of a state must stay connected to the root by strings of the light set S, which is fixed in advance.
The member r_k has a longer stem, and the strings between the old end node and that stem need not be in S. (F) only chooses S-compatible conditions out of an infinite *sequence* of candidates (`Catches`); LEAN `exists_advance` (proof read) needs its requirement K dense below **every node** of G. "Decides A' cap k as V_r cap k" is not dense below r:
a stronger condition can decide A' cap k differently. So the sentence "G and K may depend on the state", though true, does not give the step. *Repair:* section 3.3, in full: interpretations along the walk of a state, and a step in which the end nodes and all their successors are prolonged simultaneously. The proposition is true.

**E2 (`axioms-6.md` 3, Theorem U).** U must be assumed **nonprincipal**. As printed, a constant sequence {0} is a "base decreasing mod finite" of a principal ultrafilter; the statement would then say that Tr fails in ZFC, which it does not (OCA and MA). In the proof the assumption is used in "we may assume a_(xi+1) minus a_xi infinite". With this word the theorem and its proof are correct.

**E3 (`axioms-check-9.md` 5.1 and 5.3).** Conditions of P^S are treated as reals ("for every countable transitive M containing p~"), and (*) is stated for every G whose g_S has p~ in its filter. A condition of P^S is a sequence of names, which need not be hereditarily countable, and "p~ forces g_S to be generic over Nb" says nothing about a g_S that is not P^S-generic over V.
*Repair:* section 4.1. The conditions built in Lemma C are coded by reals, are dense, and work pointwise. After this 5.1 to 5.6 are correct.

**E4 (`axioms-6.md` 2.3).** The recursion must be definable in the ground model, otherwise Phi_gamma for gamma < delta need not be available in W_(delta+1) when delta has cofinality omega1 or omega, and "Phi an automorphism of A/fin *in N*" is used in Lemma X (the images of the countably many generators must be a sequence of N). *Repair:* one sentence, section 2.

**E5 (`axioms-6.md` 1.2).** "Q0 is fusing in the sense of `PartitionTight.Fusing`" is not what `axioms-check-9.md` 2.2 proves. The Lean structure asks more: each <=_n is transitive; the fusion q satisfies q <=_n p_n, not only q <= p_n; the finitely many pieces are functions of an index. All three hold: section 1.2.

| Item | Verdict |
|---|---|
| (1) cell 9 power T, power S, plain S | **CORRECT** |
| (1) cell 11P power S, plain S, Q T, Q S | **CORRECT AFTER REPAIR** (E5, repaired in 1.2) |
| (2) Lemma X | **CORRECT** |
| (2) Theorem K, cell 8 plain S | **CORRECT AFTER REPAIR** (E4, one sentence) |
| (3) Theorem U (ZFC) | **CORRECT AFTER REPAIR** (E2, one word) |
| (3) Proposition Q, as proved | GAP (E1) |
| (3) Proposition Q, with the proof of 3.3; cell 10 Q T and Q S | **CORRECT AFTER REPAIR** |
| P2: `axioms-check-9.md` 5.1 | **CORRECT AFTER REPAIR** (E3) |
| P2: 5.6 | **CORRECT** (given 5.1 to 5.5 with E3) |
| P2: cell 11P power T and plain T, Tr true | **CORRECT AFTER REPAIR**, from an inaccessible |

All claimed values (13 per row) were compared by a script with the entries of `values-axioms.yaml`: no wrong value. The two P2 entries do not list Z; ~Z follows from ~Hu.

## 1. Method 1: localisation

**Independent argument.** Let W be an extension of a CH model V with the same omega1, and let each h in W with h <= b lie everywhere in a slalom of V of width w, where 2^(2^(k w)) <= b eventually for all k. V has only aleph1 slaloms, so W satisfies `SetTheory.OneBoundLocalization`, and LEAN `exists_not_isTrivial_of_oneBoundLocalization` refutes Tr. It is enough that every iterand is proper and localises for the class (`widths`, `Bound`): LEAN `CreatureQSet.localizesIn_iteration`.
The slalom property (width any function tending to infinity) implies this for every class: LEAN `localizesIn_of_slalom`. So iterands of the two kinds can be mixed.

### 1.1 Cell 9
Iterands, each cofinally often: F (splitting poset, empty task), Miller forcing, and R (`treePoset`) for the S rows.
- Proper, isomorphism condition: LEAN for all three (`isPartner_miller`, `isPartner_trees`, and for F the iteration of `JointProfiles/SplittingTree.lean`).
- Localisation: F by its own theorem; Miller by the Laver property; R by `slalom_of_totallyProper`.
- s = b = aleph1: `csIter_bounding_splitting` needs that each iterand preserves the interval rows. F gives bounding extensions, which suffices (`CreatureModel/LocalTests.lean`); Miller: `isPartner_miller`; R adds no reals.
- The library already has the plain T row with OneBoundLocalization (`exists_splitting_tree_localization`), and the alternation with R in `SplittingNoPartition.lean`. The present rows are recombinations of these.
- S rows: a Souslin tree of the last model has size aleph1, lies in some V[G_eta] and is Souslin there; a later R destroys it. T rows: F and Miller preserve Souslin trees.
- Plain rows from power rows: `exists_withTree_of_power`, `exists_withoutTree_of_power`; no new subsets of omega1, so OneBoundLocalization stays (`SameReals.oneBoundLocalizationIn`).

| BN | X | D | C | Hu | Me | R | M | E | Z | Co | O | Pa |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F | power T, plain F | T | F | F | T | F | T | T | F | F | S: T, T: F | F |

Reasons: c = aleph2; 2^aleph1 = aleph3 or, after the collapse, c; s = aleph1; t <= b = aleph1; Miller reals; localisation gives cov(M) = aleph1 (a Cohen real is in no ground slalom); F makes the ground reals meagre; power: a Q-set of size aleph1 gives 2^aleph1 <= c, and the collapse adds no subsets of omega1 and no reals; b = aleph1 refutes Z and Co; d > aleph1 refutes Pa. All agree.

### 1.2 Cell 11P
**Q0 satisfies `PartitionTight.Fusing` (PROVED).** Notation of `axioms-check-9.md` 2.2: L_n(T) is the least level from which the norms of T are >= n+2; S <=_n T iff S is in T, has the same nodes up to level L_n(T), and has norms >= n+1 from this level on.
- *trans.* Let S <=_n T <=_n U. T equals U up to level L_n(U). If L_n(U) > 0, U has a node of level L_n(U) - 1 of norm < n+2, and so has T; hence L_n(T) >= L_n(U). So S, T, U have the same nodes up to L_n(U). For levels in [L_n(U), L_n(T)) the successor sets of S are those of T, of norm >= n+1; from L_n(T) on the norms of S are >= n+1.
- *fuse.* Let p_(m+1) <=_m p_m and l_m = L_m(p_m). By the argument above L_(m+1)(p_(m+1)) >= L_m(p_(m+1)) >= l_m, so l_m is increasing; it is unbounded, since at a fixed level norms are bounded (finitely many nodes) but would be >= m+1 for all m. Let q be the intersection. Up to level l_(m+1) it equals p_(m+1). So at levels in [l_m, l_(m+1)) its norms are those of p_(m+1), >= m+1. Hence q is a condition and q <=_m p_m for every m.
- *fin, func.* For D open and dense below p, Lemma 1 there gives q <=_n p and a level L with q_t in D for all t of level L. Take I = the finite sequences and K = {(t,(q_t,q))}: a function of (t,q), and the q_t, t of level L, are predense below q.
- *refl, le* are clear, and L, K, I are definable from the parameters of Q0, as `preservesLines_of_fusing` asks.

So LEAN `preservesLines_of_fusing` applies: Q0 preserves the lines of the partition built from CH. I also reread Lemma 1, Lemma 2 and "Meagre" of `axioms-check-9.md` 2.2 and found no error.

*S rows.* Q0 alternated with R: `souslinFree_closedPartitionIn` takes an iterand with the isomorphism condition that preserves lines. LEAN template: `realised_noSouslin_partition_uniformity` (`PartitionTight/SouslinFreeWide.lean`, proof read), with Q0 for wide trees. Ground: CH, 2^aleph1 = aleph3; then the collapse.
*Q rows.* LEAN template: `PartitionQSet/Uniformity.lean` (both proofs read). The backdrop enters only through `IsBackdrop` (isomorphism condition, bounding, small names), preservation of lines, preservation of Souslin trees, and `makesMeagre` at stages without a task. Q0 has all of them; its conditions are reals, so names are small. `withCodes_last_model` gives the Q-set, c = 2^aleph1 = aleph2 and d = aleph1 for any backdrop. Localisation: `codePoset_slalom`, `supplies_tree_slalom`, Lemma 2.

| BN | X | D | C | Hu | Me | R | M | E | Z | Co | O | Pa |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F | power T, else F | T | F | F | F | F | T | Q: F, else T | F | F | S: T, T: F | T |

d = aleph1 gives D, ~C, ~Hu, ~Me, ~R, ~Z, ~Co. All agree. The rows depend on Q0, which is not in Lean; `kind: paper` is right.

## 2. Method 2: cell 8 plain S

**Lemma X.** I proved it again before comparing. The only delicate point is that z has *no more* traces than x. If d is in D' and d minus p_l is infinite for all l, then beyond any finite part of (h,e) there is j in d minus p_l with j >= h(l); if j is in q_l the rule already keeps j out of z, as the least relevant index m <= l has j not in p_m (p increasing); otherwise h(l+1) > j and e(j) = 0 do it. So d minus z is infinite.
Two conventions should be said: p_n and q_n are truly increasing (replace them by finite unions), and h, e are given by one Cohen real over the model that contains p, q and the generators.

**(E1).** Checked at successor, cofinality omega and cofinality omega1. At cofinality omega the sets y_k are in W_(beta_k), and a condition of a finite-support limit is in some P_(beta_k); this is where finite supports are used. For A_delta with cf(delta) = omega the trace is a countable union of countably generated traces, each generated by members of A_delta. Correct.

**Repair of the recursion (E4).** Fix in V a well-order of a set of names large enough for all steps, and at each step take the first name of an extension. Then Phi_delta is definable from G_(delta+1) and this order, and the sequence of the Phi_gamma, gamma < delta, is in W_delta (as delta < omega2 and names of its members have size aleph1). So the union on A_delta and the images of its countable sequences are in W_(delta+1). Start: the identity on A_0.

**Not trivial.** Correct: the types of c_0 and of c_1 over A_delta are both trivial. If c_1 were e[c_0] mod finite with e in W_delta, c_1 would be in W_delta[c_0].

**Values.** Add(omega, omega1) is a chain of omega1 Cohen steps, so the model is of the kind "Cohen reals and Souslin trees" (LEAN `SouslinFree/Model.lean`).
- *non(M) = aleph1:* let c_xi, xi < omega1, be the first Cohen reals. "Each closed nowhere dense set contains only countably many c_xi" passes through Cohen steps (a name of such a set gives countably many ground sets), through steps without new reals, and through limits: at cofinality omega, if uncountably many c_xi are forced into C by conditions of one P_(beta_k), the closure of these points is a set of the k-th model inside C, so nowhere dense and with uncountably many c_xi.
- *cov(M) = aleph2 = c:* Cohen reals at cofinally many stages. So d > aleph1. b <= non(M) = aleph1, s <= non(M) = aleph1, t <= b.
- *No uncountable Q-set (PROVED):* let X = {x_i : i < omega1} be in W_delta, delta even, and let A = {i : a_i = 1}, where a_i, i < omega1, are the first digits of the Cohen reals added at stage delta. Consider, for a model W' between W_(delta+1) and V[G]:
  (N) if F is a closed set coded in W' and {i : x_i in F} is a subset of A, then {i : x_i in F} is countable.
  In W_(delta+1): F depends on countably many of the coordinates, and the other a_i are generic over W_delta with these; so if uncountably many x_i are in F, one of them has a_i = 0. *Cohen step:* let s force that F is as in (N) and uncountable. For uncountably many i some condition below s forces x_i in F; as the forcing is locally countable (F has a name in a countable part), one t <= s does it for uncountably many i, and {y : t forces y in F} contradicts (N) in the earlier model. *Steps without new reals:* clear. *Limits of cofinality omega:* for uncountably many i the condition in G that forces x_i in F is in one P_(beta_k); take {y : the trivial condition of the tail forces y in F}. *Larger cofinality:* no new reals.
  If X cap (union of F_n) = {x_i : i in A} in V[G], one F_n contains x_i for uncountably many i in A and for no other i, against (N).
- 2^aleph1 = aleph2 by counting names over GCH; no Souslin tree by the bookkeeping.

| BN | X | D | C | Hu | Me | R | M | E | Z | Co | O | Pa |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F | F | T | F | F | T | T | F | T | F | F | T | F |

All agree with cell 8 plain S (Z fails as b = aleph1; Co fails as t = aleph1; Pa fails as d > aleph1).

## 3. Method 3: cell 10, Q T and Q S

### 3.1 Theorem U, with the word "nonprincipal"
**Statement.** If a nonprincipal ultrafilter U on omega has a base (U_xi : xi < omega1) decreasing mod finite, then Tr fails.
Independent proof, in the form that suits Lean. Let a_xi = omega minus U_xi. No U_xi is a pseudo-intersection of the base: otherwise all subsets of U_xi would be decided mod finite. So, thinning the sequence, a_(xi+1) minus a_xi is infinite. Construct involutions pi_xi of omega such that pi_xi is the identity outside a_xi, pi_xi[a_xi] = a_xi, pi_eta =* pi_xi on a_xi for xi < eta, and pi_(xi+1) moves infinitely many and fixes infinitely many points of a_(xi+1) minus a_xi. Successor and limit steps as in the manuscript; I checked:
- successor: only finitely many j in a_xi have j or pi_xi(j) outside a_(xi+1); R'' is chosen in a_(xi+1) minus a_xi, so nothing is defined twice;
- limit: the b'_n are pairwise disjoint and pi_(xi_n)-invariant, their union contains each a_(xi_n) mod finite, and restricting to a_eta loses only finitely many points *in each* a_(xi_n). The union of these finite losses can be infinite, but coherence with each single pi_(xi_n) is all that is needed; a_xi for xi < eta is almost inside some a_(xi_n).

For every X there is xi with pi_eta^(-1)[X] =* pi_xi^(-1)[X] for all eta >= xi: if X is almost inside a_xi, by coherence; otherwise its complement is, and preimages commute with complements. So the pi_xi converge to an autohomeomorphism h of the remainder, with X in h(u) iff pi_xi^(-1)[X] in u for large xi.
*Not trivial.* Let g : omega -> omega induce h. For u containing a_xi we get h(u) = pi_xi(u) = g(u), so pi_xi g (u) = u and {x : pi_xi(g(x)) = x} is in u. As u was arbitrary, g =* pi_xi on a_xi. Let F = {x : g(x) = x}. If F is in U, take xi with U_xi almost inside F: almost all points of a_(xi+1) minus a_xi are in F, so are fixed by pi_(xi+1), a contradiction. If F is not in U, take xi with U_xi almost disjoint from F: almost all these points are moved, a contradiction. QED

### 3.2 What the library gives
*Conditions* (`RandomGuess/Tree.lean`): a node is big if it has at least two successors. There is a light set in V which from some level on contains the successors of nodes that are not big and the missing successors of big nodes. For l outside Y the label lab(x_l) is not used at nodes that are not big, for l in Y it is present at big nodes, from some level on.
*Walk* (`Walk.lean`): for a light set E let E+ be E with the least missing string of each length. A condition F within E has from each node a walk through single successors in E+, and tails of E+ are light.
*Catching* (`Catches`, `exists_catches`): for N countable elementary there is a light S in V such that for each sequence (A_i) in N of light sets of V with weights <= 2^(-i), and all k, j, some i >= k has A_i inside S and A_i free of the initial segments of the first j listed points outside N. All other points either belong to N or have only finitely many initial segments in S (`Lists.cover`).
If the stage model has not the catching property, the poset is the trivial one, and there is nothing to prove.
*Proofs read:* `exists_steps`, `exists_advance`, `exists_step`, `exists_generic`, `IsPPointIn.extend`, and the top level of `csIter_limit`. They support their statements.

### 3.3 Proposition Q: the repaired proof (PROVED)
**Proposition Q.** Let U be a P-point (ultrafilter) of the stage model, Q the coding poset, p in Q, A' a name of a subset of omega. There are q <= p and B in U such that q forces B inside A' or q forces B cap A' empty.

**States.** An element is sigma = (F,E,s): F a condition, s in F, all nodes of F comparable with s, E light and in V, F within E from level |s| on. Let w_0 = s, w_1, w_2, ... be the walk from s; so w_m is in F, |w_m| = |s|+m, and its strings above |s| are in E+. For t in F let F|t be the part of F comparable with t.
V' in P(omega) is a *value* of sigma if for all n and m there are m' >= m and r <= F|w_(m') with r forcing A' cap n = V' cap n.
- *Values exist:* choose r_m <= F|w_m deciding A' cap m as c_m; take V' such that for each n infinitely many m have c_m cap n = V' cap n.
- *Values move up:* a value of (F,E,s) is one of (F|w_m,E,w_m).

Call sigma *good* if it has a value in U. If some p' <= p has no good element with F <= p', then each element below p' has a value whose complement is in U; replacing A' by its complement and p by p', all elements are good. Otherwise below each p' <= p there is a good element. So we may assume
(1) below every p' <= p there is a good element.
Fix in N a function that gives each good element a value V_sigma in U.

**Step Lemma.** Let N, S be as above; sigma = (F,E,s) in N good with the strings of E+ of length >= |s| in S; n, j, k in omega; L a finite set of indices l with x_l in N. There are a node u of F above s and, for each successor string v at the level |u| (all but some that are in S), a good element sigma_v = (F_v,E_v,s_v) in N such that, with e = |u|:
(a) s_v contains u^v, F_v <= F, and F_v forces A' cap n = V_sigma cap n;
(b) all strings of s_v at levels >= |s| except v itself, all missing v, and the strings of E_v+ of length >= |s_v| are in S, and those which are not on the walk from s are not initial segments of the first j points outside N;
(c) for l in L and l in Y, u^lab(x_l) is among the successors, and F_v has this at all its big nodes above s_v; for l in L not in Y no string lab(x_l) occurs in s_v above level e, nor in F_v above s_v.
*Proof.* In N choose for each i:
1. m_i >= i+3 and r_i <= F|w_(m_i) with r_i forcing A' cap n = V_sigma cap n (V_sigma is a value).
2. r'_i <= r_i that avoids lab(x_l), l in L minus Y, from some level beyond m_i+|s| on (LEAN `exists_avoid`, `exists_avoiding`: the result is a condition). Let G_i be light with r'_i within G_i from some level on.
3. a big node u_i of r'_i above w_(m_i), so high that r'_i is within G_i from |u_i| on, the strings of G_i+ of length >= |u_i| have weight <= 2^(-i-3), and u_i^lab(x_l) is in r'_i for l in L cap Y, also at all big nodes above.
4. for each successor v of u_i in r'_i a good element (F_(i,v),E_(i,v),s_(i,v)) with F_(i,v) <= r'_i|u_i^v, by (1), with s_(i,v) above u_i^v; move it up along its walk (goodness and value are kept) until the strings of E_(i,v)+ of length >= |s_(i,v)| have weight <= 2^(-len(e_i)-i-3), e_i = |u_i|.

Let A_i consist of: the strings of u_i at levels >= |s|+m_i; the strings of G_i+ of length >= |u_i|; for each v the strings of s_(i,v) at levels > e_i; the strings of E_(i,v)+ of length >= |s_(i,v)|.
*Weight.* The first two parts have weight <= 2^(-i-2) and 2^(-i-3). There are at most 2^len(e_i) strings v, so the last part has weight <= 2^(-i-3). The third part has weight at most
2^len(e) * (sum over m > e of 2^(-len m)) <= 2^(len(e) - len(e+1) + 1) = 2^(-2e-2) <= 2^(-i-3), as len(m) = (m+1)^2 and e >= i. **This is the place where the quadratic growth of len is needed:** all successors can be prolonged at once.
The sum is at most 2^(-i-2) + 3 * 2^(-i-3) < 2^(-i). Each A_i is in V (finite sets and tails of light sets of V), and the sequence is in N. By `Catches` there is i >= k with A_i inside S, free of the initial segments of the first j points outside N. Take u = u_i, sigma_v = (F_(i,v),E_(i,v),s_(i,v)).
The strings of u between |s| and |s|+m_i are on the walk from s, so in E+ and in S by hypothesis. The strings v missing at u are in G_i, of length len(e) >= |u|, so in A_i. If l is in L minus Y, v = lab(x_l) is one of the missing strings. The rest is clear. QED

**The fusion.** Let sigma_0 in N be good, F <= p, and move it up its walk until the strings of E+ of length >= |s| are in S; this is possible by `Catches`, applied to a sequence of tails of E+ with weights <= 2^(-i). A finite state is a finite tree whose end nodes s carry elements as in the Step Lemma. At step c apply the Lemma to every end node, with a number n_c, with j = c, k = c, and L = the first c indices in N.
Let q be the tree of all nodes reached. *q is a condition:* it has a root and is a tree; its big nodes are the nodes u, and above every node there is one; the successors of the other nodes and the missing successors at the nodes u are in S from the level of the first end node on, so S is a light set for q.
*Labels:* l with x_l in N: from the step at which l enters L on, (c) gives the clause for nodes that are not big if l is not in Y (path strings avoid lab(x_l)), and the clause for big nodes if l is in Y. x_l = a listed point outside N: from step j+1 on, no string of a set A_i is lab(x_l), and the strings on walks lie in tails of E+ that belonged to the A_i of the step before; so it is neither a single successor nor a missing one. All other x_l have only finitely many initial segments in S.
q|s <= F_s for each end node s of each state. So q <= p, and q forces that for each c the generic branch goes through an end node of the c-th state.
**The numbers n_c.** Fix one way to carry out each step. The c-th state depends only on n_0, ..., n_(c-1), and has finitely many end nodes; let B(n_0,...,n_(c-1)) in U be the intersection of the values V_sigma over its end nodes. Then by (a)
(2) q forces B(n_0,...,n_(c-1)) cap n_c inside A'.
There are countably many finite sequences, and U is a P-point: let B_0 in U be almost inside every B(n_0,...,n_(c-1)). Let g(n) >= n be such that B_0 minus g(n) is inside B(n_0,...,n_(c-1)) for all strictly increasing sequences with entries <= n; these are finitely many. Choose k_0 < k_1 < ... with B_0 minus k_0 inside B() and k_(i+1) >= g(k_i). One of the two sets "union of [k_i,k_(i+1)), i even" and "i odd" is in U.
Let it be the one for i odd (for i even begin the sequence with k_1 in place of k_0). Put n_c = k_(2c+2) for c >= 0, and B = B_0 cap (union of [k_(2c+1),k_(2c+2)), c >= 0). For j in B cap [k_(2c+1),k_(2c+2)) we have j >= k_(2c+1) >= g(k_(2c)) = g(n_(c-1)) (for c = 0: j >= k_0), so j is in B(n_0,...,n_(c-1)), and j < n_c. By (2) q forces j in A'. So q forces B inside A'. QED

Remark: the numbers modulo 6 of the manuscript are right, given a step of the kind it assumed.

### 3.4 The model
U = a P-point of the ground model (CH), with a base of length omega1 decreasing mod finite. Coding stages: Proposition Q decides each name, and with properness (`CodeProper.lean`) LEAN `IsPPointIn.extend` gives that U generates a P-point. Miller stages: `extend_miller`. Souslin trees (S row): `TotallyProper.preservesPPoints`. Limits: `IsPPointIn.csIter_limit`. omega1 is preserved, and the ground base stays decreasing mod finite. So Theorem U refutes Tr in the last model.
Values, from LEAN `realised_qSet_coding` and `realised_qSet_coding_noSouslin`: s = b = cov(M) = non(M) = aleph1 < d, an uncountable Q-set, 2^aleph1 = c.

| BN | X | D | C | Hu | Me | R | M | E | Z | Co | O | Pa |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F | F | T | F | F | T | F | F | F | F | F | S: T, T: F | F |

All agree with cell 10 Q T and Q S.

## 4. P2: `axioms-check-9.md` 5.1 and 5.6

### 4.1 Section 5.1
*S_I and R are fusing:* correct. For S_I (b): if h extends f_m, then h with a filling t_i of J is a condition extending g, since J is finite and dom g contains J. For R, p_(n+1) <=_n p_n loses at most half of the measure in all.
*One step:* correct, and it holds **pointwise**: every x in the constructed set q (random: x avoids the null sets coded in M; Silver: x contains q) is generic over M. For S_I this uses that p_(n+1) united with each filling is in the n-th dense set. The filter of x is directed: the case "h union f is not a condition" leaves only finitely many free intervals of h disjoint from dom f, so h can be made to contradict f. Correct.
*Lemma C, repaired form (PROVED).* For M countable transitive, with a fixed enumeration of M in order type omega, coded by a real m, and p~ in (P^S)^M, there is a condition q such that:
(i) q(i) is, for each i in S, the value at g|i of a Borel function with a code computed from m (so q is coded by a real; call such conditions *coded*);
(ii) for every sequence g = (g_i : i in S), in any model that contains m, if g_i satisfies q(i)[g|i] for all i, then g is (P^S)^M-generic over M with p~ in its filter.
*Proof.* The proof of 5.1 with all choices replaced by "the first in the enumeration of M". Successor: the one-step construction is a recursion of length omega from an enumeration of M[g|i], which is given by names in M. Limit: p_(n+1)[g] is the first p' <= p_n[g] in the n-th dense set with p'|a_n in the filter of g|a_n; it exists as g|a_n is generic over M. This is computed from g|a_n in a Borel way. (ii) follows by the same induction. The filter at a limit consists of the conditions whose restrictions are in the earlier filters;
two of its members have a common extension, since the conditions of M that extend both or have a restriction incompatible with one of theirs are dense. QED
*Coded conditions are dense in P^S:* for p in P^S take M = the collapse of a countable elementary submodel containing p, and q for its image. If G is generic with q in G, then by (ii) and (*) p is in G. So q is below p in the separative order.
*Consequences.* (*) is right for coded p~ as printed, for every g_S that satisfies p~. In 5.2 the coded conditions of L[b] are at most (2^omega)^(L[b]) many. In 5.3 the variables p~, p1, M range over reals; a model M that contains the code m knows by the same proof that p~ is a condition. In 5.5 p~_a is again coded, uniformly and continuously in a.
With this 5.1, 5.2 and 5.3 are correct. The clause "M satisfies: p~ forces psi" for all countable well-founded M is Pi^1_2, as said.
5.5 was read too: Gamma is Pi^1_2, and equals the complement of a Pi^1_2 set because yb cap d is forced to be =* to one fixed set Phi(a); correct. The free intervals of s not used in c keep p~_a a condition.

### 4.2 Section 5.6
Reconstructed in this order: the set K is Sigma^1_2; Triv1 = K; the 0-1 law.
- *Complexity.* (i) is "for all c, c' in a" with arithmetic matrix, so Pi^1_1; (ii) is the negation of a Pi^1_2 statement by 5.3. K is Sigma^1_2. Correct. The negated form is essential.
- *Triv1 inside K.* The statement "f represents Phi on P(a)" passes from V' to V[G] by elementarity, so y cap Phi(a) =* Phi(x cap a) =* f(x cap a) is forced by p; transfer gives p~ forces it. Kernel fin is clear. Correct.
- *K inside Triv1.* As p~ does not force the negation, some p1 <= p~ forces f(x cap a) =* yb cap b. A condition of P puts p1 into the filter and p into G, so yb[g_S] = y. For u in Triv1: x is in E_u. E_u is Borel with code in V', closed under symmetric difference since c -> f(c) and c -> f_u(c) are homomorphisms mod finite, and under finite changes. x is random over V', so E_u is not null; Steinhaus: it contains a neighbourhood of 0, so it is an open subgroup, hence closed, and it is dense. So E_u is everything. Correct.
- *W finite.* W infinite gives v with Phi(v) =* W. Triv1 is an ideal, so if it had no infinite member inside v, all its members would have finite intersection with v, and it would be meagre. For infinite u in Triv1, u inside v: Phi(u) is almost inside W and infinite, but the formula says that W cap Phi(u) is finite. Correct. It uses 5.5 in V', which is legitimate by elementarity.
- *Phi(a) almost inside b.* Uses the surjectivity of Phi mod finite and kernel fin. Correct.
- *End.* Baire property of K by BRL, 0-1 law, complementation. Correct. Fact T: LEAN `Jcont_subset_Jca`, `exists_perm_of_addMap` (statements located in `Theorems/Consolidated/OcaTrivial*.lean`).

The stages: xi has cofinality omega1, is in the club, and carries R (E_*) or S_I (E_I); these sets are stationary in V and the forcing has the aleph2-c.c., so the club of V[G] contains a club of V. Correct.

### 4.3 Values
Fusing iterands give d = aleph1 and c = aleph2; random reals at cofinally many stages give cov(N) > aleph1, so non(M) > aleph1; Pa by Theorem D (delta + n never has cofinality omega1, so these stages are random); no Q-set by the flip of the first bit; Souslin tree by Lemma 3 and Theorem S (S_I and R are defined from reals and proved fusing in ZFC). So the 13 values are those of 11P power T and plain T. The plain ground is made *before* P. The hypothesis is an inaccessible cardinal.

## 5. Proving too much
- *Rules.* The only rule giving Tr is OC => Tr (and PF => OC). OC gives b > aleph1; every row of (1) to (3) has b = aleph1. The rules refuting Tr are BN => ~Tr, BL => ~Tr, LB => ~Tr.
- *P2 against LB:* a random function below b avoids each ground slalom, because the product of w(n)/b(n) is 0; so LB fails there. Against CH: c = aleph2. Against Theorem U: a random real splits all ground sets, so r >= cov(N) = aleph2 and no ultrafilter has a base of size aleph1.
- *Theorem U against all Tr entries:* its hypothesis gives r = aleph1, hence cov(M) = cov(N) = aleph1. The entries of `values-Tr.yaml` lie in cells 1, 3, 5, 7, 8 (cov(M) > aleph1) or have t > aleph1. In `values-Tr-2.yaml` cells 9, 11 and 11P have cov(M) = aleph1; their models add random reals cofinally, so cov(N) > aleph1. No entry with Tr is in cell 10.
- *Localisation against the same list:* it implies cov(M) = cov(N) = aleph1. Same conclusion. In particular the cell 9 and 11P rows are realised with both truth values of Tr, by models with and without random reals; no conflict.
- *Theorem K against `tr-cell8-plain-souslin`:* those iterations contain further posets that add reals (to capture an automorphism) whose traces are not countably generated, so (E1) fails. Theorem K is only for Cohen stages and stages without new reals.
- *Theorem U in ZFC:* without "nonprincipal" it would prove too much (E2).
- *Proposition Q:* it must not apply to random or Cohen forcing. It does not: the proof uses that a condition contains single-successor walks of any length through a light set, so that a value can be read along one branch.

## 6. Entries of `values-axioms.yaml` that may be marked checked
- axioms6-cell9-power-tree-not-tr, axioms6-cell9-power-souslin-not-tr, axioms6-cell9-plain-souslin-not-tr
- axioms6-cell11P-power-souslin-not-tr, axioms6-cell11P-plain-souslin-not-tr, axioms6-cell11P-qset-tree-not-tr, axioms6-cell11P-qset-souslin-not-tr (add to the source: "Q0 as in axioms-check-9.md 2; Fusing by axioms-check-12.md 1.2")
- axioms6-cell8-plain-souslin-not-tr
- axioms6-cell10-qset-tree-not-tr, axioms6-cell10-qset-souslin-not-tr, **only with the source changed** to "axioms-6.md 3 as repaired in axioms-check-12.md 3.1 and 3.3"
- axioms5-cell11P-power-tree-tr, axioms5-cell11P-plain-tree-tr (add "and axioms-check-12.md 4.1"; the words "still need a fresh reader" can go)

The proof of 3.3 and the coded form of Lemma C in 4.1 were written by me and have had no second reader. If the rule is that a repair needs one, the two cell 10 entries and the two P2 entries should wait for it. The entries of cells 7 and 3 (method 4) were not examined.

## 7. Theorem U in Lean
**Statement** (to go beside `exists_homeomorph_not_map_of_slaloms`):
```lean
theorem StoneCechRemainder.exists_homeomorph_not_map_of_tower {U : Ultrafilter ℕ}
    (hU : (U : Filter ℕ) ≤ cofinite) {A : OmegaOne → Set ℕ}
    (hA : ∀ ξ η, ξ < η → (A η \ A ξ).Finite) (hb : ∀ X, X ∈ U ↔ ∃ ξ, (A ξ \ X).Finite) :
    ∃ h : StoneCechRemainder ≃ₜ StoneCechRemainder,
      ∀ g : ℕ → ℕ, ∃ u : StoneCechRemainder, (h u).val ≠ u.val.map g
```
**Much of the topology exists.** `Theorems/BoundedLocalization/RemainderSlaloms.lean` has, as private declarations, `Coherent` (preimages of each set are eventually constant mod finite), `exists_limit`, `exists_homeomorph` (coherent permutations with coherent inverses converge to an autohomeomorphism) and `exists_free`. They are exactly what 3.1 needs; the first step is to make them public. The permutations pi_xi are involutions of all of omega, so the inverse family is the same family.
Order of lemmas:
1. Thinning: a strictly increasing reindexing OmegaOne → OmegaOne after which (A ξ \ A (ξ+1)) is infinite. Uses `hU`. Compare `IsTowerGenerated` in `Theorems/TowerUltrafilterPoints.lean`, which has the same shape for length t.
2. Successor: from an involution of a and a ⊆* a', an involution of a' agreeing with it mod finite on a, moving infinitely many and fixing infinitely many points of a' \ a. `exists_infinite_subset_infinite_sdiff` splits a' \ a; pair the points of one infinite set.
3. Countable limit: coherent involutions on an almost increasing sequence a_n, a_n ⊆* a, have a common mod-finite extension to an involution of a (the sets b'_n of 3.1).
4. Recursion on OmegaOne, with the invariant "coherent with all earlier ones". The recursion in `CoherentPermutations.exists_coherent_permutations` is the model; limits have countable cofinality.
5. `Coherent π`: for X with complement in U, from coherence on a_ξ; for X in U by complements.
6. `exists_homeomorph`, then not induced by g: by `exists_free` and `KatetovUltrafilter.fixed_mem` (used in the same way in `eventually_same_block`) g =ᶠ π ξ on a_ξ; then the two cases for {x | g x = x}.
7. Transfer to `BetaNatRemainder` and `IsTrivialBetaNatAutohomeo`: copy the proof of `exists_not_isTrivial_of_oneBoundLocalization` in `OpenProblems/Resolved/UniverseProperties/NontrivialRemainder.lean` (`TbeOp2653.remainderHomeomorph`, `RemainderCH.exists_map_of_isTrivial`).

Items 2 to 4 are the new work and are elementary.
**Model side.** (a) A generalised `exists_step`: requirements that depend on the state, and simultaneous prolongation of all successors (Step Lemma of 3.3); it is built from `exists_steps`, `Catches`, `Lists` and `exists_avoid`; then the recursion of `exists_generic` again with the numbers n_c. (b) `IsPPointIn.extend`, `extend_miller`, `TotallyProper.preservesPPoints`, `csIter_limit`, `exists_pPoint_of_ch` are there. (c) An internal form of the hypothesis of Theorem U with an `exists_sentence` lemma, as for `OneBoundLocalizationIn`.

## 8. What I read
`axioms-6.md` 1 to 3 and 5; `axioms-5.md`; `axioms-check-9.md`; `axioms-check-5.md` 3; `values-axioms.yaml`, `values-Tr.yaml`, `values-Tr-2.yaml`; the rules in `universe-properties.yaml`, `universe-principles.yaml`, `universe-theorems.yaml`; most of `universe-combinations.md`. Lean: the files named above. In `CodeCatch.lean` and `CodeFusion.lean` I read statements and only part of the proofs; the Miller P-point theorem, `localizesIn_iteration` and the facts about F were used by statement.
STANDARD facts used: Solovay's argument for the Baire property, Shoenfield, Kondo, Steinhaus, Talagrand's criterion, r >= cov(M), cov(N), the aleph2-c.c. of these iterations under CH.
Nothing was compiled; lake, lint and pytest were not run. No tracked file was changed. No information from the memory notes was used.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
