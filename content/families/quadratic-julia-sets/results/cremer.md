---
name: 'Cremer cycles along a circle of multipliers'
status: lean
lean: TopologyByExample.eventually_quadraticCremerSet_of_multiplier
order: 23
---
## Statement

Suppose $c:S^1\to\mathbb C$ is continuous and $p\ge1$. Suppose that for
each $\mu\in S^1$ there is a point $z$ with $f_{c(\mu)}^p(z)=z$ and
$(f_{c(\mu)}^p)'(z)=\mu$. For a residual set of $\mu$ the map $f_{c(\mu)}$
has a Cremer cycle.

## Proof

Mark all pairs $(\mu,z)$ satisfying the two equations. These form a compact
set. The equations are closed, and the escape bound
$|z|\le\max(2,|c(\mu)|)$ holds for periodic points. Each marked point lies
in $K_{c(\mu)}$. For fixed $w$ the condition $w\in K_{c(\mu)}$ is closed
in $\mu$, since it says that every iterate stays within the same escape
bound. By the [frontier criterion](../../../theorems/frontier-parameters.md),
the set of $\mu$ for which **all** marked points lie on $J_{c(\mu)}$ is
a $G_\delta$.

This set contains every root of unity by the [parabolic case](parabolic.md).
It is therefore dense and residual. Delete the countably many roots of
unity, which are nowhere dense individually. At each remaining multiplier
there is at least one marked point, and it lies on a Cremer cycle. $\blacksquare$
