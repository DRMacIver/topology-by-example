---
name: Closed extensions preserve compact generation
kind: transfer
operator: closed-extension
clauses: [[~arg1.k2-space, result.k2-space]]
status: lean
lean: TopologyByExample.ClosedExtension.generated
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ of a
[compactly generated](../properties/k2-space.md) space $X$ is compactly generated.

## Proof

Let $U$ have open inverse image under every continuous map from a compact
Hausdorff space to $X^+$. Composing maps into $X$ with the inclusion shows
that $U\cap X$ is open in $X$.

If $z\in U$, map a convergent sequence with its limit to $X^+$ by sending
every term to the added point $p$ and the limit to $z$. This map is
continuous because every neighbourhood of $z$ contains $p$. The inverse
image of $U$ contains the limit and must therefore contain a term. Thus
every nonempty such $U$ contains $p$ and is open in $X^+$. $\blacksquare$
