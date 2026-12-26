# Second reading of Lemma M (`property-B-check-31.md`, 1.1) and of HS and T5 (`property-B-check-25.md`, section 4)

[C25], [C26], [C30], [C31] = `property-B-check-25.md`, `-26`, `-30`, `-31`; [12] = `property-B-12.md`. Read for this: [C31] 1.1, 1.2; [C26] 4.1-4.4; [C30] 2; [12] 11, 20, 26 and section 2; [C25] 4. Lean and literature: none. I am not the author of any of these. The other parts of the row (positivity 4.2, the tree, the partition) I did not judge.

**Result.** Lemma M is CORRECT; three small additions below. HS and T5 are CORRECT, given the splitting theorem [12] 20.4. The entry `measured-supports-11P-Q-T` can stay, as far as these two items go.

## 1. Additions to Lemma M (none changes the argument)
1. *The convention "constant from c' on, with value 0 or 1" needs a reason at limits.* An error process for "t is not in G", supp t bounded by c', is 1 - pi up to c' and then the indicator of the failure. Clause (iii) at a limit c' asks: if t is not in G_{c'}, the earlier values of pi must tend to 0. So put pi = 0 from the first stage c at which t|c is not in G_c. There is one: if some r forced t|c into G_c for all c < c' and t not into G_{c'}, then r|c forces r(c) below t(c) for all c, so r is below t. With this change (i)-(iii) hold, and the start is not worse. For a reading with finitely many values take c' above all supports; it is an ordinal of the model over which one works.
2. *Strictness.* In the uncountable case choose also t'' with t' < t'' < s_b - e_b, and apply M for t''. Then s_{c'} >= t'' > t' contradicts s_{c'} <= t'. In the case of cofinality omega the loss w and the sum of the e_c must together be below s_b - t.
3. *s - e is a process for the condition p itself,* not only for full random parts: the integral of e_{c+1} over p(c) is at most that over the whole space, so at most e_c. Used without comment.

## 2. Points attacked in Lemma M
* *Circularity.* Order for cofinality omega: S' and M below a, then 2.2 for s on [b,a), trimming, M at a, S(a). For uncountable cofinality: S(a), whose proof trims only at a* < a (cofinality omega), then M at a. S' on a piece [a_n,a_{n+1}) uses S for the stage a_{n+1} < a, also when that stage has uncountable cofinality. In the induction for 2.2, M is applied to [c*,c_2] with c_2 < a. No circle.
* *Successors.* If s_{d+1} < t almost everywhere on p(d), the integral would be at most t < t'. The extension is a condition, as no limit clause occurs. Right.
* *The gap in 2.2.* If c_2 in N has uncountable cofinality, a condition r at c* that decides s_{c_2} < t < s_{c*} would contradict M on [c*,c_2]. The value is known at c*, since conditions in N n P_{c_2} have their supports below c*. Right. No change is needed if c_2 is a successor or has cofinality omega, since then N n c_2 is cofinal in c_2, or c_2 - 1 is in N.
* *The new process changes only at N and its limits,* so trimming acts at countably many random stages; elsewhere p has full measure, as supp p is contained in N. The result has countable support. Right.
* *Half drops* (error 4 of [C31]). At a limit c: pi_c - tau_c >= e_c/2, and after the step again >= e_c/2, as the set kept has measure at most 1 and only negative terms are dropped. Right.
* *Uncountable cofinality.* limsup s_c <= s_a < t gives a stage g with s_c <= t' from g on. The reading of g may depend on the random reals, but has finitely many values; the extension given by M for [b,c'] keeps the coding part f', and its support stays below c'. It has p's later part trivial, so it extends p. Right.
* *"Failure certain at c implies error 1 at c":* apply M to 1 - e between c and the stage from which e is constant. Right; this is used in 2.2 for w, always below a.

## 3. HS and T5 ([C25] 4.1, 4.2): CORRECT, given 20.4
* *HS.* y_u is outside N[G] for u >= d = N[G] n omega1, since the y_u are different. Its first restriction w outside N[G] has limit height at most d. A basic O about w is given by finitely many nodes of N[G], and the side of y_u at such a node depends on w only. {v : y_v in O} is in N[G] and has a member >= d; so it is uncountable and has infinitely many members below d. 20.4 for D = {y_v : v < d} gives y_u in cl D. D is not in N[G]; the tasks allow this ([C26] 2.1, last point).
* *Reflection.* The points y_u and witnessing neighbourhoods use aleph1 many nodes, so they appear before omega2.
* *T5.* pi is well defined on all of X, also on points of N[G]: a point x of N[G] has x|b in N[G] for b < d and x|d outside. So pi is injective on X n N[G], as Delta(x,y) < d for different x, y there. The two cases of the claim are complete ("limit" means that each neighbourhood contains infinitely many points of the set; Omega is metrizable). At the end c = e lies in C and E, but separated sets are disjoint. The symmetric claim is needed and has the same proof. Disjoint open sets in Omega pull back.
* *All points of the last model are covered.* H and L may contain points that appear after the stage at which C and E appear. 20.4 speaks of every node above w, at whatever stage it appears (its last case), so CC(C), CC(E) hold for them too. This should be said in 4.2.
* *No convergent sequence.* Choose N with D in N[G]; pi[D] is infinite, and the fibre of a limit w has more than one point, all in cl D. If D converged to x, all but finitely many of its points would be near x, and cl D would add only x. Contradiction. With HS (so countable tightness) and T5, A and B fail as defined in `universe-properties.yaml`.

## 4. Table
With the values files of `` the entry gives no contradiction at levels checked and paper; it decides all exact properties, and it lies in exactly one row.

Clock (`date`, UTC, 23 December 2026): 06:17:27-06:21:23, shared with `perfect-normality-check-34.md`; the writing came after.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
