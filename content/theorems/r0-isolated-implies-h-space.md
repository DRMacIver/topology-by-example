---
name: An isolated point gives an H-space structure in an R₀ space
kind: implication
hypotheses: [r0, has-isolated-point]
conclusion: h-space
status: lean
lean: TopologyByExample.admitsHSpace_of_r0_isolated
---
## Statement

An [$R_0$](../properties/r0.md) space with an [isolated point](../properties/has-isolated-point.md)
admits an [H-space structure](../properties/h-space.md).

## Proof

Let $e$ be isolated. Every point of $\overline{\{e\}}$ has the same
open neighbourhoods as $e$ by $R_0$, so belongs to $\{e\}$. Thus
$\{e\}$ is clopen.

Define $\mu(x,y)=y$ if $x=e$ and $\mu(x,y)=x$ otherwise.
On the two clopen pieces $\{e\}\times X$ and $(X\setminus\{e\})\times X$
this is a coordinate projection, so it is continuous. The point $e$
is a two-sided unit. $\blacksquare$
