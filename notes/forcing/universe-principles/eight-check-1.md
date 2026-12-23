# Hostile reading of the core of the eight models (2 power T, plain T)

Read in full: `eight-models/vertices.md`, `guides.md`, `supports.md`, `extensions.md`, `open-cell-obstructions.md`, `README.md`.
Judged: everything used for **2 power T** and **2 plain T**. Not judged: coding, signs, one random real, the mixed iteration, and in
`extensions.md` the steps with S or C_k as iterands (section 5). I read the statements of the Lean theorems named below; I ran no Lean.
This is one reading on paper, by a different AI system than the author. It is not a certificate.

## 0. Verdict

* **Errors: none that breaks the proof. No GAP, no FALSE among the lemmas needed for 2 power T.** I tried to break it and could not.
* Six places need a repair or an added argument (R1-R6, section 3). Each is written out and short.
* No contradiction with the known theorems (section 1). The decisive attack (1.1) fails exactly because of localization on U.
* The two places where I expected the proof to fail are pure decision at limits of cofinality omega, although ultrafilter trees are not closed
  under pure extension, and genericity of the points of U at limits. Both hold. Sections 2.3 and 2.4 give my own version of the arguments.

Notation: L_D = ultrafilter trees with the same D at every node; h, t = guide patterns; "=*" = equal up to finitely many places.

## 1. Search for a contradiction

**1.1 Cohen reals by the "shortest reply" decoding** (`open-cell-obstructions.md`). There a condition can put a point u on a list *after* the bound m of
the list is known. In L_D the letter (n, A) carries its own bound n, and all fixed u are in A for D-almost all letters. So u must be chosen before n.
Strongest form of the attack that I found: let u code a *total* table into a dense set E, so that it replies to every string at once. The replies of the
at most n competitors delay it by at most n rounds, each bounded by one ground function. The length d(n) is beyond all that when d is fast.
So **the output is Cohen over V if for each dense open E in V some u in U codes a total table into E.**
This is excluded by localization: one ground sequence of narrow lists contains the finite pieces of the tables coded by all u in U, eventually;
in V one can choose E avoiding all pieces on the lists. So localization of U is not a technical convenience. It is exactly what keeps
Cohen reals away, and it has to be recovered at every cut, at every new speed. It is (section 2.4).

**1.2 New speeds.** The request "u|d(n) in A" uses d from W_i, with values far beyond the alphabets e_r(m_j). Localization is never applied to
u|d(n) itself, only to answers g_j in the fixed alphabets. The answers are Borel in the parameters with a code in W_i, and lists for such maps lie in V.
So a new d does no harm. In the proof of (1) in `guides.md` the witness letter s_q(Y) contains long words; only g_j(u, s_q(Y)) is localized. Correct.

**1.3 Predictions from finite prefixes** (Lean `exists_uniformly_avoiding_words`). It needs lists read from finitely many bits of x in a strong measure
zero set, and says that they avoid almost all of certain words. In the final model all g(u) lie on one list of V, for the fixed alphabets; consistent.
`IsStrongMeasureZero.countable_sections`, `countable_qset_trace`, `subsequence_avoids_qset`: the last two are empty without Q-sets. The first
says that Borel images with countable sections are again small; consistent with localization.
`isSigmaScattered` (thinness): U is captured at every speed, and capture at a speed iterating f gives the closed sets K_n without fat subsets.
`measure_limsup_strongMeasureZero_eq_zero`: no conflict; U is generic over countable models, X does not occur here.

**1.4 Dominating and unsplit reals at one step, sparse predictions.** The theorem on sparse predictions needs that prescribed permitted predictions on *any*
infinite set of live levels can be realised infinitely often. For L_D this is false: D contains at most one of two almost disjoint sets of
block numbers, and a pure extension removes a whole infinite set of blocks. The theorem on lists at the lengths of a fast real needs that all but
H(n) strings can be forced at every late level; false for the same reason. So neither applies to L_D after a dominating real.

