# Lean plan: `I` false with b = aleph1, s = cov(M) = c = aleph2, a Q-set and a Souslin tree

Paper: `property-I-8.md` (Lemmas 31-33, Theorem 34) with the repairs 1 and 2 of `property-I-check-8.md`. No large cardinal. Folder: `lean/TopologyByExample/Wip/GoodnessModels/`.
Marks: **LEAN** = built; **READ** = the header and the statement used were read; **NAMES** = only a name or header was seen; **EXPECTED** = not checked. New sizes are guesses by comparison
(`Forcing/IndependentSplitting` 8820 lines, `Forcing/CanjarQSet` 2818).

## 1. Target

* `IndependentSplitting.SequenceFreeNodes` (LEAN, main library), its internal form `SequenceFreeNodesIn M`, and `sequenceFreeNodes_imp_not_I : SequenceFreeNodes -> aleph1 < c -> not I` (LEAN; imports OpenProblems, so the model files must not import it).
* By `NoVanishingTraces.of_hits` (LEAN) it is enough: for each branch x = (s,r) of the last model and each sequence W_j of nonempty traces at x some delta < omega1 is *hit* by infinitely many W_j.
* The row: the same model also has b = aleph1, s = cov(M) = c = 2^{aleph1} = aleph2, an uncountable Q-set and a Souslin tree. The profile already exists: `UniverseProfile.withQSet false false true true true false false false`, realised by `realised_qset_largeSplitting_tree` (LEAN), but for another model. We need one model with the profile **and** `SequenceFreeNodesIn`.

## 2. Exact statements

**Data.** i(gamma,.) : gamma -> omega injective. A trace at x is W, a subset of omega1, containing every gamma it hits. W hits delta: the element eta of W below delta with least number i(delta,eta) has its number in the half of delta chosen by x, that is, g_sigma(i(delta,eta)) = 1 - s_x(delta), sigma = x|delta.
Points y different from x are the nonempty traces. w_H = traces that meet H; "Y misses w_H" = every W in Y is disjoint from H. The condition "y does not extend x|delta" is part of `Hits` (it says that W meets delta).
**Labels.** (r_xi : xi < omega1) distinct reals of the ground model; a label a is a finite sequence of countable ordinals; u < r_a: u is a finite part of (r_xi : xi in a).
B^ is a set of pairs (u,Y), Y a finite set of *points*, that is, of nonempty subsets of omega1 (being a trace is used only once, at the end: R1 of check 10); B^(a) = {Y : (u,Y) in B^ for some u < r_a}.

**Good+(M,x)**, for M countable elementary, delta = M cap omega1 (*both repairs included*):
> for every B^ in M and **every** label a, in M or not: if for each finite H **inside delta** some Y in B^(a) misses w_H, then some Y in B^(a), **Y in M**, has all its members hitting delta.

**Good+(M,infinity)**: the same with Y finite subsets of omega, w_H replaced by the numbers below k, "hits delta" by "c_delta is 0 on Y". It gives b = aleph1 (the functions "next 1 of c_delta").
**Good+ gives the target.** For a sequence (W_j) in M use B_m = {({}, {W_j}) : j > m}. If (W_j) converges to x, each B_m clusters, so delta is hit by infinitely many W_j; then delta is in infinitely many W_j. This needs one good M for each sequence, not all M.

**Lemma 31 (entry), two cases (R2 of check 10).** Levels as in the library (`IsLevel`); mu is the supremum of the levels of the x|gamma. All branches of the last model are covered.
* *Case A, the supremum is not attained:* cf(mu) = omega1; for M containing mu and a name of x, x|delta has level mu' = sup(M cap mu), g_sigma is Cohen over V_mu', and Good+(M[G_mu],x).
* *Case B, the level is mu from some gamma0 on* (mu = 0 for x in V): Good+(M[G_{mu+1}],x). A condition of M at stage mu has domain inside delta x omega, so everything in M[G_{mu+1}] is computed below delta in N = V_mu[h_mu restricted to delta x omega], and g_sigma = h_mu(delta,.) is Cohen over N.
Good+ starts at nu_x = mu (A) or mu+1 (B). The coin is added at mu+k, k >= 1 fixed, before the first ultrafilter of the block.
**Lemma 32.** If Good+(M,x), a countable poset in M forces Good+(M[G],x). The same at the limits of finite-support iterations, also below a condition outside M, and for Fn(omega1,2) (the coin stage; neither countable nor a limit): for p'' the restriction p''|delta is in M, B^* is formed below it, and the condition found in M has its domain inside delta, so it is compatible with p''.
**Lemma 33 (one-step form).** See 3. Then: if D is such an ultrafilter and Good+(M,x), then M(D) forces Good+(M[G],x).
**Theorem.** Over L: stage 0 adds the reals c_delta; block nu adds Cohen reals for the entering nodes, aleph1 Cohen reals, the coins c_nu(delta), and M(D_nu), with E_z in D_nu for z in A_nu and the complements for the others.

