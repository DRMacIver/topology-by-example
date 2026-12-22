# Second referee report on menger-alpha.md

Scope: the repairs asked for in `menger-alpha-check.md`, section 6 with the proofs it uses, the [b] entries, and one attempt at 7.1.
Method: reading of the manuscript, the Lean sources and the papers named below. Nothing was built, linted or tested, and nothing was compared by script.
Notation: cells and rows as in section 6; V_alpha is the model after alpha stages; "ev. different" = eventually different.

## A. Errors and changes needed, first

**A1. 6.3, cell 6 power S: the reason is FALSE; the value (Al false) stands after repair.**
`RandomSouslin/Models.lean` adds kappa random reals, kappa a strong limit of cofinality aleph1, over a model of MA(aleph1) with c = aleph2. There c = kappa > aleph2 = b = d, so
"aleph2 random reals" and "cov(N) = c = b" are both wrong. Repair: cov(N) = kappa >= b, non(N) = aleph1 <= d and b = d. The second branch of 4.5 (cov(N) >= b, non(N) <= d, b = d) applies.
Its proof, checked: for each interval partition Q of a dominating family of size d group the k's into blocks and let B contain exactly ceil(|I_k|/(j+1)) points of I_k for k in block j. For an infinite A, a block with at least j/2
numbers k with I_k meeting A is missed with probability at most about e^(-1/2), independently, so B hits A almost surely. A nonnull set of such B for each Q gives an omega-hitting family of size max(d, non(N)) = b. Fewer than b
members are missed by a random selection from the sets I_{k_i}, where the k_i grow fast enough for all of them (possible below b), and one selection works for all since cov(N) >= b. Hence HS fails.
The two plain S/T and the power T entries are CORRECT as written (c = aleph2 = b = d = cov(N); a final forcing adding no omega-sequences changes nothing).

**A2. MA\* false in cell 6 power S and cell 9 power S: 2.7 does not apply (c > aleph2 in both). CORRECT AFTER REPAIR**, by this lemma.
*If V[G] adds lambda >= d(V) random reals r_i (i < lambda) with the measure algebra, MA\* fails in V[G].*
Proof. Let {d_xi : xi < d} in V dominate everywhere; it still does, as the algebra is omega^omega-bounding. Let e map lambda onto d. For a sequence a choose a countable S_a with a in V[G|S_a]. Let F(a) consist of the d_e(i), i in S_a, and the
finite modifications of h(n) = 2n. Given d, choose xi with d <= d_xi, i with e(i) = xi, and x = r_i. If i is in S_a, then b = d_xi defeats a. If not, x is random over V[G|S_a], so x and a_n disagree below 2n for almost all n; raise h
at the finitely many other n above d(n). This b defeats a.

**A3. The codes Z in section 6 are not all decisions in ZFC.** The heading "c = aleph2 off CH" is false for the realised rows 6 pS and 9 pS, and the rows themselves do not fix c. Outright decisions: b > aleph1 or cov(M) > aleph1 gives not MR;
d = aleph1 gives not MG, not MA\*, not Mp; t > aleph1 gives MG; s > aleph1 gives not SH; b = aleph1 gives not Al. Only with c = aleph2: Al false when s > aleph1; Mp false when b > aleph1 or cov(M) > aleph1.
Relabel these "Z if c = aleph2". In 6 pS, Mp fails since d = aleph2 = b <= r; in 9 pS, r >= cov(N) = c >= d, so Mp, MR and SH fail; 2.4 gives not MG in both.

