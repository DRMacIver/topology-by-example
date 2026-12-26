# Joint values 7: Al with L, and Al with V
23 December 2026. Stopped early at the coordinator's request, because the project is being wrapped up. Labels as in BRIEF.md. No second reader; no literature search was made for this part.

## 0. Result
**Undecided, both.** No value and no rule is claimed (`values-joint-7.yaml` is empty). Only one of the four blocks was worked on.

| block | state |
|---|---|
| Al with L, realise | one approach, stops at 1.4 |
| Al => ~L, refute | not started |
| Al with V, realise | not started |
| Al => ~V, refute | not started |

So the 30 minutes per side were **not** reached, and there are no entries for the open list. The earlier attempts are in `joint-values-2.md`, section 7.

## 1. Al with L: destroying compact L-spaces by posets with property (H)
*Plan.* Start over CH with 2^{aleph1}=aleph2. Iterate with countable supports, length w2: Laver forcing, and for each compact L-space of an intermediate model a poset which destroys it. If all posets have property (H) of `menger-alpha.md` 2.12, then SH and b>aleph1 hold at the end, so Al holds; and L holds by the bookkeeping of `perfect-normality-12.md` 1.5.

**1.1 Setting** (12, 1.1). K compact, x_d in K for d<w1, E_d=cl{x_e : e<d}, U_d open, x_d in U_d, cl U_d disjoint from E_d, K the union of the E_d. R(z)={d : z in cl U_d}. If z is in E_c then R(z) is a subset of c.

**1.2 Lemma (PROVED HERE).** *Let E be a family of finite subsets of w1 with members above every c<w1, and n>=1. There is a finite E' in E such that for all z_1,...,z_n in K some rho in E' is disjoint from R(z_1) u ... u R(z_n).*
Proof. For finite E' let C(E') be the set of z in K^n for which each rho in E' meets R(z_1) u ... u R(z_n). It is closed, since rho meets this union iff some z_i lies in the union of the cl U_d, d in rho. If the lemma fails, all C(E') are nonempty. They are directed downwards, so by compactness one z is in all of them. Take c with z_1,...,z_n in E_c. A member of E above c is disjoint from all R(z_i). Contradiction. QED

*Use.* In 12, 1.4 clause (Q) seems to be used only through "any n traces together miss some rho_i" (this is what 12 states and what check 13, 3.3 says). If so, Q_K serves for every K, and case (M) with its measure algebra is not needed. I have not reread `perfect-normality-9.md` section 5 for this, so it is a remark, not a claim.

**1.3 Why 12 does not give Al as it stands.** Measure algebras add random reals; used cofinally often they give cov(N)=c, and SH implies cov(N)=aleph1. By 1.2 they may be avoidable. But Q_K is a finitely branching tree poset with norms, and (H) appears to fail for it, for the reason in `menger-alpha.md` 2.13: take B with few nodes on each level which still hits every infinite set of N; norms do not allow a condition to stay in B infinitely often. (GUESS, not written out.)

**1.4 Infinite branching, and the point of failure.** Replace norms by: at each node above the stem, for each finite union B of traces and each finite a in w, infinitely many successors give no new point of B a value in a. Filling, pure decision and fusion seem to go through with 1.2 (sketched in thought only; a LEAD). *(H) fails for this poset as defined, in the following case.* Let the successors of a node add single points e_i, i<w, let A_c be the set of the i for which e_i is chosen and gets the value c (suppose each A_c is infinite), and let B hit every infinite set of N with B contained in {i : e_i in R(x_d)} for some d>=N n w1. If every A_c meets B, each value c is taken by some e_i in R(x_d), so no value is left for x_d. So a point x_d must be allowed to be dropped, and only uncountably many need to survive.
*Case (M) of 12, 1.2* looks better. With a measure nu on K, nu(E_c)=0 for all c, and x_d avoiding the null sets listed so far, a sequence of sets W_i whose characteristic functions converge weakly to h has this property: for each infinite B, almost every z with h(z)<1 is outside W_i for infinitely many i in B. (For if W_i contains Y for almost all i in B, then h=1 almost everywhere on Y.) This suggests a poset which keeps almost every point. LEAD, no poset was defined.
***Stops at:*** case (Q), where no measure lives outside all E_c. There I have no sigma-ideal on K for which some sequence rho_i in E satisfies: for each B hitting N, the set of z whose trace meets rho_i for almost all i in B is in the ideal. The version with meagre sets fails if a nonempty open set lies in W_{rho_i} for all i in an infinite B, and reservoirs of allowed points which shrink add reals that may themselves violate (H).

## 2. The other three blocks
Not started. The next steps known are those of `joint-values-2.md` 7.2 and 7.3.

## 3. Times (`date`)
| what | start | end |
|---|---|---|
| reading for this task, first part | 06:28:01 | not logged |
| reading, second part | 06:29:45 | 06:34:11 |
| reading of the last sources, then approach 1 (Al with L, realise), not separated | 06:34:11 | see below |

The closing `date` I had planned after approach 1 did not run, because the message to stop came first. The `date` run directly after that message is the upper bound: 06:40:33, so at most 6 min 22 s for reading and approach together.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
