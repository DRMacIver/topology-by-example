# The thirty 34-cubes are maximal

There are [thirty 34-cubes](torsion.md#thirty-projections-of-one-family) that come from the
[orbit construction](growth.md#the-h-space-extension-to-34). No property recorded here can be
added to any of them. This shows that they are *maximal*, not that 34 is the largest possible
size. A larger cube could still use a different set of properties. The global upper bound of 42 was computed for
the 312 properties recorded before [K-analytic](../../content/properties/k-analytic.md).

## The argument

A set of properties is full if every assignment on it has a ZFC witness. Each cube has 34 of the
313 recorded properties. For each cube $Q$ and each of the other 279 properties $p$, the
[certificate](maximality.json) gives signs on $p$ and some members of $Q$ that have no ZFC witness.
So $Q\cup\{p\}$ is not full. This covers all 8,370 pairs $(Q,p)$, giving 8,265 distinct
sets of 35 properties.

There are 442 sign patterns, of which 330 involve just two properties. The largest have nine. Together
they use 522 theorems. Each is an implication with no side condition, proved in Lean for every
space. All but one hold in ZFC.

## A torsion homeomorphism group

The [bound on the number of points](../../content/theorems/semiregular-torsion-orbits-pi-cardinality.md)
excludes a semiregular space with a torsion homeomorphism group, finitely many orbits,
countable π-character, density at most $\mathfrak c$ and more than $2^{\mathfrak c}$ points.
All thirty cubes contain the other five of these properties. That theorem is by Evgenii
Pavlov, who also draws this conclusion about torsion in the [torsion notes](torsion.md).

## Two exclusions that use CH

Twenty of the cubes observe countable extent or limit point compactness, and for these no
set-theoretic axiom is needed. The other ten observe a closed discrete subset of size
continuum instead. For them, two of the 279 exclusions use the
[continuum hypothesis](../../content/axioms/ch.md). Under CH, a space without such a subset
[has countable extent](../../content/theorems/ch-uncountable-extent-implies-closed-discrete-continuum.md).
Then:

* if it is pseudonormal, it is
  [collectionwise Hausdorff](../../content/theorems/pseudonormal-countable-extent-implies-collectionwise-hausdorff.md);
* if it is a D-space in the sense of van Douwen, it is
  [Lindelöf](../../content/theorems/countable-extent-van-douwen-d-space-implies-lindelof.md),
  hence meta-Lindelöf.

The ten cubes all contain collectionwise Hausdorff and meta-Lindelöf. CH is consistent with ZFC,
so ZFC alone cannot give a pseudonormal space that has no closed discrete subset of size continuum
and is not collectionwise Hausdorff, and similarly for D-spaces that are not meta-Lindelöf.
This does not exclude such spaces in a model where CH fails.

## What is proved in Lean and what is computed

* **Lean:** each of the 522 implications, and the theorems and spaces used by the witnesses.
* **Computed:** combining the implications into the 442 exclusions, using a SAT solver; checking that
  they cover every property for every cube; and replaying the witnesses that the cubes are full.

The checker gives the solver only the theorems named for each pattern. The replay
is a separate test.

```sh
uv run python tools/maximal_cubes.py
uv run python tools/maximal_cubes.py --write   # find the patterns again
uv run pytest -n 0 tests/test_maximal_cubes.py
uv run pytest -n 0 tests/test_torsion_faces.py   # the cubes are full
```

This note was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
