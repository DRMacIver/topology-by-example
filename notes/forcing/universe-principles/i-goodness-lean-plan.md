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
B^ is a set of pairs (u,Y), Y a finite set of nonempty traces; B^(a) = {Y : (u,Y) in B^ for some u < r_a}.

**Good+(M,x)**, for M countable elementary, delta = M cap omega1 (*both repairs included*):
> for every B^ in M and **every** label a, in M or not: if for each finite H **inside delta** some Y in B^(a) misses w_H, then some Y in B^(a), **Y in M**, has all its members hitting delta.

**Good+(M,infinity)**: the same with Y finite subsets of omega, w_H replaced by the numbers below k, "hits delta" by "c_delta is 0 on Y". It gives b = aleph1 (the functions "next 1 of c_delta").
**Good+ gives the target.** For a sequence (W_j) in M use B_m = {({}, {W_j}) : j > m}. If (W_j) converges to x, each B_m clusters, so delta is hit by infinitely many W_j; then delta is in infinitely many W_j. This needs one good M for each sequence, not all M.

**Lemma 31 (entry).** cf(mu) = omega1, x in V_mu a branch not in an earlier stage, M elementary, x in M[G_mu]. Then sigma = x|delta enters at mu' = sup(M cap mu), g_sigma is Cohen over V_mu', and Good+(M[G_mu],x).
**Lemma 32.** If Good+(M,x), a countable poset in M forces Good+(M[G],x). The same at the limits of finite-support iterations, also below a condition outside M.
**Lemma 33 (one-step form).** See 3. Then: if D is such an ultrafilter and Good+(M,x), then M(D) forces Good+(M[G],x).
**Theorem.** Over L: stage 0 adds the reals c_delta; block nu adds Cohen reals for the entering nodes, aleph1 Cohen reals, the coins c_nu(delta), and M(D_nu), with E_z in D_nu for z in A_nu and the complements for the others.

## 3. The combinatorial step: LEAN, `Requirements.lean`

No forcing and no OpenProblems; standard axioms.
* `Meets S A`, `Consistent B R`, `consistent_iff_exists_ultrafilter`: R is consistent for B iff some ultrafilter contains B and all its members meet all S in R. `consistent_sUnion`: limits of the construction.
* `Proposal ι P := ι -> Set (Finset N x Finset P)`: (s,Y) in f H. This is f^ at one label a, with everything restricted to M; ι = finite subsets of delta, P = traces of M.
* `Bundle A r J k m`: the sets Y that come from a finite set of pairs which catches every colouring of omega with m colours. `exists_mem_bundle`: compactness, for each H some Y in the bundle misses w_H.
* `Good B R F w hit`: the exact part of Good+ used in Claim 1. `Proposal.consistent_hits` is **Claim 1**.
* `Proposal.exists_maximal`: the maximal set Phi, which does not depend on `hit`. `Proposal.exists_step` is **Claim 2** and the frame for the coin: for a family `hit e` it gives R' e, all from the same Phi; R' e is consistent if `Good` holds for `hit e`, and every ultrafilter for R' e treats all proposals for `hit e`.
* *The coin*: hit 0, hit 1. If only one R' e is consistent take it, if both take e = coin. If the coin is 1 - s_x(delta) and `Good` holds for that side, the right side is taken. This short lemma is to be written with the recursion on delta (section 5, file 3).

Still to prove for the link with Good+: the bundles for (b, r, J) are B^(a) for a B^ in M and a concatenated label a. Here R_delta must consist of requirements given by an element of M and a label. This is where labels are used; it is bookkeeping, about 300 lines.

## 4. What the library has

