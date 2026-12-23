# Property I, check 12: `property-I-11.md`, Theorem 46, Lemmas 47 and 48

Second reader, 23 December 2026 (UTC). Nothing was compiled. READ: property-I-11.md; property-B-10.md section 2 with property-B-check-19.md (S3, S4); property-I-7.md, Theorem A; the Lean statements named in section 4. [B10] = property-B-10.md. MEMORY = known, not looked up. Sections 2-5 of property-I-11.md other than the two lemmas are attempts and get no verdict.

## 0. Errors first

1. **46, step 2 (a): the argument as printed does not close.** After (t'',p'') has given the P_g|I-name u, the text wants u outside cl(A''), A'' the entry of the *stronger* t'', and otherwise "takes x larger". A larger x needs a new name u, which may need a new t''' with a larger A''', and so on; nothing stops this. Repair R1: return to t'. The remark that allows this is in the text, but only in (c).
2. **46, step 4: the condition p which forces S to be Souslin must be in P_g|I.** Otherwise the mixed tree is not a P_g|I-name. Repair R2: choose I containing p.
3. **46, step 2: "1 forces" must be read below p.** One cannot simply replace P_g by the part below p, since p need not be in P_g|I. Repair R3.
4. **46, step 3** quotes the theorem on finite colourings from memory for orders with levels of size aleph3. It is true; proof in 1.5 (R4).
5. **The published theorem on Efimov spaces does not apply to this model;** the Lean theorem does. See section 4. The text rightly uses the Lean rule, but does not say that the difference matters.
6. *Labels.* property-I-10.md already has a Theorem 46, a Theorem 47 and a Proposition 48 (checked in property-I-check-11.md). References need the file name.

| Item | Verdict |
|---|---|
| Theorem 46 | **CORRECT AFTER REPAIR** (R1-R4); the statement is unchanged |
| - small suborders, step 1 (pic, chain condition) | CORRECT |
| - step 2 (a) | CORRECT AFTER REPAIR (R1) |
| - step 2 (b), (c) | CORRECT AFTER REPAIR (R3, wording) |
| - step 3 | CORRECT (R4 supplies the quoted theorem) |
| - step 4 | CORRECT AFTER REPAIR (R2) |
| - step 5, values, "I fails" | CORRECT |
| Lemma 47 | CORRECT |
| Lemma 48 and its use for the sealed model | CORRECT |

## 1. Theorem 46

### 1.1 Step 2 (a), (b), (c)
Setting: (t,p) in T_g x P_g forces B to be an uncountable chain in A^I (I can be decided, as chains lie in one part); b is its union. V[H_{g+1}]^{P_g} is the extension of V[H_g] by the product T_g x P_g.

**R1. (a), written out** (PROVED HERE). *No (t',p') <= (t,p) and P_g-name b' in V[H_g] satisfy: (t',p') forces b = b'.*
Suppose they do. Let A', D' be the second and third entries of t'(I).
 1. The demand in T^I is made for the whole of P_g, so p' forces that b' is not a branch of cl(A'). Extend p' so that it forces b'|x outside cl(A') for one fixed x >= 1.
 2. (t',p') forces b|x to be a restriction of a member of A^I. Each member of A^I is a member of the value of the second entry of some t1(I), t1 in the generic filter and in V[H_g], and these entries are P_g|I-names. So b|x is in V[H_g]^{P_g|I}, and there are (t'',p'') <= (t',p') and a P_g|I-name u in V[H_g] such that (t'',p'') forces b|x = u.
 3. Then (t'',p'') forces b'|x = u. This speaks of P_g only, so p'' alone forces it. Hence p'' forces u outside cl(A').
 4. **Forget t''.** Let t^ be t' with D' replaced by D' together with u, where u is a sequence of length x outside cl(A'), and by D' elsewhere. Whether u is outside cl(A') is decided by the generic filter of P_g|I, so this is a P_g|I-name. A' is unchanged, so the demand on branches stays; no member of A' extends u in the first case. So t^ is a condition below t'.
 5. (t^,p'') forces b|x = b'|x = u in D, so no member of A^I extends b|x. But b is the union of an uncountable chain of members, and some of them extend b|x. Contradiction. QED

