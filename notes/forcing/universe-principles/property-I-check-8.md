# Property I, check 8: `property-I-8.md`, Theorem 34, Lemmas 31-33, 36, 37, Proposition 35

Second reader, 23 December 2026, begun 04:27:31 UTC (`date`). Nothing was compiled. READ: property-I-8.md in full; from this session also 7b, 7c, checks 7b and 7c, property-I-2.md sections 2-3; perfect-normality-16.md, sections 1-5. MEMORY = not looked up. PROVED HERE = mine, no second reader.

## 0. Errors first

1. **Definition of Good+, repair needed (used in Lemma 33, Claim 1).** "B^(a) clusters" is asked for all finite H inside omega1. Claim 1 proves it only for H inside delta; "for H not inside delta by elementarity, as the statement for fixed u is one about M" is not enough when r_a is not in M.
   For each single u < r_a elementarity gives a bad H_u inside delta if some H is bad, but there are infinitely many u and the union of the H_u need not be finite. **Repair:** define "clusters below delta": for each finite H *inside delta* some Y in B^(a) misses w_H, and use this in Good+. The notion becomes stronger, and every proof uses only H inside delta (section 1).
2. **Good+ must also give Y in M.** A point y that extends x|delta can lie in a_delta; then n_sigma(y) is undefined, S_e does not see it, and no clopen set of M inside a_delta contains it. **Repair:** Good+ says "some Y in B^(a) cap M is contained in a_delta". A point y in M, different from x, does not extend x|delta. Lemma 31 gives such Y by its remark (3), and the other lemmas keep it.
3. **Prop. 35, wording:** the least elements of the removed segments must stay in the domain of f (as T0 in 7b, 8.2). Without them a new branch could pass through uncountably many segments.

| Item | Verdict |
|---|---|
| Lemma 31, remarks (1)-(3) | CORRECT, with repairs 1, 2 |
| Lemma 32 | CORRECT, with repairs 1, 2 |
| Requirements and ultrafilters | CORRECT |
| Lemma 33, Claim 1 | CORRECT AFTER REPAIR (1, 2) |
| Lemma 33, Claim 2; the coin; M(D_nu) | CORRECT |
| Theorem 34 with all values | CORRECT AFTER REPAIR (1, 2) |
| Proposition 35 and the count of branches in W[b] | CORRECT AFTER REPAIR (3) |
| Lemma 36, Lemma 37 | CORRECT |
| The poset Q^T | an outline, as the file says; not judged |

*Contradictions looked for.* b = aleph1 < s = cov(M) = c = aleph2 is consistent (Shelah; matrix iterations, MEMORY) and occurs in the repository's cell 3 rows with trees. An uncountable Q-set does not bound b from below. M(D_nu) adds Cohen reals, as D_nu is not Ramsey (7b, Lemma 13), which is allowed here. The table tool at level `paper` reads the entry and reports no conflict.

## 1. The steps, with Good+ as repaired

**Lemma 31.** The finite condition for g_sigma has domain inside N; H = e_delta[N] is inside delta; Y in M missing w_H exists by elementarity, since u is in M. The y in Y have n_sigma(y) >= N, finitely many values, so both constant values are dense. So both occur, whatever s_x(delta) is, even if it depends on g_sigma. Labels are in V, so the r_a are in V_mu'. For infinity: the c_delta with index >= delta are Cohen over V[(c_xi : xi < delta)].
Remark (2): the function "next 1 of c_delta" is above h at infinitely many places, so these aleph1 functions are unbounded.

**Lemma 32.** If p' forces (u,Y') in B^, Y' missing w_H and inside w_E, compactness of (w_E minus w_H)^n gives (u,Y) in B^\*; E need not be inside delta. The hit found in M is a clopen c and a condition q in M which forces a member (u,Y') with Y' inside c, u < r_a; as c, u are in M, Y' can be taken in M[G]. (ii): the finite support of q is inside M, and p has no support in M above alpha'. Correct also below a condition that is not in M, which Theorem 34 needs.

**Requirements.** For finitely many finite partitions take the common refinement; the piece with members of all given requirements above each k exists by the pigeonhole principle. Compactness gives D. The converse holds as D chooses a piece.

**The step delta.** *Guess:* M cap nu is the image of delta under the bijection for nu, and G_nu cap M is read off through the enumeration of P_nu; both are in M as nu is. So for one right guess at delta the reading is right for all nu in M at once, and mu is found from its place in M cap (nu+1).
*Claim 1.* Each requirement of R_delta or S(f^,H,a) depends on a real of M (a set of pairs (u,s)) and a label: the steps below delta use countable structures which are elements of M, and the sequence of the reals used is in M. The pattern of A on b is a finite sequence. So B^ is in M. For H inside delta, consistency of R_delta with the S(f^j,H,a_j), jointly by the choice of Phi, gives n and finite Z_j whose points miss w_H.
So B^(a) clusters *below delta*. Good+ gives Y in M; by elementarity the witnesses Z_j and H_j are in M, as S_e requires. All points have g_sigma(n_sigma(y)) = 1 - s_x(delta). The uncoloured requirements belonging to Phi can be treated together with the old ones. Correct.
*Coin.* If only one R'_e is consistent, it is the right one by Claim 1; if both are, the coin is right. If the guess is wrong, any consistent choice is harmless.
*Claim 2.* D_nu contains the E_b^A and makes R_{delta+1}, which contains all sets S(f^',H,a') of Phi, and the new S(f^,H,a), H inside delta, positive. So (f^,a) could be added to Phi, hence is in it. Correct.
*M(D_nu).* (t,B) forces B^(a) to cluster below delta. For H inside delta and B1 in D_nu, compactness over finitely many (t u s,B_i) with one stem gives (u,s,Y) in f^_H; s may be taken nonempty and above k. The rest is correct. For infinity Y is decided outright and no compactness is needed.