**A4. MA\* entries "?" that are in fact FALSE: cells 6B QT, QS and 9 QT, QS.** Lemma (extends 2.7).
*Let c = aleph2 and let H be a function with finite values such that every aleph1 members of prod H(n) have a member of prod H(n) which is ev. different from all of them. Then MA\* fails.*
Proof. Code prod H into 2^omega so that x|(n+1) is coded by the first h(n) bits. List the sequences a_alpha and the functions d_delta. Let F(a_alpha) consist of max(d_delta, h), delta <= alpha, and the finite modifications of h.
Suppose d = d_delta works. Let a'_alpha(n) be the n-th value of the code a_{alpha,n} (any value if it is no code). Choose x ev. different from all a'_alpha, alpha < delta. For alpha < delta, x and a_{alpha,n} disagree below h(n) for almost all n, so a
finite modification of h defeats a_alpha. For alpha >= delta, max(d_delta, h) does.
In the creature and measured-creature models the generic branch lies in a product with finite factors fixed in the ground model, and a condition can lose one label at each node beyond a level (`IsCond.exists_thin` with
`BigAt.remove`; the same thinning as in 2.13). So branches added cofinally are ev. different from every member of the product in the earlier model. The narrow posets of cell 7 are not covered: their generic is a sequence of strings
with no ground bound for the lengths. Keep "?" for MA\* in 7 pS, lS, QT, QS.

**A5. SH in cell 9 QT, QS is "?" in the table and is FALSE**, by the same thinning for the unmeasured creatures and 2.13.

**A6. MG in cell 4 QT, QS is "?" in the table and is TRUE** (section C).

**A7. 2.11, big families: CORRECT AFTER REPAIR.** Replacing Z by Z' = {z in Z : z subset of A} is not enough. Thin the tree too, to the s in S with s minus stem inside A. This is a condition: for z in Z' the set x inside z
which continues s lies in A.

**A8. Plain rows got "the same, collapsed" need an argument, which the manuscript omits (GAP, filled here).** These rows (cells 2B, 4, 6B, 10, and others) add a <= aleph1-closed collapse, which may add new families of aleph2 reals. It adds no
omega1-sequence of reals.
(i) MR, and failures of MG, SH, MA\*, Al, persist: for the negative ones the witness is still a family of the kind required and every candidate of size aleph1 is old.
For the failure of MA\* take the same F; every d, x, a is old.
(ii) MG, SH, MA\*, Al, Mp true persist when proved by reflection. Take M of size aleph1, closed under omega-sequences, with the names in M and M cap omega2 = alpha of cofinality omega1. Inside V_alpha build an omega1-sequence of
conditions meeting the aleph1 dense sets of M[G_alpha], with countable initial segments there. A lower bound decides the trace of the family on V_alpha, and the trace is in V_alpha. The stage argument then runs as before. For SH only the
closure of V_alpha is needed. For Mp apply this to MG and MA\*. In rows where Lean proves the principle for the final model nothing is needed.

**A9. 7.1, attempt 2 asks for too much.** The missing statement is given with countable (or finite) sets Q. By A4 this fails for the Menger set 2^omega in any model with c = aleph2 and an H as in A4: let R(Q) be the set of x equal to a'(n) infinitely often,
where a' lists Q suitably. The right statement uses sigma-compact subsets; see section D.

## B. Verdict per item

