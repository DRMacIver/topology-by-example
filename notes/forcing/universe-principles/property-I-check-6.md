# Referee report on Theorems A and B of property-I-7.md (hostile, independent)

23 December 2026. I did not write property-I-7.md. Refereed: sections 1, 2 and 6, and the facts of sections 3 and 4 that they use. Labels as in BRIEF.md. The proofs were reconstructed first and then compared.
Lean files were read, not compiled. "V_a" is the extension by the part of the iteration below a, lambda = aleph_{omega+1}.

## 0. Errors first

1. **No error destroys Theorem A or Theorem B.** Both are correct; B needs one repair of wording (item B2).
2. **The Lean plan is far longer than necessary.** Section 4.3 of the manuscript has the idea (raise 2^aleph1 with the countable partial functions of L) but uses it only for the row *without* a tree. For the row *with* a tree it gives the whole of Theorem B from the MA(aleph1) model already in Lean. Section 4 below has the proof.
   Steps 2-7, 9, 12 and 13 of the plan then disappear, and with them all three "main costs" (4, 6, 9).
3. **"So the tree cannot be obtained by the method of TowerRow.lean" (end of section 2) does not follow.** `DiagonalIn` fails when t = aleph1, but it is only one way to keep the invariants. In the model of section 4 the tree does come from one more Cohen real, by `CohenTree.existsBinarySouslinTreeIn_extend`.
4. **Plan steps 12 and 13, "the proof does not change", is wrong as the library stands.** `exists_cohen M hB hF` and `lma_cohen_nice` take the *book* as an argument and return the Cohen name behind an existential quantifier. A book cannot be asked to contain cofinally often a name which is only obtained after the book.
   Repair in section 3. (property-I-check-5.md, section 6, item 4 already said that `exists_cohen` must return its name with a description.)
5. **SL is misquoted.** In Lean (`UniverseProperties/SplittingRules.lean`) SL is: some cardinal k has s <= k < c and `CofinalCountable k`. "s < c and s < aleph_omega" implies it, and is not its definition. Harmless here: take k = aleph2.
6. Theorem A asserts cov(M) = aleph2 without the upper bound. True; one line is missing (item A5).

## 1. Theorem B

### Verdicts

| Item | Verdict |
|---|---|
| B1 Ground, covering family E | **CORRECT** |
| B2 Listing the names r_z | **CORRECT AFTER REPAIR** (circular as written) |
| B3 Canonical splitting poset | **CORRECT** |
| B4 Small Hechler poset, Cohen forcing | **CORRECT** |
| B5 (a) ccc, cardinals, c = lambda < 2^aleph1 | **CORRECT** |
| B6 (a) the Souslin tree survives | **CORRECT** |
| B7 (b) s, b, cov(M) > aleph1 | **CORRECT** |
| B8 (c) s <= aleph2 | **CORRECT**; the Lean theorem has the generality claimed |
| B9 t = aleph1 | **CORRECT** |
| B10 the other values, SL and ~I | **CORRECT** |
| B11 Remark on `DiagonalIn` | first half **CORRECT**, conclusion **FALSE** (error 3) |

### B1. Ground
Q adds lambda^+ subsets of omega1 with countable conditions. Q is countably closed, and by CH in L it has the aleph2-chain condition. So W has the alephs of L and no new omega-sequence of ordinals; hence CH holds and (lambda^aleph0)^W = (lambda^aleph0)^L = lambda, since lambda is regular and GCH holds in L.
In L, lambda^aleph1 = lambda (lambda is the successor of aleph_omega, and 2^{aleph_omega} = lambda). If A in W is a set of at most aleph1 ordinals below lambda, let f map omega1 onto A. For each i there are at most aleph1 possible values of f(i), by the aleph2-chain condition; their union is in L and has size aleph1. So E is cofinal.
A Souslin tree of L stays Souslin: if q forces an uncountable antichain with enumeration a(i), build a descending sequence q_i, i < omega1, with q_{i+1} deciding a(i). All limits have countable cofinality. The decided values are an uncountable antichain in L.

