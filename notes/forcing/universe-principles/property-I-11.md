# Property I, eleventh part: further rows with s > aleph1 in which I fails

23 December 2026. Labels as in BRIEF.md. **No second reader for anything PROVED HERE.** Not entered in values-I.yaml. Continues property-I-5, -7, -7c, -8, -9. [B10] = property-B-10.md, section 2, with the repairs S3, S4 of property-B-check-19.md.

## 0. Limits and result first

1. **One row is settled: cell 1, power, no Souslin tree (Theorem 46).** The other 19 rows with s > aleph1 remain without a model of ~I.
2. **The standard of 30 minutes is not met for any group** (log at the end). None of the 19 rows can be listed as open on this basis.
3. For the rows with a Q-set (group (a)) there is only partial combinatorics, with an exact point of failure.
4. A plausible route into cells 2 and 4, one Cohen real at the end, is excluded (Lemma 48).
5. The remark in property-I-5, 1.3 and property-I-7, section 4 ("2^aleph1 > c trees against c steps") is no obstacle: [B10] had already avoided it for c = aleph2, and Theorem 46 does so for c = aleph3.

**The 20 rows before this file** (`universe_rows.py` at level `paper`; T/S = with/without a Souslin tree; all have t = aleph1, not MA(aleph1)):

| Cell | Rows without a model of ~I | Now |
|---|---|---|
| 1 | power S | **~I, Theorem 46** |
| 2 (not Borel) | Q T, Q S, plain T, plain S, power T, power S | open work |
| 2B | Q T, Q S, power T, power S | open work |
| 3 | Q S, plain S, power S | open work |
| 4 | Q T, Q S, plain T, plain S, power T, power S | open work |

There is no 6B row among them. For the six rows of cell 2 the tool lists no model at all, for any property.

## 1. Group (c): cell 1, power, no Souslin tree

**Theorem 46 (PROVED HERE, relative to [B10] and the Lean rule SL => ~I).** *There is a generic extension of L with s = b = cov(M) = non(M) = aleph2 < c = aleph3 < 2^aleph1 and no Souslin tree. So SL holds and I fails.*

*Idea.* Property-I-7, Theorem A, has length omega2 and c = aleph3, hence s < c. [B10] kills all Souslin trees in omega2 steps by one tree order per step, prepared by a countably closed forcing of names. [B10] uses that P_g has size aleph1. Here P_g has size aleph3, and names of conditions for all of P_g would have antichains of size aleph3. So the preparation is split into aleph3 parts, one for each of cofinally many small complete suborders of P_g.

**Ground.** V satisfies CH, aleph3^aleph0 = aleph3 and 2^aleph1 >= aleph4 (L with aleph4 subsets of omega1 added by countable conditions).

**The poset T^I.** Let W satisfy CH, let P be ccc in W with underlying set omega3, and let I be a subset of omega3 of size aleph1 such that P|I is a complete suborder. T^I is the set of P|I-names of triples (a,A,D) as in [B10] 2.1 (a < omega1; A a set of members of omega1^{<omega1}; cl(A) has countable levels; D countable, without the empty sequence; no member of A extends a member of D), with the stronger demand that **1 forces for the whole of P that cl(A) has no uncountable branch.**
Order as in [B10]: 1 forces "stronger", including the clause that a new member t has length >= a and either t|a in cl(A) or a new first value. T^I is countably closed: an uncountable branch of a union lies in one of the cl(A_n).

**Small complete suborders.** By CH in W, every subset of omega3 of size aleph1 is inside some I = N cap omega3, N elementary of size aleph1 with P in N and all countable subsets of N in N. As P is ccc, each maximal antichain of P|I is countable, so it is in N and is maximal in P. So P|I is a complete suborder. The cofinality of [omega3]^{aleph1} is aleph3 in ZFC. So there is a cofinal family J of such I with |J| = aleph3.

**The simultaneous construction.** By recursion on g < omega2: V[H_g] satisfies CH; P_g in V[H_g] is ccc with a dense set of size at most aleph3, taken on omega3; J_g is a family as above for P_g in V[H_g].
 - T_g is the product of the T^I, I in J_g, with countable supports. H is generic for the iteration of the T_g, countable supports, length omega2.
 - T_g gives P_g-names A^I (I in J_g). Let A_g be their disjoint union: members of different parts are incomparable.
 - P_0 adds aleph3 Cohen reals. P_{g+1} = P_g * Col(A_g) * M(U_g) * Hechler * Cohen. Col(A_g) consists of the finite functions to omega with different values at comparable members; U_g is any nonprincipal ultrafilter of the model reached. Finite supports at limits. P = P_{omega2}.

*Step 1: H.* Each T_g is countably closed, so H adds no countable sequences and CH stays. T_g has the aleph2-properness isomorphism condition (pic): let h : N -> N' be an isomorphism as in the definition, the identity on N cap N', with P_g, J_g and a well-order as parameters; let d = N cap omega1 = N' cap omega1.
If I is in N cap N', then I cap N = I cap N', since h fixes a bijection of omega1 and I. So h fixes every name in N of a countable set of sequences of ordinals below d which is built from conditions in I. In such a coordinate the proof of [B10] 2.2 (ii) with S4 gives a common lower bound of the generic sequence of N and its image. (The demand on branches holds, as a branch of the closure of the union lies in one closure.) If I is in N and not in N', then h(I) is not in N, and the two coordinates do not meet.
So the iteration has the aleph2-chain condition (Shelah, VIII 2, MEMORY, as in [B10]); cardinals are kept, and V[H] satisfies CH, aleph3^aleph0 = aleph3, 2^aleph1 >= aleph4.

