# Tr in cell 9 with an uncountable Q-set

This is an analysis on paper with no second reader; the parts in Lean are named at the end.

## Which coding poset
- One-sided coding Z_Y and BoundedQSet coding: NO. After an unbounded real Z_Y adds a Cohen real, so cov(M) > aleph1.
  By-product: Z_Y over a tower whose gap functions are only unbounded (every countable N works) keeps rows and intervals;
  it should serve 7 Q and, if non(M) = aleph1 is kept, 8 Q.
- Library poset (CreatureModel, two-sided): (E) fails; and it needs localization of the stage over the ground model.
- Localization and Catching exclude each other (bounds closed under 2^n, widths P^(1/i)): ties between places give
  uncountably many partial injections. Random reals and splitting trees do not localize. So no catching iterand can be
  mixed with posets whose definition needs localization.
- RandomGuess/CodePoset needs Catching of the ground model, i.e. non(M) = aleph1: NO.
- So: one-sided label trees Q(T, Y) with (R1*), relative to good models. This poset is called L_Y below.

## Goodness
Numbers w(j), P(j). Tower K^d (d < omega1), K^d_j inside P(j), x_l(j) in K^d_j almost always for l not in d.
Test of order m: finite list of masses t_j on P(j), j >= m, sum_j w(j)^(-m) |t_j| <= 2^(-m). Bad: sum_j t_j(K_j) >= 1.
Good N: `TestSystem.Good` without the catching part. Consequences:
- g in N, g(j) < P(j): g(j) not in K^d_j for almost all j. So x_d is eventually different from g: cov(M) = aleph1.
- slaloms in N of width w^c miss K^d at almost all places.
Tower: |K^d_j| about P^(1/2) w^(j e_d(j)), e_d decreasing mod finite, e_d - e_d' -> oo; needs w^(j e(j)) <= P^(1/2), e -> oo.
Fatou: pass to a subsequence with convergent masses; limit = one test of order i; difference up to n and tail beyond n
are tests of order n (w(j)^(-n) beats w(j)^(-i) for j > n).
Random step: the mean over x of a name of a test is a test of the same order; Markov's inequality.

## Missing one-step properties
(1) OneStep of random, Miller, Silver, tree poset for these systems; (2) L_Y: OneStep, (E), Souslin trees, coding.

## Simplification (replaces the weights above)
No new tests are needed: `pointSystems` of `Forcing/TrivialMiller` suffice. K_j(y) = {v < P(j) : block (j,v) of y, of length l_j, is zero}.
"Some v in F(j) is in K_j(y)" has measure <= |F(j)| 2^(-l_j). So y random over N => slaloms F in N with sum |F(j)| 2^(-l_j) < oo miss
K(y) almost everywhere. For A in N, A_j inside P(j) with |A_j| >= 2^(l_j + j + 2): |A_j n K_j(y)| >= |A_j| 2^(-l_j-1) almost always
(Chebyshev: independent blocks). So finite intersections of K(y_d), d <= l, are large, and x_l is chosen by a diagonal argument.
All one-step properties except those of L_Y are then the ones of `Forcing/TrivialMiller`.

## What is in Lean, and what is missing
`lean/TopologyByExample/Wip/TrivialMillerQ` contains `Blocks` (random blocks, Chebyshev), `Tower` (a family under CH in a system of large sets) and `Family` (`InBlocks`, `exists_family_inBlocks`,
`InBlocks.avoiding`: `Avoiding W v x` for thin v at every stage with `Supplied W (pointSystems V U)`).
Missing for cell 9: a coding poset with `PointSteps`. The unmeasured creatures of `Wip/OneSidedLabels` do not keep a point random. So one needs either
the measured one-sided poset (model: `Keeps`, `OneStep` and `Thread` in `Forcing/MeasuredQSet`), or the tower book described under
[Trivial automorphisms with a Q-set](../../universe-unfinished.md#trivial-automorphisms-with-a-q-set), for which `Tower.exists_family` applies directly. Then the assembly is as in `Forcing/TrivialMiller`, with bookkeeping of the sets Y.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
