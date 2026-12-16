---
name: Hjalmar Ekdal topology
aliases: [countable sum of Sierpiński spaces, Hjalmar Ekdal space]
cross_ids:
  steen-seebach: [55]
  pi-base: S000047
construction:
  operator: product
  args: [discrete-naturals, sierpinski-space]
lean:
  type: ℕ × Prop
  module: TopologyByExample.Spaces.General.Bundle15
references:
  - {source: steen-seebach-2e, locator: "Example 55, p. 78", note: "on the positive integers, a set being open when with each odd number it contains the next even number"}
forms:
  subject: the Hjalmar Ekdal topology
---
## Definition

The **Hjalmar Ekdal topology** is the product $\mathbb{N} \times S$ of the
[countably infinite discrete space](../discrete-naturals/index.md) $\mathbb{N}$ with
[Sierpiński space](../sierpinski-space/index.md) $S = \{0, 1\}$, whose open sets are
$\emptyset$, $\{1\}$ and $S$. Each pair $\{n\} \times S$ is open and closed and is a copy of $S$,
so the space is the disjoint sum of countably many copies of Sierpiński space. A set $U$ is open
exactly when, for every $n$, $(n, 0) \in U$ implies $(n, 1) \in U$.

Sending $(k, b)$ to $2k + b$ turns this into a topology on $\mathbb{N}$:
[the open sets are the sets that contain $2k + 1$ whenever they contain $2k$](results/integers.md).
Numbering from $1$ instead, the pairs become $\{2k - 1, 2k\}$, and a set is open when with each odd
number it contains the next even number.

## Description

The space is [T₀](../../theorems/product-t0.md), since Sierpiński space is, but
[not T₁](../../theorems/product-t1.md): the point $(n, 0)$ lies in the closure of $\{(n, 1)\}$. Like
Sierpiński space it is [normal](../../theorems/product-with-discrete-first-factor-normal.md), and even
[completely normal](../../theorems/product-with-discrete-first-factor-completely-normal.md), but
[not regular](../../theorems/product-regular.md).

Every point has a finite open neighbourhood, so the space is
[weakly locally compact](../../theorems/product-weakly-locally-compact.md), and it is
[second countable](../../theorems/product-second-countable.md). It is
[not limit point compact](limit-point-compact.md): the closed points $(n, 0)$ form an infinite
set with no accumulation point. It is [scattered](../../theorems/product-scattered.md), since
every nonempty set has a point isolated in it: one of the form $(n, 1)$ if there is one, and
otherwise any of its points.
