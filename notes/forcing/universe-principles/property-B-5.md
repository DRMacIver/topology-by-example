# Property B, fifth manuscript: Dow's Efimov space over the ground of 7b

> **Referee report: `property-B-check-7.md` (23 Dec 2026).** The main claim (5.1, 5.2) and 5.3 are confirmed relative to [D]. Repairs, given in full there; the text below is unchanged:
> * 3.1, Case 2: carry the indices with the family through 2.1, so that the stages e(y_u) stay cofinal in g (its section 3).
> * 4.1, 4.3: the conditions also decide names for z|l and for the y_u (its section 2).
> * [D], Theorem 31: prove the covering property by induction on all stages (its section 4).
> * 10.1 is **false as stated** (integers with the same trace give the same point); add "U_a does not contain I_y" (its section 7).
> * Section 6, third bullet: only 4.5 must fail under MA(aleph1), not 3.1.
> * 5.1 needs of [D] only that X has no nontrivial convergent sequence (its section 5).
> * 5.2 for Dow's own ground does not determine whether there is an uncountable Q-set.

Question (coordinator, 23 Dec 2026): (1) does Dow's construction run over the ground model of 7b; (2) can its stages be made hereditarily Lindelof (HL); (3) does that, or a weaker separation condition, survive the Laver-type posets?

Labels: PROVED HERE (no second reader), PUBLISHED (read), PUBLISHED (not read), GUESS. [D] = A. Dow, *An Efimov space with character less than s*, arXiv 2012.02758; read: sections 1-5 up to Theorem 31. Its proofs are taken as published.

**Result (PROVED HERE, relative to [D]; nobody has checked it).** (1) Yes. (2) Not all stages: a stage with an uncountable branch is never HL. But the quotients X^d by countable height d are HL. (3) Yes, for a general reason: sigma-centred posets add no uncountable separated families of old objects. Together with hereditary separability (HS) this gives **Theorem 5.1: Dow's space X is T5.** So B fails, in Dow's model and in a model of the row of 7b.

## 1. Notation, and question (1)

P = P_{omega2} is the iteration of [D], Theorem 31; V_a its stages; E the set of stages at which a Cohen permutation pi_e is added; Gamma the final tree 2^{<omega1}; X the Stone space, whose points are the z in 2^{omega1} (every countable branch lies in some V_a and is split at the next stage of E, so has extensions). For a countable branch x of limit length l:
* e(x) is the stage at which x is split; x is in V_{e(x)}; e(x) increases strictly along a branch;
* c_j(x) = a_{x|e_l(j)+1} minus the earlier ones (e_l : omega -> l the fixed bijection), the j-th piece;
* a point z of X not above x lies in exactly one piece of x; its index is j(x,z). It is determined by x and by D(x,z), the level of the first difference, since the twin node (x|D+1)' is in Gamma as soon as x|D+1 is, and [D], Lemma 8(1) decides the other generators from it;
* for t in 2^{<omega}, the block neighbourhood of points above x^t contains c_j(x) whenever sigma_{pi(j)} is in [t], pi = pi_{e(x)}.
A basic neighbourhood N(z,F) of z is given by a finite set F of levels: the intersection of the complements of a_{z|v+1}, v in F. **(1.a)** If z' agrees with z up to level v+1, then z' is in N(z,{v}).

**1.1 (PROVED HERE, by reading [D]). The construction runs over diamond and 2^aleph1 = aleph3.** Hypotheses used: CH and diamond in V_a for a < omega2 (Theorems 22, 24), which hold since P_a is ccc of size aleph1; enumerations of P(omega) and of names for reals of length omega1; countable submodels of H(omega2) and a well-order of it, of any length. The diamond of Theorem 24 guesses initial segments of all x in 2^omega1, so their number does not matter. Lemma 30 is pressing down for one name. The posets D_a are chosen as least names, not by a bookkeeping of length 2^aleph1. No step uses 2^aleph1 = aleph2.
So take 7b's ground L[Add(omega1, aleph3)] (diamond there: PUBLISHED, from memory). Then c = s = b = cov(M) = non(M) = aleph2, t = aleph1, 2^aleph1 = aleph3 and a Souslin tree survives (`property-B-4.md` C.11, C.11.0): **cell 1, power row, Souslin tree, the row of 7b.** It is not the library's model 7b.

## 2. Reflection for sigma-centred posets (question (3))

