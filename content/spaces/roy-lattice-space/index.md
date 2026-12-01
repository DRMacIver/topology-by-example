---
name: "Roy's lattice space"
aliases: []
cross_ids:
  steen-seebach: [126]
  pi-base: S000123
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RoyLattice.Space
  module: TopologyByExample.Spaces.RoyLattice
forms:
  subject: "Roy's lattice space"
references:
  - {source: steen-seebach-2e, locator: 'Examples 126–127, pp. 143–145'}
  - {source: tzannes-1994-roy, locator: 'p. 556', note: 'Positive levels and the neighbourhoods at the lowest line.'}
  - {source: pi-base, locator: S000123, note: 'Identifies this space with book Example 126. Its display starts the levels at zero and the odd-line neighbourhood formula can omit its centre.'}
---
## Definition

Fix pairwise disjoint dense subsets $C_1,C_2,\ldots$ of $\mathbb Q$.
On line $i$ place the points $(r,i)$ with $r\in C_i$, and adjoin a point
$\omega$. If $I$ is a rational open interval containing $r$, a basic
neighbourhood of $(r,i)$ consists of the points with horizontal coordinate
in $I$ on the following lines. For even $i$ use only line $i$. For odd $i$
use line $i$ and each adjacent positive-numbered line. Thus at line one
the neighbourhood uses lines one and two. At $\omega$ the basic neighbourhoods
are $\omega$ together with all lines from $2n$ upwards, for $n\geq1$.

## Description

The space is [countable](countable.md) and [Urysohn](urysohn.md).
The point $\omega$ is a [dispersion point](has-dispersion-point.md). Removing
it leaves [Roy's lattice subspace](../roy-lattice-subspace/index.md).
