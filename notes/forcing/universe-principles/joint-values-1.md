# Joint values of Tr, A, B, N, K, L, J, V, T: four models

Codes as in `notes/forcing/universe-properties.yaml` and `universe-principles.yaml`. Entries: `values-joint-1.yaml`.
Labels: PROVED HERE = a paper proof is below, **no second reader**; READ (where); LEAN = the statement was read in the library, nothing compiled; LEAD = not proved. Nothing here is claimed to be new.
"cc" = `compact-convergence.md`, "pV" = `property-V.md`, "pn-2" = `perfect-normality-2.md`, "B2" = `property-B-proof-side-2.md`, "jt" = `j-and-t.md`.

## 0. Result, limits first

1. **Settled: 12 implications, all refuted, by four models.** No ZFC proof of any implication of the group was found.
2. **The main proof to be read again is Theorem 3.2** (V with MA(aleph1) and c = aleph3). It is new in these notes and carries four implications. `property-V-2.md` 1.2 and 1.11 left this row unfinished, because the supports are uncountable there; 3.1 is meant to remove this obstacle.
3. Section 2 is only as good as the models of B2 2.2, 2.4 (relative to pic and to published theorems on properness).
4. Section 4 modifies an iteration of pn-2. The modified step (4.1) needs a reader.
5. **Not settled:** B => N, A => N, N => B, K => L, K => N, T => ~V, K => B, A => B, and Tr => J, A => J, B => J, ~B => J. Section 5 says what was tried.

| Model | Values of the group | Implications refuted |
|---|---|---|
| 1. random reals over a special model of MA(aleph1), or over the S* model | Tr, V, J, ~A, ~B, ~N, ~K, ~T | Tr => A, Tr => B, Tr => ~V |
| 2. Sacks (Miller, Cohen) forcing with tree posets and Moore-Mrowka posets | A, B, J, V, ~T | A => ~V, B => ~V |
| 3. MA(aleph1) with c = aleph3 over a sigma-centred NSV tower | N, K, L, V, ~J, ~T | N => ~V, K => ~V, L => ~V, V => J |
| 4. cell 12 Q T with a guess and a uniformising tower | ~J, ~N, ~A, ~Tr, ~K, ~L, ~T | ~J => N, ~J => Tr, ~A => J |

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

**The ground V1.** 2^{aleph1} = aleph2 and 2^{aleph2} = aleph3 (so c <= aleph2). Two cases: (a) V1 = L. (b) V1 = model 6b built over L: a ccc extension of L by a poset of size aleph2, with c = 2^{aleph1} = aleph2 and a sigma-centred NSV tower (LEAN `exists_ctm_model6b_st_ma_sigma_centred_nsv`); 2^{aleph2} = aleph3 since the poset is small.

**The iteration.** Put k = omega3. P = P_k has finite supports. Every iterand Q_a is a ccc poset with underlying set omega1 and largest element 0. To each a < k belongs a set S_a contained in a, |S_a| <= aleph1.
* S contained in k is *closed* if S_b is contained in S for every b in S. Every set of size at most aleph1 has a closed hull of size at most aleph1.
* S_a is closed and Q_a is a P_{S_a}-name (P_S is defined below). Given a P_a-name for an order on omega1, take a nice name; it uses aleph1 countable antichains, so its support has size aleph1. Add the support of a countable maximal antichain of P_a which decides whether the order is ccc in the model of stage a, and let S_a be the closed hull. Let Q_a be this order if it is ccc, and the order in which all conditions are equivalent otherwise.
* At aleph3 many stages, cofinally often and aleph2 times below omega2, Q_a is Cohen forcing on omega1 (countable, repeated) and S_a is empty.
* Bookkeeping (aleph3^{aleph1} = aleph3 in V1) treats every name for an order on omega1.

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
* ~T: T implies c < 2^h (cc 2.1); here h <= s = aleph2 and 2^{aleph2} = c.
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

**4.2 Properness, bounding, slaloms.** Q(C,h) is, up to finite changes, the coding poset of the library for a setting: this is jt Lemma 7 (READ; judged correct for cells 11 and 12 in `j-and-t-check.md`). The rows there are B_{c_x} and B_{c_{x+1}} u (u_x minus h(x)), and the sets A'' are the two parts of u_x. The filters generated by the rows of the setting and by the B_i, up to finite sets, are the same, since the rows B_{c_x} occur. So the poset is proper, bounding, has the slalom property and keeps Souslin trees (LEAN for an arbitrary setting: `codePoset_isProper`, `codePoset_slalom`, `codePoset_souslin`, names as quoted in `j-and-t-check.md`). The gap property holds in the current model, since the extensions are bounding.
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

**4.4 Corollary for other entries.** The remark under ~A applies to every recorded refutation of N by a locally compact space. In particular ~A holds in the models of pn-2 2.3 and 5.2 and of `perfect-normality-3.md` 3.1 and `perfect-normality-4.md` 3.2, 4.2, where A is recorded as unknown (entries `guess-qset-*`, `ostaszewski-*`, `full-*`). I did not go through these entries one by one and propose no values for them.

## 5. What is not settled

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

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
