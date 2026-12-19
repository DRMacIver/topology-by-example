---
name: A point with countable closure in each point closure
kind: general
concerns: {properties: [has-countable-dispersion-set, countable, totally-disconnected]}
status: lean
lean: TopologyByExample.DispersionSmallTests.small
---
## Statement

Let $X$ have a [countable dispersion set](../properties/has-countable-dispersion-set.md).
For each $x\in X$ there is a $y\in\overline{\{x\}}$ with
$\overline{\{y\}}$ countable. In particular, every point closure contains
a nonempty countable closed set.

## Proof

Let $D$ be a countable dispersion set. If $\overline{\{x\}}\subseteq D$,
take $y=x$. Otherwise choose $y\in\overline{\{x\}}\setminus D$.
The subspace $X\setminus D$ is
[totally disconnected](../properties/totally-disconnected.md), hence
[$T_1$](totally-disconnected-implies-t1.md), so $\{y\}$ is closed there.
It follows that $\overline{\{y\}}\subseteq D\cup\{y\}$.
In either case $\overline{\{y\}}$ is countable and lies in
$\overline{\{x\}}$. $\blacksquare$
