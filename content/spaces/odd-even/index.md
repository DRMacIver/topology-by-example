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
  module: TopologyByExample.Spaces.OddEven
references:
  - {source: steen-seebach-2e, locator: "Example 6, p. 43", note: "as the partition topology on the positive integers whose parts are the pairs $\\{2k - 1, 2k\\}$"}
forms:
  subject: the odd–even topology
---
## Definition

The **odd–even topology** is the product $\mathbb{N} \times \{0, 1\}$ of the
[countably infinite discrete space](../discrete-naturals/index.md) $\mathbb{N}$ with the
[two-point indiscrete space](../indiscrete-pair/index.md). Its open sets are the sets
$U \times \{0, 1\}$ with $U \subseteq \mathbb{N}$. The bijection $(k, b) \mapsto 2k + b$
gives the space its name: it is
[homeomorphic to the topology on $\mathbb{N}$](results/pairs.md) whose open sets are the
unions of pairs $\{2k, 2k + 1\}$. Numbering from $1$ instead, the shift $n \mapsto n + 1$
carries these pairs to the pairs $\{2k - 1, 2k\}$ of positive integers, an odd number
and the even number after it.

Apart from countability and the description by pairs, the properties discussed below follow from
properties shared by all countably infinite discrete spaces and properties shared by all
indiscrete spaces with at least two points. So it holds equally for the product of any
countably infinite discrete space with any indiscrete space of at least two points. One such
product is classically described as the [deleted integer topology](../deleted-integer/index.md) on
$\mathbb{R} \setminus \mathbb{Z}$, whose open sets are the unions of intervals $(n, n + 1)$ with
$n \in \mathbb{Z}$. It is [homeomorphic to $\mathbb{Z} \times (0, 1)$](results/deleted-integer.md),
with $\mathbb{Z}$ discrete and $(0, 1)$ indiscrete.

## Description

The space is a partition topology: the parts $\{2k, 2k + 1\}$ are open and closed, and
every open set is a union of them. So every open set is closed, and the space is
regular, normal and zero-dimensional, while it is not T₀, since the two points of a pair
have the same neighbourhoods. It inherits the countability properties of $\mathbb{N}$: it
is second countable, separable and Lindelöf.

Every nonempty set has a limit point, the other member of the pair of any of its points,
so the space is limit point compact. It is not countably compact: the pairs form a
countable open cover with no finite subcover. So without the T₁ axiom, limit point
compactness does not imply countable compactness.
