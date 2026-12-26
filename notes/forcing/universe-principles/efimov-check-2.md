# Referee report on `efimov-space.md`

23 December 2026. Read: the text in full; in Lean `Wip/EfimovTree/{Refl, Refine, Sides, Principle}` (the last three in part), the definitions in `{Codes, Reduce, Nodes, Internal}`, `Forcing/IndependentSplitting/{Internal, Level, Claim}` (definitions), `LastModel` (statement and choice of data), `Theorems/IndependentSplitting/Traces.lean` (definitions), `Theorems/SplittingCompacta/Space.lean` (definitions). No build: every file of `Wip/EfimovTree` and `Forcing/IndependentSplitting` has a compiled file newer than its source, and none contains `sorry`. I did not check the axioms used.

## 0. Errors first
**No error found that affects the result. Sections 1, 3-7: CORRECT. (Refl) in section 2 says what the Lean statement says; (SC) says what the Lean proof gives, which is more than the Lean statement (point 4).** Small points, none of them a gap in the proof:
1. *Hypotheses of (Refl) not named.* `exists_isRefinement` assumes `IsNodeModel`. `IsBook.exists_isNodeModel` gives this from **CH in the ground model**. The status paragraph mentions CH and diamond for (SC) only. Both hold for the same iteration, so nothing is lost.
2. *Families.* In Lean D_u is a **countable** ordinal, and a countable gamma is a parameter also for lambda = omega1 (then without effect, take 0). The convention "all ordinals are countable" covers D_u; one word in section 2 would help.
3. *Stage.* In Lean the stage belongs to the set {z < b : x(z) = 1}, not to the pair with b, and the ordinal 0 counts as a limit. So nodes of different length may have the same stage. The remark at the end of 4.3 already allows this.
4. *Same data in both facts.* `IndependentSplittingIn` says only that **some** numbering e and **some** assignment g have the covering property. As a statement it does not say that these are the #_b and r_{x|b} of (Refl), so "This is `IndependentSplittingIn` for the pair (x, empty set)" is too short, and the bare principle cannot be combined with (Refl). The proof of `IsBook.independentSplittingIn` uses the right witnesses (section 2 below). In the same way the statement of `IsBook.exists_isNodeModel` is "there is I"; only its proof shows that I comes from `S.e`, so the mathematics is correct. The formalisation needs versions of both theorems that name the numbering and the reals.

## 1. (Refl) against `exists_isRefinement`
| Text | Lean | |
|---|---|---|
| lev, W_b, wrong side | `LevelAt`, `Sep`, `IsSides`, for the reals `realSet` | same: c = d, or d < c and (r_{x\|c}(lev_c(x,d)) = 1 not equivalent to x(c) = 1) |
| family: min(u,lambda) <= a_u; a_u <= gamma if lambda < omega1 | `IsFamily.form`, `bound`, `bound'` | same |
| drop, (d1), (d2) | `Drops`: q in x, q in delta, and one of the two clauses | same; computed from the truncated sets, which is right by the remark in brackets in section 2 |
| hypothesis with n, i | `Bad`, `Avoids`: no level m with n <= m has value i | same; for **all** pairs w < u of the family |
| 1: Drop_{A1}(u) <= H_u <= min(u,lambda) | `drops` (w and u both in A1), `below` | same |
| 2 | `avoids` | same |
| 3, good | `Splits` for the node (x_u\|b, b) and all of H_u: unbounded levels imply both values at arbitrarily high levels | same |
| 3, second case | `Covered hG φ x s b`: some w < u that is an index of **φ**, with st(x_u\|b) < st(x_w\|a_w) | same: w ranges over the index set A of the original family, not over A1 |
| range of b in 3 | b in a_u + 1, min(u,lambda) <= b | same |

The use in 4.3 matches this: the original family has index set T0, so w ranges over T0 and the bound is e_w = st(x_w|b_w) with a_w = b_w.

## 2. (SC) against `IndependentSplittingIn`
`Hits` and `IsTrace` are the text's definitions, with `h` = the pairs (c,n) with r_{x|c}(n) != x(c) (`IsBranchSet`). `StationaryCoveringIn` has the quantifiers "for each S there is F, for each beta there is T <= S", and `Covers` speaks of all traces. With r empty the level of the pair is that of x|c, since the empty set lives at every limit stage. In `LastModel` the witnesses are `S.e` and `dataGraph` for `S.d`, `S.c`; `exists_isNodeModel` takes the numbering from `S.e` and the same `S.d`, `S.c`. **So the numbers #_b and the reals r are the same in both facts.** This is seen in the proofs, not in the statement of `IndependentSplittingIn`.

## 3. Section 4
**1.3, 1.4: CORRECT.** In the step the level is larger than all #_b(c''), so d is in no W_{c''}, and the value x(b) keeps d out of W_b(x).

**4.1: CORRECT.** Fodor applies since xi_u < min(u,lambda) <= u. Drops computed in the smaller set T' are fewer, so (R) for T' gives the contradiction. W_c <= c+1 gives "thick".

