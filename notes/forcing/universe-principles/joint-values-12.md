# Joint values 12: does A imply B? Undecided; structure of a witness, and a plan with its stop

23 December 2026. Labels: PROVED HERE = one author, **no second reader**; LEAD = not proved. "B3" = `property-B-3.md`, "jv1", "jv3" = `joint-values-1.md`, `-3.md`. Not claimed to be new. No values: `values-joint-12.yaml` is empty.

## 0. Limits first
* **Undecided on both sides.** The search was stopped early, because the project is being wrapped up. The 30 minutes on each side were **not** reached and the sides were not timed separately (section 4). **Not ready for the list of open questions; no entry is proposed.**
* Section 1 collects necessary conditions on a witness. Section 2 records stops, section 3 a plan with unproved steps.

## 1. What a witness to A and ~B must look like
Let A hold and B fail. By B3 2.2 there is a T5 compactification K of the discrete omega in which no sequence of omega converges; then K has no nontrivial convergent sequence at all. For infinite b in omega let b' be its set of limit points.

**1.1 (PROVED HERE).** *Every infinite closed F in K has uncountable tightness, so contains a set P u {p} as in jv3, 1.4.*
Proof. Otherwise F is countably tight, so sequential by A. F is infinite and compact, so not discrete, and a nonclosed subset of F gives a nontrivial convergent sequence. QED (jv3, 1.5 has this for F = cl M, M a subset of the given sequence.)

**1.2 (PROVED HERE).** *Let g : P -> omega1 be the perfect map of jv3, 1.4 and a a limit of members of g[P]. Then g^{-1}(a) is infinite and contains b' for some infinite b in omega. Sets b_a chosen for different a are almost disjoint.*
Proof. Choose points x_n in P with g(x_n) strictly increasing to a. They form a discrete set, and all its limit points lie in g^{-1}(a). By B3 2.2(b) there is b with b' in this set of limits. b' is infinite, as no subsequence of b converges. Different fibres are disjoint, so b_a n b_c is finite. QED
So each infinite b in omega contains (apply this in cl b) an almost disjoint family of size aleph1, indexed by levels, and each of its members does so again.

**1.3 (PROVED HERE).** *p is the limit of an omega1-sequence in P (each neighbourhood contains all but countably many terms).* Take one point in each of uncountably many levels: a neighbourhood of p misses only a compact part of P, which lies below some level. QED

**1.4 (PROVED HERE).** *If (p_n) is a discrete sequence of such points at infinity, with sets P_n, then there are closed final parts T_n of P_n such that every limit point of a selection x_n in T_n is a limit point of (p_n).* Proof. Take V_n containing p_n as in B3 2.1, and T_n in V_n. QED *So infinitely many sets P_n can shrink to the limits of the p_n, and jv3 1.3, which needs one common map g, gives no contradiction.*

**1.5 (PROVED HERE).** *In a model with CH and 2^aleph1 > aleph1 no separable T5 compactum has uncountable tightness.* (2^aleph0 < 2^aleph1 gives J.) So in an iteration over CH with CH at the stages, the trace of K at a stage is never both T5 and of uncountable tightness: it becomes T5 again only through reals added later. **T5 cannot be carried as an invariant through the stages; what must be carried is that T5 can still be forced.** This answers one half of the question asked: "keep it T5" is impossible in this form.

## 2. Refuting side: where it stopped
* *Contradiction from many sets P_n:* stops at 1.4.
* *Contradiction inside one P.* Selections H_0, H_1 of points on successor levels have limits in common on a club of levels, since P is indecomposable. T5 only separates outside these common limits, so pressing down gives nothing.
* *Countably tight quotients.* A applies to every countably tight quotient of K; there each b has a subsequence which converges, so its limits in K lie in one fibre. **Stop:** nothing excludes that the first quotient of uncountable tightness appears at a limit of cofinality omega1.

## 3. Realising side: plan (LEAD) and exact stop
Start with a countably tight T5 space X of weight aleph1 as Dow's, in a ground model with CH and diamond. Iterate with countable supports: the posets T(X) of Dow and Eisworth (jv1, section 8), and for each separated pair (H,L) in X a poset which separates it. A holds as in jv1, 8.2, if the coding posets have what is used there. For ~B one wants to keep
 (CC) *for each countable D in X there is d < omega1 such that, if x|d is a limit of D|d, then the whole fibre over x|d is in cl D.*
(CC) excludes convergent sequences. A step which adds no new countable sets of points keeps it, and T(X) is of this kind. It is not proved for the coding posets or at limits.
*What is favourable.* For the generic P u {p} there is, for a club of d, only one point of X_d in trouble, namely p|d (by 1.3), as for the uniformising tower.
**Lemma (PROVED HERE).** *Suppose that each sequence (z_d), d in a stationary S, with z_d not in the closure of the earlier terms, has a stationary subsequence which converges to one point p. Let H be a subset of X and (N_d) a continuous chain of countable elementary submodels containing H, N_d n omega1 = d. Then for a club of d each h in H \ cl(H n N_d) has h|d = p|d for some p in N_d.*
Proof. Otherwise choose such h_d for d in a stationary set, without such a p. On a club h_c is in N_d for c < d, so h_d is not in the closure of the earlier ones. Let (h_d), d in S'', converge to p. For each coordinate x all but countably many d in S'' have h_d(x) = p(x); so for d in S'' and in a club, h_d|d = p|d and p is in N_d. Contradiction. QED
So under this hypothesis a pair (H,L) has only countably many points in trouble at each level.
**Exact stop.** In a fusion f_0, f_1, ... in N for the poset separating (H,L), f_n puts neighbourhoods V_n of points h_n of H into the open set, with h_n converging to p|d in X_d. At later levels the V_n are split, and may have limits over p|d which are not limits of (h_n). At such a point the limit of the f_n is not continuous, although the point need not be in cl H, so the limit is not a condition. B3 2.1 gives good V_n in the final space, but only at a level above d. For the uniformising tower this does not occur, because the fibre is not split again.
*Idea, not worked out:* let all later nodes over p|d split a sequence of clopen blocks converging to p|d only blockwise. It is not known whether such a space can have (CC). Also open: that the hypothesis of the Lemma, and (CC), pass T(X), the coding posets and limits.

## 4. Times (`date`, UTC)
| reading of the clock | what was done since the one before |
|---|---|
| 06:29:29 | start |
| 06:33:45 | reading; first attempts, both sides mixed |
| 06:38:24 | reading of B3, B4, jv1, j-and-t; sections 2 and 3, both sides mixed; stopped on request; writing begun |

`date` was not run at the borders of the approaches, so no side has a time of its own. No Lean build, no literature search.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
