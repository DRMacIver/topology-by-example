# Joint values of Tr, A, B, N, K, L, J, V, T: six models

> **Second reader: `joint-values-check-1.md`** confirmed sections 1 to 4 and the ten entries, with five repairs (E1 to E5), now worked in. **Sections 8 to 13 are later and have had no second reader.**

Codes as in `notes/forcing/universe-properties.yaml` and `universe-principles.yaml`. Entries: `values-joint-1.yaml`.
Labels: PROVED HERE = a paper proof is below, **no second reader**; READ (where); LEAN = the statement was read in the library, nothing compiled; LEAD = not proved. Nothing here is claimed to be new.
"cc" = `compact-convergence.md`, "pV" = `property-V.md`, "pn-2" = `perfect-normality-2.md`, "B2" = `property-B-proof-side-2.md`, "jt" = `j-and-t.md`.

## 0. Result, limits first

1. **Settled: 14 implications, all refuted, by six models**, the last two (A => J, ~B => J) in sections 8 and 9. No ZFC proof of any implication of the group was found.
2. **The main proof to be read again is Theorem 3.2** (V with MA(aleph1) and c = aleph3). It is new in these notes and carries four implications. `property-V-2.md` 1.2 and 1.11 left this row unfinished, because the supports are uncountable there; 3.1 is meant to remove this obstacle.
3. Section 2 is only as good as the models of B2 2.2, 2.4 (relative to pic and to published theorems on properness).
4. Section 4 modifies an iteration of pn-2. The modified step (4.1) needs a reader.
5. **B => N is refuted** (section 12, third round), relative to a Mahlo cardinal, by a model already recorded. **Not settled:** A => N, N => B, K => L, K => N, T => ~V, K => B, A => B, Tr => J, B => J. At least one of A => B, B => J is not provable (8.3). Section 10 says what was tried.

| Model | Values of the group | Implications refuted |
|---|---|---|
| 1. random reals over a special model of MA(aleph1), or over the S* model | Tr, V, J, ~A, ~B, ~N, ~K, ~T | Tr => A, Tr => B, Tr => ~V |
| 2. Sacks (Miller, Cohen) forcing with tree posets and Moore-Mrowka posets | A, B, J, V, ~T | A => ~V, B => ~V |
| 3. MA(aleph1) with c = aleph3 over a sigma-centred NSV tower | N, K, L, V, ~J, ~T | N => ~V, K => ~V, L => ~V, V => J |
| 4. cell 12 Q T with a guess and a uniformising tower | ~J, ~N, ~A, ~Tr, ~K, ~L, ~T | ~J => N, ~J => Tr, ~A => J |
| 5. cell 12 Q (and 11 Q) S with a uniformising tower and the posets for A (section 8) | A, ~J, ~Tr, ~K, ~T; B unknown | A => J |
| 6. cell 8 Q T with a sigma-centred NSV tower and Dow's space (section 9) | ~J, ~A, ~B, ~K, ~L, ~T, ~V | ~B => J |

## 1. Random reals: Tr with V, ~A, ~B

*Models* (READ: `axioms-12.md`, `axioms-check-23.md`; entries `tr-random-cell6-*`, checked). The last step adds kappa random reals by the measure algebra to a ground V0; kappa = aleph3 for plain T, plain S and power T, kappa = aleph_{omega1} for power S. In all four Tr holds, and the thirteen exact values are recorded. c(V0) = aleph2.

* **LS.** cc 4.3 (checked) asks kappa^omega = kappa >= c(V0). For aleph3: in V0 aleph2^omega = aleph2, so aleph3^omega = aleph3. For aleph_{omega1}: a countable subset is bounded and the cardinals below have countable powers below aleph_{omega1} (GCH at the cardinals from aleph2 on in these grounds). So LS holds, and ~A, ~B follow (rules).
* **DP.** cc 4.1 (checked): aleph1 or more random reals over any ground give diamond(non(N)), hence diamond(s^omega). So ~N (and ~A again).
* **~K.** The space X of cc 4.1 is hereditarily separable, locally compact, countably compact and not compact. Its one-point compactification is compact and hereditarily separable. The added point is not a G_delta: otherwise X would be sigma-compact, and a countably compact sigma-compact regular space is Lindelof, so compact. So it is not perfectly normal.
* **J** from E. **~T** in the plain rows from D, ~X. T in the power rows from X. ~I in the plain rows from D, ~BN. ~L with a Souslin tree. L is not determined here in the S rows.
* **V, plain rows.** pV 1.1 (checked) asks: kappa regular, 2^{<kappa} = kappa, lambda^omega < kappa for lambda < kappa. Here kappa = aleph3, c(V0) = aleph2, and 2^{aleph2} = aleph3 in V0, as V0 is an extension of L by a poset of size aleph2 which keeps the cardinals. So V holds.
* **~V, power rows** from X.

So Tr => A, Tr => B, Tr => ~V fail. Only recorded results are used, with the arithmetic above.

## 2. A, B and V together. PROVED HERE from READ results

*Models* (READ: B2 2.2, 2.4; entries `sacks-noTree-A-B`, `miller-noTree-A-B`, `cohen-noTree-A-B`, checked). Countable-support iterations over L of length omega2 of Sacks (Miller, Cohen) forcing, the tree posets R, and the posets of B2 2.2.1 for K(F_g). A, B, SA, J, E hold.

**2.1 V and SC hold.** The Theorem in pV 1.3 (checked, with Repair D of `property-V-check.md`) asks for: CH in the ground; iterands with (E); the aleph2-chain condition; CH at the proper initial stages; c = aleph2 at the end; and 2^{aleph1} = aleph2 at the end for V.
* Sacks, Miller and Cohen forcing have (E) by pV 1.3 (b).
* R, and the posets of B2 2.2.1, are proper and add no reals (READ there: they add no new countable sequences). So they have (E) by pV 1.3 (a).
* CH before omega2, the aleph2-c.c. and c = 2^{aleph1} = aleph2 are part of the construction (B2 2.2.2).

The theorem does not ask that the iterands be equal or definable; the diamond choice of the iterands is a name in L, as in every bookkeeping. QED