### B2. The list of names
"Let (r_z) list the nice names for the final poset P_lambda" is circular: P_lambda is defined by means of the list.
*Repair.* Let D be the set of finite partial functions from lambda to omega1. It does not depend on the iteration, and it is the underlying set at every stage of `lmaIterPoset` (`fsDomain`). Conditions whose values are ordinals, and not names, are dense, because each iterand is a preorder on omega1. Let (r_z) list all functions from omega to the countable subsets of D; there are lambda^aleph0 = lambda of them in W.
For a generic G the value of r_z is the set of n such that r_z(n) meets G. "r_z is a P_a-name" is read as: all conditions in r_z have domain inside a. This is decided before the iteration is defined. By the ccc every real of V* is the value of some r_z.

### B3. The splitting poset
*Which reals does it decide?* Exactly the given x_i, i < omega1, not all of V_a. That is enough for s > aleph1, because (b) treats every family of aleph1 reals.
Claim: for all i, every finite intersection of y_j, j < i, is infinite (the empty one is omega). Limits are clear, since a finite set of indices is bounded. At i, if x_i meets all these intersections in infinite sets, then y_i = x_i works. Otherwise B cap x_i is finite for one of them, B. For any other B', B' cap B is infinite and almost disjoint from x_i, so B' minus x_i is infinite and y_i = omega minus x_i works.
Given (s,a) and n, the set of the y_i, i in a, has infinite intersection, so some k > n, max(s) can be added. So m is infinite. For i < omega1 the conditions with i in a are dense, and after such a condition only members of y_i are added. So m is almost inside y_i, which is x_i or its complement: x_i does not split m.
*ccc:* (s,a) and (s,a') have the common extension (s, a cup a'); there are countably many s. So it is sigma-centred, with aleph1 conditions. The recursion is first-order in (x_i), so one formula defines the poset in every V_a.

### B4
The same argument for (s,a) with finite sequences s. The generic function is total and almost everywhere at least g_i. Cohen forcing is countable. No remark.

### B5, B6. Cardinals and the tree
A sigma-centred poset has property K, and finite-support iterations of any length keep property K (Delta-system on supports, then the successor step). Let (p_i,t_i), i < omega1, be conditions in P x T. Pass to uncountably many i with pairwise compatible p_i. T is ccc in W, so two of the t_i are compatible. So P x T is ccc and T is ccc in V*; being normal of height omega1, it is Souslin there.
|D| = lambda and P is ccc, so c <= lambda^aleph0 = lambda. Kind 2 is used lambda times, and Cohen reals of different steps differ. So c = lambda. All cardinals of W remain, and the lambda^+ subsets of omega1 in W are still there: 2^aleph1 >= lambda^+ > c.

### B7. The bookkeeping without GCH
*Attack:* 2^aleph1 > lambda in W, so sets of aleph1 names cannot be listed. *Answer:* they need not be. In V* let Y be a set of aleph1 reals, and f from omega1 into lambda choose a name for each. By the ccc the range of f is inside A in W with |A| <= aleph1. By B1 some e in E contains A.
The names r_z, z in e, involve at most aleph1 conditions of D, each with a finite domain. lambda is regular and larger than aleph1, so there is b < lambda such that all are P_b-names. There are lambda pairs (k,e), and lambda.lambda = lambda, so each pair can occur cofinally often. Take a > b with (k_a,e_a) = (k,e). Then Y is a subset of {x_i : i < omega1} at step a, and B3, B4 finish.
The extra x_i are harmless: B3 does not need the given sets to have infinite intersections. This is why complements are allowed.