**1.5 The notes' argument "the points treated uniformly in pairs".** It needs freely chosen guesses. D decides for each pair; the lemma on Borel choices
makes this decision uniform and Borel, and (1) puts it on narrow lists.

**1.6 A ccc iteration with b = aleph2 and no Cohen real.** Finite supports would add Cohen reals; these supports are countable. The first omega steps show that
nothing is wrong: there is a single class [h] of patterns on omega, so P_omega is sigma-centred. By the pure decision lemma it adds no Cohen real.
On omega1 the patterns form a coherent Souslin tree added by the preparation, which is why the chain condition can hold although supports are countable.
Known consequence, consistent: an ultrafilter D as used here must be nowhere dense, which (1) gives and CH allows.

**1.7 b > aleph1 against the section property.** The section property forbids Borel relations on U which code the order type omega1. With
b > aleph1 every countable subset of U is relatively G_delta, but I see no single Borel relation doing this for all countable sets unless U is close
to a Q-set. In this model 2^aleph1 > c, so there is no uncountable Q-set. Consistent.

## 2. The lemmas

### 2.1 `vertices.md`

| Item | Verdict |
|---|---|
| J: ccc in all finite powers (diamond, sealed predense sets) | CORRECT |
| Preservation of sealed sets when trees are added; repeated trees; permanent incompatibility | CORRECT |
| Joint genericity (2), all conditions met by U unboundedly often (1) | CORRECT (order of sealing checked: sections formed at stage a are used only by later points) |
| Sacks property of J^l with lists at every j | CORRECT |
| Section property and localization in V, and after countably closed forcing | CORRECT |
| Extension property for J^(n+k) | CORRECT |

Points checked: for incompatible p, p' a point u in p and p' never occurs, since p cap p' is nowhere dense in each old tree. A point u_a lies in p, p in J_a, iff
p is in g_a. M cap J = J_(M cap omega1), so all points outside M are chosen after all sealings in M.

### 2.2 `guides.md`

| Item | Verdict |
|---|---|
| Lemma on Borel choices | CORRECT AFTER REPAIR (R1, bookkeeping only) |
| Common list, statement (1), countable alphabet | CORRECT |
| Ultrafilter by CH with an operator Phi giving Borel limits | CORRECT |
| Unique pure answers and ranks for L_D; predensity in larger orders | CORRECT |
| Pure localization for L_D | CORRECT |
| Strong measure zero, dominating real, unsplit real | CORRECT |

*Borel choices.* This is the most delicate lemma of the note. I checked the induction: tuples with j vertices outside D reduce, by y -> d, to tuples with j - 1.
The auxiliary problem on the alphabet D has partitions of arity j - 1 < m. Its old requests have unbounded arity, which the statement allows. In the verification,
y is the largest outside vertex in the *new cells*. So every cell containing y was chosen with y as its last vertex, and one d respects all of them.

*(1).* Choose q with c_q beyond the threshold of the pattern at Y. For j < c_q equality holds by the choice of s_q(Y); for j >= c_q the answer is on L_j.
Count: at most const * m_j^(e/8) components on lists of width m_j^(e/4). Alphabets stay below e_(r+1)(m_j).

*Pure localization.* f(j) is the answer just after the first edge whose new letter i has b(i) > j. The parent is the starting stem or a stem whose last letter i' has b(i') <= j.
There are at most m_j^(e/4) such parents. The answer is the parent's or on the parent's list.

### 2.3 `supports.md`

| Item | Verdict |
|---|---|
| Preparation A: countably closed, aleph2-cc, projections, closed quotients | CORRECT |
| Closed presentation of the rest of A followed by T; no new countable sequences; old ccc orders stay ccc | CORRECT |
| T_0 x Z ccc for countable alphabets | CORRECT |
| Q_delta ccc | CORRECT |
| P_delta x Z ccc | CORRECT AFTER REPAIR (R2) |
| Pure truth is a Boolean homomorphism; composition; successors; uncountable cofinality | CORRECT |
| Countable cofinality | CORRECT |
| Lists along the iteration | CORRECT AFTER REPAIR (R3) |

