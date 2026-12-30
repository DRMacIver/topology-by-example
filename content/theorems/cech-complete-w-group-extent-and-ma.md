---
name: Martin’s axiom and the extent of Čech-complete subspaces of W-groups
kind: general
concerns: {properties: [cech-complete, countable-chain-condition, embeds-in-w-group, countable-extent]}
status: lean
lean: TopologyByExample.Independence.existsCechWGroup_iff
---
## Statement

[Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md)
fails if and only if there is a [Čech-complete](../properties/cech-complete.md)
space satisfying the [countable chain condition](../properties/countable-chain-condition.md)
that [embeds in a topological $W$-group](../properties/embeds-in-w-group.md)
and has [uncountable extent](../properties/countable-extent.md).

The independence certificate uses the negation of the small precaliber
principle. That sentence holds in one countable transitive model of ZFC
and fails in another. Its interpretation in the ambient universe is
equivalent to the topological existence assertion above.

## Proof

Under Martin’s axiom at $\aleph_1$, a space with the first three
properties is [a $W$-space](embeds-in-w-group-implies-w-space.md),
hence [Fréchet–Urysohn](w-space-implies-frechet-urysohn.md) and of
countable tightness. Thus it is
[separable](ma-aleph-one-cech-complete-ccc-countably-tight-implies-separable.md)
and consequently
[pseudometrizable](embeds-in-w-group-separable-implies-pseudometrizable.md).
A separable pseudometrizable space has a countable base, so it cannot
have an uncountable closed discrete subset.

Conversely, the precaliber characterization of Todorčević and
Veličković gives a [ccc complex](punctured-ccc-complex-extent.md) on
an uncountable set when the axiom fails. Restrict to $\aleph_1$ vertices
and [tag each vertex countably often](ccc-complex-countable-copies.md).
The [punctured tagged space](../spaces/punctured-tagged-corson/index.md)
is an open subspace of a ccc Corson compactum. It is therefore locally
compact Hausdorff and Čech-complete, retains the chain condition and
[embeds in a $W$-group](corson-compact-implies-embeds-in-w-group.md).
Its singleton supports form an uncountable closed discrete subset. $\blacksquare$
