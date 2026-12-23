---
name: "Bouquet of copies of a countable connected space along an ultrafilter"
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RoyUltraBouquet
  module: TopologyByExample.Spaces.Bouquets
forms:
  subject: "the bouquet of copies of a countable connected space along an ultrafilter"
---
## Definition

Let $X$ be the [space of dyadic step functions with values in Roy's lattice without its lowest line](../dyadic-steps-roy-lattice-upper/index.md). It is a countable connected space that is locally connected, Urysohn and semiregular. Let $b\in X$ be the constant function whose value is the ideal point of Roy's lattice.

Take countably many copies of $X$ and identify their points $b$ with one point $p$. Let $Y$ be the resulting set, and for $n\in\mathbb N$ let $c_n\colon X\to Y$ be the inclusion of the $n$-th copy, so that $c_n(b)=p$.

Fix an ultrafilter $\mathcal U$ on $\mathbb N$ that contains the complement of every finite set. A set $U\subseteq Y$ is open if $c_n^{-1}(U)$ is open in $X$ for every $n$ and, whenever $p\in U$, the set $\{n:c_n(X)\subseteq U\}$ belongs to $\mathcal U$. These conditions are preserved by finite intersections, since $\mathcal U$ is closed under finite intersections. They are preserved by arbitrary unions, since $\mathcal U$ is closed under supersets.

## Description

The space is [countable](countable.md), [connected](connected.md) and [locally connected](locally-connected.md). It is [Urysohn](urysohn.md) and [semiregular](semiregular.md). It is [not sequential](sequential.md), because no sequence that contains one point different from $p$ from each of infinitely many copies converges to $p$. The [bouquet with the quotient topology](../roy-steps-bouquet/index.md) uses the same copies of $X$, and it is [Fréchet–Urysohn](../roy-steps-bouquet/frechet-urysohn.md).