*Limits of cofinality omega, in my words.* Fix the pattern h on [i, delta) and a countable maximal antichain A deciding b. Say that a state at the cut i_n has rank 0 if a member of
A has its prefix in G and its remaining pattern inside h. It has rank g + 1 if a pure condition on the next segment forces rank at most g. If a state has no
rank, a pure condition on the next segment forces "no rank" at the next cut, as pure truth respects complements. Put these pure conditions together, one segment
after the other. **Nothing is intersected infinitely often at one coordinate**, so no closure of the pure order is needed. The result p is a condition with pattern h.
It meets some a in A in a generic filter. The pattern of a is =* h, so from some cut on the state has rank 0. Contradiction. So all states have ranks. Following
decreasing ranks gives a pure condition deciding b.
The coherence of patterns replaces the usual completeness of the pure order. This is the central idea of the construction, and it is right.

*Chain condition.* A task at the cut i collects members of the antichain with the current tail pattern and pairwise incompatible prefixes, hence stops countably. Each
member differs from the final pattern at finitely many places, so it agrees above one of the cuts used.

*Lists.* L_(m,0) must be covering for the unit, not for one witness, since the earlier segments are already in use for other m. The text does this.

### 2.4 `extensions.md`

| Item | Verdict |
|---|---|
| Models M with a pattern t generic for T_0 | CORRECT |
| Membership in the generic is read coordinatewise; Borel readings | CORRECT AFTER REPAIR (R4) |
| Localization from induced genericity | CORRECT |
| Quotient lemma | CORRECT AFTER REPAIR (R5, order of proof) |
| Lift of D to the extension by C_n; (1) in the lift | CORRECT |
| Successor L_D: complete embeddings, induced generics | CORRECT |
| Successor L_D: extension property, section property | CORRECT |
| Limits: complete embeddings, induced generics, extension property | CORRECT |
| Limits: section property | CORRECT AFTER REPAIR (R6) |

*Successor.* For B in M[G_i] a Borel family of subsets of the alphabet, B(x) is in the lifted ultrafilter of the collapse iff Phi(B)(x) = 1 iff B(x) is in D. So the lifted
ultrafilter in N_i(x) is the trace of the actual D. By the ranks, a maximal antichain in N_i(x) stays predense in the actual L_D. So the actual branch is generic over N_i(x).
This is why adding a vertex later in the order does no harm.

*Limit.* Let p be an actual condition and A in M a maximal antichain. The patterns p and t are coherent, so there is a cut i in M above their discrepancies on M. The induced generic at i
has a rank for A computed in M. Its transition witness has the pattern t, so its interpretation can be intersected with p coordinate by coordinate. After finitely many steps rank 0 is
reached, and then the member of A itself is intersected with p. No condition of P needs to be generic for M beforehand, and all tuples x are treated
separately, below a condition depending on x. This is legitimate since the assertion is about each x in the final extension.

### 2.5 `README.md`, 2 power T and plain T

| Item | Verdict |
|---|---|
| Ground model with diamond and 2^aleph1 = aleph3; Souslin tree | CORRECT |
| Bookkeeping of speeds; appearance of reals at proper cuts | CORRECT |
| c = b = d = non(M) = s = aleph2, cov(M) = t = aleph1, 2^aleph1 = aleph3 | CORRECT |
| Failure of Borel's conjecture, no partition, no uncountable Q-set, tree survives | CORRECT (the last with R2) |
| Collapse to 2 plain T | CORRECT; LIBRARY `Forcing/PowerCollapse/Realised.lean` |

## 3. Repairs, in full

