---
name: The deleted integer presentation
status: lean
lean: TopologyByExample.DeletedIntegerContinuum.presentationHomeomorph
order: 1
---
## Statement

The product of the discrete natural numbers and the indiscrete real line is homeomorphic to
$\mathbb{R} \setminus \mathbb{Z}$ with the topology whose open sets are arbitrary unions of the
open intervals $(n, n + 1)$ for $n \in \mathbb{Z}$.

## Proof

Sending $x \in \mathbb{R} \setminus \mathbb{Z}$ to $(\lfloor x \rfloor, x - \lfloor x \rfloor)$
identifies $\mathbb{R} \setminus \mathbb{Z}$ with the product of the discrete integers
$\mathbb{Z}$ and the indiscrete open interval $(0, 1)$, as proved in the
[interval decomposition](../../odd-even/results/deleted-integer.md). Any bijection between
$\mathbb{Z}$ and $\mathbb{N}$ is a homeomorphism for their discrete topologies, and any bijection
between $(0, 1)$ and $\mathbb{R}$ is a homeomorphism for their indiscrete topologies. Taking the
product of these two homeomorphisms yields the required homeomorphism. $\blacksquare$