### B8. s <= aleph2
*Lean, exact hypotheses.* `narrow` takes: book in V; `IsFunc lambda lmaNicePreorders book`; W in V; `Catching V book S W`; and `Thin V book S W a` for all stages a. It says nothing about the other iterands. `Catching` speaks only of the stages in S: below any value, every large number can be related to an extension. `Thin` comes from `lmaIter_hasCCC`, which holds for **every** book, because a stage whose name is not forced to be a ccc preorder is inactive.
`splittingNumberLeAleph2In` adds the hypothesis `hH` (every nice preorder is hit cofinally often) and uses it once, for `hLS`: the set S of steps with the Cohen name has size lambda. The manuscript is right about this.
*The induction in `narrow`.* Successor: there are aleph1 values at the last coordinate, and for each the good conditions reduce to one name of the earlier stage. Limit: the name is countable. Either each bad index lies at or below a coordinate of one of its countably many conditions, and then it has a good condition bounded there; or the name and one good condition are bounded by some b < a, and then a bad index xi >= b is impossible, because the name does not depend on the value at xi. I found no gap.
*Independent proof on paper.* Let x be an infinite set in V*. Close the countable support of its name under "all coordinates used by the names of the iterands at its members". Each iterand name uses aleph1 conditions, so the closure Z has size at most aleph1, and P_Z is a complete subposet. If xi is a Cohen step outside Z, then Z cup {xi} is closed too, and P_{Z cup xi} is P_Z x C, since no iterand in Z mentions xi. So c_xi is Cohen over a model containing x and splits x. So at most aleph1 of the c_xi fail to split x, and any aleph2 of them form a splitting family.
With b, s > aleph1 this gives s = aleph2.

### B9. t = aleph1
*Attack:* the iteration treats arbitrary families of aleph1 reals with sigma-centred posets of size aleph1; does it force t > aleph1? No. t > aleph1 implies 2^aleph1 = c in ZFC, and 2^aleph1 > c by B5. So there is a tower of length omega1. The mechanism in the manuscript is right as well: the list only offers a cover of the tower, for which B3 may choose the complement of a member.

### B10
~BN, X: B5. ~D, Hu, R: B7. Me: d >= b. M: non(M) >= b. ~C: B9. E: an uncountable Q-set gives 2^aleph1 <= c. ~Z: cov(M) > aleph1 makes sets of size aleph1 strong measure zero. ~O: T. ~Co: MA(aleph1) kills T. ~Pa: Pa => ~Me is a LEAN rule. SL with k = aleph2 < lambda = c.

## 2. Theorem A

| Item | Verdict |
|---|---|
| A1 Ground, 2^aleph1 = aleph4, tree | **CORRECT** |
| A2 Iterands sigma-centred, ccc | **CORRECT** |
| A3 c = aleph3 < 2^aleph1 = aleph4 | **CORRECT** |
| A4 s, b, d, cov(M), non(M) > aleph1 | **CORRECT** |
| A5 s = b = cov(M) = non(M) = aleph2 | **CORRECT AFTER REPAIR** |
| A6 Tree | **CORRECT** (as B6) |
| A7 The 13 values, ~C2, ~TC | **CORRECT** (as B10) |
| A8 Remark, aleph_{omega1} Cohen reals over L | **CORRECT** |

A2. Conditions of M(U_a) with the same s are compatible, U_a being a filter; a product of three sigma-centred posets is sigma-centred.
A3. Each iterand has size at most c = aleph3 in V_a, so there is a dense set of size aleph3 at each stage up to omega2. (aleph3^aleph1)^W <= 2^aleph1 = aleph4.
A4. For x in V_a, x or its complement is in U_a. The Cohen factor is generic over V_a, whatever the other factors are. Sets of aleph1 reals are bounded, as cf(omega2) > aleph1.
A5. *Repair.* The Hechler reals h_a, a < omega2, dominate every real, since each real is in some V_a. So d <= aleph2, and cov(M) <= d gives cov(M) = aleph2. Next, {c_a : a < omega2} is not meagre, so b <= non(M) <= aleph2 and s <= non(M) <= aleph2. No entry of the table uses cov(M) <= aleph2.
A8. By GCH aleph_{omega1}^aleph0 = aleph_{omega1}, so c = aleph_{omega1}, and cf(2^aleph1) > aleph1 gives 2^aleph1 > c. The rest does not mention the size of c. This trick does **not** carry over to Theorem B: [aleph_{omega1}]^{aleph1} has no cofinal family of size aleph_{omega1}.

