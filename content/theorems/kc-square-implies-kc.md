---
name: A space with a KC square is KC
kind: implication
hypotheses: [kc-square]
conclusion: kc-space
status: lean
lean: TopologyByExample.kcSpace_of_kcSquare
---
## Statement

Every space with a [KC square](../properties/kc-square.md) is [KC](../properties/kc-space.md).

## Proof

If $K$ is compact in $X$, then $K \times K$ is compact and hence closed in
$X \times X$. Its inverse image under the continuous diagonal map $x \mapsto (x,x)$
is $K$, so $K$ is closed. $\blacksquare$