| Item | Verdict |
|---|---|
| Repairs asked for by the first report | made: 2.9b, 2.11 (Laver), 4.3, 4.4, 4.5, 7.1, cell 5 plain S, Model 3, rules of section 5 |
| 2.9b, MA\* fails in 6b | CORRECT |
| 2.12, tame posets preserve small hitting | CORRECT (iteration, countable traces, tree-Hechler rank argument, avoiding posets, property (H), limits by `extension_limit`) |
| 6.1, Al true in all six rows of cell 5 | CORRECT; plain rows with a collapse use A8 |
| 6.4, Al true in 6B pT, lT, pS, lS | CORRECT (pT, lT in Lean; lS uses A8) |
| 2.13, thin branches | CORRECT; the point about right labels, which the author checked only in docstrings, is settled by `IsCond.exists_thin` and `BigAt.remove` |
| Al and SH false in 6B QT, QS | CORRECT (b = c = aleph2, 4.7) |
| Al and SH false in cells 11, 7 and four rows of 11P | CORRECT. Al false needs only b = aleph1 there; 2.13 is needed for SH. 11P pT, lT: SH false by cov(N) > aleph1 |
| 6.2, Al false in cell 5 pT, lT | CORRECT given Judah-Shelah; hypotheses match (below) |
| 6.4, Al false in 6B pT, lT | CORRECT given Judah-Shelah-Woodin; hypotheses match a quotation (below) |
| 6.3, Al false in cell 6 | pT, lT, lS CORRECT; pS CORRECT AFTER REPAIR (A1) |
| 4.4, 4.5 | CORRECT |
| 6.6, Mp true in cell 10 pT, lT | CORRECT (LEAN) |
| 6.6, Mp false in cell 10 lT | CORRECT given the Blass-Shelah theorem; extends to pT (below) |
| 2.11, grouping in the big-family models | CORRECT AFTER REPAIR (A7; lT and lS also A8) |
| 6.5, MR and SH in cells 9-12P | CORRECT, with A3 for 9 pS |
| MA\* false in 6 pS, 9 pS | CORRECT AFTER REPAIR (A2) |

**The Judah-Shelah citation.** Suslin forcing, J. Symb. Logic 53 (1988), 1188-1207: not read. Statement as quoted in arXiv 2007.13500 (read there): under CH, any finite-support iteration of Suslin ccc posets forces that the ground reals are splitting.
Hechler and random forcing are Suslin ccc, and the ground satisfies CH, so the hypotheses hold; 2^aleph1 plays no part, so the power row is covered. Bartoszynski, arXiv math/9905115 (read) proves the same type of result
in full, by absoluteness of Suslin forcing: Lemmas 2.7, 2.10 and 2.11 there, for iterations with Hechler forcing at limit stages, give a splitting family of size aleph1. If Hechler forcing is put at the limit stages, this proof covers the
model directly and no unread source is needed. It is the proof to formalise. The rest of 6.2 is right: b = d = c = cov(N) = aleph2, property K, and 2.4.

**The Judah-Shelah-Woodin citation.** The Borel conjecture, Ann. Pure Appl. Logic 50 (1990), 255-269: not read. As quoted in arXiv 2609.28669 (proof of its Theorem 2.9, read): adding any number of random reals by the measure algebra to the model of the Borel
conjecture preserves it, and the authors apply it to aleph2 random reals over the Laver model. This is exactly the use in 6.4 for 11. For 11a (same iteration, 2^aleph1 = aleph3 in the ground) the quotation does not say so; the proof is
about the iteration and should not see 2^aleph1, but this must be checked in the original. A route avoiding it: arXiv 1112.4424, Fact 2.4 and Remark 2.5 (read): a countable-support iteration alternating Laver and random forcing forces the Borel
conjecture and makes cov(N) large.
It gives cov(N) = aleph2 = b = d = c, so Al is false. It also supplies the step that 7.3 calls the gap for **6B pS, lS**: insert the tree poset R, which adds no reals and so preserves positive outer measure
at its stage. What remains is that Fact 2.4 needs all quotients to preserve outer measure, through R as well. This is a LEAD, not a value.

**The Blass-Shelah model (6.6).** With nu = aleph1, delta = aleph2 over GCH: r = u = b = aleph1 and d = aleph2 (Blass-Shelah, not read; quoted in arXiv 1903.03170, section 2.4, read). A finite-support iteration of length omega1 adds a
nonmeagre set of aleph1 Cohen reals, so non(M) = aleph1 and s <= non(M) = aleph1; cov(M) <= r = aleph1. So the model is in cell 10. c = 2^aleph1 = aleph2, a Cohen real adds a Souslin tree, sigma-centred posets keep it, and 2.4
excludes uncountable Q-sets: row lT.
Mp fails: M_xi, the reals of V(delta, xi), is Menger, because a continuous image is coded at a later stage and a later real is unbounded over that stage; the union of the aleph1 sets M_xi is not Menger; so add(Menger) = aleph1 < d and
Theorem 2.14 of 1903.03170 applies.
**Row pT too:** begin with CH and 2^aleph1 = aleph3. As far as I can see GCH serves only to compute cardinals: the ultrafilters are built in ZFC along the Cohen matrix, and d = aleph2 comes from the Cohen reals. I have not read the original construction, so this is a LEAD.