*The statement of section 3 used here* (Hechler forcing and M(U) have no small dense sets in V_0) is **CORRECT**. The remark that length omega2 with iterands on omega1 "fails" is an observation about this bookkeeping and not a proof that no such iteration exists.

## 3. The Lean plan of section 6

| Step | Verdict |
|---|---|
| 1 | True. The part marked "new" exists: `aleph2CC_and_countablyClosed_preserves_cardSuccIn` and `aleph2CC_preserves_cardinals_ge_aleph2` (Examples/CountablyClosedForcing) |
| 2 | True, but not what step 14 needs: `b3_ch_ccc_powerset_omega_bound` asks for `funsIn omega lambda` into lambda (transfer `lma_hasInjectionIn_funsIn_omega_of_gch`) and `lma_hasInjectionIn_fsDomain` (exists, no GCH). Step 2 is needed for the list in B2 |
| 3 | True (B1) |
| 4 | True, a real port. The book must be dynamic, since the name in step 6 depends on the forcing relation of P_a |
| 5 | True (B3, B4) |
| 6 | True. This is the hardest step: "x_i meets each finite intersection in an infinite set" is not a positive statement about the generic filter, so nice names for its truth value are needed |
| 7 | True with B2 |
| 8 | True, exists, for every book |
| 9 | True. `fsIter_sigmaCentred_prod_hasCCC` is about `fsIterPoset` of length aleph2, so it must be ported |
| 10 | True. `lmaNicePreorder_support_bound` is stated for one nice preorder; code the aleph1 names of reals as one function on omega1 x omega1 |
| 11 | True |
| 12, 13 | True as mathematics. **Not** "the proof does not change" (error 4) |
| 14 | True with the correction to step 2; the lemma is private |
| 15 | True. The arguments of `withTree` are right: power, not s = aleph1, then b, d, cov, non large, no Borel conjecture, no partition |

*Repair of 12 and 13.* Define the name outright, from a fixed decoding `dec` of binary sequences, as `cohenName M`; the term inside the proof of `lma_cohen_nice` does not mention the book. State `lma_cohen_nice` and `exists_cohen` for this name, then replace `hH` by "`cohenName M` occurs cofinally often" in both theorems, with the same `dec` in both.

So the plan can be carried out, but I advise against it.

## 4. A shorter route

**Theorem.** Let P in L be the iteration of `exists_ctm_model10_splitting` (MA(aleph1), s <= aleph2, c = lambda). Let Q in L add kappa subsets of omega1 with countable conditions, kappa > c^{L[G]} a successor cardinal of L. Let H be Q-generic over L, G P-generic over W = L[H], and r Cohen over W[G]. Then N = W[G][r] has the 13 values of cell 1, power, with a Souslin tree, and SL.

Put K = L[G][r]. G is P-generic over L and r is Cohen over L[G], because L is inside W. So K is **literally the model of `exists_ctm_largeTowerNumber_splitting`** (TowerRow.lean): t > aleph1, cov(M) > aleph1, s <= aleph2, c >= aleph_omega.

*(i) P is ccc in W.* Let q in Q force that a(i), i < omega1, are distinct members of an antichain of P. Build a descending sequence q_i, i < omega1, with q_{i+1} deciding a(i); limits are countable, and Q is countably closed. The decided values form an uncountable antichain of P in L, a contradiction. So K, W and N have the alephs of L.

*(ii) N has the reals of K.* A real of W[G] has a name in W made of countably many countable subsets of P (ccc). Q adds no omega-sequences of members of L, so the name is in L, and the real is in L[G]. A real of N has a name over the countable Cohen poset, that is a real of W[G], so of L[G]. So the real is in K.