## 3. The combinatorial step: LEAN, `Requirements.lean`

No forcing and no OpenProblems; standard axioms.
* `Meets S A`, `Consistent B R`, `consistent_iff_exists_ultrafilter`: R is consistent for B iff some ultrafilter contains B and all its members meet all S in R. `consistent_sUnion`: limits of the construction.
* `Proposal ι P := ι -> Set (Finset N x Finset P)`: (s,Y) in f H. This is f^ at one label a, with everything restricted to M; ι = finite subsets of delta, P = traces of M.
* `Bundle A r J k m`: the sets Y that come from a finite set of pairs which catches every colouring of omega with m colours. `exists_mem_bundle`: compactness, for each H some Y in the bundle misses w_H.
* `Good B R F w hit`: the exact part of Good+ used in Claim 1. `Proposal.consistent_hits` is **Claim 1**.
* `Proposal.exists_maximal`: the maximal set Phi, which does not depend on `hit`. `Proposal.exists_step` is **Claim 2** and the frame for the coin: for a family `hit e` it gives R' e, all from the same Phi; R' e is consistent if `Good` holds for `hit e`, and every ultrafilter for R' e treats all proposals for `hit e`.
* *The coin*: in file 3 the hit set of step delta is defined with the value of the coin. If the coin is wrong, `Good` may fail and nothing is claimed; no comparison of the two values is needed.

**The link with Good+ (files 2 and 4).** Labels are all sequences of bits of the ground model (instead of finite sequences of ordinals); finitely many are combined in one (`Combines`). The class 𝓜 of file 2 consists of the members B^ of M, *each restricted to the Y in M* (repair 2); the indices H are the finite subsets of delta (repair 1).
What the model must supply for file 4 is only: the labelled set `bundleSet` of finitely many restricted members of M is the restriction of a member of M. This holds by elementarity, as the finite sets of pairs that witness a bundle can then be found in M.

## 4. What the library has

| Needed | Library | Gap |
|---|---|---|
| Traces, hits, clopen information | `Theorems/IndependentSplitting/Traces` (`Hits`, `IsTrace`, `HitsOn`, limits of traces), `Theorems/ConvergentCompacta/Traces` (READ) | compactness for finite *sets* of traces |
| Elementary submodels | `PPointLimit.Model V θ K`, `Model.pick`, `section_mem`; `TreePoset` `exists_model_list`, `Model.witness`, `Model.sep` (READ) | `MeasuredModel/Elementary.exists_model_generic` (READ: statement) gives, for proper P, a model K whose dense sets are met by G inside K; that K[G] is elementary may be avoidable by working with names in K |
| Finite-support book of length omega2 with iterands chosen by a formula | `exists_generic_book`, `exists_isBook` (READ): stage formula, sigma-centred, ccc, CH at stages, small sets appear at a limit stage | a new stage formula: Cohen, Cohen for the nodes, coins, M(D) |
| Entry at sup(M cap mu) | `Level`, `NewBranch` (READ): same situation, for the covering property, by pressing down | the conclusion is another one; the part on levels and on the Cohen real of the node can be reused. EXPECTED: half of `NewBranch` |
| Guesses with coins | `diamondIn_stage`, `IsGenExt.exists_coinGuess`, `CoinGuess` (READ): one stage, one set V, any s in a smaller model, any club | one guess and one coin for all later nu in M: **section 7**, by a guess in the ground model; `CoinGuess` is not used |
| Labels, codes, promises | `CanjarQSet/Labelled`, `Coding`, `Promise` (READ headers): finite sequences of labels coded by one label; finitely many conditions on labels | our families are of finite sets of traces |
| M(D) as a stage | `CanjarQSet/Stage`, `Preserving.exists_stage`, `exists_property` (READ): poset (s,A), copy on omega1, formula | uses `Preserving` for a family of functions; the poset and its copy can be reused |
| Cohen reals keep it, limits keep it | for `LabelledUnbounded`: `CanjarQSet/Iteration.unbounded_extend` (READ) | Lemma 32 is new; same outline |
| b, s, cov(M), c, 2^{aleph1}, Souslin tree | `CanjarQSet/Model` (READ): `not_splitting` from unsplit reals at late stages; the tree by sigma-centred posets | b = aleph1 from Good+(M,infinity), new, short |
| Q-set | `CanjarQSet/Model` obtains it from the iterands with a *linked colouring*, not from M(D) | **not usable**: no reason that these posets keep Good+(M,x). Prove it from E_z in D_nu: {z : m_nu almost inside E_z} is relatively F_sigma, and so is the complement. |

