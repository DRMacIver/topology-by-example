---
name: A space of branches and limits of cylinders
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "(TopologyByExample.Davis.leaf_injective.nontrivial).to_nonempty"}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "TopologyByExample.Davis.leaf_injective.nontrivial"}
lean:
  type: TopologyByExample.Davis.Point
  module: TopologyByExample.Spaces.DavisSeparation
references:
  - {source: davis-1980, locator: "Example 2.1, with a different choice of cylinders"}
forms:
  subject: the space of branches and limits of cylinders
---
## Definition

Let $D$ be a discrete alphabet of cardinality $\mathfrak c$. The
**branches** are the elements of $D^{\mathbb N}$, with coordinates
numbered from zero. Write $[x]_k$ for the set of branches that agree
with $x$ through coordinate $k$ inclusive.

Add one point $t=(w,(u_n)_{n\in\mathbb N})$ for each $w\in\mathbb N$
and each sequence of branches with pairwise distinct first letters.
Choose distinct letters $c_t\in D$ for the added points. This is
possible since $\mathfrak c^{\aleph_0}=\mathfrak c$.

For this $t$, let $B(t,n)$ consist of the branches agreeing with
$u_n$ through $w$ and having letter $c_t$ in positions $w+1$
through $w+1+n$. Use the following neighbourhood bases.

* At a branch $x$ take the cylinders $[x]_k$.
* At an added point $t$ take
  $V(t,r)=\{t\}\cup\bigcup_{n\ge r}B(t,n)$ for $r\in\mathbb N$.

## Description

The space has a [$\sigma$-disjoint base](sigma-disjoint-base.md)
which is also [$\sigma$-locally countable](sigma-locally-countable-base.md).
Yet no [$\sigma$-locally finite $\pi$-base](sigma-locally-finite-pi-base.md)
exists. The obstruction comes from the freedom to choose first letters
in the sequences defining the added points.