*(iii) Covering.* If Z is in K, F in N, F inside Z and |F| <= aleph1, then some C in K has F inside C, C inside Z and |C| <= aleph1.
First for the pair (L,W): the aleph2-chain condition, as in B1. Next, if it holds for (M,M') and R in M is a poset which is ccc in M', then it holds for (M[g],M'[g]): choose in M'[g] names in M for the members of F, from one set of names in M; cover them by aleph1 names in M', by the ccc; cover those by aleph1 names in M; evaluate them and keep the values in Z. Apply this to P and then to the Cohen poset.

*(iv) Values.* Let F in N be a family of at most aleph1 reals. By (ii) and (iii) it is inside such a family C in K. In K the family C is not splitting, is bounded, and codes meagre sets that do not cover the reals. The witness is in N and works for F. So **s, b, cov(M) > aleph1 in N**.
A splitting family of size aleph2 of K is one in N by (ii). So s <= aleph2 < c, and SL holds.
kappa is a cardinal of N, and Q added kappa subsets of omega1. So 2^aleph1 >= kappa > c, and t = aleph1, with no uncountable Q-set.
`CohenTree.existsBinarySouslinTreeIn_extend`, applied to the ground W[G], gives a Souslin tree in N. QED

*Hostile check.* Why does t > aleph1 not pass from K to N? A tower F of N is covered by a family C in K, but C need not have infinite finite intersections, so K gives no pseudo-intersection. MA(aleph1) does not pass either. The properties in (iv) pass because they are inherited by subfamilies. This agrees with the note in universe-combinations.md that the *ground* cannot be changed for iterations which treat all subsets of omega1: here the iteration is computed in L and only its generic filter is taken over W.

*A gain beyond this row.* The argument uses of P only that it is a ccc poset of a model of CH. So: **whenever a ccc poset of a model of CH gives s, b, cov(M) or non(M) > aleph1, the power version with a Souslin tree has the same lower bounds, the same reals and the same upper bounds witnessed by families of size aleph1 or aleph2.** (For this take N = W[G], with the tree which Q adds by section 4.3 of the manuscript; or put the Cohen poset into P.) It gives no row without a tree (the r-step, and by section 4.3 of the manuscript already Q, adds one), and no row with a Q-set.

### Lemmas for Lean, in order
1. **Countably closed forcing keeps a ground poset ccc**: `IsCountablyClosedIn M Q`, `HasCCC M P` give `HasCCC (M.extend Q hH) (P.lift _)`. I found no such lemma; `ForcingPoset.lift` exists (CoherentTree/Twist). Needs a recursion of length omega1 in the ground. This is the one genuinely new forcing argument.
2. A relation between transitive models M inside M': same aleph1 and aleph2, same omega-sequences in sets of M (or only the same reals, for the last step), and covering as in (iii). It holds for (M, M.extend Q hH): `countablyClosed_no_new_funs_omega`, `hasKappaCC_approx` or the private `aleph2CC_approx`.
3. It passes to extensions by one ccc poset of M: `ccc_nice_antichain_map`, `ccc_exists_ground_cover`. Here also "generic over M' implies generic over M" and inclusion of the extensions.
4. Transfer of "not s = aleph1", "not b = aleph1", "not cov(M) = aleph1", `SplittingNumberLeAleph2In`, `ContinuumGtAleph2In` from M to M' along the relation.
5. 2^aleph1 > c. **No cardinal arithmetic is needed:** let mu be a cardinal of L with an injection of the power set of omega x P into mu, and kappa its successor. The reals of N are images of members of that power set, `aleph2CC_preserves_cardinals_ge_aleph2` and the ccc keep kappa a cardinal, and `addOmega1Poset_adds_kappa_subsets` gives kappa subsets of omega1.
6. Assembly: split `exists_ctm_largeTowerNumber_splitting` so that it speaks about any G and r generic over its ground (now it hides them), apply 1-5, take the tree from `existsBinarySouslinTreeIn_extend`, and finish with `realised_of_power` and `splittingNumberSmallIn` as in step 15.

No new iteration, book, uniform name, port of `fsIter_...` or change to `LargeMASplitting` is needed. Lemmas 1-4 do not mention the length of the iteration and can be used for other rows.

## 5. What may be recorded

~I in cell 1, power, with a tree: **checked**, with two independent models having SL (Theorem A, Theorem B) and a third (section 4). The third has had no second reader yet.
Not refereed: section 5 of property-I-7.md, attempts 1, 2 and 4 of its section 4, and its reading of `exists_ctm_model7b_predicts`. Attempt 3 I checked, and it is correct.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
