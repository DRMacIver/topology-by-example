# Property I, check 9: `property-I-9.md`, section 1 (Theorem 40) and Lemma 41

Independent reader, 23 December 2026. Nothing was compiled. READ: property-I-9.md; 7b sections 3, 6, 8; 7c sections 6, 7, 9, 13, 14; checks 7b, 7c, 7d, 8; property-I-8.md; property-I-2.md section 2 and Lemma 6. MEMORY = a standard fact that was not looked up. PROVED HERE = mine, no second reader.
As in the manuscript, S is the Souslin tree, Gamma the tree to be sealed, C the club of levels.

## 0. Errors first

1. **Lemma 41 is WRONG as stated ("any number of copies").** It fails for aleph1 or more copies (section 5, with a counterexample). The proof breaks in (3): the fusion treats only the countably many coordinates in the support of q, and a coordinate outside the support can still matter. The lemma is correct for countably many copies. Theorem 40 does not use it.
2. **(O) in the proof of Theorem 39 is false as worded.** It asks for control of the supremum *below* l. What is needed is control of the *value* at l, once l is in the domain. Repair in section 3.
3. **The Q-set part has a gap in R1 for names.** The margin of a promise is an S-name. It can take infinitely many values on S_delta, with infimum 0, so "increments below the margin" is not a number that the function Phi can use. Repair in section 4: Phi activates pairs (promise, t) with t in S_delta.
4. **(k3)^S, second part:** the node s must be required to have level below g. Otherwise the statement does not reflect to N. Repair in section 2.
5. Small additions: d' in (k2)^S must be a limit point of C; in Theorem 39 the models N_m are chosen during the construction, so the sequence (N_m) is not in N' (section 3).

**Theorem 40 stands after these repairs.** The entry `sealed-names-plain-tree` is set to `checked: true`. The repairs of items 2 and 3 are mine and have had no second reader.

| Item | Verdict |
|---|---|
| Setting: coherent S, branches of S in W[b], Gamma0^{a\*b} | CORRECT (existence proved in section 1) |
| (k1)^S | CORRECT |
| (k2)^S | CORRECT, with d' a limit point of C |
| (k3)^S | CORRECT AFTER REPAIR (item 4) |
| (k4)^S, Theorem 38, sealing | CORRECT |
| Theorem 39 | CORRECT AFTER REPAIR (items 2, 5) |
| Theorem 40: S stays Souslin | CORRECT |
| Theorem 40: branches of Gamma_mu, goodness, not I | CORRECT |
| Theorem 40: no uncountable Q-set | CORRECT AFTER REPAIR (item 3) |
| Theorem 40: the other values | CORRECT, given the standard theorems listed in section 4 |
| Lemma 41 | WRONG for uncountably many copies; CORRECT for countably many |

**Contradictions looked for.** Gamma_mu contains S from some stage on, and sealing by a function in the model would destroy S (7c, Proposition 26(i)). Here the function is only an S-name, and Gamma0^b leaves out a final segment of each a\*b. Every node s of S lies on some a\*b, so all of S is covered by aleph1 branches in W[b]. A strictly increasing map on the rest therefore does not conflict with S being Souslin in W.
For an incoherent tree this would fail, which agrees with the correction at the head of section 1 of the manuscript.

## 1. Setting, (k1)^S, (k2)^S

**Existence of S (PROVED HERE, in place of the citation).** Under diamond build e_alpha : alpha -> omega and let level alpha of S be the set of all finite changes of e_alpha. At a limit lambda let A be the guessed maximal antichain of the part below lambda, let lambda_n increase to lambda, and list all finite functions a_n on lambda, each infinitely often.
Build s_n increasing in S, of length at least lambda_n. Given s_n with dom a_n inside its length, extend a_n\*s_n to a node t above a member of A and of length at least lambda_{n+1}, and let s_{n+1} be t with the values of s_n restored on dom a_n. It is a finite change of t, so it is in S. Let e_lambda be the union of the s_n.
Each restriction of e_lambda is a restriction of some s_n, so coherence holds. A node s of level alpha < lambda extends to s followed by e_lambda on [alpha,lambda), a finite change of e_lambda, so S is normal. Each finite change of e_lambda passes through a member of A, so A stays maximal. Hence S is Souslin. QED