`BigFamily*` (`Forcing/ProperModels`, `MillerModels`, `UltrafilterTower`): READ headers only. These are **countable-support** iterations of the forcing with big families, one of them with Cohen forcing (`BigFamilyModel`: b = aleph1 < s, cov(M)), not finite-support books with M(D). Nothing there replaces a file below.
Whether that forcing keeps a form of Good+ is a separate question on paper; it would matter for the rows with cov(M) = aleph1.
`DiamondModels` is mostly about countable supports; only its handling of submodels is of interest here.

## 5. Files, sizes, order

| # | File | Content | Lines | State |
|---|---|---|---|---|
| 1 | `Requirements` | section 3 | 335 | **LEAN** |
| 2 | `Clustering` | labelled sets and their sections (= families for which membership is open in the label); `GoodClass`; good class => infinitely many W_j contain delta (`noVanishingTraces_of_goodClass`); hits are seen from a finite set; compactness for finite sequences of traces (`exists_limit_traces`, for the sets B^* of Lemma 32 and f^ of Lemma 33) | 226 | **LEAN** |
| 3 | `Recursion` | `exists_ultrafilter_treats`: one ultrafilter for all steps of any well-order; the right value of the coin is part of the hypothesis `Good`, so only one hit set per step is needed | 127 | **LEAN** |
| 4 | `Links` | `good_of_goodClass`: `GoodClass` => `Good`; the bundle is the section of one labelled set at one combined label (`sect_bundleSet`) | 197 | **LEAN** |
| 5 | `Internal`, `Bounded` | **new definition with finite patterns (section 8)**: `patterns`, `items`, `Misses`, `Grows`, `Shows`, `Extendable`, `GoodFor`, `GoodAt`, `Rich`; `goodFor_iff`, `combines_labels`; `exists_infinite_of_goodAt`, `noVanishingTracesIn_of_goodAt`; `exists_interval_of_goodAt` (infinity, for b = aleph1; the same `GoodAt`, point n = pattern of {n}); `bounded`, a tactic for Delta0 formulas | 643 | **LEAN**; not there: a formula for `GoodAt` |
| 6 | `Submodel` | `exists_filtration`: submodels K_delta numbered by countable ordinals (replaces K cap L); `CccBase`: K[G] for ccc posets is elementary, has height delta and no new members of elements of K; generic conditions in K | 310 | **LEAN** |
| 7 | `Keeps`, `Stages` | Lemma 32. `GoodAt.extend` for an `IsGenExt` whose conditions are reflected by K (`Reflects`): countable dense set, Fn(omega1,2), copies. `BookBase`: K inside a finite-support iteration; `goodAt_limit`, `goodAt_succ`, `reflects_cohenAt` | 887 | **LEAN** |
| 8 | `Entry` | Lemma 31: `goodAt_new` (case B, also for infinity: h(delta) is a Cohen real of a stage in K), `goodAt_sup` (case A); `goodAt_branch_new`, `goodAt_branch_sup` for the data set of a branch | 566 | **LEAN**; the hypothesis `IsSup` of case A comes from `exists_level_club` for delta in a club of V_alpha: file 12 has to put a club of V below it into K |
| 9 | `Guess` | one guess and one coin for all nu in M; **readings filtered to nonempty sets that miss H**, void steps, all parameters of 7.2 | 800 | section 7, repaired |
| 10 | `MathiasStep`, `PatternStep` | M(D) keeps Good+ (section 8), in `Wip/GoodnessModels2` | 643 | **LEAN** |
| 10b | `Maximal`, `Consistency`, `Selection`, `External`, `Stage` | D_nu in V_nu (R7), in `Wip/GoodnessModels3` | 1376 | **LEAN** |
| 10c | `Successor` | K_{beta+1} against K_beta[G(beta)]: `BookBase.goodAt_mathias`, in `Wip/GoodnessModels3` | 408 | **LEAN** |
| 11 | `StageFormula`, `Reading`, `Book` | iterands, formula, `exists_isBook`, for arbitrary static data (`StageSetup`), in `Wip/GoodnessModels3` | about 1000 | **LEAN**; the existence of a setup with right guesses is not there (file 9) |
| 12 | `LastModel` | induction over nu in M; `SequenceFreeNodesIn`, b = aleph1 | 700 | |
| 13 | `QSet`, `Values` | Q-set from E_z; s, cov(M), c, 2^{aleph1}, tree; `Realised` | 600 | |

