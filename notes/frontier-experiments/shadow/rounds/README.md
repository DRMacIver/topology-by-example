# Three follow-up samples

Scratch only. All mathematics below is informal, unverified, and conditional on the conventions of this checkout. No catalogue or Lean changes. A dash in draws.csv means I did not find a quick solution, with no claim about difficulty. I accepted short arguments and variants of earlier constructions, including the more involved gluing and cardinality arguments. This is a judgement call, not a calibrated near-triviality label.

## Protocol

Start with the parent experiment's full eight additions. Recompute compatibility using all strengthened profiles. Sample uniformly without replacement by shuffling the live reserve plus newly exposed quadruples with Python seeds 24122602 through 24122604. Skip prior draws, known answers, and questions jointly SAT-compatible with any closed profile covering at least 251 of 313 properties. Require the shadow query engine to return unknown without flags on each accepted question. Inspect all ten before each update. Compare to the exact preceding pool, including previously sampled survivors in pool counts.

Use the same Python environment and PYTHONPATH as the parent experiment, from this directory. Compile expand.cpp with C++17 and -O3 to expand. Run game.py 1 scan, then for n = 2,3,4 run game.py (n-1) draw, update.py n, game.py n scan, in that order. Finally run report.py. Inputs include the frozen parent cache, pilot columns and rN.json files. The scan counts are candidate counts before individual query screening. Only draws get the full standard query check. We use direct profiles and SAT closure after round 1, without re-running the extra operator sweep. We extend only from newly witnessed live reserve triples, require all four faces witnessed, exclude old cached witnesses, and stop at arity four. This measures a particular evolving pool, not all minimal assignments.

## Round 2

1–5, 7, 9. Refine the chart cover by a point-finite open cover. In a positive-dimensional chart interior the sets of multiplicity at most n are closed and cover, so Baire gives a nonempty open patch of bounded multiplicity. At a maximum there, intersect the patch with all members containing that point. Every member now either contains this smaller patch or misses it. Inside take a small closed Euclidean ball. A continuous bump supported inside it extends by zero because the ball is compact and hence closed in each containing member, which lies in a Hausdorff chart. On the others the extension is zero. This contradicts strong connectedness. Two different levels on the connected ball cannot be clopen-separated, contradicting strong zero-dimensionality. Tangent disjoint open balls are cozero with meeting closures, contradicting F. A ball's closure fails to be open already in the chart, contradicting basic disconnectedness. Only discrete charts remain. A discrete line or half-line manifold is empty.

## Round 3

1, 3, 6. Glue two spheres along the complement of a pole by identity. Each copy is open and compact, and folding retracts onto one sphere, preserving nonzero second homotopy. The two poles cannot be separated, so even the constant sequence of that pair of closed singletons has no partitions. Compactness gives omega-boundedness and Markov Menger, and there are no k-covers.

2. A disjoint sum of continuum many ordinary two-spheres is metrizable and each compact set meets only finitely many summands.

4. Every path in a clopen base lies in one class of topologically indistinguishable points. Finite generation of H₀ bounds the number of path components, hence there are only finitely many open sets.

7. Add an isolated summand to the many-origin line of the parent experiment. Separability persists and no single dimension fits both types of point.

8. Noetherian spaces are hereditarily compact, precluding an embedded interval. An arc-connected one has at most one point.

9. In the parent alternating-line construction use only pairs from a countable dense set at each stage. Agreement on that dense set forces constancy on the whole stage. The union has countably many open line charts. Enumerate compact intervals whose interiors cover and take successive finite unions to get a cofinal compact exhaustion. Add an isolated point. Every real function is constant on each summand, giving F, while the dimensions differ.

## Round 4

1. Start the parent all-pairs construction with more than two-to-continuum many disjoint lines. The initial open lines stay disjoint, and agreement on every pair still forces constancy.

2. The same Noetherian obstruction applied to open arc-connected neighbourhoods forces discreteness.

3. In a nonempty connected Hausdorff chart space start from one point and repeatedly add a chart for each current point and take closure. Each step preserves the continuum bound since charts have size at most continuum and closure uses sequence limits, unique by Hausdorffness. Take unions at limits through the first uncountable ordinal. The final union is open and sequentially closed, hence closed by first countability.

4. Use countably many poles in the sphere construction. A countable base is sigma-locally finite. A refinement of the cover by individual sphere copies must use distinct members at each pole, and every neighbourhood of one pole meets every neighbourhood of every other. No locally finite refinement exists. Compact exhaustion works as in round 3.

5. Lindelöfness gives countably many open metrizable charts. Group points by their chart membership pattern. If the space exceeds continuum, one pattern class does too. In one chart metric it has a discrete subset of size greater than continuum, since otherwise maximal separated nets at scales 1/n give density at most continuum and hence size at most continuum. Each point of this subset has a sequence of positive rational isolating radii in all charts of its pattern. Thin to an uncountable subset with identical sequence. It is uniformly separated in each such chart and absent in all others, hence closed discrete globally, impossible in a Lindelöf space.

7. Take continuum many disjoint copies of the doubled sphere. A single sphere copy inside a doubled sphere is compact and not closed.

8. Duplicate a point indistinguishably in the parent alternating-line example, pulling back the topology. Chart metrics pull back to pseudometrics. Real functions still factor and the quotient still fails Lindelöfness. A singleton now has an additional closure point and no infinite subset.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