**Branches of S in W[b].** Let c be an uncountable branch in W[b]. For each alpha < omega1 the functions c|alpha and b|alpha differ at finitely many places. A subset of omega1 all of whose countable initial parts are finite is finite. So c = a\*b for a finite a, and b is a finite change of c, which gives W[c] = W[b]. The change by a is an automorphism of S above the level sup(dom a)+1, so a\*b is generic, and names may be evaluated at a\*b. CORRECT.

**Gamma0^{a\*b}.** In W[a\*b] = W[b] all uncountable branches of Gamma have been treated. An uncountable chain in Gamma0^{a\*b} would determine such a branch and would meet its removed segment in at most the least element, so it would be countable. The club C exists because S is ccc.

**(k1)^S.** S adds no new countable sets, so each F_g is a finite set in W. If F_g kills Z, finitely many sets {u : (s,r) lies below u_i} cover Z up to a countable set, so one of them is in U. Fix i for uncountably many g.
For two such g some u is in both sets. Then both s_g are initial parts of a_i(u)\*b, and both r_g are below v_i(u). So the s_g form a chain, and so do the r_g. The level of s_g is above g, so the s_g generate an uncountable branch, which is a\*b for one a. The index of r_g is below the level of s_g, which is in C, so s_g decides that r_g is in Gamma0^{a\*b}.
Since r_g is not in Gamma^g, there are uncountably many different r_g. This is an uncountable chain in Gamma0^{a\*b}, a contradiction. CORRECT. The tuples may use uncountably many different a; this does no harm.

**(k2)^S.** *The level at which n(j,F) is decided.* There are countably many j. For each j and each finite F the value n(j,F) is an S-name for a number, so it is decided by all nodes of some level l(j,F) < omega1. The same holds for the bound d(Z_{j,n(j,F),F}). The pairs in F have levels and indices below omega1, so club many d' are closed under these functions for all F below d'.
The sets F_l are below d' because every pair (s_k,r_k) was replaced by (s_k|c,r_k) with c < d'. For this c must be in C, above d and above the index of r_k, so **d' has to be a limit point of C**, which is again a club condition. There is no circle: d' is chosen first, then the list, then the F_l.
*Growth.* Let b pass through s and let u be in Z_{j,n_l,F_l}. If k < l and (s_k,r_k) were below a coordinate of u, then (s_k|c,r_k) in F_l would be too. So the supremum grows by at most the sum of the w_k with k >= l, which is less than 1/n_l. The function is strictly increasing because each new node adds a positive weight, and old nodes are never above new ones. The bound d(Z_{j,n_l,F_l}) <= d' gives the promise over d'. Each b passes through one s in S_{d'}, so all b are served. CORRECT.

## 2. (k3)^S and (k4)^S

**(k3)^S, repair.** The nodes t_i and t are cut to the level N cap omega1; by coherence t_i = a_i\*t with a_i a finite subset of N, so a_i is in N. Then t is lengthened to decide the position of the v_i. After this lengthening "some s < t" may give an s outside N. So the negated claim must read:
*for each g there are t^g, (v_i^g) such that no p' <= p in D with first part of index below g has sup_{p'}(a_i\*t^g,v_i^g) <= c_i + eps/2 for all i and forces some s < t^g **of level below g** into A.*
For g in N the original t, v_i are a witness: a p' as excluded has its first part and s in N, so by elementarity some p'' in N has the same first part, is in D, is below p and forces s into A, against the failure of the claim. At the end choose g above the index of the first part of p', above d(p') and above the level of s. This is possible, since uncountably many g are available.
If F is empty the promise Z would consist of empty tuples. In that case add one arbitrary pair (t,v) with v outside N to F.
The rest is right. Z is forced by r to be uncountable, since v_i^g is not in Gamma^g. The new condition satisfies its promise, because after (k2)^S all of Z has suprema at most c_i + eps/4 and the domain is above d(Z). Uncountably many controlled tuples give uncountably many controlled indices g. A condition above r' that forces t^g into b also has s in b, so s < t^g. CORRECT AFTER REPAIR.

**(k4)^S: are the task names in N'?** Yes. At the moment when a statement is decided, W_l is defined from the following finitely many parameters: Z_j, p_m, finitely many conditions p' of M, the finite set A_l, the enumerations, h, and the finite data. M is a countable element of N', so M is a subset of N'. A_l is a finite set of pairs of level and index below delta', which is why the replacement of s_k by s_k|c is needed. S_delta is a countable element of N', so its members are in N'. Finite sets of ordinals below delta are in N'.
So W_l, as an S-name, is in N'. For any statement about it the nodes deciding the statement contain a maximal antichain in N', which is countable and so bounded below delta'. Hence every s in S_{delta'} decides it. For the same reason d(W_l), taken as one bound for all b, is below delta'. The whole sequence of choices is not in N', and it is not needed there.