*Step 2: no uncountable chains.* **Claim.** *In V[H_{g+1}]^{P_g} the order A_g has no uncountable chain.* A chain lies in one A^I. Suppose (t,p) in T_g x P_g forces B to be an uncountable chain in A^I, and let b be its union. This is the proof of [B10] 2.3 with T_g for the product and P_g for the forcing which reads names; the points that change are the following.
 (a) *b is not decided.* If (t',p') forces b = b' for a P_g-name b' in V[H_g], then p' forces b'|x not in cl(A) for some x, A the second entry of t'(I). As (t',p') forces b|x into cl(A^I), whose members lie in V[H_g]^{P_g|I}, some extension (t'',p'') gives a P_g|I-name u with p'' forcing b'|x = u.
 Compute with the I-entry of t'': either p'' (or an extension) forces u outside cl(A''), or take x larger, since cl(A'') has no uncountable branch in V[H_g]^{P_g} either. Add u to D where u is not in cl(A''), and nothing elsewhere. This is a P_g|I-name, and the new condition with p'' forces that no member of A^I extends b|x. Contradiction.
 (b) *Splitting.* As in S3: every t has an extension giving a P_g-name for b|x with 1 on the side of P_g; two conditions r, r' can be extended so that some p'' forces different values; go through a maximal antichain of P_g, which is countable. Only the countable closure of T_g and the ccc of P_g are used.
 (c) *Fusion.* Take a countable elementary N, d = N cap omega1, and conditions t_s in N (s in 2^{<omega}) with t_{s0}, t_{s1} split by 1, meeting the dense sets of N along each branch. The nodes of level d of the closures of the I-entries of all the t_s have one countable list of P_g|I-names y. For each y the s for which t_s decides no b|x differently from y|x form a chain. By the ccc of P_g each y excludes only countably many branches c in 2^omega of V[H_g].
 For another c let t* be the lower bound of the t_{c|n}, with height d in the coordinate I. It decides b|d by a P_g-name z, and 1 forces z not in cl(A*). Some (t1,p1) below t* gives a P_g|I-name u with p1 forcing z = u; u names a sequence of V[H_g]^{P_g|I}, and as T_g adds no countable sequences this u can be used with t* itself. Add u to D where u is not in cl(A*). Then (t**,p1) forces that no member of A^I extends b|d. Contradiction. QED (Claim)

