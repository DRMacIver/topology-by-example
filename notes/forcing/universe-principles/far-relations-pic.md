# The pic for the joint poset of far relations: my own attempt

Labels: PROVED HERE, READ (where), GUESS. Notation of `property-B-proof-side-6.md` ("side-6"), 2.2 and 2.5, and of `weak-diamond-more.md`, 6.3 ("6.3").

## 0. State, limits first
**My method did not give the pic.** It stopped at 2 below. The question was then settled by the other author, side-6, 9.2; my reading of that proof is `property-B-check-16.md`. His proof has the same frame as 6.3 (cells of targets from N, thinned for the two sides in turn). It has one idea more, which is exactly what I lacked (section 3). So my method is not simpler. This file only records the attempt.

## 1. What carries over from 6.3 (03:50:12 to about 03:54)
Take limits z_k < d increasing to d = N n omega1. A target is a set O_k with points of K_0 n N in it which contain b_v for all v < z_k. h fixes K_0 n N pointwise, and reals of N. Lemma 3 of NB, used in N for one point y and the countable family (b_v), v < z_k, replaces the countable pi-base of a closed set. So targets can be thinned for R_J and R_{h(J)} in turn. No closed set has to be separable, and no ultrafilter along the iteration is needed.

## 2. The stop: uniform bounds
For a promise (W_a) and uncountably many a one gets: for almost all k there is g_a(k) < z_k such that all points of the k-th target above level g_a(k) contain W_a. In 6.3 one function g bounds uncountably many g_a, by (q3), that is b > aleph1.
* In cells 3, 4, 7-12P b = aleph1, so an uncountable family (g_a) may have no uncountable bounded part.
* For b > aleph1 the reflection of (q3) also fails here. In 6.4 the space has weight aleph1, so there are aleph1 functions. A far relation of the last model has c = aleph2 sets W, and at a stage with CH the aleph1 functions g_W, W in V_a, are not bounded in V_a. Relations of weight aleph1 are not enough either: if s > aleph1, a compactum of weight aleph1 is sequentially compact, so such a relation is not splitting.
So with (q3) I get none of the rows by this method.
*Attempt without (q3):* choose pairs of levels c_k < z_k in advance, and thin so that the whole target above c_k is in W_a. This fails if, for decreasing choices of the levels, the sets L of cluster points are each nowhere dense in the one before. For scattered compacta the Cantor-Bendixson rank excludes this; in general I did not decide it.

## 3. What was missing
Side-6, 9.2 measures the level of a point y by the length omega^r which is still left above it, with the *same* r for all k >= r. So only countably many levels M_1 > M_2 > ... occur, instead of functions of k, and Lemma 3 of NB, applied with "meets every M_m" in place of "infinite on S", gives one m for uncountably many a. The free sequence comes from the same recursion. No bound on functions is used.
GUESS, not tried: the same device may remove (q3) from 6.3. This would not by itself give K in rows with b = aleph1 (there K is false in ZFC), since 6.4 uses b > aleph1 a second time.

## 4. Literature
Eisworth and Nyikos (Trans. Amer. Math. Soc. 357 (2005)), READ in part: in the first countable case (their 7.4, 7.5) one sequence of points of N_0 converges on each of the finitely many sides, and a countable neighbourhood base at the limit gives the bound. This does not apply to far relations. Eisworth, Topology Appl. 153 (2006): not read, the publisher refuses the download.

Times (`date`, 23 December 2026, UTC): start 03:50:12; change of task received before 04:02:23; file written Wed Dec 23 04:07:56 UTC 2026. So at most 12 minutes on the question, not 30; stopped by the change of task.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