Sum: about 7900 lines, 3291 done in files 1-8, file 10 by the other worker in `GoodnessModels2`. Order: 9 is settled on paper (section 7); then 11, 12, 13.

**Risk 1, the guess: settled on paper, see section 7.** One subset of omega1 is guessed by the diamond of the ground model; no guessed model has to be collapsed or decoded.
**Risk 2, requirements of earlier steps: gone.** File 3 gives the ultrafilter under a hypothesis (`Good` for *all* requirements which the earlier steps could have produced) that does not mention the construction. So neither the sequence (R_xi) nor its definition enters the stage formula or M.
**Risk 3.** M(D) needs members of D to be infinite: add the cofinite sets to B in `Consistent B R`. They are ground-model sets, so they cause no new labels.

## 6. Not planned

Proposition 35, Lemmas 36 and 37 and the poset Q^T of `property-I-8.md`; cell 3 without a Souslin tree, for which there is no proof.

## 7. One guess and one coin for all later stages (on paper; second reader: `property-I-check-10.md`, whose repairs R1-R6 are included)

**Fixed in the ground model V (GCH and diamond).** P_nu consists of finite partial functions from nu to omega1; this set F_nu does not depend on the book (`fsDomain`), only its order does. Choose, once and for all, before the book is defined:
* injections c_nu : F_nu -> omega1 and b_nu : nu -> omega1 for nu < omega2 (`b3_hasInjectionIn_fsDomain_aleph1`; the sequences need choice in V);
* pairwise different subsets e_mu of omega1, mu < omega2;
* a diamond sequence (A_delta), read through a fixed coding as guessing the triples of section 7.1.

**Codes and readings.** For S inside omega1 (coded pairs) put S[nu,G] = {eta : some p in G has (c_nu(p),eta) in S}. By the ccc and |F_nu| <= aleph1 every subset of omega1 in V_nu is S[nu,G_nu] for some S in V.
A *family code* is a set T of triples (alpha,t,S*) with alpha < omega1, t a finite datum (H, u, s), H a finite subset of omega1, coded by a countable ordinal through a bijection fixed in V (R3: the set of data is not countable), and S* a finite sequence of subsets of omega1. T[nu,G] = {(t, {S*_i[nu,G] : i}) : (c_nu(p),t,S*) in T for some p in G}.
All families B^ and proposals f^ of V_nu with stems have such codes in V. **A code does not mention nu**: every code can be read at every stage. This is what makes one guess serve all stages.