**2.1 (PROVED HERE).** Let Q have property K in W (every uncountable set of conditions has an uncountable linked subset; sigma-centred posets have it), and let R be an absolute relation on W, coded in W. If in W[G] there is an uncountable set of members d_u (u < omega1) of W with R(d_u,d_v) for u < v, there is one in W. *Proof.* Choose q_u deciding d_u; uncountably many are pairwise compatible; compatible q_u, q_v decide R(d_u,d_v), which is absolute. QED
Finite-support iterations of posets with property K have property K (PUBLISHED, standard), so 2.1 applies to the tails of P, of any length. **So old points stay HS or HL if they were.** (Contrast: `property-B-4.md` C.11.14 gives a ccc poset that destroys it; by 2.1 that poset cannot have property K.) New points are treated below.

## 3. Bounded height is hereditarily Lindelof (question (2))

If z is an uncountable branch, X maps onto Z_z, and its open subspace Y_z = omega1 with open initial segments is not Lindelof. So a stage with an uncountable branch is not HL.
For a countable limit d let X^d be the image of X given by the generators of levels below d; its points are the elements of 2^d, all of countable character.

**3.1 Theorem (PROVED HERE). X^d is HL in the final model.** *Proof.* Otherwise there are z_u in 2^d and finite F_u with z_v not in N(z_u,F_u) for u < v < omega1. As d is countable we may take F_u = F. Among all such families choose one with max F least. Let v0 = max F = l + n, l a limit, y_u = z_u|l, and let t = z_u|[l,v0] be constant. If uncountably many y_u are equal, (1.a) gives a contradiction; so let them be different. Whether z_v is in N(z_u,F) depends on y_u, y_v only.
*Case 1: e(y_u) = e for uncountably many u.* By 2.1 there is an uncountable family in V_{e+1}, and as the permutation poset is countable, one in V_e and one condition psi, with domain m, forcing the relation for all its pairs. If j(y_u,y_v) >= m and y_v satisfied the conditions for the levels in F below l, an extension of psi would put the piece of y_v into the block neighbourhood. So y_v is not in N(z_u,F') with F' = (F cap l) union {e_l(j) : j < m}. But max F' < max F.
*Case 2: e(y_u) is strictly increasing (after thinning).* Let g be the supremum; by 2.1 the family may be taken in V_g. Let l0 <= l be least such that {y_u|l0} is uncountable. All y_u|l0 are branches through one countable tree U, and the topology on such branches has the countable base given by nodes of U and finite sets of levels. Let O_u be the set of branches x of U (x not y_u|l0) such that points above x are in N(z_u,F). It is open. So the union O of all O_u is the union of countably many, and has a code in V_{e(y_u)} for all large u. Let K be the complement of O. For all large v, y_v|l0 is in K (it is in no O_u with u < v). Fix a large u. If K met infinitely many pieces of y_u, this would be so in V_{e(y_u)} (absoluteness), and by genericity of the permutation some such piece, with index so large that it avoids the generators of levels in F below l, would be put into N(z_u,F); then K meets O_u, a contradiction. So K meets only the pieces of index < m_u; let m_u = m for uncountably many u. Then y_v is not in N(z_u,F') for these large u < v, with F' as in Case 1. Again max F' < max F.
Both cases contradict the choice of F (F' empty is impossible, since then N is everything). QED

## 4. The combination lemma, and X is HS

**4.1 Closed level sets.** Given z and finite F, a condition p can be strengthened so that for some finite F* containing F, for each l such that F* has a level in [l,l+omega): p decides e(z|l), p(e(z|l)) is a finite injection psi_l with domain an integer m_l, and e_l(j) is in F* for j < m_l. (Work from the highest block down; new levels are lower, so this ends.) Then all m_l, psi_l, F*, and z|[l,l+n) for the levels used, are decided.

**4.2 Lemma (PROVED HERE).** Let r be a condition, z, w names for points, F* closed for z as in 4.1 with r below the relevant condition. Suppose r decides D = D(z,w), and that for each block l > D of F*, r(e(z|l)) = psi_l (nothing more). Suppose each level of F* is either < D or in a block l > D. (Closure of F* is needed only at the blocks l > D.) Then some r' <= r forces w in N(z,F*). *Proof.* Levels below D: (1.a). Take the blocks l > D of F* in increasing order. When l is reached, w is forced to be in N(z,{v}) for all smaller levels v of F*; so j(z|l,w) >= m_l. This index depends on z|l and D only, so an extension of r below e(z|l) decides it, say j. Extend psi_l by a value pi(j) with sigma_{pi(j)} in [t], t the part of z in the block up to the largest level used. Then c_j(z|l), and w, are in the block neighbourhood. The coordinates e(z|l') for later blocks are not touched. QED

**4.3 Main lemma (PROVED HERE).** Let z_u, w_u (u < omega1) be points of X, and F_u finite. Suppose (i) for some countable limit l0 the z_u|l0 are different and w_u|l0 = z_u|l0; or (ii) z_u|u = w_u|u for all u in a stationary set, all sets {z_u|v} (v < omega1) are countable, and there is no stationary set of u for which all z_u|u lie on one branch. Then there are v < u with w_v in N(z_u,F_u).
*Proof (rewritten 23 Dec after a gap; see section 8).* Suppose p forces the contrary. In the ground choose p_u <= p deciding F_u, the ordinals and the names involved (in (i): f_u, the first stage containing z_u|l0; in (ii), for u in a stationary set of possible members: the first stage f_u containing z_u|u), and close F_u to F_u* as in 4.1, **but only at blocks l >= l0 in (i), l >= u in (ii)**. This adds finitely many levels below l0 (u), which are left unclosed: 4.2 needs closure only at blocks above D. Thin out in the ground to an uncountable (stationary) set I: Delta-system of supports, equal finite objects (stems; permutation coordinates) on the root, the same types, and in (i) F_u* cap l0 = a, in (ii) F_u* cap u = a (pressing down). Then r0 = p_u union p_v is a condition for u, v in I, and r0(e(z_u|l)) = psi_l for the closed blocks: if this coordinate is in the root both conditions agree there, otherwise it is not in the support of p_v.
As P is ccc, some condition forces T = {u in I : p_u in G} to be uncountable (stationary). Work in V[G], G containing it. Write y_u = z_u|l0 in (i), y_u = z_u|u in (ii).
*Claim.* Suppose v < u are in T, y_v is in V_{e(y_u)}, z_u and z_v agree up to a level above max a, and y_v is not an initial segment of z_u. Then we have a contradiction. *Proof.* D = D(z_u,w_v) = D(z_u,z_v) is smaller than the length of y_v, since w_v and z_v agree on it, and D > max a. y_u and y_v are evaluated in V_{e(y_u)}, so some s in G|e(y_u), s <= r0|e(y_u), forces the value of D. Let r = s together with r0 on [e(y_u), omega2). The closed blocks l of F_u* are at least the length of y_u, so e(z_u|l) >= e(y_u) and r is still psi_l there. All other levels of F_u* are in a, below D. By 4.2 some r' <= r forces w_v in N(z_u,F_u*), a subset of N(z_u,F_u); but r' <= p. QED (claim)
(i) Let l0 be least with uncountably many z_u|l0 (for this l0 (i) still holds after thinning, done before the choice of the p_u). For lambda < l0 above max a the set {z_u|lambda} is countable, so uncountably many u in T have the same z_u|lambda. Among them f_u may be taken nondecreasing. For v < u: y_v is in V_{f_v}, contained in V_{f_u}, contained in V_{e(y_u)}; y_v and y_u are different of the same length. The claim applies.
(ii) Fix lambda > max a; {z_u|lambda} is countable, so on a stationary T' contained in T the node z_u|lambda is constant. Let g be least with {u in T' : e(y_u) <= g} stationary. If e(y_u) = g on a stationary set T'', then all these y_v are in V_g = V_{e(y_u)}. Otherwise e(y_u) < g on a stationary set while {u : e(y_u) <= g'} is nonstationary for each g' < g; so g has cofinality omega1 (a countable union of nonstationary sets is nonstationary, and the range has size aleph1), and a diagonal intersection gives a stationary T'' with e(y_v) < e(y_u) for v < u in T''. In both cases y_v is in V_{e(y_u)}. By the claim y_v is an initial segment of z_u for all v < u in T''. So the y_u, u in T'', lie on one branch, which is excluded in (ii). QED
**4.4 Addition (one branch).** If all z_u|u (u in a stationary set) are on one branch z, the conclusion holds for points w_v which leave z at a level D_v >= v: for v < u with D_v < u, D(z_u,w_v) = D_v is forced by p_u union p_v (p_u forces z_u|u = z|u, p_v decides D_v), and is above max a if v is; choose p_u, closed at blocks >= u, and thin out as in 4.3. The union itself serves as r, no generic argument is needed, and 4.2 applies.

**4.5 Theorem (PROVED HERE). X is HS in the final model.** *Proof.* Otherwise there are different z_u and F_u with z_v not in N(z_u,F_u) for v < u. Apply 4.3 with w_u = z_u: (i) if some set {z_u|l0} is uncountable, otherwise (ii), and in the one-branch case 4.4, since all but at most one z_u leave z, at a level >= u. QED

## 5. X is T5

**5.1 Theorem (PROVED HERE, relative to [D]). X is T5 in the final model.** *Proof.* Let A, B be separated. *Reduction.* By 4.5 let H0 in A, L0 in B be countable and dense in them. No point of A is in cl L0, and none of B is in cl H0.
*Claim: there is d < omega1 such that z|d is not in cl{w|d : w in L0} (closure in X^d) for all z in A.* For z in A, the set of limits l with z|l in the closure of L0|l is closed and is an initial segment; as z is not in cl L0 it has a maximum l(z), and there is F with N(z,F) missing L0, so missing cl L0. By compactness choose w(z) in cl L0 with w(z)|l(z) = z|l(z). If the claim fails, there are z_u in A with l(z_u) >= u, w_u = w(z_u). No w_v is in N(z_u,F_u), for any u, v. By 4.3 we are in the one-branch case: all z_u|u, u in a stationary set, are on one z in X. Then z is in cl A, and z is in cl L0 since z|u is in the closure of L0|u for cofinally many u. So z is not in B, hence not in L0, hence is an accumulation point of L0, and phi_z(cl L0) minus the top point is a closed subset of Y_z which is not compact. By the stationary covering property, which [D] keeps at all stages, it contains a club. (Proof, from `property-B-4.md` C.11.5: if the open complement U in Y_z is stationary, press down to one finite F with hat a_g minus hat a_F inside U for a stationary set of g; by the covering property the complement of U is covered by finitely many hat a's, so it is compact.) So there are w'_v in cl L0 which leave z at levels D_v >= v, and by 4.4 some w'_v is in N(z_u,F_u), a contradiction. This proves the claim.
By symmetry there is one d for A and B. So the images of A and B in X^d are separated: the image of A misses the closure of the image of B, and conversely. X^d is compact and HL (3.1), so perfectly normal, so T5. The preimages of disjoint open sets of X^d separate A and B. QED

**5.2 Corollary (PROVED HERE, relative to [D]).** X is an infinite separable T5 compactum without nontrivial convergent sequences, of character aleph1, HS and not HL. So in Dow's model, and in the model of 1.1 in the row of 7b: **B fails**; A fails (X is countably tight, being HS, and not sequential); K fails (X is an HS compactum which is not perfectly normal).

**5.3 General form (PROVED HERE; the same proof).** Let P be a finite-support iteration of sigma-centred posets of length k, cf(k) > omega, over ANY ground, with the permutation poset at a cofinal set E of limit stages, and X built along E as in [D], Lemma 30. If every stage keeps the stationary covering property of the trees built so far, then in the final model X is HS, T5, and has no nontrivial convergent sequence. Sections 2-5 use nothing else; diamond and CH enter only through Dow's choice of ultrafilters (s = aleph2). By [D], Lemmas 15 and 17, Cohen forcing and L(D) with D of countable character keep the covering property. So **B and A fail after adding aleph1 Cohen reals to any model**, and after any iteration as above of Cohen forcing and L(cofinite filter), which gives b = d = cov(M) = non(M) = cf(k). The library's Cohen and Hechler rows already had ~B, so this gives no new row by itself.

**5.4 What is not settled: the library's model 7b.** Its ultrafilters are not chosen to keep the covering property. See section 10.

## 6. Consistency checks made
* X has no point of countable character and is not HL: agrees with `property-B-4.md` C.1(2), C.10. Countable spread and tightness, required when 2^aleph1 > c, hold by 4.5.
* With p > aleph1 the space cannot exist (points of character aleph1). The proof uses p = aleph1 only through [D]: the posets L(D) must keep the stationary covering property.
* 3.1 and 4.5 fail under MA(aleph1), as they must: 2.1 needs property K.
* 4.5 does not give HL: in 4.3 the order v < u is used (z_v must be known when z_u is split).

## 7. What a referee should attack first
(a) 4.2: that the index j(z|l,w) depends only on z|l and D(z,w). (b) 4.3(ii), the choice of g and the one-branch alternative. (c) 3.1, Case 2: O_u open in the countable base, and the absoluteness. (d) 1.1: a use of 2^aleph1 = aleph2 that I overlooked. (e) [D] itself, above all Theorem 24 and Lemma 30.

## 8. Errors and corrections
* **Of this file.** The first text of 4.3 (02:49) had a gap: it wanted conditions p_u that force a common node q above the levels of F_u* below l0. Extending p_u to do so can enlarge F_u*, so the choice was circular. Repaired above: closure only at the blocks >= l0, and agreement and D read off in V[G], with r0 extended only below e(y_u).
* The first text was written in one go between 02:43:40 and 02:49:52, before I had re-read Dow's definitions; the re-reading is the second log line.
* **Of `property-B-4.md`** (left unedited, parts are with a referee). The "exact missing statement" at the end of C.11 ("St(B_e) is HL") is false whenever the stage has an uncountable branch. Replace it by 3.1. C.11.9 and C.11.13 are superseded: X is HS, so countable spread and countable tightness hold.

## 9. Literature
* [D], read: sections 1-5 completely, section 6 in part. Re-read for 1.1: Theorem 24 (each branch x is guessed separately, only the initial segment x|d enters; names for reals are listed in type omega1, which is CH), Lemma 30, Theorem 31 with Claims 1 and 2. The hypothesis 2^aleph1 = aleph2 is stated at the start of the proof of Theorem 31 and I found no use of it. [D] says nothing about normality or hereditary separability of its space.
* Brian and Dow, *Small cardinals and small Efimov spaces*, arXiv 1901.06055: full text searched by word only; no occurrence of "hereditar..." or "normal".
* Three web searches (hereditarily normal Efimov spaces with s or b large; HS compacta without convergent sequences and T-algebras; Fedorchuk-type spaces with b or s > aleph1) found the diamond examples and no statement of 5.1. This is only what these searches showed, not a claim that the result is new.

## 10. The library's model 7b
Read: `lean/TopologyByExample/Forcing/RandomExtension/Borel.lean` (`exists_ctm_model7b_predicts`) and `Examples/SigmaCentredModel7b.lean` (`b3_exists_book7b`). The ground is L[Add(omega1, aleph3)], as in 1.1. The iterands are M(U_a) x (Hechler forcing), M(U) the Mathias-Prikry poset; at each stage the least suitable name in an arbitrary enumeration is taken, with no condition on U_a beyond being a nonprincipal ultrafilter.

**10.1 (PROVED HERE). Test.** Let X be built along any such iteration (for instance with permutations read off from the Cohen reals), B_a its algebra in V_a, and let U_a cap B_a = U_y, y a branch of the tree of stage a ([D], Lemma 8). If y is an uncountable branch, X has a convergent sequence in the final model. *Proof.* The generic real m of M(U_a) is almost contained in each member of U_a, so the points of omega in m (they are different points: the algebra of 2^{<omega} separates them) converge to y. An uncountable branch is not split later, and its neighbourhoods are given by the generators along y, all in V_a. QED
Both kinds of ultrafilter exist in V_a: extend U_y for y uncountable or for y countable. So whether X works depends on the enumeration in the library's proof, and the present argument gives **no value for the library's 7b**. The covering property forces y to be countable, by 10.1 and [D], Proposition 10; I do not know that y countable is enough.

**10.2 Attempt for ~B there.** Adapt X to the given U_a. Stops here: U_a is in V_a and may extend U_y for a y chosen after the algebra B_a is fixed, so no choice made at earlier stages prevents it. *Next step:* re-prove the library theorem with the ultrafilters of [D], Theorem 24, and permutation posets at E; that realises ~B in the row.
**10.3 Attempt for B in some model of this row.** Let U_a converge to a point of a candidate K cap V_a, for all candidates by bookkeeping. Stops here: there are 2^aleph1 = aleph3 algebras of size aleph1 in V_a and only aleph2 stages, and diamond on the ordinals of cofinality omega1 below omega2 is not available, since it implies 2^aleph1 = aleph2. So one U_a would have to serve many candidates at once.

## 11. Log (UTC, 23 Dec 2026; each time is a `date` reading)
| start | end | work | stop |
|---|---|---|---|
| 02:43:40 | 02:49:52 | [D] sections 2-5 for (1); proofs of sections 1-5 found and written | complete text, unchecked |
| 02:52:46 | 02:53:38 | check against [D]; gap in 4.3 found and repaired | none known |
| 02:53:38 | 02:54:46 | re-reading of 4.1-5.1; Theorem 24 read again for (1); literature | no use of 2^aleph1 = aleph2; nothing found on T5 |
| 02:54:46 | 02:55:25 | general form 5.3; values | gives no new library row |
| 02:55:30 | 02:56:12 | library model 7b, both sides (section 10) | 10.2: ultrafilters chosen after the algebra; 10.3: too many candidates |

Total: about 13 minutes from first to last reading, **not the 30 asked for**. Questions (1)-(3) got definite answers before that, and I did not fill the rest. For B in the library's own model 7b the 30 minutes on each side are not reached, so it must not be listed as open on the strength of this file.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
