---
name: 'Attaching lines preserves Hausdorffness'
kind: transfer
operator: attached-lines
rule: all-implies
property: t2
status: lean
lean: TopologyByExample.AttachedLines.t2
---
## Statement

If $X$ is [Hausdorff](../properties/t2.md), then the space with
[attached lines](../operators/attached-lines.md) $L(X)$ is Hausdorff.

## Proof

The identity map from $L(X)$ to the ordinary product $X\times\mathbb R$
is continuous on each line and on the zero section, so it is continuous.
Disjoint open neighbourhoods in this Hausdorff product pull back to
disjoint open neighbourhoods in $L(X)$. $\blacksquare$