~T and ~I: D, ~X, ~BN. So A => ~V and B => ~V fail.

## 3. V with Martin's axiom: c = aleph3. PROVED HERE

**The ground V1.** 2^{aleph1} = aleph2 and 2^{aleph2} = aleph3 (so c <= aleph2). Two cases: (a) V1 = L. (b) V1 = model 6b built over L: a ccc extension of L by a poset of size aleph2, with c = 2^{aleph1} = aleph2 and a sigma-centred NSV tower (LEAN `exists_ctm_model6b_st_ma_sigma_centred_nsv`); 2^{aleph2} = aleph3 since the poset is small (this is read off from the construction; the Lean statement does not mention 2^{aleph2}, E3).

**The iteration.** Put k = omega3. P = P_k has finite supports. Every iterand Q_a is a ccc poset with underlying set omega1 and largest element 0. To each a < k belongs a set S_a contained in a, |S_a| <= aleph1.
* S contained in k is *closed* if S_b is contained in S for every b in S. Every set of size at most aleph1 has a closed hull of size at most aleph1.
* S_a is closed and Q_a is a P_{S_a}-name (P_S is defined below). Given a P_a-name for an order on omega1, take a nice name; it uses aleph1 countable antichains, so its support has size aleph1. Add the support of a countable maximal antichain of P_a which decides whether the order is ccc in the model of stage a, and let S_a be the closed hull. Let Q_a be this order if it is ccc, and the order in which all conditions are equivalent otherwise.
* At aleph3 many stages, cofinally often and aleph2 times below omega2, Q_a is Cohen forcing on omega1 (countable, repeated) and S_a is empty.
* Bookkeeping (aleph3^{aleph1} = aleph3 in V1) treats every name for an order on omega1 **cofinally often** (E2): MA for a given family of dense sets needs a stage after the family has appeared.

We take as conditions the finite partial functions p from k to omega1, with q <= p iff for b in dom p, q|b forces q(b) <= p(b) in Q_b (undefined values are read as 0). These are dense in the usual iteration, by induction. For closed S let P_S be the set of the p with dom p contained in S, ordered by the same iteration along S.

**3.1 Lemma.** *Let S, T be closed.* (1) *For p, q in P_S the orders of P_S and P agree. For p in P and r <= p|S in P_S, the function r u p|(k minus S) is a condition below r and p. So P_S is a complete suborder of P.* (2) *S n T = R and S u T are closed. Over V1[G_R] the filters G_S and G_T are mutually generic for P_S/G_R and P_T/G_R, where P_S/G_R = {p in P_S : p|R in G_R}.* (3) *If |S| <= aleph1, then |P_S| <= aleph1, and all reals and all subsets of omega1 in V1[G] are in V1[G_T] for some closed T of size at most aleph1.*

*Proof.* (1) By induction on the stage. For b in S the statement "q(b) <= p(b)" concerns the P_{S_b}-name Q_b, and S_b is contained in S n b. By the induction hypothesis P_{S n b} is a complete suborder of P_b. So q|b forces it iff q|(S n b) does: if some r <= q|(S n b) forced the contrary, r would be compatible with q|b. This gives the first statement. For the second put u = r u p|(k minus S). Every finite function is a condition. At b in S, u|b is below r|b, which forces r(b) <= p(b). At b not in S, u(b) = p(b). If r_1, r_2 in P_S have a common extension q in P, then q|S is a common extension in P_S. So incompatibility is the same, and r is as in the definition of a complete suborder, with p|S as reduction of p.
(2) Closedness is clear. Let p be in P_S/G_R, q in P_T/G_R. Some r in G_R is below p|R and q|R. Then u = r u p|(S minus R) u q|(T minus R) is a condition of P_{S u T} with u|R = r in G_R, u|S <= p and u|T <= q, as in (1). So the map u -> (u|S, u|T) from P_{S u T}/G_R to the product has dense range, and u' <= u iff both coordinates decrease. So the generic filter of P_{S u T}/G_R gives a generic filter of the product.
(3) Finite functions; nice names and ccc. QED

*Cardinals.* P is ccc, so cardinals are kept. In V1[G]: c = 2^{aleph1} = 2^{aleph2} = aleph3, by counting names (aleph3^{aleph2} = aleph3 in V1). A ccc order on omega1 of V1[G], with aleph1 dense sets, is in some V1[G_a], where it is ccc; so it is treated later, and **MA(aleph1) holds**. So p > aleph1.
s <= aleph2: let D be a set of aleph2 coordinates a with S_a empty and Q_a Cohen. If x is an infinite subset of omega, x is in V1[G_T], T closed of size aleph1. For a in D minus T the set {a} is closed, so by 3.1 (2) with R empty the real at a is Cohen over V1[G_T] and splits x. So these aleph2 reals form a splitting family, and t = h = s = aleph2 < c.

**3.2 Theorem (PROVED HERE).** *V holds in V1[G].*

*Proof.* The plan is cc 3.3, with supports of size aleph1 and with p > aleph1 in place of a countable family. Let X be compact, separable and sequentially compact in V1[G], and suppose |X| > c. Let omega be identified with a dense subset {d_n}, and let L(x) be the filter of cc 3.3. Fix an enumeration of the reals in type c, C_i the set of the first i. As 2^{<c} = c, there are, as in cc 3.3, x not in {d_n}, points y_i (i < c), sets A_i in L(x) and B_i in L(y_i) such that L(x) and L(y_i) agree on C_i, and {d_n : n in A_i}, {d_n : n in B_i} have disjoint closures. L(x) contains the cofinite sets. Let p* in G force all this for names of these objects.

*Names.* Work in V1. By recursion on v < omega3 choose an ordinal i_v < omega3, closed sets S_v containing dom p*, |S_v| = aleph1, and P_{S_v}-names A_v, B_v for A_{i_v}, B_{i_v}. Here i_v is so large that P forces: every real of V1[G_{U_v}], U_v the union of the S_w (w < v), has an index below i_v. This is possible: U_v is closed of size at most aleph2, so V1[G_{U_v}] has at most aleph2 reals (aleph2^omega = aleph2 in V1); c = aleph3 is regular, and P is ccc, so there is a bound in V1.