**R3. (b) and (c) below p.** In (b) replace "1 forces" by "p forces", and take the maximal antichain below p. Precisely: each t' <= t has t^0, t^1 <= t', an x < omega1 and P_g-names v^0, v^1 in V[H_g] such that (t^i,p) forces b|x = v^i and p forces v^0, v^1 to be different. The proof S3 gives this, with (a) in the form R1: if all names for b|x obtained below t' were forced equal by some p' <= p, for all x, their union would be a b' as in (a). It needs countable closure of T_g and the ccc of P_g only, not the size of P_g.

(c), with p in place of 1. Checked in this order:
 * *One countable list.* A node of level d of cl(union of the A_{t_{c|n}}(I)) is in level d of some cl(A_{t_s}(I)). P_g|I is ccc, so each such level has a countable list of P_g|I-names. There are countably many s. So one list serves all c.
 * *Chains.* If r0, r1 are incomparable, they extend some t_{s0}, t_{s1}, which decide b|x differently for an x in N, so x < d. So for each y the good s form a chain, and p and the ccc of P_g leave only countably many c for each y. This c is in V[H_g], and 2^omega is uncountable.
 * *The lower bound t\*.* Its support is a countable subset of N; its height at I is d. p forces z = b|d outside cl(A*), A* the I-entry of t*.
 * *The name u.* z is a P_g-name. As in R1, 2 there are (t1,p1) <= (t*,p) and a P_g|I-name u in V[H_g] with p1 forcing z = u. This concerns P_g only, so u may be used with t* itself, and p1 forces u outside cl(A*). Add u to D of t*(I) where u is outside cl(A*). Then (t**,p1) <= (t,p) forces that no member of A^I extends b|d. Contradiction.
 So the passage to P_g|I costs one extension of p, which is harmless, since a contradiction below one p1 <= p is enough.

### 1.2 The demand for the whole of P_g
*Needed:* in R1, 1 the branch b' is a P_g-name, and the quotient of P_g by P_g|I may add a branch to a tree of the small model.
*Kept by unions:* P_g is ccc, so an uncountable branch of the closure of a countable union meets one cl(A_n) in uncountably many levels, and cl(A_n) is closed under restriction. So T^I is countably closed.
*Not too strong for step 4:* see 1.6.
*In later models:* it is only used in V[H_g].

### 1.3 Small complete suborders
CH in W gives N of size aleph1 closed under countable subsets. Compatibility in P|I is compatibility in P by elementarity. An antichain of P|I is countable, so it is in N, and "maximal" goes up. cof([omega3]^{aleph1}) = aleph3 in ZFC: each set of size aleph1 is bounded below omega3; induct on omega1, omega2, omega3. J_g is cofinal in the sense of V[H_g]. CORRECT.

### 1.4 Step 1: the aleph2-chain condition with aleph3 coordinates
Work in V[H_g], with h : N -> N' as in the definition; P_g, J_g and the well-order are parameters.
 * *I in N and N'.* h(I) = I. The least bijection e of omega1 with I is in N and is fixed by h, so N cap I = e[d] = N' cap I, and h(e(i)) = e(i) for i < d. Countable antichains of P_g|I in N are subsets of N. So S4 of check 19 applies: h fixes the names of D_n, of the levels <= a_n of cl(A_n), and of the set of members of A_n of length < a_n. The common lower bound is that of S4; the demand on branches holds by 1.2.
 * *I in N, not in N'.* If h(I) were in N, it would be in both models, so h(h(I)) = h(I), and h(I) = I would be in N'. So coordinate I is used by the sequence of N only, and h(I) by that of N' only.
 * Conditions in N have countable support inside N. So the union of the two coordinatewise bounds is a condition, below all t_n and all h(t_n). It is generic for both models, with the generic filters matched by h.
 The number of coordinates plays no part, nor does the size of T^I (2^aleph1, because A may contain whole trees). So every T_g has the aleph2-pic, and with CH and countable supports the iteration of length omega2 has the aleph2-chain condition, with CH at all stages before omega2 (Shelah, VIII 2, MEMORY, the same citation as in checks 18 and 19). CH holds in V[H] also, as reals appear in V. CORRECT.