### 7.1 What is guessed
Let L be an elementary submodel of H(theta) of size aleph1, omega1 inside L, containing the objects above, the book, a stage mu, a code X of the branch x in V_mu, a condition and codes of the sequence (W_j) in question. Enumerate in V, with order type omega1: the subsets S_xi of omega1 in L, and the family codes T_xi in L.
Guess the subset Z of omega1 which codes: {(xi,eta) : eta in S_xi}; {(xi,alpha,t,zeta*) : (alpha,t,(S_zeta*)) in T_xi}; X; e_mu; and one bit which says whether the point is a branch or infinity.
Take K countable elementary in some H(theta') with L, Z, the enumerations **and all objects just named (the book, p, mu, nu0, X, the codes, the parameters; R4)** in K and delta = K cap omega1 in the stationary set where Z cap delta is guessed. Put **M = K cap L**. Then M is elementary in L, hence in H(theta), and M cap omega1 = delta.
The subsets of omega1 in M are the S_xi with xi < delta, and the family codes in M are the T_xi with xi < delta (the enumerations are in K). *No chain of models is needed.*
**In Lean (`exists_filtration`, LEAN):** M = K cap L is not needed. L = the union of hulls K_xi of X cup xi, xi < omega1, with one injection i : L -> omega1 in V; for delta in a club the members of L with numbers below delta are an elementary submodel of H(theta) with height delta which contains X. So R4 holds by putting everything in X, and the guess codes the subsets of omega1 and the family codes by their numbers under i.

### 7.2 The reading at a stage nu
At stage nu define from A_delta and G_nu alone, by one formula with the parameters (c), (b), (e), (A):
1. s_xi = {eta < delta : some p in G_nu has c_nu(p) < delta and (c_nu(p),eta) in the xi-th guessed set}, for xi < delta;
2. proposals f_xi, in the same way from the guessed set of the T's, with the traces s_zeta, zeta < delta, **filtered (R1): f_xi,H consists of the read (u,s,Y) for which every member of Y is nonempty and disjoint from H** (for infinity: Y has no element below k); F_delta is the set of the f_xi at all labels. Without the filter the hypothesis `hw` of `exists_ultrafilter_treats` can fail;
3. mu* = the ordinal beta < nu with b_nu(beta) < delta and e_beta cap delta = the guessed part of e_mu, if there is exactly one; otherwise step delta is void, F_delta is empty (R6). It is also void unless mu* is a limit, mu*+k < nu and sigma has a level <= mu*;
4. sigma = the set read from the guessed part of X with c_{mu*} and G_nu restricted to mu*; the bit d = c_{mu*}(delta), the coin with number delta of stage mu*; hit = {s : s contains eta < delta with least i(delta,eta), and g_sigma(i(delta,eta)) = d}. If the guessed bit says infinity, 3 and 4 are replaced by hit = {n : c_delta(n) = 0}.
**Parameters (R5):** besides (c), (b), (e), (A) also i(.,.), the block structure and k, the coding of finite partial functions by countable ordinals, `nameSets` of the ground model (for the level of sigma), the bijection for the data. All are in V and are chosen before the book.

**Claim A.** *If the guess at delta is right for (M,mu,X), nu is in M and mu < nu, then for every generic G_nu:* (a) the s_xi are exactly the sets W cap delta for W in M[G_nu], W inside omega1; (b) the **filtered** f_xi are exactly the proposals of M[G_nu] (a proposal has only Y which miss w_H), restricted to M[G_nu], each trace W replaced by W cap delta; (c) mu* = mu and sigma = x|delta, **the same for all these nu**.
*Proof.* c_nu is in M and injective, so for p in F_nu: p in M iff c_nu(p) < delta. (If alpha < delta is a value, its preimage is in M by elementarity.) If p in G_nu forces eta into S[nu,G], eta < delta, then by the ccc a maximal antichain of deciding conditions is in M and is a subset of M; so some p' in G_nu cap M has (c_nu(p'),eta) in the code of M which consists of all pairs (c_nu(q),eta) with q forcing it.
For arbitrary codes the definition itself uses p with (c_nu(p),eta) in S; for fixed eta < delta the set of these p is in M, and a maximal antichain of conditions below one of them or incompatible with all is countable, in M, hence a subset of M. This gives p in M. So (a) and, with triples in the place of eta, (b).
(Two different sets of M[G_nu] differ below delta by the same argument, as omega1 cap M[G_nu] = delta; so replacing W by W cap delta loses nothing. "Meets H" for H inside delta and "hits delta" depend only on W cap delta.)
(c) For beta < nu: beta in M iff b_nu(beta) < delta. Different e_beta, e_beta' with beta, beta' in M differ below delta. So mu is the only candidate. X is read with c_mu in M, by (a) for mu. (Part (b) needs also: filtering a member of M[G_nu] gives a member of M[G_nu] and leaves proposals unchanged; nonempty and disjoint from H are seen below delta. In (c) the bit d needs nu above the coin stage.) QED