*Thinning.* aleph2^{aleph1} = aleph2 < aleph3. So by the Delta-system lemma there is a set of aleph3 many v for which the S_v have a root R, S_v n S_w = R for v different from w. R is closed. The structure (S_v, <, points of R, the names Q_b for b in S_v, A_v, B_v), copied to the order type of S_v, is one of at most 2^{aleph1} = aleph2 structures. So we may assume that all these structures are equal: the order isomorphisms S_v -> S_w are the identity on R and carry P_{S_v}, A_v, B_v to P_{S_w}, A_w, B_w. Omit the least v; then for all remaining v the set R is contained in U_v, so **all reals of V1[G_R] have an index below i_v**. Call the set of the remaining indices E. Let P* be the common copy of the P_{S_v}, with P_R as a part, and let Q = P*/G_R. |Q| <= aleph1. For p in Q let p_v be its copy in P_{S_v}/G_R.

*Claim 1. For each p in Q there are unboundedly many v in E with p_v in G.* Let q be in P/G_R and b < omega3. Let T be a closed set of size at most aleph1 containing R and dom q. The sets S_v minus R are disjoint, so S_v n T = R for all but aleph1 many v. Take such a v > b. By 3.1 (2) p_v and q have a common extension in P/G_R. So the claim follows by genericity over V1[G_R].

*The sets.* For p in Q let A*_p be the set of the n such that some q <= p in Q forces n into A (the name on the common pattern), and B*_p the same for B. These sets are in V1[G_R] and do not depend on v. If p_v is in G, then A_v is contained in A*_p: if n is in A_v, some condition of G n P_{S_v} below p_v forces it. The same holds for B.
So A*_p is in L(x). For B*_p take v in E with p_v in G. Then B*_p contains B_v, so it is in L(y_{i_v}). It is a real of V1[G_R], so it is in C_{i_v}, where L(x) and L(y_{i_v}) agree. So B*_p is in L(x).
So {A*_p, B*_p : p in Q} is a family of at most aleph1 members of the filter L(x), which contains the cofinite sets; all finite intersections are infinite. As p > aleph1, it has an infinite pseudointersection M0.

*Claim 2. No infinite M contained in M0 gives a convergent subsequence (d_n), n in M.* M is in V1[G_T] for a closed T of size at most aleph1, and we may take R contained in T. Choose v in E with S_v n T = R. By 3.1 (2) G_{S_v} is generic over V1[G_T] for the copy of Q. For j < omega the set of the q in Q such that some n in M, n > j, has q forcing n into A is dense: given p, almost all n in M are in A*_p. It is in V1[G_T]. So M n A_v is infinite, and so is M n B_v. If (d_n), n in M, converged to z, then z would be in the closures of both {d_n : n in A_v} and {d_n : n in B_v}, which are disjoint.

This contradicts the sequential compactness of X. QED

*Remark.* Of the iterands the proof uses that they are ccc orders on omega1 with names as above, and of the model that p > aleph1 and 2^{<c} = c = aleph3. It should serve the row "t > aleph1, not MA(aleph1)" with aleph3 stages as well; not worked out.
*Check against known rules.* V => 2^t = c: 2^{aleph2} = aleph3 = c. cc 3.2 (2^k = c for k < s) holds, s = aleph2. The obstacle in `property-V-2.md` (traces on countable sets are not complete suborders) does not occur, as only closed sets are used.

**3.3 The other values.**
* Co gives C, Hu, Me, R, M, O, and L, N, K (rules). ~E, ~Z, ~Pa, ~X, ~BN, ~D as usual (MA(aleph1); c = 2^{aleph1} = aleph3). ~C2. ~TC: t = aleph2 < c.
* ~T: T implies c < 2^h (cc 2.1); here h <= s = aleph2 and 2^{aleph2} = c. SL and ~I hold too, as s = aleph2 < c (E4).
* Case (b): P is ccc over V1, so the tower stays a sigma-centred NSV tower (cc 5.5, READ): NT, NS. C, NS => NM => ~J (rules). This is the construction of cc 10.3 (`nsv-ma-large-continuum`), with the Cohen stages and the supports arranged as above.

So in case (b): N, K, L, V and ~J. N => ~V, K => ~V, L => ~V and V => J fail.

## 4. Not J with ~N, ~A and ~Tr: cell 12, Q T

**The model.** The ground V satisfies diamond* and CH, 2^{aleph1} = aleph2 (L). Take the sequences s^d = (H_0,z_0,H_1,z_1,...), the tower B_i (i < omega1) and the space X in V of pn-2 1, 2 and 5.1, in one recursion, with "in all classes" throughout. B_{i+1} is chosen with fast gaps, so that each function of V is outgrown by the gaps of some B_i. Put A_i = omega minus B_i; the B_i are strictly decreasing modulo finite sets, so (A_i) is an increasing omega1-tower.
Iterate omega2 times with countable supports: the partition posets, as for cell 12 in pn-2 2.3, and the following posets, for all C and h by bookkeeping. For a club C = {c_x : x < omega1} of the current model and h : omega1 -> P(omega) let u_x = B_{c_x} minus B_{c_{x+1}} (modulo finite sets A_{c_{x+1}} minus A_{c_x}).
**Q(C,h)**: partial functions f : omega -> 2 which are undefined on almost all of some B_i and such that for each x the values f(n), n in u_x n dom f, are right with finitely many exceptions; *right* means f(n) = 1 iff n in h(x).

