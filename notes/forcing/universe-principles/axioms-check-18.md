# Theorem Z and Lemma 4.3 of axioms-6.md with their repairs: an independent reading

Read: `axioms-6.md` 4; `axioms-check-11.md` 0 to 2 (the repairs: errors 1, 2, 4); `axioms-check-14.md` 1 to 4; `axioms-check-4.md` 6; a plan for the Lean proof of Theorem Z; Lean statements named below. The author of `axioms-check-14.md` is the author of `axioms-6.md`; I wrote none of these texts. Nothing was compiled.

## 0. Errors first
1. **The plan for the Lean proof of Theorem Z takes the wrong stem.** It says "G from the stem of mu". At a stage where the top coordinate eta is shared, G has to be the stem of **r(eta)**. Section 3.1. The paper proof is not affected, and the Lean proof ([`Forcing/TowerAutomorphisms`](../../../lean/TopologyByExample/Forcing/TowerAutomorphisms)) takes the right stem.
2. **The same plan needs infinitely many different xi_j.** `Catches` as stated may be witnessed by one index for all i; then the argument "xi_j with support disjoint from r" is empty. A two-line repair is in 3.2.
3. **The density proof for D (`axioms-check-4.md` 6, used in check-11, 2.1) skips one case:** a promise whose stated level lies above the index but which belongs to an earlier model. Repair in 2.1. The Lean definition of the order avoids the case.
4. Theorem Z and Lemma 4.3 with their repairs: **no error**.

| Item | Verdict |
|---|---|
| D is dense | CORRECT AFTER REPAIR (2.1) |
| Lemma M, disjoint supports | CORRECT |
| Theorem Z, limits (a); largest element (b) | CORRECT |
| Theorem Z, cofinality omega and omega1, with repairs 1 and 2 | CORRECT |
| Lemma 4.3, both directions, with repair 4 | CORRECT; already in Lean in the form needed (4) |
| Theorem Z, plan for the Lean proof | CORRECT AFTER REPAIR (3.1, 3.2) |

## 1. Conflicts with known theorems
Looked for first. (Pr) for runs gives b = s = aleph1. Would Theorem Z keep it through an iteration which must destroy it? Free iterands are assumed to keep it, so MA(aleph1) or Hechler forcing gives no conflict. The towers force non(M) > aleph1, which is consistent with b = s = aleph1 (the library has such models). "w is nonmeagre" is not an instance of (Pr), because l may not depend on a new partition. The posets add Cohen reals; these keep (Pr) by Lemma 4.2 (i). No conflict found.

## 2. The proofs
**2.1 Density of D.** At p(beta) let the index be alpha and let B be a promise with stated level zeta > alpha. The proof raises the index to the last coordinate gamma below beta and uses the agreement of F_gamma with F_alpha on the promises of level at most alpha. But the order of Q(S_beta) asks for agreement for all promises *lying in* V[G_(alpha+)], and B may lie there although its stated level is larger. The coordinates between alpha and zeta do not promise B.
*Repair.* First raise the index of p(beta), by the density of large indices in Q(S_beta), above all levels of its promises, lengthening the stem; then decide the data. Now every promise has level at most alpha, and is promised at each coordinate between alpha and beta. (Or let the stated level be the least possible one, decided by a condition.) Afterwards, in D, the index of p(gamma) is at least every level occurring there, so the case does not arise again; in particular it does not arise in Lemma M.
The rest of the density proof is right: the clause on promises, the common height (k is in A_alpha because the stem at alpha has the last point k), the extra coordinate mu.

**2.2 Lemma M.** Reconstructed.
* *Lengthening.* At the first coordinate of p above mu all promises have level mu and the index is mu, so (3) is what is needed. At a later one the new part of the stem equals that of the index, so all promises are followed, whatever their level.
* *t is a condition.* The index s_(i-1) has n' in its set, since its stem ends there; for mu this is a hypothesis. The promises have level at most s_(i-1).
* *t <= p.* From s_j to s_(i-1) a promise B of p(s_i) has level <= s_j < s_m for each m between, so t promises it at each s_m; there the generic set above n' is contained in the previous one, and the permutations agree on B. Composition gives the change of index. The order of the supports is not used. At eta both stems are equal after the lengthening, by (2) and the choice of (a',g).

**2.3 Theorem Z at a limit eta of C.**
* *mu.* Outside all supports, above the root (cofinality omega1) or above uncountably many supports (cofinality omega). By ccc some condition forces uncountably many p_xi|mu+ into G.
* *Where (Pr) is used.* In V' = V[G_(mu+)], for the set of (e_xi,y_xi) with p_xi|mu+ in G. This gives zeta, l.
* *h\*.* The closures K(O,M,gamma) are nonempty by (Pr), compact, directed downwards (N(l,M) decreases in M, l is fixed). h\* is a real of V', so it is a legal promise of level mu.
* *q\*.* q0 = ((a,f), mu, h\*) has k in A_mu because p_xi|mu+ is in G. Lemma M with n' = k: hypothesis (3) is empty. q\* is below p_zeta, so the pair (e_zeta,y_zeta) is forced into Y'.
* *Density.* Let r <= q\*, r in D of height n'. By r(eta) <= q0(eta) the new points of its stem are in A_mu and the permutation follows F_mu on the algebra of h\*. If h_xi = h\* below n', each level-mu promise B of p_xi equals a member of that algebra on the new blocks. This is (3). (2) holds as p_xi has the stem (a,f). For fixed O, M there are such xi above each gamma, and all but finitely many have support disjoint from r. Lemma M applies.
* *Why repair 1 is needed.* In the old text the index of r could exceed that of p_xi, and r then follows the later permutation on sets which it has not promised. Working with index mu for q0 and with all intermediate promises copied into t removes this.
* *Why repair 2 is needed.* The supports of the p_xi may be bounded while that of r is not. Disjointness is enough.

