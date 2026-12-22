---
name: Rationals with an endpoint for converging rows
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: inferInstance}
  - {condition: nontrivial, status: lean, lean: inferInstance}
lean:
  type: TopologyByExample.RationalRows
  module: TopologyByExample.Spaces.RationalRows
forms:
  subject: the space of rationals with an endpoint for converging rows
---
## Definition

For each $n\in\mathbb N$ choose an irrational number $\ell_n$ with $\frac1{n+2}<\ell_n<\frac1{n+1}$ and a
sequence $(s_{n,k})_{k\in\mathbb N}$ of rational numbers in $(\frac1{n+2},\ell_n)$ converging to $\ell_n$ in
$\mathbb R$. The sequence $(s_{n,k})_k$ is the *$n$th row*.

The underlying set is $X=\mathbb Q\cup\{\infty\}$. A set $U\subseteq X$ is open if $U\cap\mathbb Q$ is open in the
usual topology of $\mathbb Q$ and, in case $\infty\in U$, for each $n$ all but finitely many points of the $n$th row
belong to $U$. These sets are closed under finite intersections and arbitrary unions.

The rationals form an open subspace with their usual topology, and each row converges to $\infty$.

## Description

The space is [countable](countable.md) and [sequential](sequential.md), and its convergent sequences
[have unique limits](unique-sequential-limits.md). It follows that
[every retract is closed](../../theorems/sequential-unique-sequential-limits-implies-closed-retracts.md). It is
[not Hausdorff](t2.md), since the rows accumulate at $0$, and it is
[nowhere locally compact](nowhere-locally-compact.md). It is also [semiregular](semiregular.md).

The space [has a countable $k$-network](countable-k-network.md) and is [not hemicompact](hemicompact.md). A countable
$k$-network [is σ-locally finite](../../theorems/countable-k-network-implies-sigma-locally-finite-k-network.md), so the
space is
[not $k$-Menger](../../theorems/sigma-locally-finite-k-network-k-menger-hemicompact.md).
