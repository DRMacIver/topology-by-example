# The known 34-cubes are maximal

There are [thirty 34-cubes](torsion.md#thirty-projections-of-one-family) that come from the
[orbit construction](growth.md#the-h-space-extension-to-34). No property recorded here can be
added to any of them. This shows that they are *maximal*, not that 34 is the largest possible
size. A larger cube could still use a different set of properties. The global upper bound remains 42.
The same holds for a further [six 34-cubes](#six-cubes-with-countable-tightness), treated at the end.

## The argument

A set of properties is full if every assignment on it has a ZFC witness. Each cube has 34 of the
312 recorded properties. For each cube $Q$ and each of the other 278 properties $p$, the
[certificate](maximality.json) gives signs on $p$ and some members of $Q$ that have no ZFC witness.
So $Q\cup\{p\}$ is not full. This covers all 8,340 pairs $(Q,p)$, giving 8,235 distinct
sets of 35 properties.

There are 443 sign patterns, of which 331 involve just two properties. The largest have nine. Together
they use 523 theorems. Each is an implication with no side condition, proved in Lean for every
space. All but one hold in ZFC.

## A torsion homeomorphism group

The [bound on the number of points](../../content/theorems/semiregular-torsion-orbits-pi-cardinality.md)
excludes a semiregular space with a torsion homeomorphism group, finitely many orbits,
countable π-character, density at most $\mathfrak c$ and more than $2^{\mathfrak c}$ points.
All thirty cubes contain the other five of these properties. That theorem is by Evgenii
Pavlov, who also draws this conclusion about torsion in the [torsion notes](torsion.md).

## Two exclusions that use CH

Twenty of the cubes observe countable extent or limit point compactness, and for these the
certificate uses no extra set-theoretic axiom. The other ten observe a closed discrete subset of size
continuum instead. For them, two of the 278 exclusions use the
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

## Six cubes with countable tightness

A [different 34-cube](tight-h34.json) observes [countable tightness](../../content/properties/countable-tightness.md)
and [$\alpha_4$](../../content/properties/alpha-4.md) instead of radiality and $\alpha_1$. It uses new
spaces that fail only countable π-character and only compact generation. We may again
exchange quasi-sober for well-filtered, and countable extent for limit point compactness or a closed
discrete subset of size continuum. This gives six cubes, none among the thirty.

The [second certificate](tight-maximality.json) excludes all of the other 278 properties for each of
them. It has 362 sign patterns using 481 theorems. As before, CH is used only for pseudonormal and
D-spaces, on the cubes observing a closed discrete subset of size continuum.

One property, [pseudoradial](../../content/properties/pseudoradial.md), needs a different axiom. All
six cubes contain countable tightness, countable dimension and being a k₂-space. Under the [Proper
Forcing Axiom](../../content/axioms/pfa.md) and [$\mathfrak
c=\aleph_2$](../../content/axioms/continuum-aleph-two.md), a space with these three properties [is
pseudoradial](../../content/theorems/pfa-continuum-aleph-two-k2-countably-tight-countable-dimensional-implies-pseudoradial.md).
These axioms are consistent with ZFC if a supercompact cardinal is consistent, and then ZFC alone
cannot give the missing witness. So our proof that these six cubes are maximal, unlike the one for the
thirty, uses this assumption. The checker never combines this theorem with one that uses CH.

## What is proved in Lean and what is computed

* **Lean:** each of the 523 and 481 implications, and the theorems and spaces used by the witnesses.
  [`realise_marked_euler_of_basis`](../../lean/TopologyByExample/Theorems/MarkedEuler.lean) states that
  one neutral space and one connected space for each coordinate give every assignment.
* **Quoted:** the consistency of the axioms with ZFC, with references on their pages and in
  [the list of consistent sets](../../content/consistency.yaml).
* **Computed:** combining the implications into the 443 and 362 exclusions, using a SAT solver; checking that
  they cover every property for every cube; and replaying the witnesses that the cubes are full.

## From Lean to ZFC

Lean's logic is stronger than ZFC: it also has universes, which correspond to inaccessible cardinals.
So a Lean proof is not by itself a proof in ZFC. This affects both halves of the argument. A witness
is a ZFC witness only if its proofs can be carried out in ZFC. An implication from CH or the Proper
Forcing Axiom shows that ZFC cannot supply an example if its proof can be carried out in ZFC, or if
the axiom is consistent with ZFC and enough inaccessible cardinals. We expect all these proofs to
work in ZFC, since they are ordinary mathematical arguments, but this has not been checked mechanically.

## Running the checks

The checker gives the solver only the theorems named for each pattern. The replay
is a separate test.

The script checks and searches only the certificate for the thirty cubes. The one for
the six cubes with countable tightness is checked by its own test.

```sh
uv run python tools/maximal_cubes.py
uv run python tools/maximal_cubes.py --write   # find the patterns again
uv run pytest -n 0 tests/test_maximal_cubes.py
uv run pytest -n 0 tests/test_tight_cubes.py     # the six cubes with countable tightness
uv run pytest -n 0 tests/test_torsion_faces.py   # the cubes are full
```

This note was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
