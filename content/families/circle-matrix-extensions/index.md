---
name: Connected pseudocompact extensions of almost discrete spaces
parameters: 'a nontrivial countable almost discrete $T_1$ space $X$'
conditions:
  - id: half
    statement: '$X$ has $\alpha_{1.5}$ and fails $\alpha_1$'
    lean: 'TopologyByExample.Alpha.Space .half X ∧ ¬TopologyByExample.Alpha.Space .one X'
  - id: three
    statement: '$X$ is Ramsey and fails $\alpha_2$'
    lean: 'TopologyByExample.Alpha.Ramsey X ∧ ¬TopologyByExample.Alpha.Space .two X'
  - id: four
    statement: '$X$ has $\alpha_4$ and fails $\alpha_3$'
    lean: 'TopologyByExample.Alpha.Space .four X ∧ ¬TopologyByExample.Alpha.Space .three X'
lean:
  binders: '(X : Type) [TopologicalSpace X] [Countable X] [Nontrivial X] (h : T1Space X ∧ TopologyByExample.AlmostDiscreteSpace X)'
  space: TopologyByExample.Alpha.Torus.Branch.Carrier h
  module: TopologyByExample.Spaces.AlphaTwoTorusBranch
forms:
  subject: a connected pseudocompact extension of an almost discrete space
---
## Definition

Suppose $X$ is a [countable](../../properties/countable.md)
[almost discrete](../../properties/almost-discrete.md)
[$T_1$](../../properties/t1.md) space with at least two points.
Put $I=\omega_1\times\mathbb R$ and $K=(\mathbb R/\mathbb Z)^I$.
Embed $X$ in $K$ with image $S$ containing zero.
Indeed $X$ is [completely normal](../../theorems/almost-discrete-implies-completely-normal.md)
and therefore Tychonoff, of
[weight at most $\mathfrak c$](../../theorems/countable-implies-weight-at-most-c.md).
The [cube embedding](../../theorems/alpha-connected-pseudocompact-extension.md)
followed by a translation gives such an $S$.

Choose [paired rows](../../theorems/circle-matrix-connected-rows.md)
$r_i=(u_i,v_i)$ in $K\times K$. Take the subspace
$$
Y=\left\{(x,0)+\sum_i w(i)r_i:x\in S,\ w\in\mathbb Z^{(I)}\right\}
$$
of $K\times K$, where each $w$ has finite support.

## Description

The [fibre over zero](results/closed.md) is a closed copy of $X$.
The other [nonempty fibres](../../theorems/circle-matrix-sequential-copies.md)
are translates of this one, and every convergent sequence eventually
stays in the fibre of its limit. Consequently
the [five $\alpha$ properties](results/alpha.md) and
[Ramsey selection](results/ramsey.md) agree on $X$ and $Y$.
A [related construction](../circle-matrix-groups/index.md) uses
subgroups as inputs.

This space is [connected](values/connected.md) and
[pseudocompact](values/pseudocompact.md), although all its
[compact subsets are countable](values/compact-sets-countable.md).
It is [nonseparable](values/separable.md) and satisfies the
[countable chain condition](values/countable-chain-condition.md).