**4.2, Case III: CORRECT.** For the stationary T restrict the frame to T; (A) and (R) pass to T. Case II is then available *in full* (Claim(omega2) for Case II, for the system Drop_T(u) and each gamma), because Cases I and II are proved before Case III and do not use it. The diagonal intersection takes gamma = b < u. So Drop_T(u) is good at all b with lambda <= b < u, thick at lambda by 4.1, and 1.4 with c = lambda, c' = u gives thick at u; Drop_T(u) <= lambda, as 1.4 wants. H_u contains it, and thickness goes to larger sets. That H_u may have elements in [lambda,u) does no harm: 1.4 is applied to H_u only from c = u on, and H_u <= u.

**4.3: CORRECT.** The induction, as a hostile reader:
* *Well-founded.* The claim is a statement about the ordinal e alone, for all T and all H-systems on T at once. In the proof for e it is used only at e_w = st(x_w|b_w), and b_w was chosen with e_w < e. "Smaller stage" gives no recursion along the family. Claim(0) is empty.
* *New sets, old branches.* The system (H'_u) on T1 is covered by "every H-system on T1": it contains Drop_{T1}(u) by 1, and lies in e_u. (R) is about T1 and the old x_u, D_u only. So no property of new branches is needed.
* *Independent check that the new sets are harmless:* if H is thick and good at b and H <= H' <= b, then H' is thick and good at b, because H already gives infinitely many levels with each value. So at thick nodes the claim for all H-systems follows from the claim for the systems Drop_T(u).
* *The diagonal intersection* is over w in T0, w < u: for each fixed w the exceptional set of u in T1 is nonstationary. Countably many w for each u; correct.
* *Admissible nodes.* Case I: b >= u. Case II: lambda <= b <= b_u <= gamma. Case III: b >= u, because the family is taken with omega1 and so min(u,omega1) = u. These are exactly the b in 3.
* *Drops in Case III.* All indices are > lambda. By (A) x_u and x_w part at some q < lambda < w, which is (d1) for both choices; (d2) needs x_u|w = x_w|w. So Drop is unchanged, and `Bad` holds since Drop_{T0}(u) <= Drop_T(u) <= H_u. Without (A) this would fail; it is really used here.
* *End.* Thick at e_u, good on [e_u, b_u), hence thick at b_u, so unbounded levels; good at b_u gives a level >= n with value i, against 2. Correct.

**Main Lemma and 4.4: CORRECT.** For lambda < omega1 the nodes in [lambda,u) come from Case II and those from u on from Case III. In 4.4, for c in F with c < q the branch agrees with x_u up to c, and for c >= q the condition is "q not in W_c".

## 4. Section 5
**5.1: CORRECT.** (R): the least indices of the values x_u|xi, xi < lambda, are countably many, and T is uncountable. **5.2: CORRECT;** in the case that is not thin the bound d is not needed. **5.3: CORRECT:** v = j(w) > lambda, so w_v and z_v agree below lambda, and j(w) < j(u).
**5.4 (i): CORRECT.** D_v exists from some b on by the hypothesis on w; (d1) cannot occur, since all members agree with x below their index; (d2) gives D_w < u. (R) holds at limits of T which are closed under D. **(ii): CORRECT.** 0 is removed from A so that D_w = 0 >= w is impossible. If (R) failed, Fodor and the countability of {z_u|(xi+1)} give a chain, that is, a branch x as in (i).
The cases are exhaustive: (E) is proved from {z_u|a} uncountable for some a, (i), (ii).

## 5. Sections 6 and 7
**6: CORRECT.** The members of V_n are >= D_n, so V_n n c nonempty gives D_n < c, and the least number is lev_c(x,D_n). So V_n is a trace. The order of choices is right: S and E first, then F from S, then n outside E and all E_eta (eta in F), then beta in V_n, then T. c in V_n means y_n is not in N(x,c); c = D_n is included.
**7: CORRECT.** In 7.4 (E) is used twice, for (z_u, w_u) and for (z_{g(u)}, y_u); both pairs agree below u, and in both the neighbourhoods avoid cl B. In 7.5 all F_z lie in one d, as (L) requires.
*Does it prove too much?* The space is a compact S-space with no convergent sequences, so it cannot exist under MA(aleph1) or PFA. No conflict: (Refl) and (SC) are facts about one iteration, and I see no step that uses only ZFC in their place.

## 6. For the formalisation
* Prove Claim(e) by strong induction on e with T and (H_u) universally quantified *inside* the induction.
* State 1.4 for an arbitrary H <= c. It is used for Drop_T(u) (from lambda) and for H'_u (from e_u).
* All families must be members of the last model: b_u, (n_u, i_u), and the sets H_u are chosen by definable choice there. The stage as a function of (u,b) must be definable in the model (`definable_hasLevel`).
* State `IsBook.independentSplittingIn` for `S.e` and the named `dataGraph`, and `IsBook.exists_isNodeModel` for the numbering I obtained from `S.e` (point 4 of section 0).
* `Principle.lean` has the clauses `earlier`, `later`, `separate` in the form of (E), (L), (P).

The values ~A, ~B, ~K in a row follow once this is compiled; until then they are a checked draft. Which row the last model has was not part of this reading.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
