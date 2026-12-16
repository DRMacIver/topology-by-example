---
name: Odd–even topology
aliases: [odd-even topology]
cross_ids:
  steen-seebach: [6]
  pi-base: [S000005]
construction:
  operator: product
  args: [discrete-naturals, indiscrete-pair]
lean:
  type: ℕ × WithTopology Bool ⊤
  module: TopologyByExample.Spaces.General.Bundle14
references:
  - {source: steen-seebach-2e, locator: "Example 6, p. 43", note: "as the partition topology on the positive integers whose parts are the pairs $\\{2k - 1, 2k\\}$"}
forms:
  subject: the odd–even topology
---
## Definition

The **odd–even topology** is the product $\mathbb{N} \times \{0, 1\}$ of the
[countably infinite discrete space](../discrete-naturals/index.md) $\mathbb{N}$ with the
[two-point indiscrete space](../indiscrete-pair/index.md). Its open sets are the sets
$U \times \{0, 1\}$ with $U \subseteq \mathbb{N}$.

Equivalently, the bijection $(k, b) \mapsto 2k + b$ gives a
[homeomorphism to $\mathbb{N}$ with the topology](results/pairs.md) whose open sets are the
unions of pairs $\{2k, 2k + 1\}$ ($k \in \mathbb{N}$). Shifting by $n \mapsto n + 1$
carries these pairs to the pairs $\{2k - 1, 2k\}$ ($k \ge 1$) of positive integers, each
consisting of an odd integer and the following even integer.

## Description

Every open set in the odd–even topology is also closed, because it is a union of the clopen
pairs $\{k\} \times \{0, 1\}$. The space is
[regular](../../theorems/product-regular.md),
[normal](../../theorems/product-with-discrete-first-factor-normal.md) and
[zero-dimensional](../../theorems/product-zero-dimensional.md), while it is
[not T₀](../../theorems/product-t0.md), since the two points in each pair have the same
neighbourhoods. Being [countable](countable.md), it is
[separable](../../theorems/countable-implies-separable.md) and
[Lindelöf](../../theorems/countable-implies-lindelof.md), and as a product of second
countable factors it is [second countable](../../theorems/product-second-countable.md).

Every nonempty subset has a limit point—namely, the other member of the pair containing any
of its points—so the space is
[limit point compact](../../theorems/product-indiscrete-limit-point-compact.md). However, it
is [not pseudocompact](../../theorems/product-pseudocompact-first-factor.md) and hence
[not countably compact](../../theorems/countably-compact-implies-pseudocompact.md) (the
pairs $\{k\} \times \{0, 1\}$ form a countable open cover with no finite subcover). Thus,
without the T₁ axiom, limit point compactness does not imply countable compactness.

A closely related example is the [deleted integer topology](../deleted-integer/index.md) on
$\mathbb{R} \setminus \mathbb{Z}$, whose open sets are the unions of intervals $(n, n + 1)$
with $n \in \mathbb{Z}$; it is
[homeomorphic to $\mathbb{Z} \times (0, 1)$](results/deleted-integer.md) with $\mathbb{Z}$
discrete and $(0, 1)$ indiscrete, another product of a countably infinite discrete space
with an indiscrete space of at least two points.