*Data.* v_i in Gamma^delta: the member t_i of S_delta below a_i\*b and v_i are made constant, while a_i itself need not be constant. v_i of type 1: the finite set of a < delta with number of v^a(v_i) above h(a), and the place of t_i in the list of S_delta. v_i of type 2: the bound. There are countably many possibilities, so one has uncountably many u.
*Exceptional steps.* If no suitable p' in N_m serves all exceptional tasks, assign i(p') to each p'. N_m is countable, so s_i forces that only countably many members of W_{l_i} are controlled by some p' with i(p') = i. Different tasks have incompatible s_i; (k3)^S still applies to all nodes together because S is coherent. The contradiction is as written.
*End.* The total growth after activation is at most eta/2, and the extension to delta' adds less than eta/2. The new pairs with number below l lie below no member of W_l. All tasks (j,s) are served, so q is a condition. It is below all p_m, so Q^S is proper and adds no new omega-sequences.
*S stays Souslin.* q forces a member of A below each t in S_delta. A member of A of level at least delta would be above some t in S_delta, hence above another member of A. So A is countable. CORRECT.

**Sealing.** For b generic over W', the union of the f_{b|d} is a strictly increasing real function on Gamma0^b. The rest is Proposition 35 with the repair of check 8 (the least elements of the segments stay in the domain, as is the case here). CORRECT.

## 3. Theorem 39

**P1, repaired statement.** Let c not be eps-free for p, with counterexample N, F = {(t_i,v_i)}, t_i = a_i\*t, t long enough to decide the positions. If v_i lies in a removed segment with least element l in N, put (a_i,l) into L; if l is not in N, replace v_i by l. The remaining pairs are the coordinates of the obstacle. By elementarity there are for each g < omega1 a node t^g and v_i^g as before, where in addition *t^g forces for each (a,l) in L that l is the least element of a removed segment for a\*b*, and:
 (O) *if p' <= p forces A cap c nonempty, has a first part of index below g, and for each (a,l) in L has **f'(l) <= sup_p(a\*t^g,l) + eps at a\*t^g if l is in the domain of p', and sup_{p'}(a\*t^g,l) <= sup_p(a\*t^g,l) + eps otherwise**, then sup_{p'}(a_i\*t^g,v_i^g) > e_i + eps/2 for some i.*
 (Points of L already in the domain of p impose nothing and are left out.)
The version in the manuscript asks only for the bound on the supremum below l. A p' with a large value at l itself satisfies that hypothesis and can control all v_i^g, so that version does not follow from the failure of freeness.

*From (O) back to finite sets F, as P2 needs.* Given N, let g = N cap omega1. Lengthen t^g to t' so that for each (a,l) in L the node a\*t' decides some v_l > l outside N in the segment with least element l; the segment is uncountable. Let F consist of the pairs (a_i\*t',v_i^g) and (a\*t',v_l). For p' in N the supremum at (a\*t',v_l) is f'(l) if l is in the domain of p', and the supremum below l otherwise. So no p' <= p in N forces A cap c nonempty with increase at most eps/2 on F.

