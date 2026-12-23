# Joint values, ninth parcel: L with Borel's conjecture; L => ~Mp and Al => J

23 December 2026. PROVED HERE = one author, **no second reader**. MEMORY = quoted, not looked up. "pn-12" = `perfect-normality-12.md`.

## 0. Doubts first, and results
1. The proof below is new to this project, was written in one session and has not been read by anyone else. Weakest points: 1.4 (the limit of the stems), 1.5 (the slaloms), and the limit step in 1.6, which quotes a preservation theorem.
2. It takes case (M) of the dichotomy of pn-12, 1.2, 1.3, and the reduction in pn-12, 1.5, as they stand there.
3. L => ~Mp: no result, one line of thought only (section 2). **Al => J: not looked at.** Neither has the time needed for the list of open questions, so there are no entries for it.

| Implication | State |
|---|---|
| L => ~Z | **refuted, PROVED HERE:** Con(ZFC) gives a model of Borel's conjecture in which every perfectly normal compactum is separable |
| L => ~Mp | undecided |
| Al => J | undecided, not attempted |

## 1. Theorem: Con(ZFC) implies the consistency of L and Borel's conjecture, with c = 2^aleph1 = aleph2 and s = aleph2

**1.1 Setting** (pn-12, 1.1). K compact HL, x_d in K (d < w1), E_d = cl{x_e : e < d}, U_d open, x_d in U_d, cl U_d disjoint from E_d, K the union of the E_d. R(z) = {d : z in cl U_d}; W_s = union of cl U_d, d in s. Call I homogeneous if e not in R(x_d) for e < d in I. For an uncountable homogeneous I, {x_d : d in I} is uncountable and discrete, so K is not HL.
*(M)*: some Radon probability m has m(K - E_c) >= 1/n for all c. Then a measure algebra destroys K (pn-12, 1.3).
*(Q)*: not (M). Then **for each Radon probability m on K there is c with m(K - E_c) = 0.** (For each n some c has m(K - E_c) < 1/n.) In case (Q) use the following poset, a variant of the one of pn-12 with a measure on the conditions.
Fix z* in the intersection of the cl{x_d : d >= c}, c < w1. z* is in some E_{c*}, so z* is not in cl U_d for d >= c*. From now on only d >= c* are used.

**1.2 The poset P_K.** A condition p is (T, I, P, a): T a finitely branching tree of height omega without end nodes; I_w (w in T) finite homogeneous sets, increasing along T; P a probability on [T] with P[w] > 0 for all w; a < w1 above all I_w. For a branch b let I_b be the union of the I_{b|j}. For a node w and z in K let Bad_z(w) = {b through w : R(z) meets I_b - I_w}, and beta(w) = sup_z P_w(Bad_z(w)), P_w the conditional probability. *Requirement:* beta(b|j) -> 0 for P-almost all b.
C_p = {I_b : b in [T]} is a compact subset of P(a). q <= p if a_q >= a_p and A n a_p is in C_p for each A in C_q. I_root is the stem.
(a) *If B is a closed subset of [T] with P(B) > 0, then P(.|B) on its support gives a condition stronger than p.* Its beta at w is at most beta(w)/P_w(B), and P_{b|j}(B) -> 1 almost everywhere on B.
(b) The conditions p^w, w on one level, are predense below p: for q <= p finitely many closed sets cover [T_q], so one of them contains [u] for a node u.
(c) *The generic set is uncountable.* Given p and c, take w with beta(w) < 1/2. z* is not in W_{I_w}, a closed set, so there are uncountably many d with x_d not in W_{I_w}; take one above c and a_p. {b through w : I_b n R(x_d) empty} is closed and has P_w-measure >= 1/2. Restrict to it by (a) and add d to all I_u.