### 1.5 Step 3
**R4** (PROVED HERE; Baumgartner, Malitz, Reinhardt. The library has the related `CoherentTree/Antichains`, header read, also without a bound on the levels). *Let A be a tree order whose elements have countably many predecessors, without uncountable chains. Then Col(A) is ccc.* Let p_i (i < omega1) be pairwise incompatible. By a Delta-system and counting we may assume one root with the same colours, and disjoint remaining parts x_i^1,...,x_i^n, coloured alike. Let U be a uniform ultrafilter on omega1. For i different from j some x_i^k and x_j^l are comparable. Since x_i^k has countably many predecessors and the parts are disjoint, for all but countably many j this means x_i^k < x_j^l. So for each i there are (k,l) and a set in U of such j. Uncountably many i have the same (k,l). Any two of these have a common j, so their x_i^k both lie below x_j^l and are comparable. This is an uncountable chain. Contradiction. QED
Members of A_g are countable sequences, so predecessors are countable. The chain condition is needed, and proved, in V[H_{g+1}]^{P_g}; by [B10] 2.2 (i) it goes up to V[H]. At limits P_g is, in V[H_g], a finite-support iteration of ccc posets.
*Sizes.* Cl(A^I) has countable levels, so A^I has size at most aleph1, and A_g has size at most aleph3. Reals at stage g: aleph3^aleph0 = aleph3. So P_{g+1} has a dense set of size aleph3. The posets M(U_g) and Hechler forcing have size aleph3 and no small dense set, which does no harm here. CORRECT.

### 1.6 Step 4: no Souslin tree is left
**R2** (PROVED HERE). Let p in P force S to be a Souslin tree on omega1. S has a name with aleph1 conditions. As cf(omega2) > aleph1, supports are finite, and H has the aleph2-chain condition, for some g < omega2 the name is a P_g-name in V[H_g] and p is in P_g. **Choose I in J_g containing p and all conditions of the name.** p forces over V[H_g] that S has countable levels (omega1 is the same) and no uncountable branch, for a branch would still be there in V[H]^P.
Let S' be the P_g|I-name for S, coded as in check 19, if p is in the generic filter, and for the empty set otherwise. Then 1 forces for the whole of P_g that cl(S') has countable levels and no uncountable branch. Given a condition with I-entry (a,A,D), choose a name for an ordinal c which begins no member of A or D, and add the nodes c^s, s in S', of length >= a. This is a condition. So by genericity, if p is in the filter, A^I contains a copy of S above some level. Col(A_g) divides it into countably many antichains, one of them uncountable, and omega1 is kept. So S is not Souslin. QED
*Trees that appear late:* every tree of the last model appears before omega2, by cofinality; trees made by the Cohen reals of stage g are treated at a stage g' > g. *Trees untreated:* there may be aleph4 trees at a stage, but each has a P_g|I-name for one of the aleph3 sets I, and one generic object of T^I treats all P_g|I-names. So the count "2^aleph1 > c trees" is no obstacle, as claimed.

### 1.7 Step 5: cardinal arithmetic
 * Ground: L with aleph4 subsets of omega1 added by countable conditions has the cardinals and the omega-sequences of L, CH, aleph3^aleph0 = aleph3, 2^aleph1 = aleph4. H: countably closed with the aleph2-chain condition. P: ccc. So aleph1,...,aleph4 are kept.
 * c = aleph3: at least by P_0; at most by the aleph3^aleph0 = aleph3 nice names over a dense set of size aleph3. 2^aleph1 >= aleph4, as the old subsets of omega1 stay.
 * aleph1 reals lie in a stage g < omega2. M(U_g) gives a set which none of them splits, and U_g is still an ultrafilter in V[H]^{P_g*Col}, which has no new reals. Hechler and Cohen reals give b and cov(M) >= aleph2. The aleph2 Cohen reals of the stages are not meagre, so non(M) <= aleph2. s <= non(M) and b <= non(M) in ZFC. So s = b = cov(M) = non(M) = aleph2. CORRECT.
 * *Values.* X, E, ~C, ~Co from 2^aleph1 > c; ~BN, ~C2 from c = aleph3; ~TC from t = aleph1; ~Z from R; ~Pa from d > aleph1; O by step 4. SL holds with kappa = aleph2.

