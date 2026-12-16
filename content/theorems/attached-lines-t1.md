---
name: 'Attaching lines preserves $T_1$'
kind: transfer
operator: attached-lines
rule: all-implies
property: t1
status: lean
lean: TopologyByExample.AttachedLines.t1
---
## Statement

If $X$ is [$T_1$](../properties/t1.md), then the space with
[attached lines](../operators/attached-lines.md) $L(X)$ is $T_1$.

## Proof

The identity map from $L(X)$ to the ordinary product $X\times\mathbb R$
is continuous, as seen on each line and on the zero section. Every
singleton is the inverse image of a closed singleton in this product. $\blacksquare$
