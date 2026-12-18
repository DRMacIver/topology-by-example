---
name: Injectively path connected P-spaces with a countable homeomorphism group have at most one point
kind: implication
hypotheses: [p-space, injectively-path-connected, countable-homeomorphism-group]
conclusion: subsingleton
status: lean
lean: TopologyByExample.HomeoGroups.subsingleton_of_pSpace_injectivePaths_countableHomeo
---
## Statement

An [injectively path connected](../properties/injectively-path-connected.md)
[P-space](../properties/p-space.md) with a [countable homeomorphism group](../properties/countable-homeomorphism-group.md)
has [at most one point](../properties/subsingleton.md).

## Proof

A permutation of a class of topologically indistinguishable points
extends by the identity to a homeomorphism. Thus the full permutation
group of each class embeds in the homeomorphism group. Since this
subgroup is countable, each class is
[finite](discrete-countable-homeo-implies-finite.md).

Suppose $f$ injects the unit interval continuously into the space.
For each $t$ a basic neighbourhood of $t$ maps into every neighbourhood
of $f(t)$. Indeed, if every basic neighbourhood failed this test, we
could choose a witnessing open neighbourhood of $f(t)$ for each member
of a countable local base. Their intersection would be open by the
P-space property, but its preimage would contain no basic neighbourhood
of $t$.

Choose such neighbourhoods from one countable base of the interval.
Points choosing the same basic set have topologically indistinguishable
images. By injectivity only finitely many points can choose each set,
contradicting uncountability of the interval.

Any two distinct points would be joined by just such an injective path. $\blacksquare$