**Realised or lead.** In a Lean model: all entries of B on rows in `universe-combinations.yaml`. Forcing over a library ground, model not in the library: Al false in 5 pT, lT; Al false in 6B pT, lT; Mp false in 10 lT. These
count as realised only subject to the cited theorem. Leads: Al false in 6B pS, lS; Mp false in 10 pT.

## C. The entries marked [b]

Two facts decide them. `alternate A B` uses A at even stages, and every limit ordinal is even (`mem_evens_of_isLimitOrdinal`); `limitMix A B` uses A at limit stages. Q rows use a bookkeeping in which each small value occurs only cofinally
(`PartitionForcing/Hereditary.lean`, `exists_book`), so stationarity at cofinality omega1 is not provided.

| Rows | Construction | MG |
|---|---|---|
| 1 pS, lS | Mathias is the first argument of `limitMix` | TRUE |
| 2B pS, lS | Mathias at even stages | TRUE |
| 3 pS, lS | big families, first argument of `limitMix` | TRUE (with A7) |
| 4 pS, lS | big families at even stages | TRUE (with A7) |
| 6B pS, lS | Laver at even stages | TRUE |
| 10 pS, lS | Miller at even stages | TRUE |
| 6B, 10 QT, QS | cofinal only | TRUE after repair |
| 9 QT, QS | cofinal only | TRUE after repair |
| 4 QT, QS (marked ?) | cofinal only | TRUE after repair |
| 2B QT, QS (marked ?) | tower and coideal | not settled |

Plain S rows also use A8.

*Repair for the Q rows.* Take alpha of cofinality omega1 such that the traces of the aleph1 groupwise dense families on V_alpha are in V_alpha and groupwise dense there. Let beta >= alpha be the next stage with the Laver, Miller or good-family poset.
The iterands in [alpha, beta) are omega^omega-bounding: creature posets by `SplittingPoset.bounding`, the coding poset by its fusion (`CodeFusion`, finitely branching trees), and Souslin trees add no reals. So every interval partition
in V_beta is dominated by one in V_alpha. Given a condition in V_beta and a family, some member A in V_alpha contains infinitely many intervals of the partition attached to the condition. Thin the condition to A as in 2.11. For the good-family
poset attach intervals J_k containing a z in Z of norm at least k; then {z in Z : z subset of A} is good, and S is thinned as in A7. By genericity the new real is almost contained in a member of each of the aleph1 families.

*2B, Q rows.* The tower real of a later stage is not in reach: {Z : Z not in the ultrafilter-like filter of the tower} is groupwise dense and contains no member of the tower. Another real must be used, and I have none.

## D. Attempt at 7.1: do MR and MG imply Mp?

Not settled. What was obtained, with u = aleph1 < g = d = c = aleph2 and F an ultrafilter with a base {F_alpha : alpha < omega1}:

**D1. Aleph1 functions are bounded modulo F.** Otherwise some f_alpha exceeds each monotone b on a set of F, so on some F_beta, and b(n) <= f_alpha(min(F_beta minus n)). These aleph1 functions would dominate, against d = aleph2.

**D2. Lemma.** *Let X, Y be Menger, A a sigma-compact subset of X, and (U_n) covers of X x Y with U_n = {U^n_k : k}, increasing in k. There are b and a set R containing A, an intersection of aleph1 open sets, such that for (x,y) in
R x Y the set {n : (x,y) in U^n_b(n)} is in F.*
Proof. A x Y is Menger, so by Zdomskyy's Lemma 2.7 there is b with A x Y inside every O_alpha = union of the U^n_b(n), n in F_alpha. By the tube lemma and a decomposition of A into compact sets, G_alpha = {y : A x {y} inside O_alpha} is a G_delta set
containing Y. Cover Y by aleph1 compact subsets Z of G_alpha (Zdomskyy, Lemma 2.3, quoted there from his reference [21]). For each Z there is an open V containing A with V x Z inside O_alpha. Let R be the intersection of these aleph1 sets V.