**P2.** One N and the union of the sets F_j; (k3)^S inside N below p' with the dense set "some j with A cap c_j nonempty is decided"; eps/4 + eps/4 = eps/2. CORRECT.

**P0.** (a) The p_i form one decreasing sequence and each p'_i leaves it once, so the control is eta/8 for almost all i. (b) The nodes a\*t^{beta,g}|delta vary with g, but S_delta is countable and the statement for fixed g holds for almost all i, so a pigeonhole over g gives i_beta and B_beta.
(c) r is a condition: all of Z_beta has suprema below e^beta + eta/4 after the extension, and the domain is above d(Z_beta). r forces nothing about S; if r'' <= r forces y_i into w_beta, some node above r_beta forces uncountably many controlled t^{beta,g} into b, and one such g exceeds the index of the first part of r''.
The points of L_beta are in the domain of r, and their *values* there are at most sup_p + eta/4. That is the hypothesis of the repaired (O). (d) K_i is defined in W from Q^S, X is compact in W, and the finite intersection property is (c). CORRECT with the repaired (O).

**Theorem P.** Freeness is applied to F_m together with the pairs (a_i\*t_j,v_i) of the tuples u^j. The levels of these nodes are at least N_m cap omega1, as the definition of freeness asks.
*Addition.* N_m is chosen after p_m and c, so the sequence (N_m) cannot be put into N' in advance. It is enough to choose N' with M, h and the enumerations in it. Every N_m is an element of M, hence of N', and the exceptional sets are described as finite sets of ordinals a < delta (and not of step numbers m). Then all names W_l are in N' as in section 2. CORRECT AFTER REPAIR.

## 4. Theorem 40

**S stays Souslin.** *Hits:* for p in M and a name A in M of a dense open set, D' = {s : some p' <= p forces s in A} is dense and in M. As S is Souslin, a maximal antichain inside D' is bounded below delta, so each t in S_delta has some s < t in D', and p' can be taken in M.
Sigma-closed steps meet countably many such tasks along a sequence in M. For countable-support products of Sacks forcing a fusion step has finitely many cones, and each cone gets its own s. For countable-support iterations the hit is made in M[G_{alpha_n}], where S is Souslin by induction. For M(D), uncountably many conditions deciding members of an uncountable antichain would include two in one centred piece, so two members would be compatible. CORRECT.
So Miyamoto's theorem, mentioned in property-I-8.md, is not needed.

**At most aleph1 branches in W[b].** Let V1 be the model after step (2) of the block. S adds no omega-sequences, so H' is still sigma-closed in V1[b], and it is generic over V1[b] by the product lemma. The levels of Gamma_mu have size aleph1 < c there, so Lemma 17 gives no new branch. H' collapses the value of 2^{aleph1} of V1[b], which is that of V1, as S is ccc of size aleph1.
M(D) is the same poset in the model with b, since there are no new reals, and D is still an ultrafilter. It is sigma-centred and adds no branch (property-I-2.md, Lemma 6). So Q^S is applied with W0 the model after step (3), h given by m_mu, and CH. S is in L, hence in W0. CORRECT.

**Goodness and not I.** A long point for Gamma_mu in a later model is a branch of Gamma_mu, so by the sealing it is in W, and by the sigma-closed and sigma-centred steps in V_mu[(1),(2)], where Lemma 16 applies. All later models have S Souslin, as the sealing requires. Preservation: Theorem 39 and Lemmas 5, 6, 7, 17, 19 of 7b. The end of the argument (no convergent sequence, no point of countable pi-character, characters aleph1 < c) is that of 7b. CORRECT.