*Step 3: ccc.* A tree order (the predecessors of each element are well-ordered) without uncountable chains has a ccc poset Col, whatever the sizes of its levels (Baumgartner, Malitz, Reinhardt, MEMORY, used in the same form in [B10]). So Col(A_g) is ccc in V[H_{g+1}]^{P_g}; the other factors are sigma-centred. Countably closed forcing keeps ccc posets ccc and adds no countable sequences to their extensions ([B10] 2.2 (i)). So P_{g+1} is ccc in all later V[H_{g'}] and in V[H], and U_g and the Hechler poset are the same there.
A_g has size aleph3 (aleph3 parts with countable levels) and c = aleph3 at each stage, so P_{g+1} has a dense set of size aleph3.

*Step 4: no Souslin tree.* Let S be a Souslin tree on omega1 in V[H]^P. Its name uses aleph1 conditions. By the ccc of P and the aleph2-chain condition of H it is a P_g-name in V[H_g] for some g < omega2, and by the choice of J_g it is a P_g|I-name for some I in J_g. S has no uncountable branch in V[H_g]^{P_g}, as this model is inside the last one. So S may be coded as a set of sequences and added to a condition of T^I, with a new first value (the levels stay countable; the demand on branches holds for the whole of P_g after passing below a condition and mixing).
By genericity A^I contains a copy of S (above some level). Col(A_g) makes it a union of countably many antichains, so S is not Souslin. Contradiction.

*Step 5: cardinal characteristics.* As in property-I-7, Theorem A. aleph1 reals of the last model are in some stage g < omega2. The generic set of M(U_g) is split by none of them, the Hechler real dominates them, the Cohen real avoids the meagre sets coded by them. So s, b, cov(M) >= aleph2. The Cohen reals of the omega2 stages are not meagre, so s <= non(M) <= aleph2. c = aleph3 since P has size aleph3 and P_0 adds aleph3 reals; 2^aleph1 >= aleph4. QED

**Values:** ~BN, X, ~D, ~C, Hu, Me, R, M, E, ~Z, ~Co, O, ~Pa, ~C2, ~TC, SL, ~I. (~C, E, ~Co from X; ~Z from R; ~Pa from Me.)
The row tool on a scratch copy, with this entry at level `paper`, read it; the row left the list, and 19 rows remained.

**Places for the second reader:** (1) step 2 (a) and (c), the passage from a P_g-name of b|x to a P_g|I-name u; (2) the pic for the product over J_g, where |J_g| = aleph3; (3) the demand "1 forces for the whole of P_g" in T^I, which is needed because P_g may add a branch to a tree of V[H_g]^{P_g|I}; (4) step 4, mixing.

## 2. Cell 3, power (and plain) without a Souslin tree

**Lemma 47 (PROVED HERE).** *Let A be a tree order without uncountable chains such that for each countable A0 inside A the sets {x in A0 : x < t}, t in A, are only countably many, and only countably many t lie below members of A0. Let F be a family of functions such that every uncountable subset of F is unbounded. Then Col(A) forces the same for F.* [B10] 2.1 gives such orders.
*Proof.* Suppose uncountably many c_i in F have conditions p_i forcing c_i <= f from n on, one n for all i. Let A0 be countable and contain the domains of the conditions in fixed countable maximal antichains deciding f(m), m < omega. Which members of these antichains are compatible with p_i depends only on p_i|A0, on the finitely many traces of the other nodes of p_i with their colours, and on finitely many nodes below members of A0 with their colours. So there are countably many types.
Uncountably many i have one type. Let g(m) be the least value of f(m) forced by a member of the antichain compatible with this type. Then c_i(m) <= g(m) for m >= n and all these i. Contradiction. QED
So the posets of [B10] against Souslin trees are harmless for b = aleph1.

*Point of failure 1 (one column, finite supports, c = aleph3).* After Col(A_g) one needs an ultrafilter U, in a model with c = aleph3, such that M(U) keeps a given unbounded family of size aleph1 unbounded. With c > aleph1 I know no construction except along a filtration of the reals into aleph1 models (the matrix of property-I-5, 1.2).
*Point of failure 2 (matrix).* Let V_a (a < omega1) be the rows. Col of the part of the tree order in V_a is completely embedded with respect to V_a only if, for a node t outside V_a, the branch of its predecessors in V_a meets the dense sets of V_a (then it is enough: for a maximal antichain in V_a, the nodes r such that some member of it uses no given colour at a node comparable to r are dense). If the branch avoids a dense set of V_a this fails, and I could not exclude such trees: the row V_a is uncountable, so being Souslin gives genericity only over countable models.
*Point of failure 3 (names as in section 1).* Prepare U_g by countably closed forcing of names of F_sigma filters. For the whole of P_g the names form antichains of size aleph3 = c. For the small P_g|I the ultrafilter U^I has to keep unboundedness against names of functions in V^{P_g} which are not in V^{P_g|I}.

*Plain S and Q S by the guesses of property-I-8, Theorem 34.* At a guessed delta let S_delta be the level of a Souslin tree S to be specialised. For one task (a clustering family B^ in M and a colour) call a finite F inside S_delta *bad* if every hit in a_delta uses a node of that colour below a member of F.
 **Observation (PROVED HERE).** *If the families stay clustering when finitely many given nodes of S cap M are forbidden, two bad sets for the same task are never disjoint.* For if F, F' are disjoint and bad, forbid the finitely many common predecessors "t and t' meet at r", that is the colour at the nodes below the largest such r. *This proves it only for hits that use one new node; for hits with several new nodes one of them may lie below F and another below F'.*
 So for one-node tasks finitely many nodes of S_delta can be left out of the part of S that is specialised. *Point of failure:* there are countably many tasks at delta, and with labels aleph1 many; together they may exclude all of S_delta. This sharpens section 2 (B) of property-I-check-8: there one task excludes nodes for many delta.

## 3. Group (b): adding Cohen or other reals at the end

**Lemma 48 (PROVED HERE).** *Let V0 satisfy CH, let W be an extension of V0 with the same omega1 and with the Laver property over V0, and let c be Cohen over W. Then s = aleph1 in W[c].*
*Proof.* For a decreasing sequence O = (O_j) in V0 of dense open sets of 2^omega let t_j(c) be the least t >= j such that the cone of c|t is inside O_j, and S_O = {j : c(t_j(c)) = 1}. There are aleph1 such sets. Suppose no S_O splits a given infinite X = {x_0 < x_1 < ...} in W[c].
For each O some condition p and some N (from countably many pairs) force that all x_n, n >= N, are in S_O, or that all are outside. If q <= p decides x_n = j, n >= N, then the cone of q is inside O_j; otherwise q could be extended to give the bit c(t_j) either value.
For each pair (p,N) fix in W a descending sequence p >= q_N >= q_{N+1} >= ... with q_n deciding x_n = j_n, and a point y_p in all the cones. It depends on (p,N) only. Then y_p is in O_{j_n} for all n, so in all O_j. So for each O in V0 some y_p is in the intersection of the O_j.
But by the Laver property there are in V0 consecutive intervals I_n with 2^{|I_n|} > n^2 and sets Z_n of at most n^2 elements of 2^{I_n} such that for each of the countably many points y_p, y_p|I_n is in Z_n for almost all n. So one meagre set coded in V0 contains all y_p. With dense open O_j whose intersection misses it we have a contradiction. QED
*Consequence.* A Cohen real over a ground set of reals makes this set strong measure zero, so it would turn cell 2B into "not Borel". But over the sealed model (Laver property: 7c, Prop. 24) it also gives s = aleph1. So it leads neither to cell 2 nor to cell 4. The same for finitely many Cohen reals.
*aleph1 Cohen reals* give non(M) = aleph1, so s = b = aleph1. *aleph1 random reals* give s <= non(N) = aleph1.
*Cohen steps inside the blocks* give cov(M) > aleph1, so cell 1 only (7c, section 11). *Hechler type reals* make b > aleph1, so they do not help in cell 3, where b = aleph1.
*Point of failure for cell 2:* one needs, cofinally often, a proper step after which a fixed uncountable set of old reals is guessed infinitely often at given lengths k_n, without Cohen reals, and which strongly preserves the long points. No candidate was tested.

## 4. Group (a): 2B with a Q-set

As in 7c, section 10 (q2): one needs, for A inside Y = {r_z : z < omega1}, a Ramsey ultrafilter D on the countable set Clop of clopen sets of 2^omega with (\*), such that D-almost all c contain r_z for z in A, and D-almost all c omit r_z for z not in A. Then M(D) codes A. This is statement (R) for one natural independent family.

**4.1 Large sets (PROVED HERE).** For countable d inside Y call H inside Clop *d-large* if for each finite partial e : Y minus d -> 2 and each finite R inside d infinitely many c in H take the values e, and the values of A on R. *If H is d-large and H = H0 u H1, then for some countable d' one of them is d'-large.*
*Proof.* Let N be countable elementary containing all this, d' = N cap Y. Suppose (e0,R0) shows that H0 is not d'-large and (e1,R1) the same for H1. The set of all e that fail for H0 with R0 is in N and contains e0, whose domain is disjoint from N. So a maximal family of members with pairwise disjoint domains is uncountable, and some member e0' has a domain disjoint from N and from that of e1. Then e0' u e1 with A on R0 u R1 is realised by infinitely many c in H, and infinitely many of them are in H0 or in H1. Contradiction. QED
**4.2 Choosing one member from each piece (PROVED HERE).** *For each partition of Clop into finite pieces there is an injection psi of Clop into itself with at most one value in each piece, such that each point of 2^omega is in c + psi(c) (symmetric difference) for at most one c.* Take disjoint cells s_n and psi(c_n) = c_n + (a small cell inside s_n), chosen in a new piece. So psi maps large sets to large sets: **the Q-point part for Clop itself needs no guessing real**, against what 7c, section 10 expected.
**4.3 The bounding hypothesis (PROVED HERE).** *If mu has cofinality omega1 and dominating reals are added cofinally below mu, every image of Y (of its finite powers) under a Borel function coded in V_mu into omega^omega is bounded in V_mu.* The code is in some V_nu, nu < mu, and so is the image.
**4.4 A sigma-closed poset for D.** Say that H is *full for (d,K)* if d is countable, K = (K_m) is an increasing sequence of compact sets disjoint from d covering Y minus d, and there is psi : Clop -> H such that for each m almost all c agree with psi(c) on K_m, and psi(c) with A on the first m members of d. By 4.3 decreasing sequences of full sets, with d increasing and K shrinking, have a full lower bound:
with the K of the limit chosen by a bounding function, let psi(c_j) be psi_j(c_l) for a large l such that c_l agrees with c_j on K_j. By 4.2 full sets contain full sets with one member in each piece.
**4.5 Point of failure.** *Missing:* if a full set is divided into two parts, one part contains a full set (for some larger d and smaller K). This is false if Y has outer measure 1 for some measure m: neither {c : m(c) < 1/2} nor its complement contains a full set, since psi(c) agrees with c on K_m, and m(K_m) > 1/2 for late m; use c empty and c the whole space. In V_mu the set Y is null (an unsplit real makes the old reals null), so this example does not apply there.
Other submeasures were not examined. They are a real danger: Y is not strong measure zero in these models, so some lengths k_n admit no thin covers K of Y. The weaker notion 4.1 has the partition property, but a large set such as {c inside 2^{k_n} : |c| <= n, n < omega} need not contain a large set with one member from each piece.
**4.6** (\*) was not treated. One-sided coding (property-B-proof-side-10) does not help here: for z not in A the set of c omitting r_z must still meet every member of D. The label trees themselves were not tested against strong preservation; the stop (q1) of 7c stays. For 2B Q T the coding steps would have to be done with S-names in addition.

## 5. Power rows of cells 2, 2B, 4

Nothing new. Sealing gives 2^aleph1 = c (7c, Prop. 26(ii)). The method of section 1 needs c >= aleph3 for SL, and finite supports, hence cov(M) > aleph1. *Point of failure:* cov(M) = aleph1 excludes finite-support iterations of cofinality omega2, and countable supports exclude c >= aleph3.

## 6. Log (UTC, `date` as a command of its own)

* 04:45:27 task begun; rows computed, older files read; until 05:01:58 a change of context, with reading only.
* Group (a): 05:02:40 to 05:10:33.
* Group (c), Theorem 46, and first thoughts on cell 3: 05:10:33 to 05:14:25. (Reading at 05:12:09.)
* Cell 3 with the guesses of Theorem 34, matrix, checks of [B10] and its repairs: 05:14:25 to 05:16:53.
* Group (b): **no stamps of its own.** Lemma 48 was found inside the interval of group (a).
* The writing of this file came after 05:16:53.
**So the time per group is under ten minutes, against the 30 asked for.** A longer attempt is due above all at 4.5 and at point of failure 1 of section 2.
No builds, no git changes, no other file of the repository changed. No literature was searched.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.

---

# Second part of property-I-11 (same day)

Theorem 46 was confirmed with repairs R1-R4 in property-I-check-12.md. Names below are 11-A to 11-F, as the numbers 46-54 are also used in property-I-10.md. All is PROVED HERE without a second reader unless marked.

## 7. Result and limits first

1. **No further row is settled.** 19 rows remain.
2. **4.5 is settled positively, for a suitable Y** (Theorem 11-B): if a full set is split in two, one half contains a full set. So statement (R) of 7c, section 10, holds without the condition (\*) (Corollary 11-C). **(\*) is not proved,** and it is all that is missing for 2B Q S by this route.
3. **4.5 as I had asked it, for every uncountable Y inside V_0, is false** (8.2).
4. Cell 3 power S: the matrix can absorb all aleph3 trees of *one* step (11-E), but not countably many steps in sequence (9.3). No proof, no refutation.
5. The 22 minutes per side are **not** met (log).

## 8. Group (a): the split of full sets

**8.1 Setting.** V_0 is the model just before the first step M(D_0) of the iteration (after step (3) of the first block), so CH holds in V_0 and D_0 is Ramsey there; m_0 is its real, k in ran(m_0) are the *levels*. W is a later model such that (i) W has the Laver property over V_0[m_0] and omega1 is preserved properly; (ii) every family of aleph1 functions coded as a Borel image of Y in W is bounded in W (4.3).
Full sets are as in 4.4; equivalently: H is full for (d,K) iff for each clopen F and each m infinitely many c in H agree with F on K_m and with A on the first m members of d. A *refinement* of (d,K) has a larger countable d' inside Y and compact sets K'_m, each inside some K_n, disjoint from d', covering Y minus d'.

**The set Y.** In V_0 let (e_i : i < omega1) be a sequence, decreasing modulo finite, coinitial in the unbounded nondecreasing functions omega -> omega. Build infinite sets X_i, decreasing modulo finite, with 2^{|X_i cap k|} <= e_i(k)^{1/2} for late k, and different infinite x_i almost contained in X_i. Let Y be the set of the characteristic functions of the x_i.
Put K(e_i)_m = {y : y vanishes on [m,omega) minus X_i}. These sets are compact and increasing, they cover all but countably many members of Y, and **|K(e_i)_m | k| <= e_i(k) for late k** (K|k = the set of restrictions to k).

**8.2 Why Y must be special.** *If Y contains all sequences of V_0 in a product of sets W_n with n elements (coded at lengths k_n), the split property fails in W.* Let c of level n be in H1 if it contains more than half of W_n, in H0 otherwise. If H1 were full, then for c -> empty set the compact sets K_m would contain at most half of W_n for infinitely many n; the same if H0 were full, with c -> the whole space.
So in W there would be S_n inside W_n, |S_n| <= n/2, and an infinite B such that all but countably many of these sequences are in S_n for almost all n in B. By the Laver property S is caught in V_0-coded lists of j(n) candidates, j slow. With log j(n) + 1 suitably chosen points at each n every candidate misses one of them. The resulting countably many sequences can be varied in uncountably many disjoint ways, and in each some sequence leaves S_n for infinitely many n in B. Contradiction. QED (sketch at the last step)

**Lemma 11-A (small sets of nodes).** *In W let Z_k, k in ran(m_0), be sets of nodes of length k with |Z_k| <= e(k) for almost all k, for each unbounded nondecreasing e of V_0. Then only countably many y in V_0 satisfy: y|k is in Z_k for infinitely many k in ran(m_0).*
*Proof.* By the Laver property V_0[m_0] contains a list of n candidates for Z_{m_0(n)}. As D_0 is Ramsey, after shrinking the list is decided by m_0|(n+1). Let s = m_0|n be the stem and Z^i_s(k) the i-th candidate for m_0(n) = k. Along D_0 the size of Z^i_s(k) is either bounded by some G(s) or tends to infinity on a set of D_0.
In the second case it is above e_{s,i}(k) for an unbounded e_{s,i} of V_0. One unbounded e of V_0 is below all e_{s,i} modulo finite, and a diagonal set in D_0 takes care of the finite errors. So for almost all n the true Z is a candidate of the first kind.
For these the D_0-limit (in the space of sets of at most G(s) points of 2^omega) is a finite set P^i_s in V_0. If y in V_0 is in none of the countably many P^i_s, then for each s and i < |s| the set of k with y|k not in Z^i_s(k) is in D_0. By diagonalisation it is forced that y|k is in Z_k for finitely many levels only. QED

**Theorem 11-B.** *In W let H be full for (d,K), and H = H0 u H1. Then one of H0, H1 contains a set which is full for a refinement of (d,K).*
*Proof.* Composition with psi reduces this to colourings of Clop itself (psi agrees with the identity on each K_m from some point on; new points of d' lie in some K_m). For c in Clop let its level be the least k such that c is a union of nodes of length k. Suppose the theorem fails below (d,K). Construct refinements (d_j,K^j), starting with (d,K).
*Step j.* For each i < omega1 the pair (d_j, K^{j,i}) with K^{j,i}_m = K^j_m cap K(e_i)_m is a refinement (put the countably many uncovered points into d_j; they can be collected beforehand for one i, and for larger i the change is again countable, see the remark). H1 is not full for it. So there are F and m such that for late k: **every c of level k which agrees with F on K^{j,i}_m and with A on the first m members of d_j is in H0.** For uncountably many i the pair (F,m) is the same, (F_j,m_j).
So the least size of a set Z of nodes in K^j_{m_j}|k with this property ("agreement with F_j on Z and with A on R_j puts c into H0") is <= e(k) for late k, for each e in V_0. Choose such Z^j_k for each k. By Lemma 11-A the set Y_j of the y in Y with y|k in Z^j_k for infinitely many levels k is countable. Let d_{j+1} = d_j u Y_j, and refine K^j to K^{j+1} such that each K^{j+1}_m has no node in Z^j_k for late levels k:
use the closed sets {y : y|k not in Z^j_k for all levels k >= m}, intersected with compact sets which avoid Y_j (these exist by (ii)).
*The limit.* Let d* be the union of the d_j; by (ii) there is a K* covering Y minus d* such that each K*_m is inside a member of each K^j. H0 is not full for (d*,K*): there are F, m and a finite R inside d* such that each c of late level which agrees with F on K*_m and with A on R is in H1. Choose j with R inside d_j. At a late level k in ran(m_0):
 K*_m|k and Z^j_k are disjoint; the nodes y|k, y in R, are not in Z^j_k, as Z^j_k is inside K^j_{m_j}|k and this compact set misses d_j; the nodes y|k, y in R_j, are not in K*_m|k; and on R and R_j the demand is the same, A.
So some c of level exactly k agrees with F on K*_m, with F_j on Z^j_k, and with A on R u R_j. It is in H1 and in H0. Contradiction. QED
*Remark on step j.* For each i only countably many y in Y are outside the union of the K(e_i)_m. Use for (d_j,K^{j,i}) the set d_j u N_i, N_i this countable set. Then the finite set R_j may use points of N_i which are not in d_j. Fix it as follows: K(e_i) may be replaced by sets covering N_i as well: add to K(e_i)_m the first m members of N_i cap (union of the K^j_n). This adds at most m nodes at each length, so the sizes stay <= e_i(k) for late k (with e_i/2 at the start). Then d_j is unchanged and the proof is as written.

**Corollary 11-C ((R) without (\*)).** *Let A be a subset of Y in W, with CH in W. The full sets with their (d,K), ordered by almost inclusion and refinement, form a sigma-closed poset P_A. It adds a Ramsey ultrafilter D on Clop such that for each z in Y, c(z) = A(z) for D-almost all c.*
*Proof.* sigma-closed: 4.4. Ultrafilter: 11-B. For a map f on H, either some refinement lies in a set {f < n}, and then 11-B makes f constant; or each {f >= n} contains refinements of every refinement, and a lower bound of a sequence makes f finite-to-one; then 4.2 makes it injective. For z in K_m change psi(c) near z on cells shrinking to z: this puts z into d. QED
*Consequences.* M(D) then codes A: {z in Y : z in almost all members of m} is relatively F_sigma. P_A * M(D) has the Laver property. So **cofinally many coding steps for a Q-set are compatible with the Laver property and Borel's conjecture.** This corrects the expectation of 7c, section 10 (q2), that the Laver property stops the Q-point part.

**8.3 The place in the block.** P_A is sigma-closed and may add branches to trees under CH. So it has to come where all trees Gamma met so far are sealed. After Q_T add omega1 further steps M(D) with D from Lemma 19 (dominating reals; sealed trees get no branches) and then P_A * M(D). Then (ii) holds, by 4.3. For 2B Q T the same with the names of property-I-9 (not examined).

**8.4 The condition (\*): what is missing.** To show: no long x is the D-limit of points y_c different from x, D generic for P_A. The proof of 7b, Lemma 19, builds in a countable M a descending sequence (H_n) and c_n in H_n with y_{c_n} in a_delta. There every infinite set {c_n} is a condition. Here {c_n} must be full: c_n has to agree with the n-th clopen set F_n outside a small error, and the errors must leave every point of Y minus d.
Hits exist in the following sense (PROVED HERE): if some condition forces the D-limit to be x, take a chain of conditions H_i, i < omega1, almost decreasing, with H_i inside {c : y_c not in w_{E_i}}, where (E_i) lists the finite subsets of omega1. For all F, m the set of the y_c with c in H_i, i < omega1, c = F on K^i_m, clusters at x. So Good(M,x) gives hits with i as near to delta as wanted.
**Point of failure:** one needs m above h(i), where h : delta -> omega bounds the functions i -> (least m with y in K^i_m), y in Y; this h is not in M.
*A necessary strengthening of Good.* If there were uncountably many different z_g in Y with: y_c is in w_g iff c(z_g) differs from A(z_g), then x would be the D-limit of (y_c) for **every** D coding A. Good(M,x) alone does not visibly exclude this. Good+ with finite labels from Y (property-I-8, with the repairs of check 8) does: the family of the y_c with c(z_delta) = A(z_delta), label z_delta, clusters at x and has no member in a_delta, a subset of w_delta.
So the sealed iteration should carry Good+ with labels from Y. Entry (Lemma 31) and countable posets are known to work with labels; for M(D), D Ramsey, for the Sacks products and for Q_T this has to be proved again. *Not done.*

## 9. Cell 3, power, no Souslin tree

**9.1 Which Canjar ultrafilters exist.** What the row needs is stronger than Canjar. M(U) must keep a fixed unbounded F with |F| = aleph1 = b unbounded, in a model with c = aleph3.
 * *From d = c* one gets, as I recall (MEMORY, not looked up), ultrafilters U such that M(U) adds no real dominating the model. This does not suffice: F of size aleph1 may become bounded by a real which does not dominate the model.
 * *The usual recursion of length c* meets, at a stage with a filter base B of size > aleph1 and a name f, functions g_B (one for each member of B) and needs **one** member of F which is not below any g_B. For |B| >= aleph1 this can fail, as each member of F may be below some g_B. Cohen reals (cov(M) = c) do not help: F has to be handled together with all of B. Under 2^{<c} = c or d = c nothing changes, since |F| = aleph1 < c. In the case b = |F| = c, |B| < c, the step works; this is the case c = aleph2 with CH at the stages.
 * *Along a filtration* of the reals into models W_i (i < omega1) with members of F unbounded over W_i the ultrafilter exists for every value of c (property-I-5, Lemmas 2 and 3). It does not matter that the W_i are not continuous. So the question is whether V^{P_g} has such a filtration.
 * *Small filters.* An ultrafilter of V^{P_g|I} (|I| = aleph1, CH there) keeps F over V^{P_g|I}; over V^{P_g} there are new names f, and nothing controls them.

**9.2 Lemma 11-D (a specialising poset with good suborders).** Let A be a tree order of sequences such that A and cl(A) have no uncountable chains. Let Q(A) be the set of pairs (f,p): f a finite function from A to omega with different values at comparable members; p a finite set of promises (u,n), u in cl(A), with f(x) different from n for all x in dom f below u. *Q(A) is ccc and specialises A. For each height b the suborder Q(A)|b of the conditions with nodes and promises of height <= b is a complete suborder, and this is absolute for models containing the levels <= b of cl(A).*
*Proof.* Reduce (f,p) by replacing each t in dom f of height > b, f(t) = n, by the promise (t|b,n), and each promise (u,n) with u higher than b by (u|b,n). An extension of the reduct inside Q(A)|b is compatible with (f,p): its new nodes below t do not have the colour n. The ccc is the usual proof for finite colourings, with uniform ultrafilters on omega1: an uncountable antichain gives uncountably many nodes, each comparable with a common higher node, hence an uncountable chain in A or cl(A). New members can be coloured with new numbers. QED
(For the orders of [B10] the argument for Theorem 46, step 2, gives also that cl(A) has no uncountable chain.) For plain finite colourings the suborders are *not* complete: a coloured node with infinitely many predecessors of height < b has no reduct.

**Lemma 11-E (one step).** *Suppose V^{P_g}, c = aleph3, has a matrix filtration by suborders P^i, i in an uncountable X inside omega1, with test functions c_i unbounded over V^{P^i}. After Q(A_g), for A_g as in Theorem 46 with aleph3 parts A^I, there is again one, for a smaller uncountable X'.*
*Proof.* For each I the function sending b to a row which contains the name of the levels <= b of cl(A^I) has a club E_I of closure points. There are aleph3 or more such clubs. Prepare further by the countably closed poset of pairs (countable closed set, club) for the clubs of the model reached: under CH conditions with the same first part are compatible, and its generic club E is almost contained in every E_I. Let i_I be such that E minus i_I is inside E_I.
For i outside the intervals [b,b+), b a limit point of E and b+ the next point of E, let b(i) be the greatest b in E with b+ <= i, and let the new row at i be P^i followed by the product of the Q(A^I)|b(i) over the I with i_I <= b(i). By 11-D the rows are complete suborders; each real of the new model lies in a row.
*c_i stays unbounded:* the added poset R is in the row model V_i, so for an R-name f in V_i and p in R the function f_p(j) = the least value of f(j) forced by an extension of p is in V_i; if p forced c_i <= f from n on, then c_i <= f_p from n on. QED
So the obstacle "each tree has its own club" of property-I-5, 1.3 disappears for one step, for any number of trees.

**9.3 Point of failure.** The rows in [b,b+) are lost, b a limit point of E. For steps g_0 < g_1 < ... with clubs E_n (decreasing modulo finite) *all* rows are lost: let i be a row left over for all n, and let e be the greatest point <= i in the club of common limit points of the E_n (after removing a countable part). Then i is >= the successor of e in E_n for each n; the supremum of these successors is a limit point of every E_n, greater than e and <= i. Contradiction.
So at a limit of cofinality omega the filtration has to be found anew, and I have no way. Rows with larger index at earlier steps do not help: the indices would have to decrease along the steps.
What would do: an ultrafilter at such limits without a filtration, or a specialising poset with complete suborders at b which do not know level b of cl(A).
**So the method does not give cell 3, power S.** If it did, plain S would follow as in 9.4.

**9.4 Collapse (11-F).** *In the model of Theorem 46 force with the <aleph3-closed collapse of 2^aleph1 to aleph3.* It adds no subsets of omega1. So all characteristics stay as they are, no Souslin tree appears, there is still no uncountable Q-set (2^aleph1 of the ground is > c, and no new sets of reals of size aleph1 or F_sigma sets appear), and 2^aleph1 = c = aleph3. This is cell 1, plain S, again with SL. The row had a model of ~I before.

## 10. Q-sets with the method of Theorem 46

* Take 2^aleph1 = aleph3 in the ground and add at step g the finite-support product, over **all** subsets A of a fixed uncountable set of reals in V^{P_g}, of the sigma-centred posets coding A. A finite-support product of sigma-centred posets is ccc, and there are aleph3 factors. A subset of omega1 of the last model appears before omega2. So this gives an uncountable Q-set with s = aleph2 < c = 2^aleph1 = aleph3 and no Souslin tree: **cell 1, Q S, without an inaccessible cardinal** (7c, Theorem 29, used one). No new row.
* **None of the 19 rows falls in this way.** The method uses finite supports of cofinality omega2, which give cov(M) > aleph1. That excludes cells 2, 2B and 4 (16 rows), with label trees too: they are fusion posets for countable supports, and there c <= aleph2.
* The other three are the rows of cell 3 without a tree. *3 Q S* has the same obstacle as 9.3, in two forms: the trees, and the subsets A of Y, whose initial parts A|b lie in the row b only for b in a club. As with the trees, one step can be treated for all A at once; the sequence of steps loses all rows.

## 11. Log of the second part (UTC, `date`)

* The message was answered with thought on cell 3 **before** the first stamp; the last stamp before it is 05:18:40. First stamp 05:22:33: 9.1-9.3 were found before it (at most 4 minutes).
* 05:22:33 to 05:28:50: group (a), 8.1-8.4, and section 10.
* 05:28:50 to 05:30:18: (\*), comparison with 7b, Lemma 19.
* Writing after 05:30:18.
**So about 8 minutes for (a) and at most 4 for cell 3, against 22 each.** What I would do next: a second reader for 11-A and 11-B; then Good+ with labels from Y through the sealed iteration, and (\*) from it.
No builds, no git changes, no other file changed, no literature searched.

This part was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.

# Third part of property-I-11 (same day)

Question: (\*) of 8.4 for 2B Q S, by Good+ with finite labels carried through M(D), the Sacks products and Q_T. Reader of the second part: `property-I-check-14.md`. Times are `date` stamps (UTC, 23 December 2026), see section 14.

## 12. Errors and result first

1. **Withdrawn: 7.3 and 8.2.** The reader's counterexample (check 14, section 3) is right: the sets S_n of 8.2 exist already in V_0[m_0] for all sequences of V_0, and for that colouring both halves contain full sets. Whether 4.5 fails for every uncountable Y inside V_0 is **open**. Nothing else used 8.2.
2. **Remarks of check 14 entered** (12.1). The verdicts there stand: 8.1, 11-A to 11-F correct (11-D, 11-E, 9.3 with the remarks).
3. **Not proved: preservation of Good+ with labels** (from Y, or from V_0[m_0]) by the Sacks products, by M(D) and by Q_T. The method of property-I-8, Lemma 32, does not extend to proper posets that are not countable; the exact obstruction is in 13.2. I found neither a proof nor a counterexample.
4. **Admissible candidates (the lead of check 14, 6.4): not found.** 13.4 shows that every family that clusters below delta brings back the function h of 8.4.
5. **New, PROVED HERE (Lemma 11-G):** (\*) follows from Good+ with labels from Y **alone** (finite R inside Y), without candidates, *provided the chain is unstretched at delta* (condition (U_delta) below). (U_delta) is a statement about P_A in W and involves no preservation. **It is not proved** (13.5).
6. **PROVED HERE (Lemma 11-H):** labels are points of a Cantor space, and Good+ with labels from a model V_L says that certain Borel sets coded in V have no point in V_L; it implies a uniform form for closed sets of labels coded in V_L. Countable posets keep it by a density argument.
7. No row is settled; 19 remain.

### 12.1 Remarks of check 14, entered
* 11-B: the reduction to Clop uses psi injective. K^{j+1} must also miss Y_j; this uses the closed sets {y : y differs from the p-th point of Y_j at length max(g(p),m)}, g from (ii). K*_m is the intersection over j of K^j_{max(g(j),m)}, cut down to miss d*. The c in the last line can be taken of level exactly k.
* 11-C: hypotheses (i), (ii) of 8.1 and CH belong in the statement. In the Ramsey step for a finite-to-one f, choose each new element in a new piece; 4.2 is not needed.
* 11-D: a promise (u,n) forbids the colour n at u itself too ("below" means "below or equal").
* 11-E: (a) "almost contained" means up to a bounded part; (b) X' is uncountable because E is almost inside the limit points of X; (c) a real uses countably many I and heights, so it lies in a row, and the rows increase; (d) completeness by 11-D; (e) the argument with f_p.
* 9.3: the successors s_n of e in E_n could be eventually constant if the clubs only decrease; genericity of E_{n+1} over a model with E_n excludes this. The conclusion concerns this method only.

## 13. The attempt

**13.1 Lemma 11-H (labels as points; PROVED HERE).** Let V_L be the model from which labels are taken, and identify a label a with the point r_a of a Cantor space (2^omega)^{|a|}. Replacing B^ by {(u',Y) : (u,Y) in B^, u inside u'} does not change any B^(a), so assume B^ is upward closed in u; then only u = r_a|l matters. For H finite inside delta let O_H be the union of the basic sets [u] for which some (u,Y) in B^ has Y missing w_H, and O_hit the union of the [u] for which some (u,Y) in B^ with Y in M has all members hitting delta. Both are open and coded by countable data (by elementarity "some (u,Y) in B^ misses w_H" is decided in M).
(a) *Good+(M,x) for labels from V_L says exactly: the Borel set S_B = (intersection of the O_H) minus O_hit has no point in V_L, for every B^ in M.* (S_B may have points outside V_L: for the label {c : y_c not in a_delta} of check 14, 6.2, it does.)
(b) *Uniform form.* Let Lambda be a closed set of labels coded in V_L, and suppose that for each H every point of Lambda (in V) is in O_H. Then some level T_n of the tree of Lambda has, for every node v of T_n, a pair (v,Y_v) in B^ with Y_v in M hitting delta. *Proof.* Let B^K consist of the pairs (u, union of the Y_v, v in T_n) where u codes the level T_n of a tree and (v,Y_v) is in B^ for each v in T_n; B^K is in M. For a fixed H, finitely many [u] inside O_H cover the compact set Lambda; by upward closure one level T_n does, so B^K at the label Lambda clusters below delta. Good+ with the label Lambda (in V_L) gives a member in M all of whose points hit delta. QED
(c) *Countable posets (the proof of I-8, Lemma 32, in this form).* If P in M is countable, every condition is in M. Let r be in V_L and q force r into all O_H. For p in G below q apply Good+ to B^\*(p), the family of the (u,Z) such that for all clopen neighbourhoods of the members of Z some p' <= p forces some (u,Y) in B^ with Y in these neighbourhoods; it clusters at r below delta by compactness of X (choose, below p, names of members missing w_H and a gamma with each member in w_gamma). A member in M hitting delta gives a clopen tuple in M inside a_delta and p'' <= p in M forcing a hit at some u < r. So the hits for r are dense below q, and G meets them. QED

**13.2 The obstruction for posets that are not countable (PROVED HERE as a statement about the method).** Let Q be proper, q an (M,Q)-generic condition, r in V_L, and suppose q' <= q forces r into all O_H but no hit at r. The sets E_k = {p : p forces a hit at r|k, or p is incompatible with every condition forcing it} are dense and **in M**, as r|k is finite. So G cap M contains p_k in E_k of the second kind, and (by directedness inside M) a decreasing sequence of them; by upward closure p_k kills the hits at r|k' for all k' <= k. Good+ at p_k, through B^\*(p_k) as in 13.1 (c), gives a hit at some r|k' **with k' > k** below p_k, in M, and G need not contain it. So the argument yields only conditions of G that kill deeper and deeper initial parts of r, and Good+ yields hits deeper still: no contradiction. Only for countable posets is the condition q' itself in M.
*The same for M(D).* In 7b, Lemma 7, the family A' is formed from the stem t alone. With a label, the length l of the part u = r|l of a name for a member must be decided by the stem; if the decided length tends to infinity along D at every stem, the family formed from t does not cluster at r. In property-I-8, Lemma 33, this is what the requirements on D treat (D is built with them). Here D is generic for H' or for P_A; that H' followed by M(D) is densely Mathias forcing over the model I recall (MEMORY, not checked), and the obstruction is the same. For Sacks products the n-th fusion step can treat finitely many initial parts u, and the label needs unboundedly many.
*Sufficient condition (PROVED HERE, but close to a restatement).* If for each p in M and each name B^ in M some p'' <= p in M forces "every label of V_L in all O_H is in [T(p'')]", where T(p'') is the set of u at which p'' itself forces a hit, then Q strongly preserves Good+ with labels from V_L. I can verify this only in examples (where p'' is chosen with a real of M outside V_L), not for Sacks, M(D) or Q_T.

**13.3 Lemma 11-G ((\*) from Good+ with labels from Y; PROVED HERE).** Setting of 8.4: some condition p of P_A forces that the D-limit of (y_c) is x. By sigma-closure (11-C) and elementarity there is in M a chain (H_i,d_i,K^i), i < omega1, decreasing in P_A, below p, with H_{i+1} inside {c : y_c not in w_i}; so H_i is almost inside {c : y_c not in w_gamma} for every gamma < i. For y in Y minus d_i let f_y(i) be the least m with y in K^i_m. Put d_delta = union of the d_i, i < delta. Condition:
> **(U_delta)** there is a countable d' containing d_delta such that every y in Y minus d' has f_y bounded on a final segment of delta, and every y in d' minus d_delta has f_y(i) -> infinity as i -> delta.

*Claim: if (U_delta) holds and Good+(M,x) holds for labels R (finite subsets of Y, with the bits A|R), then some condition below p forces {c : y_c in a_delta} into D, so the D-limit is not x.*
*Proof.* Enumerate d' as (p_j), the clopen sets as (F_n) with each repeated infinitely often, delta as an omega-sequence, let I_n be its first n members and i0_n < delta increase to delta. Step n: R_n = {p_0,...,p_n}. Let B^_n in M be the family of the pairs whose Y is {y_c} with: c of level >= n; c in H_i for all i in I_n and in H_{i'} for some i' >= i0_n above I_n; R_n disjoint from K^{i'}_n; c = F_n on K^{i'}_n; c = A on R_n. Its dependence on the label R_n is open (each condition on p in R_n reads finitely many bits of p, and the complement of K^{i'}_n is open).
*It clusters below delta:* for H finite inside delta take i' < delta above H, I_n and i0_n and so large that R_n misses K^{i'}_n (for p in d_delta: p is in d_{i'}; for p in d' minus d_delta: f_p -> infinity). H_{i'} is full for (d_{i'},K^{i'}), hence (11-C) for the refinement that adds R_n and removes small balls around R_n, which miss K^{i'}_n. This gives c in H_{i'}, of level >= n, with c = F_n on K^{i'}_n and c = A on R_n, and removing finitely many c puts it into the H_i, i in I_n. Then y_c misses w_H.
Good+ gives c_n with all these properties and y_{c_n} in a_delta. Let Q = {c_n}. Q is almost inside each H_i, i < delta.
*Q is full for a refinement.* Let K'_m = {y : c_n(y) = F_n(y) for all n >= m} (closed). If y is in Y minus d', f_y <= N on [i*,delta); for n >= N with i0_n >= i*, y is in K^{i'_n}_n, so c_n(y) = F_n(y). So the K'_m cover Y minus d'. Intersect with the lower bound K* of an omega-sequence of the K^i cofinal in delta (11-C; its d* is d_delta, inside d') and with compact sets missing d' covering Y minus d' ((ii)); call the result K''. For F and m take n >= m with F_n = F: c_n = F on K''_m, and c_n = A on the first m points of d', which are in R_n. So (Q,d',K'') is a condition below all (H_i,...), i < delta, and Q lies inside {c : y_c in a_delta}, whose complement contains x. QED
*What it shows.* No candidates and no labels from V_0[m_0] are needed if (U_delta) holds: the function h of 8.4 is exactly the failure of (U_delta) (the stretch K*_m inside K^i_{n(i,m)}).

