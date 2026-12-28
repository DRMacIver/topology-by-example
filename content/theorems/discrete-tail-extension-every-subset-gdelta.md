---
name: The Q-space property of discrete tail extensions
kind: transfer
operator: discrete-tail-extension
rule: iff-all
property: every-subset-gdelta
status: lean
lean: TopologyByExample.DiscreteTailExtension.everySubsetGDelta_iff
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md) of $X$
is a [Q-space](../properties/every-subset-gdelta.md) if and only if $X$ is.

## Proof

If $X$ is a Q-space, the closed copy of $X$ and the discrete rows of
leaves are all Q-spaces. Apply the [countable closed union theorem](every-subset-gdelta-closed-unions.md).
For the converse restrict the $G_\delta$ representations to the roots.
$\blacksquare$
