---
name: Cantor set
aliases: [Cantor space, middle-thirds Cantor set, '$\{0, 1\}^{\mathbb{N}}$', '$2^\omega$']
cross_ids:
  steen-seebach: [29]
  pi-base: S000026
construction:
  operator: countable-power
  args: [finite-discrete]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "ℕ → Bool"
  module: TopologyByExample.Spaces.CantorSet
forms:
  subject: the Cantor set
---
## Definition

The **Cantor set** $C = \{0, 1\}^{\mathbb{N}}$ is the
[countable power](../../operators/countable-power.md) of the two-point
[discrete space](../finite-discrete/index.md) $\{0, 1\}$: the set of all
sequences of zeros and ones, with the product topology.

For a finite sequence $s = (s_0, \dots, s_{n-1})$ of zeros and ones, let
$N_s = \{x \in C : x_k = s_k \text{ for } k < n\}$. These sets form a base. Each
$N_s$ is open, since it restricts only finitely many coordinates; and a basic
open set $\prod_k U_k$ of the product, with $U_k = \{0, 1\}$ for $k \ge n$,
contains with each of its points $x$ the set $N_s$ for $s = (x_0, \dots, x_{n-1})$.
Each $N_s$ is also closed, since its complement is the union of the sets $N_t$
for the other sequences $t$ of the same length.

## Description

The space is [compact](../../theorems/countable-power-compact.md) and
[metrizable](../../theorems/countable-power-metrizable.md), because the two-point
discrete space is, and it is
[zero-dimensional](../../theorems/countable-power-zero-dimensional.md): the sets
$N_s$ are open and closed. Unlike its factor it is
[not scattered](../../theorems/countable-power-scattered.md); indeed it has no
isolated point, since every $N_s$ is infinite. So it is
[totally disconnected](../../theorems/countable-power-totally-disconnected.md) but
[not discrete](../../theorems/countable-power-discrete.md), as no infinite compact
space can be, since
[compact discrete spaces are finite](../../theorems/discrete-compact-implies-finite.md).

Among compact metrizable spaces the Cantor set comes first:
[every nonempty compact metrizable space is a continuous image of it](results/hausdorff-alexandroff.md).
The proof uses two more of its features:
[every nonempty closed subset of $C$ is a retract of $C$](results/closed-subsets-are-retracts.md),
and $C$ is [homeomorphic to its own countable power](results/homeomorphic-to-countable-power.md).

The name comes from Cantor's middle-thirds set: remove the open middle third
from $[0, 1]$, then the open middle thirds of the two intervals that remain, and
so on. What is left is a closed subset of the line that is
[homeomorphic to $C$](results/middle-thirds.md), the sequence $x$ corresponding
to the real number $\sum_n 2 x_n / 3^{n+1}$.
Every countable group acts faithfully by homeomorphisms
[fixing any prescribed finite set pointwise](results/finite-stabilisers.md).
