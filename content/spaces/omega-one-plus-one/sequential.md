---
value: false
status: lean
lean: TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
---
Let $A$ be the set of countable ordinals, a subset of $[0, \omega_1]$. We show that $A$ is
sequentially closed but not closed. A set is *sequentially closed* if it contains the limit of
every convergent sequence of its points.

*$A$ is sequentially closed.* Let $(x_n)$ be a sequence of countable ordinals converging to a point
$p$ of $[0, \omega_1]$. The set $\{x_n : n \in \mathbb{N}\}$ is countable, so
[it has an upper bound $b < \omega_1$](../omega-one/results/countable-sets-bounded.md). The set
$[0, b]$ is [compact in $\omega_1$](../omega-one/results/closed-initial-segments-compact.md), hence
compact in $[0, \omega_1]$, since $\omega_1$ carries the subspace topology of $[0, \omega_1]$. As
$[0, \omega_1]$ is Hausdorff, $[0, b]$ is closed in it. Every $x_n$ lies in $[0, b]$, so the limit
$p$ does too, and $p$ is a countable ordinal.

*$A$ is not closed.* Every open set containing the point $\omega_1$ has the form
$\{\omega_1\} \cup (A \setminus K)$ with $K$ compact. Since $\omega_1$ is
[not compact](../omega-one/compact.md), $K \ne A$, so the open set meets $A$. Hence the point
$\omega_1$ lies in the closure of $A$ but not in $A$. So $[0, \omega_1]$ has a sequentially
closed set that is not closed, and is not sequential. $\blacksquare$

Since [first countable spaces are Fréchet–Urysohn](../../theorems/first-countable-implies-frechet-urysohn.md)
and [Fréchet–Urysohn spaces are sequential](../../theorems/frechet-urysohn-implies-sequential.md),
the space is not first countable.