**4.1 Lemma (PROVED HERE).** *Q(C,h) keeps the guess in all classes, also with the tree as in pn-2 2.2, in every extension with the same omega1.*
*Proof.* The proof of pn-2 2.1 (confirmed there) is for Q_Y: the pieces are B_j minus B_{j+1}, and the right value is constant on a piece. Only these places change.
* Let N contain p, C, h, and d = N n omega1 as there. C is in N, so d is in C, d = c_d', d' limit, and the x < d' are the x in N.
* *Right values.* For the first k members x of an enumeration of d': if c_{x+1} is in H_{n_k}, define p_k on u_x, where it is undefined, with the right values, except on a finite set containing all z_l in u_x. This set is finite because z_l is in B_{c_{x+1}} for l >= n_k. The step is possible in N, as h(x) is in N. The result is still undefined on almost all of some B_{i'}: take i' >= c_{x+1}, since u_x misses B_{c_{x+1}}. That the right value varies along u_x plays no part.
* *The limit* q is undefined at the z_l, l > n_0, so on almost all of B_d. For x < d' almost all values on u_x are right, by the previous point and since each later extension by a finite function or in N changes only finitely many of them: p_{k+1} is a condition. After the k-th treatment of x no value on u_x is free except at the finite set. For x >= d', u_x is almost contained in B_d, so q has finitely many values there. So q is a condition.
* The steps for the names F and the dense sets are unchanged: they use that a condition may be undefined at the z_l and be given any finite set of values there.
* The tree: pn-2 2.2 changes only the steps for names. QED

**4.2 Properness, bounding, slaloms.** Q(C,h) is, up to finite changes, the coding poset of the library for a setting: this is jt Lemma 7 (READ; judged correct for cells 11 and 12 in `j-and-t-check.md`). The rows there are B_{c_x} and B_{c_{x+1}} u (u_x minus h(x)), and the sets A'' are the two parts of u_x. If one part is finite, use the form of jt Lemma 7 with a single index; the poset is the same (E5). The filters generated by the rows of the setting and by the B_i, up to finite sets, are the same, since the rows B_{c_x} occur. So the poset is proper, bounding, has the slalom property and keeps Souslin trees (LEAN for an arbitrary setting: `codePoset_isProper`, `codePoset_slalom`, `codePoset_souslin`, names as quoted in `j-and-t-check.md`). The gap property holds in the current model, since the extensions are bounding.
The iterands have size aleph1 at stages with CH. So the aleph2-chain condition, CH before omega2 and c = 2^{aleph1} = aleph2 are as in pn-2 2.3.

**4.3 Values.**
* **UT, ~J.** Each pair (C,h) of the last model is in an intermediate one, and its generic function gives W with W n u_x =* h(x) n u_x for all x: by density every n is decided almost everywhere on u_x. So (A_i) is a uniformising tower (`ExistsUniformisingTower`, which asks only for clubs without consecutive ordinals). UT => ~J (rule; jt Lemma 6). With constant h the A-differences are a Q-set, so ~E.
* **The row**: d = aleph1 (bounding), non(M) = aleph1 (slalom property over CH), so s = b = cov(M) = aleph1. ~Pa by the partition posets. A Souslin tree of V survives (4.1, or LEAN). ~Z, ~Co, ~X, ~BN. This is cell 12, Q T, as in pn-2 2.3.
* **BL, so ~Tr.** An iteration with the slalom property over a ground with CH satisfies bounded localisation by aleph1 slaloms: LEAN `ProperIteration.AllPic.principles_of_slalom` (`Forcing/JointProfiles/SmallInvariants.lean`). BL => ~Tr (rule).
  A second route, which does not need the guess: in the proof of `exists_qSet_noPartition_uniformisingTower` (`Forcing/TightnessModels/QSets.lean`) with first argument false the term `hs` is the slalom property over the ground. So `principles_of_slalom` gives BL together with UT there; only the statement of the Lean theorem does not say so.
* **~N, ~K.** By 4.1 and pn-2 1.1, 1.3 every D of the last model lies in a countable elementary N such that d escapes N in all classes. So pn-2 5.1 applies: X is locally compact, perfectly normal, countably compact, not compact, and every closed set is compact or co-countable. K fails for its one-point compactification.
* **~A.** PROVED HERE, by the argument of cc 4.1. *Every locally compact perfectly normal countably compact noncompact X refutes A.* A discrete subspace D of X is open in its closure, so it is an F_sigma of X (perfect normality), so a countable union of closed discrete sets, which are finite; so D is countable. So the one-point compactification aX has countable spread. A compact space of countable spread is countably tight (a free sequence is discrete). No sequence of X converges to the added point, since every sequence has a cluster point in X. So X is sequentially closed in aX and not closed, and aX is not sequential.
* ~L by the Souslin tree. ~T, ~I by D, ~X, ~BN.

So ~J => N, ~J => Tr and ~A => J fail.

**4.4 Corollary for other entries.** The remark under ~A applies to every recorded refutation of N by a locally compact space. In particular ~A holds in the models of pn-2 2.3 and 5.2 and of `perfect-normality-3.md` 3.1 and `perfect-normality-4.md` 3.2, 4.2, where A is recorded as unknown (entries `guess-qset-*`, `ostaszewski-*`, `full-*`). *Exception (E1):* `guess-qset-large-splitting-no-compact-l-space` records no ~N, so the remark says nothing about it. The second reader went through the other 51 entries and found it correct for them.

## 5. What was not settled in the first round

*Section 10 is later and replaces this section; A => J and ~B => J are settled in 8 and 9.*

* **A => N.** By 4.3 a model of A and ~N needs a counterexample to N of which no closed noncompact subspace is locally compact. All constructions in the notes give locally compact ones. LEAD.
* **B => N.** Needs B with ~N; with a locally compact witness A fails there, so SA and J have to be used (SA, J => B). The posets for SA act on compacta with a sequence without convergent subsequence. Do they keep a given Ostaszewski space? Not tried.
* **Tr => J.** The plan was Theorem A'' of `axioms-check-4.md` with a sigma-centred NSV tower added on the way. Its iterands must be sigma-centred or Knaster at a stage with CH. *This fails for the NSV posets:* an increasing tower with P(A,C) Knaster for all clubs C does not exist under CH. Sketch: if P(A,C) is Knaster, list the reals as z_v. "Linked = centred" (`axioms.md` 2.0), so an uncountable family of conditions, one above each d in a stationary set, contains an uncountable part separated by one z_v. So for some d all conditions above d are separated by the countable set {z_v : v < d}; modifying these finitely below d, P(A,C) is sigma-centred. Under CH this is false for some C (cc 5.5). So the posets have to be treated like the Souslin trees, case (b) of Theorem A''. LEAD.
* **~B => J.** Candidate: Dow's space of `property-B-6.md` 3.3 (cell 8 Q T) with a uniformising tower. The finite posets there have to be combined with posets for all pairs (C,h). Not tried.
* **A => J, B => J.** No model here. Needs A or B with an uncountable Q-set and a normal gamma(A).
* **K => L, K => N, N => B, K => B, T => ~V, A => B.** Read about, not tried. For T => ~V one needs t < h (V gives 2^t = c, T gives c < 2^h).