**2.4 (a), (b).** (a) A set of pairs already in an earlier model has (Pr) there, and a pair that works for a subset works for the set. At cofinality omega1 no coordinate above the root is shared, so conditions unite. (b) eta = theta+, since C is closed; all promises are in V[G_eta], index theta is dense there, and a stem legal for h\* below n' is legal for h_xi. Correct.

## 3. For the formalisation
**3.1 The stem G.** Compare `merge` in `Forcing/TowerAutomorphisms/Merge.lean` (statement read). For shared gamma and a promise of p whose level zeta is not in dom r, hypothesis h3 asks that the stem of r at gamma is, from k on, contained in G. With gamma = eta and zeta a coordinate of p between mu and eta, G must contain the part of r(eta) above k. The stem of r(mu) agrees with it on the promised sets only.
*With G = the stem of r(eta):* h3 for gamma = eta is trivial. h2 and h4 ask that r(eta) follows the permutation of zeta on ev(nu), zeta <= mu, for promises (zeta,nu) of p_xi. This is a composition: r(eta) follows the permutation of mu on the limit set (promise (mu, nu\*_l)); that set equals ev(nu) below n; and the permutation of mu follows that of zeta on ev(nu) from k on, because p_xi|(mu+1) is in the filter, is normal, and has (zeta,nu) at mu. For zeta = mu the last step is empty.
For the shared gamma <= mu, h3 does not arise: levels below gamma <= mu that occur in p_xi lie in its support below mu; for the xi chosen, first replace r by its merge with a condition z of K0 below both p_xi|(mu+1) and r|(mu+1) (item 5 of the notebook does the same); then these levels are in dom r.
If eta is not in the common root, no coordinate above mu is shared, and G = the stem of r(mu) is right. So there are two cases.

**3.2 Different indices.** Let Y in N[K0] be unbounded and C_gamma = {i : some xi in Y above gamma has i in its row}. These subsets of a countable set decrease, so they are constant, = C, from some gamma_0 on. Apply `Catches` to Y minus gamma_0: some e in E is contained in C. So each i in e is covered by rows of unboundedly many xi in Y, and xi_j may be chosen strictly increasing with sigma(j) in the row of xi_j. With labels do the same for the pairs (i,O). This is also the proof that `Catches` and `CatchesLabelled` are equivalent to (Pr), where gamma is mentioned.

**3.3 Infinitely many j suffice.** For given r and i in e one needs one j beyond the bound of i in `Spined` with the limit reached below n and with support disjoint from r. The first and third hold for almost all j, the second for a set in the ultrafilter; so there is one. The ultrafilter must be nonprincipal. The number of promises of level <= mu in p_(xi_j) must be made constant first.
nu\*_l is a name over P_(mu+1) of a real of N[K0]; `Code.Full` makes it a promise of level mu. Correct.

**3.4 One Delta-system for all cofinalities.** In the Lean version every coordinate is a tower coordinate and mu is the largest member of the root below eta (add 0 if there is none). This covers successors, cofinality omega and cofinality omega1 alike; (b) and (c) need no separate proof. mu is then *in* the supports, which is harmless since both conditions restrict into K0.

**3.5 The order.** `Ext` in `Normal.lean` attaches the level to the promise as a pair, so the defect of 2.1 cannot occur there.

## 4. Lemma 4.3
Let c_rho(n) >= v be the relation B.
* *(Pr) => LabelledUnbounded.* Suppose D refutes it, with y_rho and m_rho. Thin to one m and one t = c_rho|m. Take (zeta,y), l from (Pr). For m <= j <= l choose v_j with P(j,v_j) at y; the relation is open in the label, so it holds on a neighbourhood O of y for all these j. Let M exceed the v_j and the values of t. (Pr) gives rho with y_rho in O and c_rho(j) >= M for some j <= l. Here j < m contradicts t, and j >= m contradicts the choice of m. Correct; if l < m only the first case occurs.
* *LabelledUnbounded => (Pr).* H = the final value of H_gamma. If (Pr) fails for Y, the relation of H is total at each label of Y, by failure at each l. LabelledUnbounded gives rho; by `Hits.up` each later c_xi is infinitely often above the relation at these labels. For (xi,y) in Y late enough this contradicts the definition of H, with (xi,y) as its own witness. Correct. H is a set of the model, as the definition needs only Y.
* **In Lean this is done.** `LabelledUnbounded.catches` and `LabelledUnbounded.of_catches` (`Forcing/CanjarQSet/Labelled.lean`, statements and the start of the proofs read) are the two directions for `CatchesLabelled` with the family `starts`, for every k. So Lemma 4.3 need not be formalised if (Pr) is stated as `CatchesLabelled`. The form N(l,M) with "some j <= l" is then replaced by a single n, and the case j < m does not arise because `starts N k` begins at k.

## 5. Not checked
Lean proofs; `axioms-6.md` 4.1, 4.4 and the values (they are the subject of check-11); Lemma 4.2 was read only as far as Theorem Z uses it. No literature was searched for this report. No memory note was used.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