**D3. Criterion.** *Suppose that for every assignment to the sigma-compact A inside X of sets R_A containing A, each an intersection of aleph1 open sets, aleph1 of the R_A cover X. Then X x Y is Menger for every Menger Y.*
Proof: take the R_A of D2, and bound the aleph1 functions b_A modulo F by D1.

**D4. Consequence.** *If X is Menger and has a sigma-compact subset A with |X minus U| <= aleph1 for each open U containing A, then X x Y is Menger for every Menger Y.* Indeed X minus R_A has size at most aleph1, and each {x} x Y gives
one more function. So the d-concentrated sets, the standard ZFC examples of Menger sets that are not sigma-compact, cannot refute Mp here. (Related: arXiv 2503.18615, section 6, read: under NCF d-unbounded sets are U-scales for every ultrafilter U.)

**D5. The route through MA\* looks closed: probably u < g does not give MA\*.** By A4, MA\* fails if c = aleph2 and some prod H has ev. different members over every aleph1 members. Neither MR nor MG visibly prevents this. Candidate: over CH, alternate Miller forcing
with trees in a fixed prod H all of whose nodes beyond some level have big sets of successors. MG follows as in C, and the branches refute MA\*. MR needs an ultrafilter of the ground preserved. Arbitrary P-points are not all preserved: put on
blocks of size 2^H(m) all halves of H(m) and take a P-point which contains all sets of relative density tending to 1, if there is one; the name "the n-th half contains x(m)" splits it.
So begin with a Ramsey ultrafilter and carry this property: *for each partition into finite blocks J_m and each map p on J_m into a fixed finite set K(m), K in V, some set of F has at most two values of p on each J_m.*
For one Miller step I checked in outline that a Ramsey ultrafilter keeps it. For the tree step and for limits I have no proof. So this is a LEAD: "MR and MG do not give MA\*".

**D6. Where the attempt stops.** The hypothesis of D3 for all Menger X is the missing statement. If it fails for X, build x_alpha in X outside the sets R_A for A in the alpha-th submodel; one needs a compact set inside X, chosen in the submodel, all of whose
submodel-coded neighbourhoods contain x_alpha. In the Miller model Laver's lemma gives a countable such set. In the candidate of D5 the new branches have no countable one, so a counterexample would be a Menger X containing aleph2 such branches
but no large compact set around them. I tried X = generic branches: a dense set argument lets the branch follow closed sets E_j disjoint from X up to arbitrary levels, which makes some continuous image dominating unless X meets every closed set
which carries a tree of fixed norm. I could not arrange this and keep X free of the compact sets.
Next step: decide D3 in the model of D5, or prove D3 under u < g with MA\* false.

## E. What to formalise first

1. The random-real lemma A2, the product lemma A4 (it contains 2.7), and the outright rules of A3: short, and they settle many cells.
2. 4.2-4.4 and 4.6-4.7 (Al <=> HS when b = c), then 4.5 with both branches. This gives Al false in cell 6 from existing models.
3. 2.13 with `IsCond.exists_thin`: SH and Al false in 6B QT, QS; SH and, with A4, MA\* false in 9 QT, QS.
4. 2.12 for the posets of cell 5: Al true in all six rows, by `one_of_two_of_smallHitting`.
5. 2.2 and 2.11: MG first in the S rows (all limit stages), then the Q rows by section C, then A8 for the plain rows.
6. New models, later: finite-support Hechler and random iteration with Bartoszynski's proof (Al false in cell 5); the Blass-Shelah model (Mp false in cell 10); random reals over the Laver model.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