### 7.3 The order of the choices
Given p in P_omega2, a branch x in V_mu, forced by p, and a sequence of a stage nu0 > mu: the coins of stage mu are added at a stage mu+k before any ultrafilter of that block, and they are Cohen over V_mu. (In the formulas read mu+k for the place of the coin.) Put p in L and K; take delta and M as above. So p is in M, and its part at the coin stage says nothing about the coin with number delta.
Choose a generic G_mu containing p|mu. By Lemma 31 Good+(M[G_{nu_x}],x), nu_x = mu or mu+1. Some q <= p|mu decides s_x(delta), and q need not be in M. Extend q and p to a condition p' which gives the coin the value d = 1 - s_x(delta). Below p', for all nu in M above the coin stage: the reading is right by Claim A, *with the same mu, sigma and d*.
So for a trace s_xi "in hit" means "hits delta at x". Good+(M[G_nu],x) follows by induction on nu in M: Lemma 32 for Cohen stages, for Fn(omega1,2) and for limits, Lemma 33 for M(D_nu). **Only one bit was fixed**, because mu* and d do not depend on nu.
The step for infinity uses other delta's: one delta serves one point. (Treating infinity and x at the same delta would put requirements defined from c_delta, which is not in M, among the old ones.)

### 7.4 The condition on D_nu
> D_nu is an ultrafilter of V_nu containing the sets E_z (z in A_nu) and omega minus E_z (z not in A_nu), and for each delta < omega1: if step delta is not void and `Good` holds for F_delta, hit, and all requirements of the earlier steps (all `req` and `hits` of members of F_xi, xi < delta), then every f in F_delta whose requirements for all H inside delta are positive for D_nu has positive `hits`.

* It is a first-order condition on D_nu with the parameters fixed above, G_nu and nu. So it is a stage formula for `exists_generic_book`. **No circle:** the parameters (c), (b), (e), (A) are chosen before the book, while L, K, M are chosen after it.
* Such a D_nu always exists, for right and wrong guesses, **because of the filter in step 2**: this is the main theorem of file 3, with the independent family as starting point.
* If the guess at delta is right and the coin is right, `Good` holds: this is file 4, from Good+(M[G_nu],x). The requirements of the earlier steps are given by members of M and labels, since the guessed data at xi < delta are in M and the countably many proposals of step xi belong to M[G_nu].

**What this needs in Lean:** the sequences (c), (b), (e) in V (two uses of choice, 150 lines); M with its numbering (LEAN, `exists_filtration`); Claim A (300 lines, with `ccc` maximal antichains as in `IsGenExt.table`); the formula (in file 11).
`CoinGuess` itself is not used. `diamondIn_of_satisfies_axL` and `exists_ctm_diamond` (Forcing/Constructible/Axioms, NAMES) give the diamond.

## 8. Finite patterns instead of traces: second reading (reader of section 7, for the author of `Internal`)

