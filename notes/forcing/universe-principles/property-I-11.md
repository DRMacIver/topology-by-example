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
