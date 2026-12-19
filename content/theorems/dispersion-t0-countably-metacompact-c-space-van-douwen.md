---
name: D-spaces from countable dispersion in T₀ C-spaces
kind: implication
hypotheses: [has-countable-dispersion-set, countably-metacompact, t0, c-space]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.DispersionMinimal.vanDouwen
---
## Statement

Let $X$ be a [countably metacompact](../properties/countably-metacompact.md) space
with a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ is a [T₀](../properties/t0.md) [$C$-space](../properties/c-space.md),
then it is a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.

## Proof

The [closed points of a $C$-space form a discrete subspace](t0-submetacompact-c-space-implies-van-douwen-d-space.md).
Every point [specialises to a closed point](dispersion-closed-specialisation.md),
so the set $Z$ of closed points is itself closed. Indeed, given
$x\in\overline Z$, choose a closed specialisation $y$ of $x$ and
an open neighbourhood $V$ of $y$ meeting $Z$ only at $y$. Then
$x\in V$, so $x\in\overline{V\cap Z}=\overline{\{y\}}=\{y\}$.

For any neighbourhood assignment the sets assigned to the points of
$Z$ cover all their generalisations and hence all of $X$. $\blacksquare$