## 6. Checks and what a second reader should look at

`universe_rows` at the levels checked and paper, with the entries added as checked: no contradiction. The twelve implications disappear from the list of `targets`. The number of possible combinations stays 65732 at level checked.

A second reader should look at: (a) 3.1, that Q_a is a name for the closed set S_a, including the antichain that decides ccc; (b) 3.2, that all S_v contain dom p*, that R is contained in U_v, and Claim 1; (c) 4.1, the paragraph on the limit; (d) 4.2, that the poset is that of a setting; (e) 2.1, that the posets of B2 2.2.1 add no reals.

## 7. Log (UTC, 23 December 2026)

| Work | Time |
|---|---|
| Reading of the sources, models 1 to 3 | up to 05:07 (start not recorded here) |
| Model 4, Tr => J | 05:07 - 05:14 |
| Entries, tool runs, this file | from 05:14 |

## 8. Model 5: A without J (cell 12 Q and cell 11 Q, no Souslin tree). PROVED HERE from READ results

"PA" = `property-A.md`, "PAQ" = `property-A-Q.md`; S = {a < omega2 : cf a = omega1}.

**8.1 The model.** Ground L. Countable supports, length omega2.
* *Stages a outside S*, by bookkeeping: the library's posets for the row (partition posets; for cell 11 also the wide trees); the poset of jt Lemma 7 for every club C and every h of the current model, with the tower B_i of jt Theorem 2; the totally proper posets R, which destroy Souslin trees.
* *Stages a in S*: the poset T(X_a) of Dow and Eisworth if diamond guesses a bad triple X_a (PA 6.1), and Q * P if it guesses a far relation (for FP), each type on its own stationary set, as in PAQ 1.1. Nothing else acts at a in S.

**8.2 Theorem.** *A, SA, FP hold, J fails, and the exact row is the one of the cell with a Q-set and without Souslin tree.*
*Proof.*
* *Hypotheses of PA 6.3* (listed in PAQ 1.1). (i) L gives CH, 2^{aleph1} = aleph2 and diamond on S. (ii) The iterands are proper with the pic: the coding posets are iterands of the class used in jt Theorem 2; for R, Q * P, T(X) see PAQ 1.1. (iii) The values of the row are kept by the library's preservation theorems for properness, bounding, the slalom property (cell 12) and by the bookkeeping for partitions. T(X), Q * P, R are totally proper: N[G] and N have the same reals, so each one-step property which speaks of names for reals is trivial for them. (iv) holds by construction.
* *A.* By PA 6.2 a nonsequential countably tight compactum of the last model reflects to a bad triple of V_a for a club of a in S, and is killed at one of them. This uses neither J nor E, nor the one-sided coding (PAQ 0.4). So A holds, hence SA. FP as in PAQ.
* *UT, so ~J.* The tower is in L, and being an increasing tower is absolute. A club C and an h of the last model lie in some V_a (omega2 is regular, aleph2-c.c., countable supports: a set of size aleph1 is in an earlier stage), and are treated after a. The set W obtained has the required property in every later model, since that is a statement about W, C, h and the tower. The totally proper stages may add new clubs and new h; these also occur before omega2. So the tower is uniformising in the last model (jt Lemma 6), and UT => ~J.
* *The row.* d = aleph1, so s = b = cov(M) = aleph1. A Q-set exists by constant h, so ~E. non(M) = aleph1 in cell 12, aleph2 in cell 11 (T_H). ~Pa by the partition posets. A Souslin tree of the last model, also one added by T(X) or a coding poset, is a tree of some V_a and is destroyed later. c = 2^{aleph1} = aleph2. QED

*Further values.* ~K, as b = aleph1. In cell 12: BL by `principles_of_slalom` (the iteration has the slalom property over CH; 4.3), so ~Tr; and ~L since non(M) = aleph1. ~T, ~I by D, ~X, ~BN.
A excludes every locally compact counterexample to N (4.3); N itself is not claimed.

**8.3 Corollary.** *At least one of A => B and B => J is not a theorem.* In model 5 A holds and J fails. If B holds there, it refutes B => J. If B fails there, it refutes A => B. **Which one is not decided**: the proof of "A and J imply B" makes the closure of the sequence countably tight by J, and J is what fails.

## 9. Model 6: neither B nor J (cell 8 Q T). PROVED HERE, relative to Dow's paper [D] as used in `property-B-5.md`

"B5", "B6" = `property-B-5.md`, `property-B-6.md`. Notation (tree, branches x, sets hat a_g, permutation posets, E) as there.

**9.1 The model.** Ground V = model 6b: a Souslin tree, MA(sigma-centred), c = 2^{aleph1} = aleph2, a sigma-centred NSV tower A. Finite supports, length omega2: first omega1 Cohen reals; then Cohen forcing cofinally often; the permutation posets at a cofinal set E of limit stages above omega1, with Dow's space X built along E; and Q(A,C,S0,S1) for all clubs C and all sets of triples S0, S1 of the current model, cofinally often each.
By cc 5.5 the tower stays sigma-centred, so all iterands are sigma-centred. Each club of the last model contains a club of V.
*Warning:* B6 3.1 shows that finite coding posets can destroy the stationary covering property ScP of X. So it has to be proved. (By `property-B-check-7.md`, section 5, what is needed at the end is only that X has no nontrivial convergent sequence.)

**9.2 The property SC\*.** It is SC(A) of B6 3.2 with "compatible" in place of "the same up to i". Write P_C for the set P(A,C), C a club of V. At a given stage:
*For each uncountable branch x, each stationary S, each C in V, each m and r : S -> (P_C)^m there are d in S and a finite F such that: for every q <= r(d) in (P_C)^m and every l outside hat a_F there are uncountably many g in S with r(g) compatible with q and l in hat a_g.*
With m = 0 this gives ScP. The sets P_C are sets of finite objects of V, and compatibility in them means that the union is a condition; it depends on A only. If C1 is contained in C, then P_C is contained in P_{C1} and has the same compatibility.

