---
name: Cozero complementation in the rigid extension forces an isolated point
kind: general
concerns:
  properties: [perfectly-normal, t1, separable, cozero-complemented, has-isolated-point]
  spaces: [rigid-rationals]
status: lean
lean: TopologyByExample.RigidRetraction.isolated_of_cozero
---
## Statement

Let $X$ be a nonempty [separable](../properties/separable.md),
[perfectly normal](../properties/perfectly-normal.md) [$T_1$](../properties/t1.md)
space. If its [rigid extension](rigid-retraction.md) is
[cozero complemented](../properties/cozero-complemented.md), then
$X$ has an [isolated point](../properties/has-isolated-point.md).

## Proof

Let $p$ be the attachment point of the first chain, which consists of a
single point $z$. Perfect normality makes the closed set $\{p\}$ a zero set.
Pull back its complement along the retraction onto $X$ to obtain a cozero
set $U$ in the extension.

A disjoint cozero set $V$ with $U\cup V$ dense must contain $z$, since
$\{z\}$ is open and misses $U$. Every neighbourhood of $p$ contains $z$,
so every continuous real-valued function on the extension takes the same
value at $p$ and $z$. Thus $p\in V$. All other points of $X$ belong to $U$,
so the open trace of $V$ on $X$ is $\{p\}$. $\blacksquare$