**Theorem 34.** *Long points:* a branch of Gamma_mu in a later model is in V_mu by sigma-centredness; the entry stages increase strictly, so cf(mu) = omega1. *The order of the choices:* the condition p is in M_delta; it is extended in P_mu to decide s_x(delta), which is possible since x is in V_mu, and then at the coordinate (mu,delta), which is not in M_delta. The coins are added in block mu before the first ultrafilter of that block. Lemmas 32 and 33 work below this condition. A sequence Y in M_delta is treated by the sets {y_j}, j > m. Correct.
*Values.* s: m_nu is unsplit by V_nu. cov(M) and c: Cohen reals, length omega2, CH at intermediate stages. non(M) >= s. b = aleph1 as above, so t = aleph1. d >= cov(M) > aleph1, hence ~Pa (MEMORY, and by the rules of the yaml files). ~Z since sets of size aleph1 are Rothberger. ~Co since t = aleph1. The Souslin tree of L survives finite supports of sigma-centred posets (standard).
*Q-set:* D_nu contains E_z for z in A_nu and the complements for the others. "phi in E_z" depends on a finite part of r_z, so {z : m_nu almost inside E_z} is relatively F_sigma, and so is its complement. For ~I the end of I-2, 3.4 applies: all points long, characters aleph1 < c.

**Proposition 35.** T is Souslin in W', so b, generic over W', preserves omega1, and f_b is in W'[b]. x meets the domain of f_b in a countable set; each segment that x enters has its least element on x and in the domain, so x enters countably many, one of them uncountably often. So x is one of the branches in W[b]. W' is a generic extension of W and b is generic over it, so W' cap W[b] = W. Correct.
*Branches in W[b]:* T adds no omega-sequences, so step (3) is sigma-closed over V1[b] and no node set or real changes; Lemma 17 applies there; M(D) is sigma-centred there. Correct.

**Lemma 36.** For Miller forcing the pieces above the infinitely many successors are in M one by one; the fused tree is not in M, but it is a condition, and the part above each node of the n-th front lies in the n-th dense set and forces the n-th hit. Silver forcing: finitely many assignments at each step. Correct.
**Lemma 37.** If h(l_k) > l_{k+1} for almost all k, then for N from l_k up to l_{k+1} the next element of l is below h(N), as h does not decrease; so h dominates. The set of the good k is in V'[l], since h is in V'. Correct.

## 2. Cell 3 without a Souslin tree: own attempts, no proof

The thoughts on (A) and (B) fall into the interval of the reading (04:27:31 to 04:31:08) and have **no separate stamps**.

**(A) Forcing with S, or with Sp(E), along (PN) of part 16.** Forcing with S itself keeps Good+(M,x) if the branch of t in S_delta below delta passes a node which forces the hit. The set of these nodes is dense in S cap M, but not in M, so a t may avoid it. If this happens at stationarily many delta, one gets nodes t^delta as the family (p_i,s_i) in part 16, 3.2. Two things fail when this proof is carried over:
 * *Uncountable is not enough.* In part 16 the thinned set J is only uncountable. Here goodness of x speaks of stationary sets: for an uncountable nonstationary set of delta one can choose, using the free bits in the disjoint intervals [i,delta_i), points that are in no a_{delta_i}. So all index sets must be stationary. The limit step and the sigma-centred step survive this. In 3.2 (B) one then only knows that no <_W-chain is indexed by a *stationary* set, while the poset Q_Y needs that there is no *uncountable* chain.
 * *Different birth stages.* x is in V_mu, not in the ground model, and a tree of a later stage must be killed for all mu below it at once. For one mu all x can be treated together ("nice" = all x of V_mu stay good), but S may be of case (A) for one mu and of case (B) for another. I have no common choice.

**(B) Specialising every S by finite functions cannot work in general, under a condition on S (PROVED HERE).** *Suppose E0 is stationary, t^delta is in S on a level >= delta (delta in E0), and y_beta (beta < omega1) are points different from x with nodes s_beta such that*
 (i) *y_beta in a_delta implies s_beta < t^delta, for delta in E0 and club many delta above beta;*
 (ii) *for each finite H and each finite set R of nodes other than the root there are uncountably many beta with y_beta outside w_H and s_beta above no member of R.*
*Then the poset Sp(S) of finite functions into omega that are injective on chains forces a set clustering at x and stationarily many delta at which it has no hit.*
*Proof.* By ccc and a fixed k some condition containing one (t^delta,k) forces E_k = {delta in E0 : f(t^delta) = k} to be stationary. B = {y_beta : f(s_beta) = k} clusters: given q and H, (ii) with R = the nodes of q with value k (the root may be left out of the domain) gives uncountably many beta; as only countably many nodes are below nodes of q, some (s_beta,k) can be added to q.
For delta in E_k and beta below delta, delta in the club: y_beta in B cap a_delta gives s_beta < t^delta with the same value k, which is impossible. QED
I do not know whether such a Souslin tree S occurs in the iteration. **This is a sharper form of the stop in property-I-8.md: show that no S of an intermediate model satisfies (i), (ii), or treat these S by forcing with S,** where the branch contains the s_beta of its hits. A tree that needs a branch for one x and a specialisation for another is not excluded.
Plain S needs, beyond this, that no uncountable Q-set appears; not examined.

**The 30-minute standard is far from met for these two rows.**

## 3. Values

`finite-set-goodness-qset-tree` set to `checked: true`: the two repairs change the definition of Good+ and leave the construction as it is. Only the file in `` was edited.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