**1.3 Lemma.** *Let p have stem s and beta(root) < h/4, and let D be dense open. There are finitely many q_i <= p in D with stems s u r_i and weights t_i, sum 1, such that for each z in K the total weight of the i with z in W_{r_i} is less than h.*
Proof. Let E be the set of the r such that some q <= p in D has stem s u r. *For each probability m on K some r in E has m(W_r) < h.* The integral of m(W_{I_b - s}) dP(b) is at most beta(root), by Fubini. So B = {b : m(W_{I_b - s}) <= h/2} has measure >= 1/2; it is closed, since the measure of an increasing union is the supremum. Restrict to B, and raise a to a c with m(K - E_c) = 0. Take q in D below this condition, with stem s u r. The part of r below a is contained in some I_b - s, b in B; the part above a has W contained in K - E_c. So m(W_r) <= h/2.
As W_r is closed, {m : m(W_r) < h} is weak* open, so finitely many r in E serve for all m. The minimax theorem for this finite game (finitely many types of z) gives the weights. QED

**1.4 P_K is proper and w^w-bounding, with fusion.** Let p be in N, N countable elementary, D_j the dense open sets in N, h_j > 0 with finite sum. Replace p by some p^w with small beta. By 1.3 build in N, level by level, conditions q_v <= q_{v|j} with q_v in D_j, beta(q_v) < h_{j+1}/4, stems s_v and weights. Let D_j also include: for the first j ordinals d of N n w1, either d is in the stem, or d is in no member of C_q, or d >= a_q (dense: either some node contains d, or almost all branches miss d; use (a)). Let the a_{q_v} tend to delta = N n w1.
p* = the tree of the v, with I_v = s_v, the product measure, and a = delta. beta(v) for v on level j is at most the sum of the h_i, i >= j. For a branch b choose A_j in C_{q_{b|j}} containing s_{b|j}; it agrees with s_{b|j} on the first j ordinals (those below a_{q_{b|j}}), so A_j -> I_b, and I_b n a_{q_{b|i}} is in C_{q_{b|i}} by compactness. So p*^v <= q_v. For each j the finitely many q_v on one level are predense below p*. QED
Under CH the poset has size aleph1.

**1.5 What has to be preserved.** Let l be a strictly increasing function, Laver generic over a model V_0. A *slalom* is S = (S_n), S_n a subset of 2^{l(n)}, |S_n| <= g(l(0),...,l(n-1)) for some g in V_0. The bounds g are closed under multiplication by functions of l|n in V_0. x in 2^w is *good over N* if for each slalom S in N, x|l(n) is not in S_n for almost all n. The relations "for all n >= m" are closed.
(i) *Laver forcing makes old reals good.* If N is countable, p in N, x in V_0 - N, some N-generic q <= p forces x good over N[l]. Proof. Let S be a name with bound g. By pure decision (finitely many possibilities), after passing to a pure extension in N, S_n is decided at each node (l(0),...,l(n)). For a node (l(0),...,l(n-1)) and l(n) = k -> infinity (in an infinite set of k) the at most g(l|n) members of S_n converge to at most g(l|n) reals, which are in N. x is none of them. So for all but finitely many k, x|k is not in S_n; omit the others. Do this for all names in the usual fusion. QED
(ii) *Random forcing and measure algebras keep x good.* For a name S let S'_n = {t in 2^{l(n)} : the measure of "t in S_n" is >= 2^{-n}} (below a given condition). |S'_n| <= 2^n |S_n|. So S' is a slalom of N, x|l(n) is not in S'_n for almost all n, and almost surely x|l(n) is in S_n for finitely many n only. All conditions are generic (ccc).
(iii) *Later Laver and Mathias forcing keep x good:* by the Laver property a name S is contained, after a pure extension in N, in a slalom of N with bound 2^n g.
(iv) *P_K keeps x good.* Build p* as in 1.4, with these additions, i < j. Each q_v on level j reads the names S^i continuously (possible by 1.4 inside N); it forces x|l(n) not in S^i_n for n from m_i to M_v; and P_{q_v}(some n > M_v has x|l(n) in S^i_n, some i < j) is at most 2^{-M_v}.
*Step.* For M > M_v and t in 2^{l(M)} let B^t be the closed set of the branches of q_v on which t|l(n) is not in S^i_n for M_v < n <= M, i < j. For t = x|l(M) it has measure >= 1/2. In N choose, for all (M,t) with measure >= 1/2, a family (q^t_k), (t_k) by 1.3 below the restriction of q_v to B^t, for the next dense set. Let P^t be the weighted sum of the measures of the q^t_k and S*_n = the union over M < n, t in 2^{l(M)}, i < j of {u in 2^{l(n)} : P^t(u in S^i_n) >= 4^{-n}}. Its size is at most j n 2^{l(n-1)} 4^n times the bound of the S^i, so **S\* is a slalom in N**.
As x is good, there is M as large as wanted with x|l(n) not in S*_n for n > M. For t = x|l(M) the P^t-probability of "x|l(n) in S^i_n for some n > M, i < j" is at most j 4^{-M}. Omit the k for which their own probability exceeds 2^{-M}; they have total weight at most j 2^{-M}. The rest, with weights renormalised, is the next level, with M_v = M there. The new name S^j starts at a number m_j above the finitely many new M_v. QED
In (ii)-(iv) the start may also be a decreasing sequence of conditions of N which interprets the names by slaloms S^i of N that x avoids from m_i on: choose first a late member of the sequence, for each M, and proceed as above. This is the strong form of preservation needed at limits.