**9.3 Lemma (PROVED HERE).** *SC\* holds at all stages.*
*Proof,* by induction. sigma-centred iterands have ccc squares, so they add no uncountable branch to an old tree. The first tree has none.
* *Countable iterands (Cohen, permutation).* One condition p forces g in S and r(g) = u_g for a stationary set of g. Apply SC\* to this set in the ground.
* *Q = Q(A,C',S0,S1).* Let p force the hypotheses for S, C, r. Let C1 be a club of V contained in C n C'. For a stationary set T of g choose p_g <= p forcing g in S and r(g) = u_g. Apply SC\* to T, C1 and g -> (p_g,u_g) in (P_{C1})^{m+k}, k the number of components of p_g. This gives d and F. *p_d forces that d, F are as required:* let q' <= p_d in Q, q <= u_d, l outside hat a_F and v < omega1. As (q',q) <= (p_d,u_d), there is g > v in T with (p_g,u_g) compatible with (q',q) and l in hat a_g. The union of p_g and q' uses only triples of S0, S1 which avoid C'. So it is in Q, and it forces g in S and r(g) = u_g, which is compatible with q.
* *Limits, x old.* A branch x of a limit stage of cofinality omega lies in an earlier stage: uncountably many of its initial parts are decided there. Let x be in V_n. *Cofinality omega:* S is a countable union of sets of g for which a condition of G with support below some fixed stage forces g in S and decides r(g); one of them is stationary; apply SC\* at that stage. *Cofinality omega1:* choose p_g forcing g in S, r(g) = u_g, with supports forming a Delta-system whose root is below n. For some generic filter the set T of the g with p_g|n in G_n is stationary. Apply SC\* in V_n to T and u. Given q' <= p_d with q'|n in G_n, and q, l: of the uncountably many g for q, l all but finitely many have p_g disjoint from q' above n. For such g the conditions q' and p_g have a common extension. *Larger cofinality:* all objects are old.
* *Limits of cofinality omega1, x new.* As quoted in B6 3.2 from [D], Lemma 30: there are, in some V_n, a stationary set T of g, conditions p_g forcing g in S, and one finite F such that for l outside hat a_F, every condition p' (with p'|n in G_n) and *all large* g in T some common extension of p', p_g forces l into hat a_g. Let p_g also decide r(g) = u_g; it is an object of V. Call d in T *bad* if some q_d <= u_d is compatible with u_g for only countably many g in T. If uncountably many d were bad, thin them out so that u_e is incompatible with q_d for d < e. Then q_e <= u_e is incompatible with q_d, and the q_d are an uncountable antichain in (P_C)^m, which is sigma-centred. So some d in T is not bad. p_d forces that d, F are as required: given p' <= p_d, q <= u_d, l and v, take g > v in T, large for l and p', with u_g compatible with q. QED

**9.4 Theorem (PROVED HERE, relative to [D]).** *In the last model A, B, K and J fail, and the exact row is cell 8, Q, with a Souslin tree.*
*Proof.*
* *~A, ~B, ~K.* B5 5.3 holds over any ground for finite-support iterations of sigma-centred posets with ScP at each stage. So X is hereditarily separable, T5, separable, infinite, without nontrivial convergent sequences. B fails; X is countably tight and not sequential, so A fails; X has a point which is not a G_delta (it would be a limit of a sequence), so K fails.
  One detail in B5 4.3: conditions with equal coordinates on the root are used there. At a coordinate Q(A,C,S0,S1) take instead conditions which decide the number of the centred piece, and equal numbers. The unions are then again conditions, and the coordinates in E, the only ones used in 4.2, are equal as before.
* *~J.* NM holds: every C, S0, S1 and every family of aleph1 dense sets appears before omega2 and is treated later (cc 5.6). NM => ~J. So an uncountable Q-set exists (E => J).
* *The row.* cc 5.6 with the stages (i) left out: the countable posets are its case (ii), the posets Q(A,C,S0,S1) its case (iii), so the first aleph1 Cohen reals stay nonmeagre and non(M) = aleph1; so s = b = t = aleph1. cov(M) = d = c = 2^{aleph1} = aleph2 by the Cohen reals. The tree of V stays Souslin, all iterands being sigma-centred. ~Pa, ~Z, ~Co follow. TT and ~V as recorded for `nsv-qset-cohen-tree`. ~L by the Souslin tree; ~T, ~I by D, ~X, ~BN. QED

## 10. What is not settled after the second round

**10.1 T => ~V: a reduction (PROVED HERE), no proof.** *If T and V hold, then t < h = s and 2^{<h} = c < 2^h.* T gives c < 2^h (cc 2.1). V gives 2^k = c for k < s (cc 3.2) and 2^t = c. As h <= s, the first two give h = s, and with the third t < h. In particular c >= aleph2 = h > t = aleph1 is the smallest case.
*What would refute T with V:* a decreasing sequence (E_v), v < h, of subsets of omega x omega with finite columns such that each E_v meets almost all columns and no infinite partial function is almost contained in all E_v. Along a tree of splitting sets one then obtains more than c points in a separable sequentially compact compactum. Under the Laver property over CH there are no such sequences of length omega2. So the Mathias model, or a further extension of it, is the place to look for T with V. *Stop:* property (E) of pV 1.3 fails for Mathias forcing, so V is not known there. LEAD.

**10.2 A => N.** A counterexample to N in a model of A has no closed noncompact subspace with a countably tight compactification: the subspace is countably compact, and first countable since it is perfectly normal and countably compact, so it is sequentially closed in each compactification. This excludes locally compact subspaces (4.3). *No ZFC proof this way:* in the Stone-Cech compactification a free sequence of length omega1 only gives an uncountable right-separated family in X, which is no contradiction. *Model side:* no example in the notes is without a locally compact piece. LEAD.
**B => N.** Settled in section 12. *An earlier version said here that the one-point compactification of an Ostaszewski space refutes SA. That was wrong:* it is sequentially compact, since every sequence has a cluster point of countable character in the space or is eventually constant. It refutes A only.
**K => N.** If the counterexample is hereditarily separable, a locally compact one refutes K by its one-point compactification. So the same kind of example is needed as for A => N. LEAD.

