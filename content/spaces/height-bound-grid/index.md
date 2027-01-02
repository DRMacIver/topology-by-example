---
name: 'Grid with height bounds'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: 'TopologyByExample.Alpha.Transversal.Paths.Heights'
  module: TopologyByExample.Spaces.TransversalPaths
forms:
  subject: 'the grid with height bounds'
---
## Definition

Take the same pairs $(p,m)$, origin $o$ and cones $C(z,k)$ as for
the [grid tested at finite-support paths](../finite-support-grid/index.md).
Choose a [$\mathfrak b$-scale](../../theorems/bounding-scales.md)
$(f_i)_{i<\mathfrak b}$ of strictly increasing functions
$\mathbb N\to\mathbb N$ with positive values. Let $b_i$ be the
characteristic function of the range of $f_i$. Fix this choice
throughout the constructions using this space.

Say $A$ passes the test if it meets the following two requirements.

* For each infinite binary sequence $z$ with infinitely many ones
  that is different from every $b_i$, some cone $C(z,k)$ misses $A$.
* For each $i$ there is $k$ such that every $(p,m)\in A\cap C(b_i,k)$
  satisfies $m\le f_i(|p|)$.

Declare a set open if it omits $o$ or contains all but finitely many
points of each set passing the test.

## Description

These are exactly the [conditions for convergence](../../theorems/transversal-path-tests.md)
of a set to $o$. The [partial transversal dichotomy](partial-transversal-dichotomy.md)
[holds in every finite power](../../theorems/transversal-path-finite.md)
but [fails in the countable power](../height-bound-grid-power/partial-transversal-dichotomy.md).
The [full dichotomy](full-transversal-dichotomy.md) holds in
[exactly the powers with fewer than $\mathfrak b$ factors](../../theorems/transversal-path-powers.md).
