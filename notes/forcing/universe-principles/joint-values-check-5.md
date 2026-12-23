# Check of joint-values-1.md, sections 14 and 15

Second reader, not the author. READ = read in the file named; LEAN = compiled; HERE = argued here; MEMORY = not looked up.

## Errors first

1. **14.2 has a gap in its last step.** It is repaired below; the result stands.
2. 14.1 (2): the choice of the stage from which (1) is applied is not stated. One line repairs it.
3. 15.1 uses more hypotheses than it needs (no error).
4. 14.3 relies on "DP refutes K", for which I found no rule in the lists. It holds (below).

| Statement | Verdict |
|---|---|
| 14.1 LS => CD | **CORRECT**, and proved in Lean |
| 14.2 N and K fail with Dow's space | **AFTER REPAIR** (small) |
| 14.3 no recorded model decides K => N or K => L | not checked record by record; the implications it uses are correct |
| 14.4 K and L: no locally compact counterexample to N | **CORRECT** |
| 14.5 | a lead; not refereed |
| 15.1 no decreasing omega1-sequence of clopen sets | **CORRECT**; two hypotheses can go |
| 15.2 | a stop; nothing to check |

## 14.1

*Reading off.* With X empty, a pair (d, j) of L counts for row k exactly if d is the first place at which row k of Y is not empty. Row k of the diagonal of E is {k} for k in E and empty otherwise. So the result is {j : E meets c_j}, for all bounds gamma, delta above E.

*Step (3).* The closing-off function is right. If a >= d and i_a were in the support of E', then i_a = a_x for some x < d. The indices are different, so f(x) > a >= d, against closure of d under f. Only Y in d x d is read by firstDiffs, so E' may be used in place of Z. A set that is unbounded in d is in no compact subset of X_d, since finitely many basic sets of points below d are bounded below d. Step (1) then starts at b = d, where all i_a with a >= d are outside the support. For such a the set Y cut to d accumulates at a, so every uncountable Y has all points from some d on in its closure.

*Step (2), wording.* Let b be above E and above all a with i_a in the support of E. If E is in no compact subset of X_b, step (1) from b on gives an accumulation point. If it is in one, that compact set contains an accumulation point. For a sequence with infinite range, infinitely many points of the range in N(a,n) give indices i > k for each k.

*Not needed.* The pieces need not be infinitely many or nonempty, and the support of the diagonal of omega can be dropped. If X_a happens to be compact, the row of a is still a row of a system. The Lean proof does it in this way.

*Lean.* `lean/TopologyByExample/Wip/SupportedSplittingRule/`: `System.lean` (recursion for a rule; accumulation), `Construct.lean` (`SupportedSplitting.existsCompactDenseSystem`), `Rule.lean` (`UniversePrinciple.LS_imp_CD`, `LS_imp_not_N`, `LS_imp_not_K`). Axioms: propext, Classical.choice, Quot.sound. The comparison with Moore's Theorem 5.2 was not checked by me.

## 14.2

*Choice of the least g: right.* Take g least over all branches of the final model that have a counterexample. Work below a condition that forces the value of g. The nodes decided by uncountably many compatible conditions are at stages below g, so for the branch t in V_g the supremum is at most g. The counterexample found in V_g is still one in the final model, since "a_v not in K_u" is absolute. So the supremum for t is g by minimality.

*Gap.* E is in V_c for some c < g, and the text continues with "each later limit l with e(t|l) > c". Between the limit d of E and the first such l there may be limits l with e(t|l) <= c. There the permutation need not be generic over E, so E could become part of a compact set, and the induction would not start.

*Repair (HERE).* The cofinality of g is omega1, and the iteration is ccc with finite supports. So each a_u is decided at a stage c'(u) < g; more precisely the initial part (a_u : u < d) is in the model at the stage sup of c'(u), u < d, when the names are chosen in the ground model of the tail. The functions u -> c'(u) and l -> e(t|l) are both cofinal in g. So for club many limits d

    sup of c'(u) over u < d  =  sup of e(t|l) over l < d  <=  e(t|d),

and {a_u : u < d} is unbounded in d. For such d the set E = {a_u : u < d} is available at every limit l >= d of t. The induction starts at d, with no levels in between. The rest of the argument is as written.

*The other steps.* Closed sets of Y_z are countable or have countable complement. Hereditary separability follows: an uncountable left-separated subspace of a locally countable space can be thinned to an uncountable discrete one, and one half of it would have the other half in its closure up to countably many points. Perfect normality is as written. K fails since the point at infinity is not a G_delta: otherwise Y_z would be sigma-compact and countably compact, so compact.

This is relative to `property-B-5.md` 5.3 and to the paper of Dow cited there, which I did not read for this check.

## 14.3

CD => ~K and EG => ~K are in the rule lists (READ). For DP: `SplittingDiamond` gives a compact, hereditarily separable, non-sequential Hausdorff space (LEAN, `SplittingDiamondSpace.lean`). A compact perfectly normal space is first countable, so this space is not perfectly normal, and **DP => ~K** (HERE). I found no such rule in the lists; it can be added. I did not go through the records of all models with ~N.

## 14.4

The steps hold: a separable closed noncompact subspace Z of countable spread; if Z is hereditarily separable, its one-point compactification refutes K, for the reason given in 14.2; otherwise a left-separated S of type omega1 is hereditarily Lindelof by countable spread, so some compact C in Z contains uncountably many points of it. The increasing union of the E_a is closed because C is first countable. By L it is separable, so it is one of the E_a, a contradiction.

## 15.1

A shorter proof (HERE): the sets W_a minus W_(a+1) are nonempty, open and pairwise disjoint. One point from each gives an uncountable discrete subspace. So countable compactness, and the map into omega1 + 1, are not needed: *no space of countable spread has a strictly decreasing omega1-sequence of clopen sets.* The conclusion drawn for A => N is unchanged.

## Log (`date`, UTC, 23 December 2026)

Reading began 06:10:21; Lean built without warnings at 06:24:58; this file written at 06:25:33.

## Addition (06:28-06:36 UTC): two rules in Lean

`lean/TopologyByExample/Wip/SupportedSplittingRule2/`: `UniversePrinciple.DP_imp_not_K` and `UniverseRules.treeSplitting_imp_not_N` (ZFC, standard axioms).

*TreeSplitting => ~N (LEAN).* No least g and no club are needed. Let S be cohesive, x a branch, and Y the countable ordinals with the topology in which d stands for the branches that leave x at d. (1) If A is uncountable and uncountably many ordinals are outside its closure, let z_u leave x at an ordinal >= u outside cl A, and w_u leave x at a member of A that is >= u. Then z_u and w_u agree up to u, and no branch is w_v for uncountably many v. By the clause `earlier` some w_v is in the neighbourhood of z_u that misses the branches leaving x in A, a contradiction. So cl A is co-countable. (2) By the clause `separate`, a sequence in Y is infinitely often in one compact set, so Y is countably compact. The clause `later` is not used. So Y is a countably compact sub-Ostaszewski space, for every branch x.

This replaces the proof of 14.2 wherever TreeSplitting is known. For the general form 5.3 of `property-B-5.md` the repair above remains the argument, unless its lemmas 4.3 and 4.4 are read as the clause `earlier`; I did not check that.

15.1 gives no rule between the listed statements.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
