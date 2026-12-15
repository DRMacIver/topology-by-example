---
name: A space that is $LC$ and zero-dimensional embeds in a topological $W$-group
kind: implication
hypotheses:
- lc
- zero-dimensional
conclusion: embeds-in-w-group
status: lean
lean: TopologyByExample.ForbiddenTriples.T490
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T490 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [embeds in a topological $W$-group](../properties/embeds-in-w-group.md).

## Proof

$X$ [is locally path connected](lc-implies-locally-path-connected.md), [is locally connected](locally-path-connected-implies-locally-connected.md), and [is Alexandrov](locally-connected-zero-dimensional-implies-alexandrov.md). It follows that $X$ [is completely regular](zero-dimensional-implies-completely-regular.md), [is regular](completely-regular-implies-regular.md), and [is R₀](regular-implies-r0.md).

It follows that $X$ [is a partition space](alexandrov-r0-implies-partition-topology.md) and [is pseudometrizable](partition-topology-implies-pseudometrizable.md). Thus $X$ [embeds in a topological $W$-group](pseudometrizable-implies-embeds-in-w-group.md). $\blacksquare$

## Examples

* [The Sierpiński space](../spaces/sierpinski-space/index.md) does not embed in a topological $W$-group and is $LC$.
* [Arens space](../spaces/arens-space/index.md) does not embed in a topological $W$-group and is zero-dimensional.
* [The empty space](../spaces/empty-space/index.md) is $LC$ and is zero-dimensional.
