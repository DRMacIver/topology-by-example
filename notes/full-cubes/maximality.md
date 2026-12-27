# The known 34-cubes are maximal

There are [sixty 34-cubes](torsion.md#sixty-projections-of-one-family) that come from the
[orbit construction](growth.md#the-h-space-extension-to-34). None of the other
properties counted in the bounds before [39 were dropped](frontier.md) can be added to any of them. There
were 312 in all. Assuming the consistency of the Proper Forcing Axiom, the same holds
for a further [twelve 34-cubes](#twelve-cubes-with-countable-tightness). The witnesses
themselves all work in ZFC.

A *maximal* cube admits no extra coordinate. A larger cube could still use a different set
of properties. The global upper bound remains 42.
Together these 72 cubes have 20,016 pairs of a cube and an additional property, giving
19,740 distinct sets of 35 properties.

## Additional coordinates

The original scope is the [initial scoring list](../../data/bounds-history/properties.yaml)
together with the [39 retired coordinates](../../data/bounds-history/retired.txt).
Implications may pass through any property.

A separate [supplement](../property-expansion/cube-exclusions.json) tests
$K$-analyticity and the [81 additions](../property-expansion/properties.txt).
It rules out 75 of these 82 properties as extra coordinates for **each**
of the 72 cubes, giving 5,400 exclusions. These exclusions use only
unconditional implications. The [replay](../../tests/test_maximal_cubes.py)
checks the listed clauses for every forbidden sign pattern.

The same seven properties remain undecided by the supplement for each cube.
They are the almost P-space property, countability of all compact subsets,
containing a Cantor set, countable type, pointwise countable type,
quasiregularity and the small diagonal property. A missing exclusion
does not establish that the enlarged cube is full.

## The argument

A set of properties is full if every assignment on it has a ZFC witness. Each cube has 34 of the
312 properties. For each orbit cube $Q$ and each of the other 278 properties $p$, the
[certificate](maximality.json) and its [supplement](weight-maximality.json) give signs on $p$
and some members of $Q$ that have no ZFC witness. So $Q\cup\{p\}$ is not full. This covers
all 16,680 pairs $(Q,p)$, giving 16,440 distinct sets of 35 properties.

Thirty cubes observe density at most $\mathfrak c$. The original 443 patterns suffice for these.
The other thirty observe weight at most $\mathfrak c$ instead. Most exclusions still work,
leaving 396 pairs $(Q,p)$ for the 17 patterns in the supplement. For example, to rule out adding
separability we now use that a separable space has the
[countable chain condition](../../content/theorems/separable-implies-countable-chain-condition.md)
and hence is [weakly Lindelöf](../../content/theorems/countable-chain-condition-implies-weakly-lindelof.md),
a property observed in every cube.

Of the 460 patterns, 343 involve just two properties. The largest have nine. Together they use
531 theorems. Each is an implication with no side condition, proved in Lean for every space.
All but one hold in ZFC.

## A torsion homeomorphism group

The [bound on the number of points](../../content/theorems/semiregular-torsion-orbits-pi-cardinality.md)
excludes a semiregular space with a torsion homeomorphism group, finitely many orbits,
countable π-character, density at most $\mathfrak c$ and more than $2^{\mathfrak c}$ points.
All thirty density cubes contain the other five of these properties. That theorem is by Evgenii
Pavlov, who also draws this conclusion about torsion in the [torsion notes](torsion.md).
For the thirty weight cubes there is a shorter exclusion. Weight at most $\mathfrak c$
and a torsion homeomorphism group already
[bound the cardinality by $2^{\mathfrak c}$](../../content/theorems/weight-at-most-c-torsion-homeomorphism-group-implies-cardinality-at-most-2-to-c.md).

## Two exclusions that use CH

Forty of the orbit cubes observe countable extent or limit point compactness, and for these the
certificate uses no extra set-theoretic axiom. The other twenty observe a closed discrete subset of size
continuum instead. For them, two of the 278 exclusions use the
[continuum hypothesis](../../content/axioms/ch.md). Under CH, a space without such a subset
[has countable extent](../../content/theorems/ch-uncountable-extent-implies-closed-discrete-continuum.md).
Then:

* if it is pseudonormal, it is
  [collectionwise Hausdorff](../../content/theorems/pseudonormal-countable-extent-implies-collectionwise-hausdorff.md);
* if it is a D-space in the sense of van Douwen, it is
  [Lindelöf](../../content/theorems/countable-extent-van-douwen-d-space-implies-lindelof.md),
  hence meta-Lindelöf.

The twenty cubes all contain collectionwise Hausdorff and meta-Lindelöf. CH is consistent with ZFC,
so ZFC alone cannot give a pseudonormal space that has no closed discrete subset of size continuum
and is not collectionwise Hausdorff, and similarly for D-spaces that are not meta-Lindelöf.
This does not exclude such spaces in a model where CH fails.

## Twelve cubes with countable tightness

A [different 34-cube](tight-h34.json) observes [countable tightness](../../content/properties/countable-tightness.md)
and [$\alpha_4$](../../content/properties/alpha-4.md) instead of radiality and $\alpha_1$. It uses new
spaces that fail only countable π-character and only compact generation. We may again
exchange quasi-sober for well-filtered, and countable extent for limit point compactness or a closed
discrete subset of size continuum. This gives six cubes observing density at most $\mathfrak c$.

We can exchange density for weight here as well. In particular, the summand changing
countable π-character uses the [tagged rational curve](../../content/spaces/tagged-rational-curve/weight-at-most-c.md),
and the one changing compact generation uses the [private extension](../../content/theorems/private-extension-weight-at-most-c.md)
of the [cocountable coarsening of the sphere](../../content/spaces/cocountable-coarsening-sphere/index.md).
Both have weight at most $\mathfrak c$. Thus the same spaces give six more cubes.

The [countable tightness certificate](tight-maximality.json) excludes all of the other 278
properties for each of the six density cubes. It has 362 sign patterns using 481 theorems.
For the six weight cubes the checker also uses patterns from the orbit certificate and
its supplement. As before, CH is used only for pseudonormal and D-spaces on the cubes
observing a closed discrete subset of size continuum.

One property, [pseudoradial](../../content/properties/pseudoradial.md), needs a different axiom. All
twelve cubes contain countable tightness, countable dimension and being a k₂-space. Under the [Proper
Forcing Axiom](../../content/axioms/pfa.md) and [$\mathfrak
c=\aleph_2$](../../content/axioms/continuum-aleph-two.md), a space with these three properties [is
pseudoradial](../../content/theorems/pfa-continuum-aleph-two-k2-countably-tight-countable-dimensional-implies-pseudoradial.md).
These axioms are consistent with ZFC if a supercompact cardinal is consistent, and then ZFC alone
cannot give the missing witness. Only the maximality proof for these twelve cubes uses this
assumption. The checker never combines this theorem with one that uses CH.

## What is proved in Lean and what is computed

* **Lean:** the 659 distinct implications, and the theorems and spaces used by the witnesses.
  [`realise_marked_euler_of_basis`](../../lean/TopologyByExample/Theorems/MarkedEuler.lean) states that
  one neutral space and one connected space for each coordinate give every assignment.
* **Quoted:** the consistency of the axioms with ZFC, with references on their pages and in
  [the list of consistent sets](../../content/consistency.yaml).
* **Computed:** checking the 822 certificate entries using a SAT solver,
  checking that they cover every property for every cube, and replaying the witnesses that the cubes are full.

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

The script checks all 72 cubes. It can regenerate the certificate and supplement
for the orbit cubes. The countable tightness certificate stays fixed.

```sh
uv run python tools/maximal_cubes.py
uv run python tools/maximal_cubes.py --write   # find the patterns again
uv run python tools/maximal_cubes.py --write-weight   # regenerate only the supplement
uv run pytest -n 0 tests/test_maximal_cubes.py
uv run pytest -n 0 tests/test_tight_cubes.py     # the twelve cubes with countable tightness
uv run pytest -n 0 tests/test_torsion_faces.py   # the cubes are full
```

This note was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver. The weight extension was written by Codex (OpenAI's GPT-6)
working under the direction of Evgenii Pavlov. The additional coordinates were
checked and described by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
