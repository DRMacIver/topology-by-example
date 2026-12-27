---
name: "ω-resolvability in the two-pole extension"
kind: transfer
operator: two-pole-extension
rule: iff-all
property: omega-resolvable
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.TwoPoleExtension.omegaResolvable_iff
---
## Statement

For nonempty $X$, the [two-pole extension](../operators/two-pole-extension.md)
is [ω-resolvable](../properties/omega-resolvable.md) if and only if $X$ is.

## Proof

The [copy of $X$](two-pole-extension-open-embedding.md) is open,
and every neighbourhood of either pole contains $X$. Thus $X$
is dense in the extension. Any family of disjoint dense sets
restricts to a family of disjoint dense sets in this open
subspace. In the other direction, disjoint dense subsets of
$X$ are still dense in the extension. $\blacksquare$