| Needed | Library | Gap |
|---|---|---|
| Traces, hits, clopen information | `Theorems/IndependentSplitting/Traces` (`Hits`, `IsTrace`, `HitsOn`, limits of traces), `Theorems/ConvergentCompacta/Traces` (READ) | compactness for finite *sets* of traces |
| Elementary submodels | `PPointLimit.Model V θ K`, `Model.pick`, `section_mem`; `TreePoset` `exists_model_list`, `Model.witness`, `Model.sep` (READ) | `MeasuredModel/Elementary.exists_model_generic` (READ: statement) gives, for proper P, a model K whose dense sets are met by G inside K; that K[G] is elementary may be avoidable by working with names in K |
| Finite-support book of length omega2 with iterands chosen by a formula | `exists_generic_book`, `exists_isBook` (READ): stage formula, sigma-centred, ccc, CH at stages, small sets appear at a limit stage | a new stage formula: Cohen, Cohen for the nodes, coins, M(D) |
| Entry at sup(M cap mu) | `Level`, `NewBranch` (READ): same situation, for the covering property, by pressing down | the conclusion is another one; the part on levels and on the Cohen real of the node can be reused. EXPECTED: half of `NewBranch` |
| Guesses with coins | `diamondIn_stage`, `IsGenExt.exists_coinGuess`, `CoinGuess` (READ): one stage, one set V, any s in a smaller model, any club | **one guess and one coin for all later nu in M** (see 5, risk 1) |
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
| 2 | `Clustering` | ZFC: families with labels, Good+ at (delta, a set of traces playing the part of M), Good+ => infinitely many W_j hit delta; compactness for finite sets of traces | 350 | next |
| 3 | `Recursion` | the coin lemma; recursion on delta < omega1: one ultrafilter for all guesses. Input: for each delta a countable set of proposals and two hit sets | 300 | after 1 |
| 4 | `Links` | bundles are families B^(a) in M (section 3, end) | 300 | after 2 |
| 5 | `Internal` | Good+ in a transitive model, for `Model V θ K`; formulas; absoluteness of `Hits` | 500 | |
| 6 | `Submodel` | K[G] for ccc posets, elementarity, omega1 cap K[G] = delta | 400 | less if found |
| 7 | `Keeps` | Lemma 32: countable posets, finite-support limits, below any condition | 900 | |
| 8 | `Entry` | Lemma 31 and the version for infinity | 800 | |
| 9 | `Guess` | one guess and one coin for all nu in M | 700 | **risk 1** |
| 10 | `MathiasStep` | M(D) keeps Good+ (names, stems, compactness) | 600 | |
| 11 | `StageFormula`, `Book` | iterands, formula, exists_isBook | 1300 | |
| 12 | `LastModel` | induction over nu in M; `SequenceFreeNodesIn`, b = aleph1 | 700 | |
| 13 | `QSet`, `Values` | Q-set from E_z; s, cov(M), c, 2^{aleph1}, tree; `Realised` | 600 | |

Sum: about 7800 lines, 335 done. Order: 1, 3, 2, 4 (ZFC, independent of forcing); then 9 on paper in the internal form; then 5, 6, 7, 8, 10 in parallel; then 11, 12, 13.

**Risk 1: the guess (EXPECTED to work).** `CoinGuess` guesses a set of one stage. Theorem 34 uses the same delta, and one coin at the birth stage mu of x, for all ultrafilters D_nu with nu in M, nu >= mu.
So the diamond of the *ground model* must guess the submodel M_delta (a chain coded by subsets of omega1, with bijections of omega1 with nu and with P_nu), and the generic filter is read through it. All stages then use the same sequence. The coin (mu,delta) is outside M_delta, and the condition deciding s_x(delta) is in P_mu, before the coins of block mu.
In the stage formula, D_nu is any ultrafilter that has, for every delta, the property of file 3 for the guess at delta read in V_nu. If the guess is wrong nothing is asked, except consistency, which file 3 provides without any hypothesis.
**Risk 2.** Good+ quantifies over all labels, also outside M. In file 4 the finite sets b (for E_z) and the labels of old requirements are such labels; nothing else outside M may enter. If a requirement of R_delta depended on G outside M, the proof would fail; the sequence (R_xi : xi < delta) must be defined from guesses in M only.
**Risk 3.** M(D) needs members of D to be infinite: add the cofinite sets to B in `Consistent B R`. They are ground-model sets, so they cause no new labels.

## 6. Not planned

Proposition 35, Lemmas 36 and 37 and the poset Q^T of `property-I-8.md`; cell 3 without a Souslin tree, for which there is no proof.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
