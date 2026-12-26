---
name: The δ property in countable powers of countable ultraconnected spaces
kind: transfer
operator: countable-power
clauses:
  - [~arg1.countable, ~arg1.ultraconnected, result.delta-space]
status: lean
lean: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.countable_power
---
## Statement

The [countable power](../operators/countable-power.md) of a
[countable](../properties/countable.md) [ultraconnected](../properties/ultraconnected.md)
space has the [Gerlits–Nagy δ property](../properties/delta-space.md).

## Proof

Let $\mathcal U$ be an open $\omega$-cover of $X^{\mathbb N}$ and $\mathcal L$
a family containing it and closed under lower limits. Call a set small if it is
contained in a member of $\mathcal L$. Small sets are closed under lower limits,
by monotonicity of that operation. In particular an increasing countable union
of small sets is small.

Suppose the whole power is not small. Starting with the whole power, at stage $n$
restrict coordinate $n$ to a finite set $F_n$ while keeping the resulting set
nonsmall. This is possible since $X$ is an increasing countable union of finite sets.
The set of sequences satisfying the first $n$ restrictions is thus nonsmall
for every $n$.

For each $n$ choose $z_n$ in the intersection of the closures of $\{x\}$ for
$x\in F_n$. The intersection is nonempty by ultraconnectedness and induction.
An open set containing $z_n$ contains $F_n$. Now a member of $\mathcal U$
containing $z=(z_n)$ contains a basic neighbourhood of $z$. Only finitely many
coordinates are restricted in this neighbourhood. Consequently it contains every
sequence satisfying a sufficiently long initial segment of the restrictions
$x_n\in F_n$. This makes one of the nonsmall sets small, a contradiction. $\blacksquare$