**1.6 The iteration.** Ground: CH, 2^aleph1 = aleph2. Countable supports, length w2: Laver, Mathias and random forcing cofinally often, and by bookkeeping, for each (K,(x_d),(U_d)) of an intermediate model with K in [0,1]^{w1} as in 1.1, the measure algebra in case (M), P_K in case (Q). All posets are proper of size aleph1 when used, so CH holds at the intermediate stages, the aleph2-chain condition holds and c = 2^aleph1 = aleph2. Limits of countable supports keep "x good over N[G]" (MEMORY: the preservation theorem for closed relations, Goldstern; Bartoszynski-Judah, section 6.1).
*L holds:* pn-12, 1.5, with P_K for Q_K.
*Borel's conjecture holds:* let X be uncountable in the last model. Some X' in X of size aleph1 is in V_0, the model before a Laver step l. Suppose p forces that intervals [I_n], I_n in 2^{l(n)}, cover X'. After increasing V_0 we may assume p in the rest of the iteration. Take N containing everything, x in X' - N, and q <= p generic which forces x good over N[G]. The slalom ({I_n}) is in N[G], so x is in only finitely many of the [I_n]. *Infinitely often* covering is no loss: if X' has strong measure zero, then it is covered infinitely often by such a sequence (split omega into infinitely many infinite sets and use each for a cover). Contradiction. QED
s = aleph2 by the Mathias reals. Without them s is not computed here.
*Values:* ~BN, ~X, ~D, Hu, Me, M, ~R, ~C, Z, O, L, ~Co, C2. Not decided here: E and the rest.

## 2. L => ~Mp: where it stopped
The case (Q): does P_K preserve P-points? For a name X of a subset of omega and a condition, the wish is a set Z in the ultrafilter such that for each finite z in Z the family of the stems r of conditions forcing z into X satisfies 1.3. If this fails there are countably many bad z with measures m_z. One measure m, the weighted sum of the m_z, gives a bad z again, but only with m(W_r) small, which says nothing about m_z(W_r) for late z. **Stop:** no way to treat all m_z with one bound. The case (M) without random reals (joint-values-3.md, 2.6, item 1) was not touched. Nothing on the other side.

## 3. Log (`date`, UTC)
| Reading | Work since the reading before |
|---|---|
| 06:28:13 | start |
| 06:36:25 | reading; the whole of section 1; section 2. One interval, not separated by question or side |
| after 06:36:25 | values files looked through; then stopped at the coordinator's request; writing |

So about 8 minutes in all, far below 30 minutes per side for L => ~Mp, and none for Al => J.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
