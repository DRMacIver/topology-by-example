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

The [half-interval extension](../operators/half-interval-extension.md) $X \cup (0, 1]$ of a space $X$ is [$T_1$](../properties/t1.md) if and only if $X$ is.

## Proof

The subspace $X$ inherits the $T_1$ property whenever $X \cup (0, 1]$ is $T_1$. Conversely, if $X$ is $T_1$, every point $s\in(0, 1]$ has the open neighbourhood $(0, 1]$ avoiding $X$, and removing another point $t$ of $(0, 1]$ from it gives an open neighbourhood of $s$ avoiding $t$. Every $x \in X$ has the open neighbourhood $(X \setminus \{y\}) \cup (0, 1]$ avoiding a given $y \in X\setminus\{x\}$ and the open neighbourhood $X \cup (0, t/2)$ avoiding $t \in (0, 1]$. $\blacksquare$
