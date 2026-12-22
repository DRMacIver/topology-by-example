---
name: "Tree of copies of Roy's lattice with shared branches"
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RoySharedLadder
  module: TopologyByExample.Spaces.ConnectedNoSequences
forms:
  subject: "the tree of copies of Roy's lattice with shared branches"
---
## Definition

Let $X$ be [Roy's lattice without its lowest line](../roy-lattice-upper/index.md), and let $b$ be its ideal point. Let $\mathcal U$, $Y$ and $p$ be as in the definition of the [tree of copies of Roy's lattice](../roy-ladder/index.md). So an index is a finite sequence of letters $(o,n)$ with $n\in\mathbb N$ and with $o$ a point of $X$ or the blank symbol $*$. The set $Y$ consists of the points $(s,x)$, where $s$ is an index and $x\in X$, and all points $(s,b)$ are identified with $p$.

A set $U\subseteq Y$ is open if for every index $s$ and every $x\in X$ with $(s,x)\in U$ there is a neighbourhood $V$ of $x$ in $X$ such that
$$\{n\in\mathbb N:(s^\frown(*,n),y)\in U\text{ for all }y\in V\}\in\mathcal U.$$
So all points of a copy are approximated in the same further copies, those with index $s^\frown(*,n)$. In the tree of copies of Roy's lattice each point $x$ also has the copies with index $s^\frown(x,n)$ of its own.

These sets are closed under arbitrary unions and finite intersections. The auxiliary topology in the definition of that tree requires the same condition and a second one. So the present topology is finer than the auxiliary topology, and hence it is finer than the topology of that tree.

## Description

The space is [countable](countable.md) and [Urysohn](urysohn.md), and $p$ is a dispersion point. So the space is [connected, but it becomes totally disconnected when $p$ is removed](has-dispersion-point.md). All its convergent sequences are [eventually constant](sequentially-discrete.md). It is [not semiregular](semiregular.md), while the [tree of copies of Roy's lattice](../roy-ladder/index.md) is [semiregular](../roy-ladder/semiregular.md).