*State: carried out in `Internal`, `Keeps`, `Entry` (LEAN).* **The change.** A point is y = (k,t), k a finite subset of omega1, t inside k. y *misses* H: H inside k, t nonempty, t disjoint from H. y *hits* delta: `HitsOn` for k and t. B^ is *extendable*: for (u,Y) in B^ and H finite there is (u,Y') in B^, **with the same u**, such that every y' in Y' extends some y in Y and has the domain k_y cup H. Good+ is claimed for extendable B^ only.
**Verdict: correct on paper and better than traces, with three additions E1-E3.** Checked by hand, not in Lean.

* *Entry (both cases): strong enough.* Let q be a finite part of g_sigma. Take H = the eta < delta whose number i(delta,eta) is in dom q, and Y in B^(a) in M that misses H. Let n be the largest number of an element of a set t in Y, and H' = {eta < delta : i(delta,eta) <= n}. Take Y' for H'. For y' = (k',t') in Y': t' is nonempty and still disjoint from H (as H is inside the old domain), its least number is at most n, and all elements of delta with smaller numbers are in k'. So `HitsOn` depends only on g_sigma at that number, which is not in dom q; extend q there. Without "H inside k" in the definition of "misses" this fails.
* *`noVanishingTracesIn`: strong enough.* B_m = {({}, {(k, W_j cap k)}) : j > m, k finite, W_j cap k nonempty} is extendable with the same j. If each ordinal is in finitely many W_j, it clusters (k = H and one element of W_j). A member that hits delta gives, for the trace W_j itself, that W_j hits delta.
* *Lemma 32:* {(u,Y) : some q <= p forces (u,Y) in B^} is extendable if p forces that B^ is. The same with the restriction to an earlier stage at limits.
* *Claim 1 and file 4:* extending y keeps "misses H0", so the pairs stay in f_H0. `bundleSet` is extendable with the same u: [u] is compact, so finitely many finite sets Z_1,...,Z_r of pairs witness (u,Y); extend each pair with its own label part, and let Y' come from the union of all the new Z_i. `Catches` is monotone in Z, so the union is a witness at every label extending u. No change of the definition is needed, but this is a lemma to prove (`hM` of `good_of_goodClass` is now needed for extendable members only).
* *Lemma 33:* no limit argument, as stated by the coordinator, with E3.

**E1 (section 7.2, step 2).** F_delta may contain only *extendable* guessed proposals: drop f_xi if it is not extendable for finite H inside delta. Otherwise F_delta contains all proposals of M[G_nu], and for one that is not extendable `Good` can fail, so the condition 7.4 would say nothing at a right guess. For right guesses the filter keeps exactly the extendable members of M[G_nu], by elementarity.
**E2 (the same u).** "Extendable" must be stated with the same u, not only for the sections B^(a). For sections the new u' < r_a varies over infinitely many sets, and in Lemma 33 infinitely many members of D would have to be intersected.
**E3 (Lemma 33).** Let p0 = (t0,A0) force that B^ is extendable and clusters. For a stem t of a condition below p0 put f^ = {(s,(u,Y)) : **s inside A0**, no (t cup s, B') forces (u,Y) not in B^}. For s not inside A0 the conditions (t cup s, B') are not below p0, and f^ need not be extendable at s. p0 can be taken in M.

**Gain in section 7.** Y is now a finite object, so all data (u,s,Y) are coded by countable ordinals through one bijection of V. A proposal is a subset of omega1, the family codes T_xi and the finite sequences S* disappear, and Claim A(b) is a case of Claim A(a).

**Open point, not caused by this change (R7).** `exists_ultrafilter_treats` is about `Ultrafilter ℕ` and sets of the ambient theory. The stage needs D_nu as a member of V_nu, for the sets of V_nu. I found no general transfer in the library (the search was not complete); so files 3 and 4 probably need an internal version (recursion in the model, as in `CanjarQSet/Ultrafilter.lean`). This is not in the sizes of section 5.

**R7 is closed (`Wip/GoodnessModels3`).** `GuessData.exists_ultrafilterIn` gives D ∈ N, an ultrafilter of the transitive model N, with `TreatedBy D δ` for every place δ at which `GoodAtPlace B δ` holds (this is the type-level `Proposal.Good`); `GuessData.treatsAt` turns this into `TreatsAt K D Z O e h δ`. The recursion of Claim 2 is done in N; consistency in N equals consistency outside N (`consistent_of_conIn`, `conIn_of_consistent`), so the type-level Claim 1 is used unchanged. File 11 still has to supply: the family of the sets f ∩ K as a member of N, the tables of missing and hit points in N, `GoodAtPlace` at the relevant places, and the consistency of B.

**File 10 is LEAN, in `Wip/GoodnessModels2`.**
* `MathiasStep`: `GoodData.extend`, abstract, for a set J of data, a set I of indices, relations "misses" and "extends" (finitely many extensions for each datum and index), and sets L, Ht of the model. For infinity "extends" is equality. `IsMathias P U e` describes the poset by a coding of the conditions; `IsMathias.of_surjection` has the form of `Order` in `CanjarQSet/Stage`.
* `PatternStep`: `goodAt_extend`: if U is closed under intersections and `TreatsAt K U Z O e h delta` holds, then `GoodAt` holds for K[G] and delta = the height of K. Hypotheses on K: `CccBase`, `Rich`, U and the coding in K, and the power set of P x items in K. E3 is not needed in this form: the name is changed so that every condition which puts a datum in the set also forces an extension; so f^ is extendable for all s.
* `TreatsAt` is what file 11 has to supply for D_nu; it speaks about f in K that are extendable for each s (E1, E2).

**Consequences for files 9-12 (author of `Internal`).**
* No second version for infinity: `GoodAt` with h(delta) = a Cohen subset of omega, and `exists_interval_of_goodAt`. In 7.1 the bit "branch or infinity" stays, as the hit set is different.
* The guess codes sets of finite data; steps 7.2.1 and 7.2.2 become one reading of subsets of a fixed set of size aleph1 (`items`), filtered to extendable ones (E1).
* `Stages` works with K_alpha = `genericSubmodel (B.poset alpha) K (B.res G alpha)`. The step M(D) (file 10) gives K_beta[H] over the poset of the iterand. This link is **LEAN** (`Successor`): every subset of `items` in K_{beta+1} lies in K_beta[H] (`BookBase.mem_iterand_of_subset`), hence `BookBase.goodAt_mathias`. It needs `HasPowers M K l chi`: H(chi) and l in K, with conditions and items in H(l).
* `BookBase` needs in K: conditions and order of length omega2, the power set of the conditions, `items`, the power set of conditions x items. All are ground-model sets, so `exists_filtration` provides them through X.

**File 11 as built (replaces the reading of 7.2 where they differ).**
* Limit stages: Cohen; all other stages: M(D_nu). No separate coin stage: the coin is a bit at the place (delta, omega) of a Cohen stage.
* The branch is not read at stage nu. The hit numbers at delta are given by two sets b1, b2 of the ground model: n is hit iff (some p in G has ((p,delta),n) in b1) <-> (some p in G has (p,delta) in b2). The level, the supremum of K cap mu and the coin stage go into b1 and b2, which are fixed before the book.
* `StageSetup` has codes (a,(r,(b1,b2))) for each nu: a for the sets E_z in D_nu, r for the guessed proposals. Only extendable proposals are kept (E1).
* **Open:** a `StageSetup` for which the guesses are right (diamond, injections of F_nu into omega1, the sets e_mu, an independent family giving `free`), in the form of the interface which the author of `Entry` is writing (`Reader`).

## 9. State at the stop of 2026-12-23 and the next steps (author of `Internal`)

**LEAN, no sorry, standard axioms, in `Wip/GoodnessModels`:** `Bundles`, `Families`, `Place` (right guess and `GoodAt` give `GuessData.GoodAtPlace`: `GuessData.Right.goodAtPlace`); `Levels` (`exists_first_stage`, `exists_ground_club`, `exists_coin`); `Climb` (`BookBase.goodAt_of_stages`: induction over the stages in K); `Treating` (`StageSetup.IsTreating.exists_mem`: D_nu and its code belong to K_nu, if a large set T with `Full N T` does). Not built: `Reader`, `LastModel`, any row theorem.

**The coin stage is mu in both cases**, mu = least limit stage containing s and r. Static data at delta: mu and one bit (level = mu, or level = a with `IsSup mu i_mu a delta`). Coin right: `BitAt mu delta omega <-> delta not in s`.

**Open, in this order.**
1. `Reader`: structures `RightAt` (reading) and `Standard` (meaning of ind, mis, sh, gr, ind1, ind2; `Combines`); from these and `IsReading`: fam, hit, B in K_nu, `GuessData.Right`, and hypothesis `hF` of `GuessData.treatsAt`.
   `RightAt S K G h delta alpha`: some (alpha,(a0,(r,(b1,b2)))) in dat such that the sets {(p,i) : (((p,delta),xi),i) in r}, xi < delta, are exactly the sets E cap K for E in K, E inside fsDomain alpha x J; and ((some p in gs with ((p,delta),n) in b1) <-> (some p in gs with (p,delta) in b2)) <-> (delta,n) in h. J = fins omega x items omega1; needs `BookBase B theta K J` for the tables.
2. T = H(l) of the stage for `Treating`: `Full` for H(l), and P(J) of each stage in it; choose l regular in the last model with P(J) of the last model in H(l), it then works at all earlier stages (on paper).
3. Existence of a `Standard` setup with right guesses, from the diamond (other worker).
4. `LastModel`: K from `exists_filtration` with the club C0 of `exists_ground_club` in X; `goodAt_branch_new` / `goodAt_branch_sup`; in case A the data set must belong to V_mu (`dataAt_iff`); `goodAt_of_stages`; `noVanishingTracesIn_of_goodAt`, `exists_interval_of_goodAt`.
5. File 13 (Q-set, other values, `Realised`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
