# Referee report on `perfect-normality-14.md`, 11.1-11.4 (cell 9, plain S and power S, with L false), and an addendum on (PN)

Read for this: 14, sections 8, 9, 11.1-11.4; part 9, sections 2-5; `perfect-normality-check-21.md`; `notes/forcing/universe-combinations.md` (removing Q-sets, restricted axiom, random reals, cell 3 with a Q-set); in the library the *statements* of `HasUniformFamilies`, `thresholdPoset_hasUniformFamilies`, `Adm`, and module headers. `perfect-normality-check-20.md` only by its verdicts. No build. MEMORY = not looked up.

## 0. Errors and omissions first
1. **11.4, SH: Theta may have a generic set A that is countable.** The ccc gives only one condition s_0 forcing A uncountable, and a point a in a condition can block all far points above it. *Repair:* iterate Theta below such an s_0 (the library's poset has this parameter). 11.2 and 11.3 are not affected.
2. **11.1, case 1:** "so {h_c>1/2} has measure bounded below" does not follow from the integral of h_c being >= eps_0-O(rho) alone, if eps_0 < 1/2. *Repair:* h_c vanishes off [y_c≠∞], which has measure <= eps_0+2rho. As 0<=h_c<=1, the measure of {h_c>1/2} is >= eps_0-O(rho).
3. **11.3** needs the strong form of (Psi), "for infinitely many k", since p_e speaks of k beyond a given step. That is the form proved and preserved in check 21, section 2.
4. **11.4, no uncountable Q-set, plain row:** the "first method of the notes" is right; it is written out in check 21, section 5.

**Result. 11.1, 11.2, 11.3: CORRECT (after 2 and 3). 11.4: CORRECT AFTER REPAIR (1). L fails in cell 9, plain S and power S.**

## 1. 11.1, case 2, the main point of the attack
* *Discrepancy.* rho(V) is a supremum of L1-distances of partitions, so it decreases with V. If case 1 fails for one rho, some V_0 has rho(V) >= rho for all V inside V_0. The two cases are exhaustive.
* *The two boxes.* Inside the first part of V_c there are U_1, U_2 with distance >= rho_0 at a level ĉ. Whatever the second part decides at ĉ, its distance from one of them is >= rho_0/2 up to eta. The two parts stay separated in every coordinate below e+w (T5), so the 2m restrictions are distinct and (O^{2m}) applies.
* *Order of c and c'.* o_c→o_{c'} may hold with c' the smaller index. This is harmless: the conclusion "V^i_c meets V^i_{c'} for i=1,2" is symmetric, and one names the smaller index c. Only ĉ(c)<c' is used, by thinning.
* *Same decision.* The common parts for i=1,2 lie in V_{c'}, which decided the partition of level c' before it was divided. The node of level ĉ below a given node of level c' is an event of V', hence the partition of level ĉ is a fixed function G of that of level c', with error at most 3eta from each side. So the distance is <= about 6eta = 0.06 rho_0 < rho_0/3. Contradiction. CORRECT.
* *Case 1:* the ultrafilter and the names y_c are in V'. "Comparable" for c<c' means y_c below y_{c'}. h_c+h_{c''}<=1 where y_c, y_{c''} are incomparable, as predecessors form a chain. Uncountably many events of measure >= delta: with positive probability uncountably many occur. The chain is then in V'[r], where the tree has none. CORRECT.
* *Attempts at a counterexample.* Order reversed (r first): then 9, 4.1 over V'[r] suffices. S=T, or trees made from r and T: only (O^{2m}) for V' and events of V' are used, so they are covered. The unbounded real added by w does no harm, since no bounding is used.

## 2. 11.2 and 11.3
* *(a)* For beta fixed and alpha large, comparable means a_i^beta below a_j^alpha. Averages give i,j and uncountably many beta with h_beta >= eps'/(2n²) on a set of measure >= eps'/(2n²). Pairwise incomparable points have sum of h at most 1, hence at most 2n²/eps' of them. By 9, 4.2 the tree would have an uncountable branch, against 11.1. This is over V'[w] with its own measure algebra, as 11.1 is stated. CORRECT.
* *(b)* The probabilities are those of V', so the k-set found in V'[w] is one of V'; its boxes have a common part, (T7) gives a tuple of T in it, and that tuple is good. The rest is 9, 4.3. The second moment was read in check 21. A set of cross pairs of probability less than the slack leaves all thresholds valid. CORRECT.
* *The library's lemma is what 11.3 needs.* `HasUniformFamilies`: for a countable set C of conditions and a family q_xi there are an uncountable K and one condition r such that each z in C compatible with r is compatible with q_xi for all xi in K. Conditions there: finite sequences of (point, rational t), t >= 1/2, with probability more than t (relative to p_0) that no point of the set is related to the given one. That is Theta. Its hypotheses are a ccc poset with a measure representation and a forced Souslin relation. READ (statement).
* With this r, y(z) = the least value forced by a member of C compatible with r is defined (r has extensions deciding the value, and C contains an antichain maximal for it). Some e in K escapes y beyond the step k; the member giving y(z_k) is compatible with p_e. Contradiction. CORRECT.

## 3. 11.4
* *Names.* A Souslin tree of the last model depends on aleph1 coordinates. Its name has aleph1 Borel codes and is in some V_g. A condition forcing it Souslin over M forces it Souslin over V_g, since r is random over V_g and an uncountable chain or antichain would stay. There are aleph2 names. After repair 1, A is uncountable, and "above no other member of A" has probability >= 1/2 by continuity from finite subsets. Uncountably many such a form an antichain. CORRECT.
* *K:* (O^<w) by property K, (Psi) by bounding, both for measure algebras of any size; 8.3 then gives HL. Not separable: bounded supports. SH is not used, so there is no circle.

| Letter | Reason |
|---|---|
| ~BN; ~X plain, X power | c=aleph2=2^aleph1; or c=lambda=aleph_{omega_1}, of cofinality omega1, so 2^aleph1 > c |
| D, ~C | s <= non(N) = aleph1 by the first aleph1 random reals; t <= s |
| ~Hu, ~Co | aleph1 Cohen reals stay unbounded: 8.4 and 11.3 with n in place of k; measure algebras are bounding |
| Me | d=aleph2 in M by the Cohen stages; kept by bounding |
| ~R | cov(M) <= non(N) = aleph1 |
| M | non(M) >= cov(N) > aleph1 |
| E | plain: check 21, section 5; power: a Q-set of size aleph1 gives 2^aleph1=c |
| ~Z | sets of size aleph1 in M have strong measure zero (cov(M)>aleph1 there) and keep it |
| ~Pa | rule Pa => ~Me |
| O | above |

The rules leave L undetermined in both rows, and ~L is consistent, at lean, checked and paper. Two entries added, `checked: true`.

## 4. Addendum: what (PN) of `perfect-normality-16.md` gives further (MINE, no second reader, and it depends on part 16, which is being read)
**4.1 Cell 3, Q S, with L false: YES (PROVED HERE, relative to part 16).** Take the library's iteration `CanjarQSet` over V' of 9, 3.1: aleph1 Cohen reals, Q-set posets for subsets of the reals X of V', countable posets, Mathias-Prikry posets of ultrafilters. All are sigma-centred (header of `Model.lean`), so (PN) is kept (16, 1.3-1.4). Use Kill(S) of 16, 3.4 for the Souslin trees; (PN) is kept. *b=aleph1:* the increasing family B must stay "unbounded with labels". Kill(S) has countable traces. For a name D of a code and a trace t let D_t be the set of members which some r in t forces into D. If p forces the relation at the label y to be total, D_t is total at y for the trace t of p. One index of B serves all labels for D_t, and, B being increasing, one index serves all of the countably many traces. If p forced this member to be below the relation at y from m on, a pair (n,v) of D_t at y with n>=m and v below that member would be forced by some r compatible with p: contradiction. The other values are as in the library. The rules allow ~L there. The proof does not need the sketch 14, 11.6.
**4.2 Cell 8, Q S:** nothing to do. non(M)=aleph1, so L is false in every such universe (rule; 14, 9.1).
**4.3 Plain rows of cells 1 and 5 (and 3): NOT settled.** L is not the difficulty, (PN) holds for all iterands used; the difficulty is "no uncountable Q-set".
* *Invariant 8.6(A)* (no closed C with C∩X uncountable and inside A). For Hechler forcing the points not excluded with one stem s form a closed set, but it may contain points outside A which are excluded only after a further value (rank 1). A proof by ranks replaces closed sets by analytic ones, and the next step by more complicated ones. *Point of failure.*
* *Definability* (second method of the notes): Kill(S) is not definable without the tree S.
* *Force at the end with a coherent Souslin tree S_0.* A sigma-closed poset keeps (O^m) (as 9, 2.3, one condition), so one can arrange that S_0 itself has (PN), and P x S_0 has it for sigma-centred iterands. The trees to be killed are now S_0-names, and they must be killed by a poset of V[P]. *Missing statement:* the dichotomy 16, 3.2 for finitely many branches of S_0 at once, in particular case (A), where one adds a branch.
**4.4 Measure algebras keep (PN) (PROVED HERE).** Let P have (PN), and p_i force b_i to be in a measure algebra (any size) of V'[P], of measure >= eps. In a nice V'' take J' and an ultrafilter W containing p_i for i in J'. For finite F in J' let nu(F) be the W-limit of the measures of the meet of b_i, i in F. This is a finitely additive measure on the clopen subsets of 2^{J'}, so it extends to a Radon measure. Its measure algebra over V'' has property K and is bounding, so the extension is nice; there uncountably many b_i are in the generic filter. A finite set F of these has nu(F)>0, so for some rational q>0 "the meet has measure >q" is in W, and it meets all p_i. That gives a lower bound. QED So K stays HL also after many random reals over the models of part 16. LEAD: cell 6 (not Borel), plain S and power S, where the script has L open; missing is the version of Theta with (PN).

Entries were made only for the two rows of section 3; none for section 4.

Times (`date`, UTC, 23 December 2026): 04:15:33 - 04:20:08; section 4 was not timed separately.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