## 2. Lemma 47
CORRECT. Let q have domain inside A0. q and p_i are compatible iff they agree on common nodes and comparable nodes have different colours. For a node y of p_i outside A0 the nodes of A0 below y are its trace; y is below a node of A0 for countably many y only. So compatibility depends on the data named in the proof, and there are countably many types. A common extension of p_i and the chosen member of the m-th antichain gives c_i(m) <= g(m) for m >= n. The c_i can be taken distinct, since an uncountable set in the extension has uncountably many possible members. The antichains are countable by R4.
*Use for section 1:* the sum A_g satisfies the hypothesis too: a countable A0 meets countably many parts, and each part has countable traces by [B10] 2.1. The second hypothesis follows from countable predecessors.

## 3. Lemma 48
CORRECT. The points which need care:
 * *The free bit.* If the cone of q is not inside O_j, then for the first extension r of q of length >= j with cone inside O_j along a suitable branch (O_j is dense open) one has t_j = |r| > |q|, and the bit c(|r|) is still free. If q decides x_n = j, n >= N, both values contradict what p forces.
 * *One point for all O.* The sequence (q_n) is chosen from (p,N) alone. For every O which belongs to (p,N) the claim applies to each q_n, so y_p is in O_{j_n} for n >= N; j_n >= n and the O_j decrease. So y_p is in all O_j.
 * *The Laver property.* n -> (y_k|I_n : k < n) is bounded by a function of V0; a slalom in V0 with at most n values gives Z_n with at most n^2 elements. Since 2^{|I_n|} > n^2, the set of y with y|I_n in Z_n for almost all n is a meagre F_sigma set coded in V0. The O_j can be taken in V0 with intersection disjoint from it.
 * There are aleph1 sequences O by CH in V0 and because omega1 is the same.
*Use:* the sealed model is a proper countable-support extension of a CH model by steps with the Laver property (property-I-7b.md, READ at the passages which say so), so the lemma applies to a Cohen real added at its end. s <= non(M) and s <= non(N) give the other two remarks.

## 4. Which theorem gives "I fails"
* **Used:** the Lean rule SL => ~I (`UniversePrinciple.SL_imp_not_I`, from `EfimovSplitting.not_trilemma`; statements READ, not compiled by me). Hypotheses: a cardinal kappa with **s <= kappa < c and cf([kappa]^omega) <= kappa**. No hypothesis on powers. Conclusion: an infinite compact Hausdorff space without a copy of beta N, a nontrivial convergent sequence or a point of countable pi-character. This is ~I. Here kappa = aleph2, and `cofinalCountable_aleph` gives the second hypothesis.
* **The published theorem** (Dow, *Efimov spaces and the splitting number*; statement from MEMORY, and as quoted in arXiv 1909.09387 according to a search result; the paper was not opened): an Efimov space from cf([s]^omega) = s **and 2^s < 2^c**. *It does not apply here:* by counting names 2^aleph2 = 2^aleph3 = aleph4 in the model, so 2^s = 2^c. It also says nothing of pi-character, so it would not give ~I by itself.
* Dow and Shelah's theorem needs b = c, which fails (b = aleph2 < c).
So Theorem 46 depends on the Lean theorem and cannot be supported by either publication.

## 5. Search for a contradiction, and the tool
* In the same row there are models with B and with ~B, and none with I. The rule SL => ~I speaks of c > s; the other models have c = aleph2, where SL fails. No conflict.
* No Q-set and no t > aleph1 occur, as 2^aleph1 > c demands: U_g is only given one pseudointersection, and no tower of length omega1 is claimed to be filled.
* Entry `universal-tree-long-power` with `checked: true` added to values-I.yaml. Tested first on a scratch copy of the tables: no contradiction at the levels lean, ordinary, checked and paper. At `checked` and `paper` it fixes exactly one of the 101 rows, that of `realised_mathias_cohen_noTree_power`. Rows with s > aleph1 without a model of ~I: 20 before, 19 after.
* The tool reads `notes/forcing/universe-principles/`, not `work/`. The copy of values-I.yaml there was not changed, so the entry does not count in the repository's tables until it is copied.

## 6. Not checked
Shelah's theorem on the pic was not looked up. The Lean proofs were not compiled. The points of failure in sections 2-5 of property-I-11.md were not judged; its own log says that they fall short of the standard for open rows.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
