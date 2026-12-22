---
name: "Roy's lattice without its lowest line"
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RoyLattice.Upper
  module: TopologyByExample.Spaces.RoyLattice
forms:
  subject: "Roy's lattice without its lowest line"
references:
  - {source: steen-seebach-2e, locator: 'Examples 126–127, pp. 143–145'}
---
## Definition

Let $C_1,C_2,\dots$ be the pairwise disjoint dense subsets of $\mathbb Q$ in the definition of [Roy's lattice space](../roy-lattice-space/index.md) $Y$. In $Y$ remove all points $(r,1)$ of line $1$, and give the remaining set $X$ the subspace topology. So $X$ consists of the points $(r,i)$ with $i\ge2$ and $r\in C_i$ and of the ideal point $\omega$. It is the basic tail $T_1$ of $Y$, so it is open in $Y$.

The basic neighbourhoods of a point $(r,i)$ are the sets $B(r,i;a,b)$ with rational $a<r<b$. If $i$ is even, this set consists of the points $(s,i)$ with $s\in(a,b)$. If $i$ is odd, it consists of the points $(s,j)$ with $s\in(a,b)$ and $j\in\{i-1,i,i+1\}$. The basic neighbourhoods of $\omega$ are the tails $T_n$ with $n\ge1$, which consist of $\omega$ and all points on lines $j\ge2n$.

## Description

The space is [countable](countable.md), [first countable](first-countable.md), [Urysohn](urysohn.md) and [semiregular](semiregular.md), and $\omega$ is a [dispersion point](has-dispersion-point.md). So it is a countable connected space that is both Urysohn and semiregular. [Roy's lattice space](../roy-lattice-space/index.md) itself is [not semiregular](../roy-lattice-space/semiregular.md).