**10.3 K => L.** All known refutations of L refute K too (`perfect-normality-5.md` 1.4). Needed: a compact L-space with b > aleph1, non(M) > aleph1 and no Souslin tree. The nearest object is MA(K) of `perfect-normality-14.md` 7.4: t > aleph1 and ~L hold, so b, non(M) > aleph1; open are Souslin's hypothesis and K itself. LEAD.

**10.4 N => B, K => B.** Every witness against B in the notes is Dow's space or similar: hereditarily separable, not HL. *It refutes K* (9.4). So K with ~B needs a T5 compactum without convergent subsequences which is not hereditarily separable; none is known to me. For N with ~B the posets which give N have countable supports and Dow's space is proved T5 only for finite supports of sigma-centred posets. LEAD.

**10.5 Tr => J.** Plan: Theorem A'' of `axioms-check-4.md` over a ground with an NSV tower A for which the finite-support product 𝒬 of the P(A,C), C a club of the ground, is ccc after one Cohen real (`nsvProdPoset_hasCCC`, as in jt section 5); treat all Q(A,C,S0,S1) on the way. These posets are not Knaster (section 5), so they may fill the towers used for Tr. Two steps work, one does not.
* *Freezing (PROVED HERE).* Let (B_a,h_a) be a tower (coherent functions h_a on B_a) and Fr the poset of the finite sets of indices whose functions pairwise disagree somewhere. *If the tower has no filler, Fr is ccc, and below some condition it makes the tower unfillable in every extension with the same omega1.* Proof. Let F_v be disjoint conditions of one size with least elements a_v, such that above m each function of F_v extends h_{a_v}, and with the same functions below m. If F_v, F_w are incompatible, two of the functions agree, so h_{a_v}, h_{a_w} agree above m. If this holds for all v, w, the union of the h_{a_v} above m is a filler. A filler in an extension would agree above one m with uncountably many h_a of the generic set having the same restriction to m, and two such do not disagree. QED *So if the tower is unfilled after a ccc poset Q, then Fr x Q is ccc.*
* *The cohering principles (PROVED HERE).* Let lambda have cofinality omega1, with Cohen stages and stages ADF cofinal in it, and let Q be a ccc product, isomorphic to its square, of posets P(A,C), C in the ground, which is still ccc over V[G_lambda]. By the product lemma each of these generic reals is generic over the earlier model extended by the filter H of Q. So the Cohen reals below lambda are a nonmeagre set in V[G_lambda][H], and H adds no dominating real over V[G_lambda]. If H filled the tower of functions on the sets {(n,m) : m < f(n)}, two mutually generic fillers would differ on an infinite set which has finite intersection with every such set of V[G_lambda], and this gives a dominating real. For a P-ideal J which is ccc over fin the infinite set where two fillers differ would be almost disjoint from all members of J, but it meets each new set of a late ADF in an infinite set, and all but countably many of these are in J. So both kinds of tower are unfilled after Q and can be frozen.
* *Stop: the killing step* (3.4 there). The poset T_lambda has to be built in omega1 steps so that its tower stays unfilled after Q(A,C,...) for **every** club C treated later. For one C, or aleph1 many, the steps can be arranged (I have only a sketch). But there are aleph2 clubs, no aleph1 of them suffice, and at one step the choice of X would have to serve all of them: for each X there may be another club C for which X does not kill. Adding generic clubs does not help directly: a poset of size aleph1 adds no club almost contained in all old ones. LEAD; this is the exact point where a new idea is needed.

## 11. Checks and log of the second round

`universe_rows`, with the three new entries counted as checked, and at level paper with all files of this folder: no contradiction. A => J and ~B => J disappear from `targets`; 65728 combinations at level checked. Left in the group: B => N 19852, N => B 12960, A => N 11896, K => L 11328, K => N 10656, T => ~V 9696, Tr => J 8848, B => J 8848, K => B 8784, A => B 4424. A second reader should look first at: 9.3, the case Q (the product (P_{C1})^{m+k}) and the case "x new", which rests on the sentence quoted from [D], Lemma 30, in B6 3.2; 9.4, the remark on B5 4.3; 8.2 (ii), (iii), that jt Lemma 7's posets may stand in one iteration with T(X) and Q * P.

Round begun 05:21 UTC, 23 December 2026; writing ended 05:35 UTC.

## 12. B => N is refuted, relative to a Mahlo cardinal (third round)

"B4" = `property-B-proof-side-4.md`, "pn-10", "pn-11" = `perfect-normality-10.md`, `-11.md`.

**12.1 Theorem (from READ results; the combination is PROVED HERE).** *In the two recorded models `pfa-tree-forced-plainTree-B` (cell 1 plain T) and `laver-property-tree-forced-plainTree-B` (cell 2B plain T) the statements B, SA, J, E hold, and N and A fail.*
*Proof.* Both models are V[G][g], where W = S (x) T is a Souslin tree of V[G], SA holds and h > aleph1 in V[G], and g is generic for S over V[G] (B4 5.2, 5.3, 5.6; read by a second reader in `property-B-check-6.md`). SA, J, E and B hold in V[G][g], and T is Souslin there.
*~N.* The last step is forcing with a Souslin tree, and a Souslin tree is left. This is the situation of pn-10 Theorem 2.2, and also of pn-11 1.2 (d) (WB holds after forcing with a Souslin tree; confirmed in `perfect-normality-check-14.md`) followed by the rule "WB, ~O => ~N" (LEAN).
For the reader the direct argument, with T in V[G]: let g also denote the function from omega1 to 2 read off from the branch, and X_g the space of pn-10, section 2, built along T. At the level c+omega, c a limit, one of two sets O^0, O^1, which partition the space Y_{c+omega} built so far, becomes together with one new point a compact open set, and g(c) says which one. X_g is locally compact, first countable, perfectly normal and not compact, provided it is countably compact. Let B be an infinite countable subset. S adds no countable sets, so B is in V[G]. Let s force B to be contained in Y_c, c above the length of s (first replace c by a larger limit at whose level S splits). A node s' above s of level c decides g|c, so the space Y_{c+omega}. One of B n O^0, B n O^1 is infinite, and one of the two extensions of s' forces g(c) to be the right number. So B has an accumulation point, by density. QED (~N)
*~A.* X_g is a locally compact counterexample to N, so 4.3 applies. QED

