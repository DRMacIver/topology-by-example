# Lean plan: B with a Souslin tree and h > aleph1

**NOTICE.** Section 1 was read in `property-B-check-9.md`. (H') in 1.1 and Lemma 4' in 1.2 are FALSE as stated: U is an ultrafilter of V1 and a counterexample to both. Use the repaired statements (H'') and 4'' of section 4 of that report: both only for ultrafilters which are members of V. In 1.3 the ultrafilter D along which the limit z is taken must be chosen in V, so that z is in V. Lemma 3' in 1.0 needs the empty set in some I_k. With these changes the theorem and the transfer to the plan of section 3 stand. The repair has had no second reader; the Lean proof is to be its second reading. The false statements below are left as they were written.

Design on paper; no Lean was written, and nothing here has been compiled. It is based on `property-B-proof-side-4.md` ("file 4"; checked in `property-B-check-6.md`), sections 5.1, 5.2, 5.6. Labels: PAPER = my proof, no second reader; LIB = the declaration was read in the library; GUESS.
FP = `SplittingFarHasFreeSequence`: each splitting far relation on the subsets of omega has a free sequence of length omega1. Far relations, free sequences, `y << W` (R(W^c,F) for some F in y), Q, U, promises: as in `property-B-proof-side-6.md`, section 1A (the poset for the rows without Souslin trees, "plan 0"). X << Y for sets means R(Y^c,X). All ultrafilters are nonprincipal. h, t, c are the cardinals. T is a Souslin tree, h_T a generic branch.

## Answers
1. **Yes.** The poset of 5.1 proves FP directly, with ultrafilters in place of points (PAPER, section 1). For B nothing is lost. What is lost is A, which was not claimed there.
2. **No, not by this change.** The large cardinal does not come from the size of the compactum. It comes from h > aleph1 at the stage where the poset is used, together with the collapse of c which the poset causes (section 2). This is a statement about the method; no lower bound for FP is claimed.
3. **Use the supercompact cardinal which the library has.** It suffices, for cell 1 and for cell 2B. The library has no Mahlo cardinal. With a supercompact cardinal there is no guessing and no reflection of names, and the PFA iteration can be adapted. **Cell 1 first**; the tree step in `Forcing/SequentialModels` then applies as it stands (section 3).

## 1. FP by the poset of 5.1 (PAPER)
**Theorem.** *Let h > aleph1, T a Souslin tree, R a splitting far relation without free sequence in V. Then Q * P, with P as below, is proper, adds no countable sequences of members of V, keeps T Souslin and adds a free sequence for R.*
Nothing is assumed about free sequences of R after forcing with T.

### 1.0 One lemma for both plans
**Lemma 3'.** *Let I_0, I_1, ... be families of subsets of omega, each closed under subsets. Call K positive if it is in no I_k, and (O,O') good if R(O^c,O') and O' is positive. Let R have no free sequence, let p be an ultrafilter disjoint from all I_k, O' in p, R(W^c,O'). Then there are countably many good pairs (O_j,O_j'), O_j in W, such that for each V with p << V there are j, k with O_j \ V in I_k.*
Proof. That of Lemma 3 of plan 0. Suppose not. Choose V_a and F_a << F'_a << V'_a << V_a with p << V_a, F_a in p, by recursion on a < omega1. For finite s < t in a let O_{s,t} = W n (the F'_v, v in s) n (the complements of the V'_v, v in t); by induction each has a good partner K'. Choose O' with K' << O' << O_{s,t}; so (O',K') and (O_{s,t},O') are good. There are countably many of these, so some V_a with p << V_a has O' \ V_a in no I_k, for all these O'. Hence (O_{s,t} \ V'_a, O' \ V_a) is good. For t empty, O_{s,0} n F'_a is good, since its partner may be taken in p. So the recursion goes on, and (V'_a^c, F'_a) is a free sequence of pairs. QED
* Plan 0: I_b = {K : K n b finite}, b in the countable family S. "O_j \ V in I_b" says that O_j n b is almost contained in V.
* Here in 1.3: I_k = {K : K is in no y in C_k}, for countable sets C_k of ultrafilters. "O_j \ V in I_k" says that each y in C_k which contains O_j contains V.

**Proposal to the author of `Forcing/FarRelationRows`:** state `exists_family` (Families.lean) for such I_k. The proof does not change. At present `Good` is fixed as "meets the first delta members of B", and `Setting` lists the ultrafilters and a base of U in order type omega1. The first can be shared; the second cannot, as without CH there are c > aleph1 ultrafilters and U has no base of size aleph1.

### 1.1 Setting
K_0 in V: a set of ultrafilters, one containing each infinite set, |K_0| <= c. U is Q-generic, V1 = V[U]. Q adds no functions on omega1, by h > aleph1; so R has no free sequence in V1 (under CH plan 0 must assume this). T is Souslin in V1 (LIB: `countablyClosed_preserves_souslin_tree`). A set Y of ultrafilters is *large* if each b in U is in some y in Y. In V1[h_T] a countable union of small sets is small.
**Lemma 1** of plan 0 holds unchanged.
**(H')** *Let Y be a T-name in V1 for a set of ultrafilters of V1. There is b in U such that, for each h_T, if b is in some y in Y, then there is a countable c in V1, contained in Y, with: no infinite a in b and A in all y in c have R(A,a).*
Proof. For Y in V1 this is Lemma 2 of plan 0; its recursion needs only names for the y_x, since it uses only finite intersections of the b_x and A_x. For each node e put Y[e] = {y : e forces y in Y}. The conditions b which force "b is in no y in Y[e]" or "there is c for Y[e] and b" are dense, and closed under passing to infinite almost subsets. By h > aleph1 one b in U is such a condition for all e. If b is in y in Y, some e in h_T has y in Y[e]. QED

### 1.2 The poset, and steps (1) and (2)
p = (s,W,b,Phi): s a countable sequence of members of K_0, b in U, R(W,b), W in all points of s, Phi a countable set of promises. A *promise* is a T-name f, forced by T to be a function on a large subset of K_0 with y << f(y). q <= p: s_q extends s_p, b_q is almost contained in b_p, the new points contain b_p, and for f in Phi_p the set Y(f,q,p) of the y in dom f with f(y) in all new points is forced by T to be large, and the restriction of f to it is in Phi_q.
**Lemma 4'.** *For each promise f there is b in U such that for all h_T and each ultrafilter z of V1 containing b the set {y in dom f : z << f(y)} is large.*
The proof of Lemma 4 of plan 0, with (H') for the set of all ultrafilters z for which it is small. **z ranges over all ultrafilters of V1, not only over K_0;** this is used in 1.3. T is ccc, so one b serves for all h_T.
Let D be dense open in P x T, D_h = {q : (q,t) in D, t in h_T}.
**(1)** *There is b in U below b_p such that for y in K_0 with b in y, and y << W, some q <= p in D_h has W in all new points.* Otherwise the set of the y in K_0 for which some W is a counterexample is large; f(y) = W is a promise (off the branches concerned f(y) = omega). Add it to p, extend into D; the set Y(f,q,p) is not empty. Contradiction.
**(2)** *There is b in U such that each y in K_0 with b in y has a countable set A_y of q <= p in D_h with: for each W with y << W some q in A_y has W in all new points.* Iterate (1): b_0 = b_p, b_{i+1} from (1) for p with b_i in place of b_p (call it p_i); b below all b_i. Apply Lemma 3' at y with I_i = {K : K n b_i finite}. For each good pair (O_j,O_j') take w_j in K_0 containing a pseudointersection of the O_j' n b_i, and for each i some q_{ij} <= p_i in D_h with O_j in all new points. These points also contain b_i, and O_j n b_i is almost contained in W for some i, j.
Without CH, A_y depends on y; the single countable set T of Lemma 5 of plan 0 is not available. This is why 1.3 differs from Lemma 6 of plan 0.

### 1.3 Lower bounds
N countable elementary, p_0 in N; (c_k) decreasing and cofinal in U n N; C_k = {y in K_0 n N : c_k in y}. I_k as in 1.0; good is meant for these I_k. Each good O' is in an ultrafilter z which is a limit: choose y_k in C_k containing O' and a limit z of them along an ultrafilter on omega. Then z is disjoint from all I_k and contains U n N. N^+ is countable elementary and contains N, (c_k).
*Start.* By genericity of U there are W_0, b_* in U and a limit z with z << W_0 and R(W_0,b_*). (A condition b_0 decides U n N; fix z; split b_0 by R(A,B), take C with R(A,C), R(C^c,B), and look whether C or C^c is in z.)
Build p_n in N decreasing and good pairs (O_n,O_n') in N^+, O_n decreasing, O_0 = W_0.
(i) *D in N, a node e of level N n omega1 in h_T.* Take b in U n N from (2) for p_n and D. Some y in C_k, with c_k almost contained in b, contains O_n'; so y << O_n. A_y is in N[h_T] and countable, so it is contained in N; some q in A_y has O_n in all new points. Let p_{n+1} = q.
(ii) *A promise f in Phi_{p_m}, a node e' of level N^+ n omega1.* Let f' be its restriction to Y(f,p_n,p_m), and b in U n N from Lemma 4' for f'. Let z be a limit containing O_n'. z contains b, so for a large set of y we have z << f'(y). By Lemma 3' at z (with W = O_n) one pair (O,O') and one k serve for a large set of these y; e' decides them. Let this pair be the next one, and take b_{p_n} below c_k. All later points are in N, contain c_k and O, so they contain f'(y).
*End.* W_r = W_{p_0} u W_0, b_r in U below b_*, b_{p_0} and all b_{p_n}; the promises are those of the p_n and their restrictions, large by (ii) for all e'. So r is a lower bound. By (i), done for all D in N and all nodes e of level N n omega1, P is totally proper and T stays Souslin. For the last point let A in N be a P-name for a maximal antichain of T, r in G, and h generic for T over the extension by G. The pairs (q,e) such that q forces some a in A above or equal to e form a dense open set. So G has a member q in N with (q,e) in this set for some e in h which is in N, and h meets A n N. As h was arbitrary, A = A n N is countable.
*Length and free sequence.* A point can be added below each p by Lemmas 1 (a) and 4', for the countably many f in Phi_p. The rest is as in plan 0: B_x = b_{p_x}, A_x = W_{p_x}. QED

### 1.4 Differences from 5.1
* Sapirovskii's theorem, hereditary pi-character and countable compactness in the extension are replaced by Lemma 3' and limits z.
* A second proof that nothing is lost: a far relation on omega gives a compactification of omega in which A, B are far iff their closures are disjoint. So SA gives FP on paper, and SA holds iff FP does. The direction needed (FP gives SA; FP and J give B) is LIB: `SA_of_splittingFarHasFreeSequence`, `B_of_splittingFarHasFreeSequence`.
* **Lost:** A, and everything on sets of points which are not closed. FP does not speak of them.
* |P| <= 2^c.

## 2. Can the large cardinal be avoided?
**Not by passing to FP.** R itself has size c, not aleph1, and FP is equivalent to SA.
*Where it comes from.* The poset is used at a stage l with h > aleph1, so c >= aleph2 in V[G_l], and it makes the cofinality of U equal to omega1, so it collapses aleph2. In a countable support iteration with nontrivial stages, limits l of cofinality omega1 satisfy CH, so h = aleph1. So the length omega2 is impossible: before the end one is always back at CH after omega1 steps. The final aleph2 is a limit of cardinals of the ground model. Reflection wants stationarily many l < kappa with h > aleph1 in V[G_l]; those l which are not of countable cofinality are then regular limit cardinals. This is a Mahlo cardinal under GCH.
*Two gaps in this explanation.* I have not excluded limits l of countable cofinality with h > aleph1; I see no way to arrange h > aleph1 there (GUESS). And one cannot prepare after l: a forcing between l and l' which makes h > aleph1 adds reals, and then the guessed R_l is no longer a splitting far relation on all sets of integers.
*What would avoid it.* (a) A poset for the relations with a T-added free sequence which works under CH. For the other relations plan 0 and the poset of finite symmetric systems (`Forcing/SymmetricSystems`) need no large cardinal. This is the known stop (M), file 1 section 4. (b) A ccc poset under h > aleph1; none is known to me. I claim nothing about the consistency strength of "FP and a Souslin tree".
*A shortcut that fails.* Force Q, then collapse c to aleph1 by countable conditions, to get CH and use plan 0 literally. (H') is then needed for names for (collapse) x T, that is one b for c many conditions; h > aleph1 gives only aleph1 many.

## 3. The route in Lean
### 3.1 Which large cardinal
In `Forcing/LargeCardinals/Supercompact.lean` (LIB): `IsSupercompactIn`, `existsSupercompactSentence`, `isStronglyInaccessibleIn_of_isSupercompactIn`, `IsLaverFunctionIn`, `exists_laverFunction_of_supercompact`. In `Forcing/ProperForcingAxiom/Iteration.lean`: `pfaIterSpec`, `pfaIterPoset_hasKappaCC`, `pfa_reflection_lemma`, `pfaIter_satisfies_PFAIn`, `pfaIter_collapses_lt_kappa`, `pfaIter_aleph2_eq_kappa`. In `Axioms/Independence/PFA.lean`: `ConsistentRelativeToSupercompact`. A search of `lean/TopologyByExample` for "Mahlo" finds nothing.

| | supercompact | Mahlo |
|---|---|---|
| definition of the cardinal | LIB | missing |
| ground model | small forcing keeps kappa supercompact: missing | L of a countable model with a Mahlo cardinal: missing; its diamond is LIB (`diamondStatInAt_of_satisfies_axL`, each regular uncountable index) and so are the trees |
| iteration | the PFA iteration for a class of posets: rewrite of an existing proof | new, with a definable case distinction at inaccessible stages, and the l-cc of P_l at each of them |
| from the iteration to FP | the forcing axiom applied once to Q * P | guessing of names for R in length kappa, reflection of "far", "splitting", "no free sequence" |
| hypothesis of the row | stronger | weaker |

**Recommendation: supercompact.** A supercompact cardinal is Mahlo, so nothing stronger than the hypotheses already accepted is used. The row in the list then has "supercompact cardinal" as hypothesis at level `lean`, although the paper proof has "Mahlo cardinal". The Mahlo version can follow later; section 1 is the same for both.

### 3.2 What must change in the PFA iteration
`pfaIterSpec` has no parameter for a class of posets. "Proper" is built in through the formula `isProperPosetF` in `isGoodStageTripleF`, `IsGoodStageTriple`, `PFAStageGood`, `mixProperPosetNames`, `isProperIn_ultrapower_transfer`, and in the formulas for the graph of the iteration. So the plan is a new formula with one more parameter W: "proper, and W stays Souslin" (for 2B: "and with the Laver property"). Needed for it:
* it holds for the trivial poset; it passes from M[G] to the ultrapower side (as `isProperIn_ultrapower_transfer` does for "proper"; the statement concerns subsets of posets of size at most lambda); the embedding fixes W and kappa-small sets;
* `CSIterAllProper` as before, and W is kept at all stages by `PartitionForcing.souslin_iteration_of_step` (LIB, any length kappa);
* `Col(omega1,mu)` is in the class (countably closed), for kappa = aleph2.
Best form: a structure `StageClass` with the formula and these closure facts as fields, and the old theorem as the instance "proper". Do this in a copy first; `PFAModelCore.lean` has 6441 lines and other files depend on it. I read the statements and the places where the formula occurs, not all proofs; so "rewrite" is an expectation, not verified.

### 3.3 Order of lemmas, cell 1 with a Souslin tree
Final statement: *for each `M : CTM` with a supercompact cardinal there is a countable transitive model with the 13 values of `realised_all_large` (in which Souslin's hypothesis fails) and FP.* Then E gives J, and FP and J give B.
1. **Lemma 3'** in the class form 1.0, shared with plan 0.
2. **Forcing with Q:** Q itself, generic U, h > aleph1 in the form "aleph1 dense open families have a common member", Lemmas 1, 2, (H'). Lemmas 1 and 2 are step 4 of plan 0. (H') uses the names Y[e].
3. **The poset P:** conditions, transitivity, Lemma 4', (1), (2). State them in V1 and V1[h_T], with "for all generic h_T" in place of names where possible.
4. **Lower bounds (1.3)**, in the form `TotallyProper` (LIB), and T stays Souslin, and the generic object is a free sequence. A stand-alone theorem, without large cardinals: *h > aleph1 gives such a poset.* This is the natural first milestone, and the main mathematical risk.
5. **Forcing axiom for the class:** 3.2, and FA(C) for aleph1 dense sets.
6. **Ground model:** a small forcing keeps kappa supercompact (extend each normal fine ultrafilter; |P| < kappa and kappa-completeness decide names). Use it for `addOmega1Poset`: `addOmega1Poset_forces_diamondIn` (LIB) gives diamond, and `diamondIn_exists_souslinPair_code` (LIB) a Souslin tree W which codes the pair (S,T). `exists_laverFunction_of_supercompact` applies to the new model as it is.
7. **Consequences of FA(C) in V[G]:** sigma-centred posets are proper and keep W, so t > aleph1 (LIB for Martin's axiom for sigma-centred posets, see the proof of `exists_ctm_sigmaCentred_souslinPair`); Cohen forcing gives cov(M) > aleph1; so the other cardinals are large. c = 2^aleph1 = aleph2 = kappa as in the PFA model. h > aleph1 by `exists_almostSubset_of_dense`, whose hypothesis is t > aleph1.
8. **FP in V[G]:** apply FA(C) to Q * P (`twoStepPoset`, LIB) and aleph1 dense sets "the sequence has length at least x", with W as the tree. P adds no reals, so A_x and B_x are read off the conditions. If R has a free sequence already, there is nothing to do.
9. **After S:** `farSequencesOverTree_of_splitting` and `splittingFarHasFreeSequenceIn_extend` (both Forcing/SequentialModels) with t > aleph1 in V[G]. FP in V[G] gives the hypothesis, as a free sequence stays one. `Homogeneous` and coherent trees are not needed.
10. **Values:** as in `realised_of_pair` (LIB). That theorem does not export its model, so a version is needed which states FP and the values for the same extension by S.
Steps 1-4 and 5-6 are independent and can run in parallel. 7-10 are short if 5 has the right form.

### 3.4 Cell 2B with a Souslin tree, afterwards
* The class also asks for the Laver property. `laver_iteration` (LIB, any kappa) and `hasLaverProperty_of_totallyProper` (LIB) apply. One more transfer to the ultrapower side is needed.
* No t > aleph1. h > aleph1 comes from FA(C) for Mathias forcing below a given set (dense: (s,A) with A in the family). So `exists_almostSubset_of_dense` must be replaced by this in `TreeStep`, which uses it once: give `splittingFarHasFreeSequenceIn_extend` the hypothesis "aleph1 dense families have a common almost subset".
* cov(M) = aleph1 from the Laver property and CH in the ground model.
* Borel's conjecture: in V[G] as in `Mathias.sparseAgreementIn` (LIB, for the pure Mathias iteration), at stages with Mathias forcing beyond each given one; these come from the reflection lemma as in `pfaIter_collapses_lt_kappa`. After S: `souslinTree_borelIn` (LIB). The direct argument at the end of 5.3 of file 4 is not needed.
* Mathias forcing keeps W: `Forcing/Mathias/Souslin.lean` (LIB).

### 3.5 Compatibility with plan 0
Shared: 1.0, far relations and `<<`, Q and Lemmas 1, 2, the reading of the free sequence, the rules from FP to SA and B. Different: the list of points (c instead of omega1), "large" (meets each b in U, instead of uncountable), promises as T-names, (2) in place of Lemma 5, lower bounds. There is no pic here and no length omega2. I do not recommend one poset for both plans: under CH the simpler one of plan 0 is enough, and its files are well advanced (`Setting`, `Promise`, `Families`, `Poset`, `Dense`).

### 3.6 Risks, largest first
1. Section 1 has had no second reader. In particular check Lemma 4' for all ultrafilters z, and task (ii) of 1.3. An independent check should come before any Lean of steps 2-4.
2. The ultrapower transfer for the larger class (3.2).
3. T-names of promises inside elementary submodels of V1 = V[U] (step 3).
4. Small forcing and supercompactness (step 6): standard, but not in the library.
Cell 1 with A in place of a Souslin tree at the end (entry `pfa-tree-A-B`) would need Dow's theorem in Lean and is not planned here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