**No uncountable Q-set.** Take V\* and the weak diamond as in 7c. S and its levels are in L, so S_delta is a function of delta alone. The colour may depend on N, delta, x_delta and S_delta, and all of these are put into K. The collapse of S cap M is S^delta, and each t in S_delta is generic over N for it, since antichains in M are bounded below delta.
Whether p' in N_m' controls a pair (t,v), t in S_delta, v in Gamma^delta, or forces some s < t into A, can be read in N. By (k3)^S such p' exist, so Phi is a function of N, delta, S_delta, the trace and x. *What does not work as written is the margin.* The number eta with "uncountably many u in Z have sup < e - 4 eta" is an S-name. Different t in S_delta may decide values tending to 0, and then no positive increment is below all margins.

**Repair (PROVED HERE).** Phi takes up *pairs (Z,t)*, Z a promise of the filter and t in S_delta, each pair at infinitely many numbers j. This is possible since S_delta is a fixed countable set. *Activation j with the pair (Z,t):*
 * Let p' be the present condition. Some s0 < t in N decides a rational eta > 0 such that uncountably many u in Z have sup_{p'}(u_i) < e_i - 4 eta for all i.
 * Below s0 apply R1, for names, to the nodes v_i of the members of this set. It works in N with a name for the set. A coordinate whose node has only countably many values is made constant. Of the others, a coordinate is of kind (1) if for every a the values v^a(v_i) are countably many, and of kind (2) if u -> v^{a_i}(v_i) is injective for some a_i. Lengthen s0 below t so that it decides the kinds and the a_i. Let Z' be the resulting name, and let it be no promise at all off s0.
 * By ccc there is one countable ordinal in N above d(Z'), the a_i, and the indices of all possible constant nodes. Extend p' by (k2)^S, with increments at most eta/4, to a domain above this ordinal, and add the promise (Z', e - 2 eta). This is a condition, as all members of Z' have suprema below e - 4 eta + eta/4, and the domain is above d(Z').
 * From now on eps_m' <= 2^{-m'-3} eta, and F contains the pairs (t',v) outside N_m' with t' among the first x(j) members of S_delta and the number of v at most h(m') + x(j). At each step only finitely many eta are in force, so this is possible.
The activation uses x|j only, and the filter is generic over N[trace] for every x, as in 7d, R2.

*On the side of M.* Choose N' countable elementary with M, h, S and the enumerations in N', delta' = N' cap omega1. The tasks are the pairs (Z,s), s in S_{delta'}. List them and give to each a number j, above the length l of the stem of x, at which the pair (Z, s|delta) returns, different tasks getting different j.
When x|j is known, let E_j be the set of the first j new pairs (s_k,r_k), replaced by pairs of level below delta'. The promise (Z', e - 2 eta) belongs to a condition, so E_j does not kill the set of its members with the right margin. If b passes through s, it passes through t and s0, so this set is uncountable.
For a coordinate of kind (2), all but countably many u have v^{a_i}(v_i) outside Gamma^delta. Then the part of v_i in Gamma^delta lies in Gamma^{a_i}, which is in the domain, and nothing changes there. For a coordinate of kind (1) the countable sets of values are covered by countable sets in N, so v_i is of type 1, and the function g with g(a) = the number of v^a(v_i) is in W0, so g <= h + n for some n.
The member of S_delta below a_i\*b has a place in the list of S_delta. So there are a number n and an uncountable W for which all these places and bounds are at most n. The names are in N', so s decides n. Let x(j) >= n, in the infinite set that q\*\* prescribes. Then W is controlled at **every** later step, and no thinning that depends on M occurs.
The total later growth is below eta/2, d(W) <= delta', and the end of Theorem 38 gives the lower bound with w_k at most 2^{-k-3} times the least eta of the tasks with number at most k. So the lower bound of Phi(trace,x) exists in the real Q^S. R3 is unchanged. QED

The poset itself keeps S, and by the preservation above so does the iteration. So the tasks (t,A) need not be treated by Phi, though it does no harm.

**The values.**

| Values | Reason |
|---|---|
| ~BN, C2 | c = kappa = aleph2 |
| ~X | 2^{aleph1} = c, since subsets of omega1 appear at stages before kappa (kappa-chain condition) |
| ~D, Hu, Me, M | s = b = aleph2 by the reals m_mu; d >= b; non(M) >= s |
| ~R | cov(M) = aleph1: all steps have the Laver property; Q^S adds no reals |
| Z | Proposition 24; it uses the steps M(D) and the Laver property afterwards, both unchanged |
| E | the paragraph above |
| ~O | S |
| ~C, ~Co | t = aleph1, as points of character aleph1 are not limits of sequences; MA(aleph1) also fails because of S |
| ~Pa | d > aleph1 (MEMORY; also a rule of the yaml files) |
| ~I | X_Gamma |

So the row is 2B, plain, with a Souslin tree. "2B, plain, T" in the text means this row; the property with code T is not claimed, and the entry rightly leaves it out.

*Quoted theorems used (MEMORY, not looked up):* countable-support iterations preserve properness and the Laver property, with the kappa-chain condition for small iterands; the Sacks property of countable-support products of Sacks forcing; the weak diamond from CH; the Mathias property of Ramsey ultrafilters. They are the ones already used for `sealed-laver-property-plain`. No new quoted theorem enters: the existence of S and its preservation are proved above. An inaccessible cardinal is used, as the entry says.

## 5. Lemma 41

**Counterexample for aleph1 copies (PROVED HERE).** Let P be the countable-support product of omega1 copies of Sacks forcing, (s_alpha : alpha < omega1) the generic reals, and x(alpha) = s_alpha(0). Given p and g < omega1, one can shrink p(alpha) for all alpha < g at once so that it decides s_alpha(0); countable supports allow this. So x|g is in V for every g < omega1.
*x is not in V[H].* Otherwise some p and an H-name y satisfy: p forces x = y. Take alpha outside the support of p, and let pi be the automorphism of P that exchanges 0 and 1 at the first place of coordinate alpha. Then pi(p) = p. For each condition q, pi(q) differs from q at one coordinate only, so the classes of q and pi(q) are equal, and pi does not change the generic of H.
If G is generic with p in G, then pi[G] is generic with p in it, y has the same value for both, and x has different values at alpha. Contradiction. QED
The same argument works for every uncountable number of copies.

**Where the proof fails.** Here for each alpha the conditions below which alpha does not matter are dense, so case (3) applies. The fusion q has countable support, and every coordinate outside it matters below q. So "nothing matters below q" is false.

**Corrected statement.** *Let P be the countable-support product of at most countably many copies of Sacks forcing over V, H the quotient modulo finite changes, and x in V[G] a branch of length omega1 with all countable initial parts in V. Then x is in V[H].*
(1) CORRECT, for any number of copies. In the step from q to q', the condition that decides the next value is carried over with its extensions at the other coordinates, so two conditions below p that differ at one coordinate are compared each time. For two members of the generic of H below p, a common lower bound in H can be changed at finitely many coordinates into conditions below each of them; so they decide the same x|g.
(2) CORRECT, for any number of copies. At the end q' <= q decides x|d. Choose two different nodes of q'(k) and a cone w of the other coordinates that q' meets, at a step where the two nodes were separated. The two restrictions of q' force different values of x|g, a contradiction.
(3) CORRECT for countably many copies: every coordinate is taken up at some step. Two conditions below q that differ only at k_n can be extended equally at the other coordinates into one cone u, and there k_n does not matter. QED

**Consequences.** Theorem 40 uses Lemma 16 of 7b for the product of omega2 copies, and not Lemma 41. Lemma 16 gives goodness of x in V_mu[H][S(lambda)] directly, for the x above as well. In section 2 of the manuscript, (F1) is therefore proved only for countable products, and any use for the step S(omega2) must go through Lemma 16. The heading "(F1) for products of Sacks forcing" should be restricted accordingly.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