**R1 (Borel choices).** State what is retained. After the step for j, the auxiliary filter problem for (a, y) contains, for *all* patterns with at most j outside vertices whose last one is y
and with arbitrary constants from D, the request {d : c(z, y -> d) = c(z, y)}. After replacing y by d a cell may contain a new constant d and a last vertex y' < y.
The requests for (a, y') include it, because all constants of D are allowed. The number of new outside vertices in the cells drops at each replacement, so the process ends.
The test and its complement are applied to the statement "this meet of old requests and cells *with these labels* is positive"; the labels are unchanged by the replacement.

**R2 (P_delta x S).** "By the proof for T_0 x Z" is too brief. Argument: the initial forcing is trivial, so two conditions of P_delta whose patterns agree on the overlap are compatible,
by intersecting entries. So p -> pattern(p) maps incompatible conditions to incompatible ones, and (p, z) -> (pattern(p), z) does the same for the product with Z. As T_0 x Z is ccc,
so is P_delta x Z. This fails for Theta_(i,n) with n > 0, where it is not claimed. It needs countable guide alphabets, true for 2 power T.
Take Z = S. Then P forces S ccc.

**R3 (lists).** Two points. (a) K_(m-1) is a name at the cut i_(m-1). On the segment from i_(m-1) to i_m one imposes *together* f_m(k) = f_(m-1)(k) for k < K_(m-1), and f_m(k) in L_(m,m-1)(k)
for all k. This is a finite meet of matching witnesses once K_(m-1) is decided by the prefix. (b) For K_(m-1) <= k < K_m and all m' > m we have k < K_(m'-1), hence f_(m')(k) = f_m(k), hence f(k) = f_m(k). The
alphabets of the codes of lists grow by one exponential for each segment. So the induction hypothesis must be for all r at once; it is.

**R4 (coordinate tests).** The recursion that reads "r is in the generic" goes from names at a coordinate to conditions with smaller coordinates, with countably many successors each time. It is well founded since ordinals
decrease, so its rank is countable and the reading is Borel. At a limit, a condition p which passes all tests is in G: take q in G below p or incompatible with p. If incompatible, let j be a cut above the finitely many
discrepancies of the two guides. The restrictions to j are in G_j by induction, hence compatible, and the tails can be intersected. So p and q are compatible, a contradiction.

**R5 (order of proof).** To avoid a circle, prove at each cut in this order: (i) chain condition, pure truth, lists for all n; (ii) complete embeddings, using only (i) and earlier cuts; (iii) induced genericity;
(iv) the extension property; (v) section property and localization; (vi) quotient lemma; (vii) the choice of D and its lifts. The text of `extensions.md` places (vi) first.
The section property at a successor or limit uses only (iii), (iv) and the hitting sets of *earlier* cuts, so the order works.

**R6 (section property at limits).** Let F_i(x, y) = 1 say that a pure condition on [i, delta) with pattern t forces B(x, y). Let D_i be a countable hitting set for F_i in W_i, and D a countable set in W containing all D_i, for i in M.
Suppose p forces B(x, y) and "not B(x, d)" for all d in D outside x. Choose i in M above the discrepancies of p and t on M. If F_i(x, y) = 0 then, *because pure truth decides*, a pure condition with pattern t forces the negation, and it is compatible
with p; contradiction. So F_i(x, y) = 1, and there is d in D_i outside x with F_i(x, d) = 1. Its witness is compatible with p; contradiction. The text leaves out the first case, which is where pure decision is used.

## 4. If it is formalised: the list, in order

Exists = the header or statement is in the library and fits; Partly = a related result needs adaptation; New = I found nothing.

1. **Partly.** Ground model: CH, diamond on omega1, 2^aleph1 > aleph2, a Souslin tree. `Forcing/LargePower/Ground.lean` has CH, 2^aleph1 > aleph2 and a tree; diamond there is new. `Constructible/DiamondStat.lean`, `Axioms/Diamond.lean`.
   Alternative (GUESS): add J and U generically with countable conditions instead of using diamond.
2. **New.** The alphabets m_j, e_r and the class of widths. Pattern: `WidthClass` in `CreatureQSet/Class.lean`.
3. **New.** Definition of J, sealed families, the fusion which adds trees; ccc of J^l; the Sacks property; joint genericity of points outside M. Related fusion: `Forcing/Sacks/`.
4. **New.** Section property and localization of U as definitions *with Borel codes*, their proof in V, their persistence under countably closed forcing.
5. **New.** Lemma on Borel choices, then (1), then the ultrafilter with the operator Phi. Pattern for a CH construction: `CanjarQSet/Ultrafilter.lean`.
6. **Partly.** L_D as a poset, sigma-centred: `TowerQSet/Poset.lean` (one filter for all nodes, which suffices for cell 2). Unsplit real: `TowerQSet/Splitting.lean`.
7. **New.** Ranks and unique pure answers for L_D, predensity in extensions with a larger ultrafilter, pure localization, the dominating real, the capture of U.
8. **New.** Preparation A_delta; patterns T_D; the closed presentation; no new countable sequences and ccc of old orders. Countably closed forcing occurs in the library, but I found no ready general lemma on ccc times countably closed.
9. **New.** The iteration P_delta, Theta_(i,n) with coherent countable supports, as a *general* structure: abstract iterands with guides. Projections, sizes, CH at proper cuts.
   Usable parts: `Forcing/Iteration/` (names, mixing, supports). **`ProperIteration`, `AllPic` and `IsPicIn` do not apply**: this is not a countable-support iteration in their sense, and the proof does not go through properness.
10. **New.** Chain condition of the iteration; the product with a ccc order (R2). Usable: `CoherentTree/ProductChain.lean`.
11. **New.** Pure truth, the homomorphism lemma, ranks at limits of cofinality omega. This is the heart; do it first in the abstract setting of 9.
12. **New.** Lists along the iteration. Pattern: `CreatureQSet/ClassLimit.lean`, `ClassIterate.lean`.
13. **Partly.** Complete embeddings: definition and pullback of generics in `Forcing/Layer016.lean`. The embeddings Theta_(i,n) -> Theta_(i,n+k) at successors and limits are new.
14. **New.** Models M with a generic pattern t; coordinate tests; induced generics; extension property; section property; localization; quotient lemma; lifted ultrafilters. One simultaneous induction in the order of R5.
15. **Partly.** Bookkeeping for reals over a length omega2 iteration, c = aleph2.
16. **Partly.** Values: covering by lists (`Axioms/MeagreCovering.lean`), t = aleph1 (library rule from cov(M) = aleph1; `CreatureTower/Covering.lean`), no partition from d > aleph1, no Q-set from 2^aleph1 > c.
17. **Exists.** The plain row: `PowerCollapse/Realised.lean`.

`FilterMiller/Skeleton.lean` and `FilterLaver/` are not needed. FilterLaver is for a filter of a sequential family, not for an ultrafilter with (1).
Cheapest first test of the whole idea: items 9 and 11 for abstract iterands. Most expensive: 14, because of names for Borel codes in the vertices.

## 5. Not judged

* Steps with S or C_k as iterands, and guides on the algebra of additional vertices (used in the Q rows with S). I read them and saw no error, but did not check them line by line.
* `coding.md`, `labels.md`, `signs.md`, `polynomials.md`, `transfer.md`, `one-random.md`, `promises.md`, `towers.md`, `alignment.md`.
* A second reader of the core should attack first: the lemma on Borel choices, the closed presentation in `supports.md`, and the limit step of induced genericity.

Log (`date`): start 03:39:17, library check 03:43:43 - 03:44:44, end 03:46:10 (UTC, 23 December 2026).

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