**13.4 Why admissible candidates do not avoid it.** A family in M that clusters below delta must use H_i for cofinally many i < delta (H_i controls w_gamma only for gamma < i). To serve a certificate Z^delta_k of 11-B (inside K*_m|k) by some c in H_i one needs c = F on the nodes of Z, which fullness of H_i gives only for nodes meeting K^i_{m'} with m' fixed before c, and Z^delta_k needs m' >= n(i,m). Candidates are finite sets of nodes, so they are all in M, and L in V_0[m_0] picks among them; but "admissible" has to say m' >= n(i,m) for the i of the member, and i -> n(i,m) is the stretch of the lower bound at delta, which is in W and not in M or V_0[m_0]. Restricting the family to pairs (i,m') with m' >= phi(i), phi in M, would need phi >= n(.,m) on delta. I see no reason for such phi; it is again (U_delta) in weaker form.

**13.5 On (U_delta).** (a) *SKETCH:* inside the omega steps of 11-B the stretch can be avoided. Cut at step j only at levels >= lambda_j: K^{j+1}_m = K^j_m cap {y : y|k not in Z^j_k for all k >= max(m,lambda_j)}; the contradiction of 11-B uses only late levels, so it still works. If lambda_j grows fast enough (chosen with (ii) from the sizes of the Z^j_k), the sets Z'_k = union of the Z^j_k with lambda_j <= k are small for every e of V_0, and by 11-A only countably many y meet Z'_k infinitely often. All other y are cut at finitely many steps only, so f_y stays bounded along the sequence and the lower bound can keep the indices. The same device for the sets avoiding Y_j. Not written out.
(b) *Point of failure:* for the chain of length omega1 the thresholds lambda_i would have to be finite-to-one on every countable delta, hence on omega1, which is impossible. So (U_delta) needs another argument. It would suffice for a stationary set of delta: M can be taken with delta in it, and Good+(M[G],x) holds for all M containing the names (as in Lemma 31). I have no proof and no counterexample.

## 14. Log of the third part (UTC, `date`)
* 05:32:15 start of the task; to 05:38:51 reading (lean plan, 7b, check-7b section 3, property-I-2 section 2).
* The coordinator's message (check 14) arrived at about 05:39; reading it and approach 1 (labels as points, 13.1-13.2) until 05:57:12. No stamp was taken at the start of this approach; the last stamp before it is 05:38:51.
* 05:57:12 to 06:03:12: approach 2, Lemma 11-G and 13.4.
* 06:03:12 to 06:05:37: approaches 3 and 4 (13.5; M(D) and Mathias in 13.2).
* Writing after 06:05:37.
**About 26 minutes on (\*) from 05:38:51, of which about 2 were reading check 14.**
No builds, no git changes, no other file changed, no literature searched. The Lean files `Wip/GoodnessModels*` were not opened; only the plan was read.

This part was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
