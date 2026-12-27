---
name: Baire space
aliases: ['$\mathbb{N}^{\mathbb{N}}$', '$\omega^\omega$', "countable power of the countably infinite discrete space"]
cross_ids:
  steen-seebach: [31, 102]
  pi-base: S000028
conditions:
  - {condition: nonempty, status: lean, lean: instance}
construction:
  operator: countable-power
  args: [discrete-naturals]
lean:
  type: "ℕ → ℕ"
  module: TopologyByExample.Spaces.BaireSpace
references:
  - {source: engelking, locator: "Exercise 4.3.G, p. 279", note: "the space of irrational numbers is homeomorphic to the Baire space"}
  - {source: willard, locator: "24K", note: "the irrationals as a countable power of the discrete natural numbers"}
forms:
  subject: 'the Baire space $\mathbb{N}^{\mathbb{N}}$'
---
## Definition

The **Baire space** $\mathbb{N}^{\mathbb{N}}$ is the
[countable power](../../operators/countable-power.md) of the
[countably infinite discrete space](../discrete-naturals/index.md): the set of
all sequences $f = (f(0), f(1), \dots)$ of natural numbers, with the product
topology of the discrete topology on $\mathbb{N}$.

Equivalently, the sets
$N_s = \{f : f(k) = s_k \text{ for } k < n\}$, for finite sequences
$s = (s_0, \dots, s_{n-1})$ of natural numbers, form a base. Each $N_s$ is a basic
open set of the product topology, since it restricts only the first $n$
coordinates. Conversely, a basic open set $\prod_k U_k$ of the product, with
$U_k = \mathbb{N}$ for $k \ge n$, contains with each of its points $f$ the set
$N_s$ for $s = (f(0), \dots, f(n-1))$.

## Description

The countably infinite discrete space is first countable, second countable,
separable, metrizable and Hausdorff, and these properties pass to countable
powers: a countable power is
[first countable](../../theorems/countable-power-first-countable.md),
[second countable](../../theorems/countable-power-second-countable.md),
[separable](../../theorems/countable-power-separable.md),
[metrizable](../../theorems/countable-power-metrizable.md) or
[Hausdorff](../../theorems/countable-power-t2.md) exactly when the space is.
So $\mathbb{N}^{\mathbb{N}}$ has all five properties, and it is Lindelöf, since
[second countable spaces are Lindelöf](../../theorems/second-countable-implies-lindelof.md).

The discrete space $\mathbb{N}$ is not compact, since it is
[infinite](../../families/discrete-spaces/values/infinite.md) and
[compact discrete spaces are finite](../../theorems/discrete-compact-implies-finite.md),
so $\mathbb{N}^{\mathbb{N}}$ is not σ-compact and not weakly locally compact, since
a countable power is [σ-compact](../../theorems/countable-power-sigma-compact.md)
and [weakly locally compact](../../theorems/countable-power-weakly-locally-compact.md)
only when the space is compact. It is not compact either, since
[a countable power is compact exactly when the space is](../../theorems/countable-power-compact.md).
Being Lindelöf and not compact, it is not countably compact, since
[countably compact Lindelöf spaces are compact](../../theorems/lindelof-countably-compact-implies-compact.md),
and hence not sequentially compact, since
[sequentially compact spaces are countably compact](../../theorems/sequentially-compact-implies-countably-compact.md).
So a separable metrizable space need not be σ-compact.

The space of irrational numbers, with the subspace topology of the real line, is
[homeomorphic to $\mathbb{N}^{\mathbb{N}}$](results/irrationals.md); this is a classical theorem of Baire. So is
the countable power $\mathbb{Z}^{\mathbb{Z}}$ of the discrete integers, since
[a bijection between $\mathbb{Z}$ and $\mathbb{N}$ carries one power to the other](results/integer-power.md).
