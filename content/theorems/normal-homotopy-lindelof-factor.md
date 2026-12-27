---
name: Homotopy extension through a Lindelöf Čech-complete space
kind: general
concerns: {properties: [normal, t1, lindelof, cech-complete]}
status: lean
lean: TopologyByExample.NormalHomotopy.of_lindelof_cechComplete_factor
---
## Statement

Let $A$ be closed in a [normal](../properties/normal.md) space $X$,
put $I=[0,1]$ and let $H=(A\times I)\cup(X\times\{0\})$.
Suppose $Y$ is an [absolute neighbourhood retract for normal spaces](normal-anr-extensor.md).
If a continuous map $f:H\to Y$ factors continuously through a
[Lindelöf](../properties/lindelof.md)
[Čech-complete](../properties/cech-complete.md) space $Z$, it
extends continuously to $X\times I$.

In particular, the conclusion holds when $Y$ itself is Lindelöf
and Čech complete, including the cases of compact Hausdorff $Y$
and separable completely metrizable $Y$.

## Proof

Write $f=q\circ p$ with $p:H\to Z$ and $q:Z\to Y$ continuous.
Take a [closed embedding](lindelof-cech-complete-embedding.md)
$e:Z\to T=\mathbb R^{\mathbb N}\times I^J$. This product is Lindelöf
and regular Hausdorff, so it is normal and [T₁](../properties/t1.md).

Apply the [cylinder extension theorem](normal-cylinder-extension.md)
to each real coordinate of $e\circ p$. For a coordinate with values
in $I$, follow its extension by $t\mapsto\max(0,\min(1,t))$.
The extensions assemble into a continuous map $X\times I\to T$.
The [closed embedding criterion](normal-homotopy-factor.md) now
gives the desired extension of $q\circ p$. $\blacksquare$