**12.2 No conflict.** B, SA and J live with a locally compact counterexample X to N: its one-point compactification is sequentially compact and countably tight. It is hereditarily normal or not; B does not care. The recorded values of the two entries contain neither N nor A nor WB. X and ~O would give ~N as well (rule), but here 2^{aleph1} = c. In `pfa-tree-A-B` t > aleph1, so N; there S has not been forced with, and WB fails.
**12.3 What it costs.** A Mahlo cardinal, only through SA in V[G]. *Without one:* the posets of `property-B-proof-side.md` 6.2 have the pic over CH, but give SA only for compacta which stay countably tight after forcing with S (x) T; this is (H) of B4 and of `property-B-proof-side-12.md`. So the question "is B with ~N consistent relative to ZFC alone" is the open problem on B in the T rows, or needs an S row.
**12.4 An S row by keeping an Ostaszewski space X, in place of a tree (attempt).** Ground: diamond. Iterate the totally proper posets Q * P which give FP, keeping CH, with 2^{aleph1} > c for J; then SA, J, B hold in a CH row. X stays countably compact. *Countably closed posets keep X (PROVED HERE):* if a name of an uncountable closed set misses uncountably many points, a decreasing sequence of conditions of length omega1, with lower bounds at countable limits only, decides points c_v of the closed set and points e_v with neighbourhoods V_v such that no c_w is in any V_v. Then in the ground the closure of {c_v} misses all e_v, which is impossible. *Exact stop for P:* the main lemma of P eliminates the points y of a condition one after another by "large" sets. If a name of an uncountable subset of X gives a map y -> x(y) from a large set of points of K to X such that the preimage of a neighbourhood of e is small for every e in X, then the points found inside the submodel cannot be brought near e. This is (H) again, with X in place of the tree. LEAD.

## 13. A => N: both sides, still open (third round)

**13.1 A stronger necessary condition (PROVED HERE).** *Let A hold and let X be a counterexample to N. Then no closed subspace F of X has a continuous image which is not compact and has a countably tight compactification. In particular every locally compact Hausdorff continuous image of a closed subspace of X is compact.*
*Proof.* F is countably compact. Let f map F onto Y, dense in the countably tight compactum K, Y not equal to K. If y_n in Y converge to k in K, then (y_n) has a cluster point in Y, which is k. So Y is sequentially closed and not closed, against A. If Y is locally compact and not compact, take the one-point compactification aY. The spread of F is countable (4.3: a discrete set is a countable union of closed discrete, so finite, sets). It does not increase under continuous maps. So aY has countable spread and is countably tight. QED
*Consequence for constructions.* Along an inverse system of metrizable compact images f_c : X -> Y_c, c < omega1, with one point y_c = f_c(p), p in the Stone-Cech remainder: if at each step only the point y_c is split, the limit is a locally compact image of X with one point added. So in a model of A no counterexample admits such a system in which the fibres over y_c have empty intersection.

**13.2 Proof side: where it stops.** Let X be as in 13.1, F closed and not compact. The remainder F* in the Stone-Cech compactification has more than one point, for otherwise F is locally compact; so each noncompact closed set contains two disjoint noncompact closed sets. Starting from a point p of F*, one chooses noncompact closed G_c and members F_c of the ultrafilter of p with G_c disjoint from F_{c+1}; either p is in the closure of countably many points of the remainder, or omega1 steps give a free sequence in the remainder. So the failure of countable tightness is what one *expects* when no piece is locally compact. A ZFC proof of A => N has to find, among the images of closed subspaces, one whose compactification is countably tight. **Exact stop:** to split only one point y_c at each step one needs a function on X which away from the fibre over y_c depends on f_c only and is not constant on the fibre. Perfect normality gives functions with prescribed zero sets, but none of this form.

*Why preparing the functions in advance does not help (PROVED HERE).* Let (g_c), c < omega1, be functions on X with g_c not constant on the fibre at c, and suppose that on the annulus between the fibres at c and c+1 the classes of the image are given by a countable set E_c of these functions. To use g_b at a limit b one would put g_b into E_c for all c in some interval (a(b),b). By pressing down a(b) = a on a stationary set, and then E_{a+1} is uncountable. So g_b has to be found at the stage b, and its oscillation on the old classes near the fibre has to tend to 0; this is a property of X, not of the choice of the system. A space X in which it fails for stationarily many b, for every p and every closed noncompact subspace, is what a model of A and ~N needs at least.

**13.3 Model side: where it stops.** (a) *Trees.* All constructions from a Souslin tree or from WB give locally compact spaces, so ~A (12.1). (b) *HFD spaces and countably compact groups under CH* are not usable: a perfectly normal countably compact space is first countable, and an infinite topological group which is first countable is metrizable, so compact. Subspaces of Sigma-products give nothing: a countably compact subspace of a Sigma-product which has countable spread and is separable is contained in a countable subproduct, so is metrizable. An L-space (HL) which is countably compact is compact. So the ZFC L-space and its relatives do not help; what is needed is an S-space. (c) *A first countable S-space, nowhere locally compact, with 13.1,* under diamond, kept by the Dow-Eisworth posets: I have neither the space nor the preservation. The preservation meets the stop of 12.4.
So A => N is not decided. By 13.1 a refuting model needs a new kind of space, not only a new forcing.

**13.4 Joint refutation of A => N and B => N:** not reached; it would need the model for A => N.

**Log of the third round** (`date`, UTC, 23 December 2026).
| Work | Before | After |
|---|---|---|
| B => N: search of the records, 12.1 | 05:38:38 | 05:40:27 |
| 12.3, 12.4 and A => N, both sides together | 05:40:27 | 05:44:14 |
| A => N, proof side again (choice of the functions in advance) | 05:44:14 | 05:48:24 |

**A => N has not had 30 minutes on either side, and the two sides were not timed separately. It may not be put on the open list on the strength of this file.**

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
