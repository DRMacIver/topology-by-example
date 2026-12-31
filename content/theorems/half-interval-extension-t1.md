---
name: A half-interval extension is T₁ iff the base space is
kind: transfer
operator: half-interval-extension
rule: iff-all
property: t1
status: lean
lean: TopologyByExample.HalfIntervalExtension.t1Space_iff
---
## Statement

$X \cup (0, 1]$ is [$T_1$](../properties/t1.md) if and only if $X$ is $T_1$.

## Proof

The subspace $X$ inherits the $T_1$ property whenever $X \cup (0, 1]$ is $T_1$. Conversely, if $X$ is $T_1$, every point of $(0, 1]$ has the open neighbourhood $(0, 1]$ avoiding $X$ and misses any other point of $(0, 1]$, while every $x \in X$ has the open neighbourhood $(X \setminus \{y\}) \cup (0, 1]$ avoiding $y \in X$ and the open neighbourhood $X \cup (0, t/2)$ avoiding $t \in (0, 1]$. $\blacksquare$
