# Tr with non(M) = aleph1

Labels: PROVED HERE (one author, no second reader), LEAN (statement read in the library, nothing rebuilt), MEMORY (published, not read here). "Report 8" = axioms-check-8.md, "Report 17" = axioms-check-17.md. r <= q: r is stronger.

## 0. Errors first, and the result

1. *axioms-11.md 2.7, axioms-9.md G1:* "no iterand is known which leaves all late coordinates free and keeps the ground reals nonmeagre". The requirement was too strong. Step 2 of Theorem T' needs only that **no condition forces x(l) = x(l') for two different late l, l'**, together with fusion for dense sets that are not in M. A tree poset SP (section 1) has both, is omega^omega-bounding, and keeps Cohen reals over M Cohen.
2. My plan of a different kind (freezing gaps by posets without new reals) is not needed and was dropped.
3. **Result (PROVED HERE, relative to Theorem T' as read in axioms-check-16.md): Tr holds in cells 12 and 12P, all twelve rows** (power, plain, Q; T and S). So neither d = aleph1 = non(M), nor diamond(non(M)), nor diamond(d) refutes Tr (section 4). The twelve rows are proved in Lean: `SplittingTrees.exists_{noTree,tree}_smallInvariants`, `SplittingTrees.exists_{noTree,tree}_smallInvariants_partition`, `SplittingTrees.exists_qSet_partition_automorphismsInduced` and `BranchingTower.exists_qSet_smallInvariants_automorphismsInduced`.
4. **Not reached: cell 10 (six rows) and 6B Q (two rows).** SP adds a bounded infinitely-often-equal real for every bound (section 5). This excludes SP from 6B outright, and in cell 10 it removes the only argument I have for cov(M) = aleph1.

## 1. The poset SP (PROVED HERE)

Conditions: nonempty trees T inside 2^{<omega} without end nodes such that for each s in T there is K with: for every k >= K some t in T, t extending s, |t| = k, has both t0 and t1 in T. (t is a *server* of level k above s.) K_T(s) is the least such K. Order: inclusion. T_s = the nodes comparable with s; it is a condition. The generic real is x.
(Trees of this kind occur in the literature as "splitting trees"; I have not compared the definitions, and nothing is quoted.)

**1.1 Late coordinates are not tied.** If K_T(empty) <= l < l' then T does not force x(l) = x(l'), nor x(l) != x(l'). *Proof.* A server t of level l' determines x(l), and both values of x(l') are possible above t. QED

**1.2 Orders for fusion.** q <=_n p if q <= p, q and p have the same nodes of length <= n, and K_q(s) <= K_p(s) for all these s. These are preorders, decreasing in n.
*Limits.* If p_{n+1} <=_n p_n for all n, then q = the intersection satisfies q <=_n p_n for all n. For s in q with |s| <= n and k >= K_{p_n}(s): level k is served above s in every p_m, m >= n, and p_m, q agree up to length m; take m > k. QED

**1.3 Fusion Lemma.** *Let D be a set of conditions such that every condition below p has an extension in D. For each n there is q <=_n p such that q is a finite union of members T_w of D, where T_w = q_w for finitely many nodes w that form a front of q.*
*Proof.* Choose N > n such that each s in p of length n has at least two extensions of length N. Let w_1, ..., w_R be the nodes of length N, and L_0 >= N, L_0 >= all K_p(w_j). Treat w_1, ..., w_R in turn. At w_j: for each w in p above w_j with |w| = L_{j-1} choose T_w <= p_w in D. Let L_j > L_{j-1} be at least all these K_{T_w}(w). Let q be the union of all T_w.
So above w_j the trees q and p agree up to length L_{j-1}, and each level k >= L_j is served above w_j. Only the levels in the *gap* [L_{j-1}, L_j) may be unserved. The gaps are disjoint. Let |s| <= n and k >= K_p(s). If k < L_0, the server in p is in q. If k >= L_0, there are two of the w_j above s, and k is not in the gap of one of them. So K_q(s) <= K_p(s). For longer nodes K_q is finite, as each has some w above or below it. QED

**1.4 Corollary (Meet).** *Let M be a countable elementary submodel, p in SP cap M, and D_i (i < omega) sets dense in SP cap M, not necessarily in M. Some q <= p has every D_i predense below it, by finitely many pieces.* *Proof.* Apply 1.3 inside M one step at a time: p_{i+1} <=_i p_i in M. The finitely many T_w may be taken in D_i, since each p_w is in M. QED
So SP is proper and omega^omega-bounding.

**1.5 SP is `Fusing`** in the sense of LEAN `PartitionTight/Forced.lean` (orders <=_n, pieces indexed by finite sequences: q_w is determined by q and w). I compared each clause of the structure with 1.2 and 1.3. By LEAN `preservesLines_of_fusing` SP preserves lines.

**1.6 The isomorphism condition.** Let h: N -> N' be an isomorphism of countable elementary submodels. It fixes each real, so each condition of SP in N; so N and N' have the same conditions, and D cap N = h(D) cap N' for dense sets D in N. Hence one N-generic q <= p serves for both models. Under CH SP has size aleph1.

*Test.* SP does not have the Laver property. Let |I_k| > 2^k. A slalom with at most k functions on I_k leaves two points of I_k on which all of them have equal values; so by 1.1 it does not capture x|I_k. This is consistent with "localisation over a CH ground gives not Tr". x also defeats every bowtie (D_a, f_a) of the ground, since x(l) != x(f_a(l)) for infinitely many l.

## 2. What (Meet) gives

Let Q satisfy (Meet), M countable, Q and p in M.

**2.1 (E).** If (A, z) escapes M, the sets of p' in M which refute z for a name e' in M at some j >= k in A are dense in Q cap M (Report 8, Fact 1). So some M-generic q <= p forces that (A, z) escapes M[G].

**2.2 Cohen reals stay Cohen.** Let c in 2^omega be Cohen over M. For a name E in M of a dense open set, {p' in M : for some m, p' forces [c|m] inside E} is dense in Q cap M: given r in M, the set of the t in 2^{<omega} such that some r' <= r forces [t] inside E is dense and in M. So some M-generic q forces that c is Cohen over M[G].

**2.3 Souslin trees.** Let S be Souslin, delta = M cap omega1, sigma in S of height delta, A in M a name of a maximal antichain of S. {p' in M : p' forces some tau < sigma into A} is dense in Q cap M: for r in M the nodes that lie above some tau which an extension of r forces into A form a dense open set in M, and the branch below sigma is M-generic for S. So q forces that A lies below delta.

**2.4 Other iterands.** (Meet) holds for `FinitelyDecisive` posets: Silver (LEAN `silver_finitelyDecisive`) and the promise poset of cell 12 (LEAN `promisePoset_finitelyDecisive`). For R, or a Souslin tree used as a poset, M[G] has the reals of M, so 2.1 and 2.2 are trivial for every M-generic condition.

**2.5 Posets with the Sacks property.** *Every M-generic condition keeps c Cohen.* Let E in M be a name of a dense open set. Names k_0 < k_1 < ... and u_n in 2^{[k_n, k_{n+1})} are chosen in M such that s u_n forces membership in E for every s of length k_n. By bounding there is an interval partition (J_i) in M such that J_i contains at least i + 1 of the intervals [k_n, k_{n+1}) as subsets (those which cross an end point of J_i are not counted), and by the Sacks property, and genericity over M, a slalom in M with at most i + 1 candidates for the list of the (k_n, u_n) inside J_i. Candidates with fewer than i + 1 whole intervals in J_i are dropped.
In M there is v_i in 2^{J_i} which agrees with at least one u_n of every candidate: choose an interval with the least right end among all candidates still to be served; it meets at most one interval of each other candidate; go on. So the dense open set of the y with y|J_i = v_i for some i is in M and inside E, and contains c. QED

**2.6 Iterations.** Countable-support iterations of proper posets keep "c is Cohen over M" if the iterands do. This is the proof of Report 8, Lemma 2 (vi), with "p' forces [c|m] inside E_n for some m" as n-th requirement. It can be joined with the requirements of (E). Under CH in V, every such iteration of length omega2 keeps the ground reals nonmeagre: given names of countably many dense open sets take M containing them and c in V Cohen over M. So non(M) = aleph1.

## 3. Theorem T'' (PROVED HERE)

**Theorem T''.** *Theorem T' of axioms-8.md holds with SP in place of Cohen or random forcing at the stages in E2.*

*Proof.* Step 1 (triv(Phi) is dense) uses only the Silver stages E1 and (E) for the tail. *Step 2.* Let xi in E2 be in the club, W = V[G_xi], q a condition of the tail (names normalised as in Report 10, 2.1) forcing that y' = Phi(x), that y'' = Phi^{-1}(x), that Phi extends Phi_xi, and that h_a induces Phi on P(a) for each a in triv(Phi_xi), and M < H(theta)^W countable with q, y', y'', Phi_xi in M. (There is such a q, since for xi in the club each h_a induces Phi on P(a) in V[G]. This is used below for the set x cap a, which is not in W.) Put p = q(xi). Let e_i (i < omega) be the SP-names in M of partial functions from omega to 2. For T <= p in M and i put
  G_{T,i} = {(n, l) : l >= K_T(empty), T forces e_i(n) = x(l)}.
By 1.1 G_{T,i} is a function n -> l, and it is in M. For T, T' <= p in M and i, i' put
  g(T, i, T', i') = {(l, n) : (n, l) in G_{T,i} and (l, n) in G_{T',i'}}.
This is a one-to-one partial function l -> n. There are countably many of them, all in W.

*Claim.* For each a in triv(Phi_xi) (a in W, usually not in M) the injection h = h_a is almost contained in some g(T, i, T', i').
Suppose not. Then one of the following holds: (A) for all (T, i) there are infinitely many l in a with not (h(l), l) in G_{T,i}; or (B) for all (T', i') there are infinitely many l in a with not (l, h(l)) in G_{T',i'}. (If (T, i) violates (A) and (T', i') violates (B), then g(T, i, T', i') almost contains h.)
*Case (A).* For i, k let D(i, k) be the set of T in SP cap M, T <= p, such that for some l in a, l >= k, T forces "e_i(h(l)) is undefined or different from x(l)". It is dense below p in SP cap M: given T choose l in a, l >= k, l >= K_T(empty), with (h(l), l) not in G_{T,i}. So T does not force e_i(h(l)) = x(l), and some T' <= T forces the negation; T' can be taken in M since l and h(l) are numbers.
By (Meet) there is an M-generic q' <= p below which all D(i, k) are predense. Let x be generic below q'. Then the pair (h[a], h[x cap a]) escapes M[x]. The rest of q is in M[x], and the tail has (E). So a condition below q forces that this pair escapes M[x][G']. But y' is in M[x][G'], and y' cap h[a] =* Phi(x) cap Phi(a) =* Phi(x cap a) =* h[x cap a]. Contradiction.
*Case (B)* is the same with y'' and the pair (a, h^{-1}[x cap h[a]]): y'' cap a =* h^{-1}[x cap h[a]]. This proves the Claim.

By Lemma D of axioms-8.md in W, Phi_xi is trivial. By reflection Phi is trivial. QED

*Remarks.* (i) a is outside M, and q' depends on a. No countable set of conditions is needed; Cohen's countability and Lebesgue density are replaced by fusion for dense sets outside M. (ii) The proof works for every poset with (Meet) and a real x satisfying 1.1. (iii) *Why it does not prove too much:* Sacks, Miller and Silver forcing have (Meet), but no real as in 1.1 (Laver property, see the Test in 1.6); there G_{T,i} is not a function.

## 4. The rows of cells 12 and 12P

E1, E2 disjoint stationary subsets of S21, Silver on E1, SP on E2, countable supports, length omega2. Power rows: over L[Add(omega1, omega3)]. Q rows: over L. Plain rows: from the power rows by Proposition C of Report 8.

| Rows | Other stages | Partition |
|---|---|---|
| 12P power, plain | T: none; S: R | kept: Silver (axioms-check-16.md 5), SP (1.5) are `Fusing`; R by LEAN `supplies_treePoset_preservesLines` |
| 12 power, plain | promise poset; S: also R | all destroyed: each is in some V[G_eta], and a later promise stage adds a point outside it |
| 12P Q | coding posets with codes over the branching tower of lines (Report 17, 2); S: also the Souslin trees, one at a time | kept: LEAN `withCodes_preservesLines`, and as above |
| 12 Q | coding posets C_Y over the branching tower, promise poset; S: also the Souslin trees | destroyed |

* *(E):* Silver, SP, promise poset 2.1, 2.4; R trivial; C_Y Report 17, 3 (its proof needs of the earlier stages only that they are bounding). So **Tr** by T''.
* *d = aleph1:* all iterands are bounding. Hence D, ~Hu, ~Me, ~R, ~Z. The gap property of the tower is kept for the same reason.
* *non(M) = aleph1:* 2.2, 2.4 and 2.6; for C_Y 2.5. (C_Y has the Sacks property at stage xi, LEAN `codePoset_slalom`, for every `Setting`, so also for the branching tower. By hand: in Report 17, 3.4, let requirement i decide f(i); F_i has i + 1 points, which gives at most 2^{i+1} values. Bounds can be made as slow as wanted in the usual way.) So ~M.
* *Souslin trees:* 2.3 for Silver, SP and the promise poset, LEAN for C_Y; limits as in the earlier reports. In the S rows they are destroyed as before.
* *Cardinals:* isomorphism condition, so aleph2-c.c., CH at earlier stages, c = aleph2; X in the power rows, 2^aleph1 = c in the Q rows.

**Is there a rule?** No, for d, non(M) and the usual diamonds. Take only Silver and SP, following a ground-model pattern. Both posets are Borel, and each is equivalent to its product with P(2)+ (decide x(0)). By Theorem 6.6 of Moore, Hrusak and Dzamonja (PUBLISHED, used in axioms.md 2.2) diamond(A, B, E) holds in the extension for every Borel invariant of value aleph1, in particular diamond(non(M)) and diamond(d). Tr holds there. What does give a nontrivial automorphism is an invariant that SP makes large, such as localisation (the parametrised diamond for the Laver property; this is not the property LP of the tables).
In these models cof(N) = aleph1 must fail, as it refutes Tr, and it does: by 5.1 SP leaves each old slalom infinitely often and makes the ground reals null, so non(N) = cof(N) = aleph2, while cof(M) = aleph1. Nor is there an ultrafilter with a base of size aleph1: for a Silver real x the set of the n such that x has an even number of ones below n splits every old infinite set.

## 5. Cells 10 and 6B Q: what fails

**5.1 Proposition (PROVED HERE).** *For each P: omega -> powers of 2 in V, below some condition SP adds f in prod P(j) such that for every t in V cap prod P(j), f(j) = t(j) for infinitely many j.*
*Proof.* Let P(j) = 2^{p_j}. Let n_0 = 0 and n_{j+1} = n_j + p_j + P(j). Let T* consist of all nodes which, for each j, split at all p_j levels from n_j on; the p_j values chosen there code a number c < P(j); of the next P(j) levels they split at the c-th one only, and have the value 0 at the others. T* is a condition. Let f(j) be the number coded at n_j. Given T <= T*, s in T and t, take j with n_j >= K_T(s). Level n_j + p_j + t(j) has a server in T above s. This node lies above the code t(j). So some extension of T_s forces f(j) = t(j). QED

**5.2 6B Q.** SP at cofinally many stages with b > aleph1 gives cov(M) > aleph1: aleph1 many functions are below one g almost everywhere; at a later stage 5.1 with a bound P >= g + 1 gives one real which is infinitely often equal to all of them; by Bartoszynski's characterisation (MEMORY) cov(M) > aleph1. So SP cannot replace random forcing in 6B. The missing value s = aleph1 for the iteration with random forcing (axioms-11.md 2.7) is untouched; I did no work on it.

**5.3 Cell 10.** Silver, SP and Miller forcing (and R) give Tr, d > aleph1 and non(M) = aleph1: Miller forcing satisfies (Meet) by its usual fusion, so section 2 applies. **cov(M) = aleph1 is not proved, and I expect it to fail.** By 5.1 the ground reals no longer contain, for any P, a family witnessing it inside prod P(j). I recall a theorem that cov(M) < d implies that cov(M) is already witnessed inside some prod P(j) (MEMORY, not checked); it would give cov(M) > aleph1, that is, cell 8.

**5.4 A stronger poset, also insufficient.** Ask instead: for each s and m there is K such that for each set E of m levels >= K, T contains above s a subtree which splits at every node of every level in E. *For it:* if a name f(j) is read by T and T has this property for 2m, then at most one value c is such that removing {f(j) = c} destroys the property for m (determinacy of the finite game in which one player moves at the levels of E, the other at those of E').
*Against it:* the degree m grows as slowly as T likes. A region of T of degree g can read g coordinates j_1, ..., j_g: give each t in prod P(j_i) its own level k_t, and let the right-hand side of a server of k_t, if k_t is the i-th member of E, have f(j_i) = t(j_i). Then every T' <= T hits every t. So the conclusion of 5.1 holds here too (SKETCH). Prescribing the rate of m breaks 1.3: the gaps there have lengths not bounded in advance, and one set E can meet all of them.

*What would settle cell 10:* a poset with (Meet), a real as in 1.1, and "some t in V with t(j) outside S(j) for almost all j, for all slow slaloms S of M, keeps this over M[G]". Random forcing has the last two and not (Meet); SP the first two. I have neither a proof that the three contradict each other nor an example.

## 6. Points for a referee

1. 1.3, the disjoint gaps. 2. Section 3, density of D(i, k), and that q' is chosen after a. 3. 2.5. 4. In the Q rows: C_Y over the branching tower with Silver and SP stages before it.

## 7. Values (not written to a data file; no second reader)

All twelve: ~BN, D, ~Hu, ~Me, ~R, ~M, ~C, ~Co, ~Z, C2, ~TC, Tr, ~OC, ~PF, ~O1; with Pa (12P) or ~Pa (12); X, E (power), ~X, E (plain), ~X, ~E (Q); ~O (T) or O (S). Closed under the rules of `topology_by_example.universes` (level paper): no conflict, each list fixes one row, and none of these rows had a model of Tr before.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
