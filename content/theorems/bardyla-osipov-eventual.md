---
name: Eventual constancy below the top of a complete linear order
kind: general
status: lean
lean: TopologyByExample.BardylaOsipov.eventually_const_of_pseudocharacter
concerns:
  properties: [t1]
references:
  - {source: bardyla-osipov-2020, locator: "Lemma 2", note: 'For the interval below a regular cardinal greater than $\kappa^+$.'}
---
## Statement

Let $\kappa$ be an infinite cardinal, with successor cardinal $\kappa^+$. Let $M$ be a complete linear order with at least two elements, greatest element $t$ and the [order topology](../glossary/order-topology.md). Assume every set of at most $\kappa^+$ elements below $t$ has supremum strictly below $t$.

Let $R$ be [T₁](../properties/t1.md) with *pseudocharacter* at most $\kappa$, meaning that each singleton is the intersection of at most $\kappa$ open sets. Every continuous $f:M\setminus\{t\}\to R$ is constant on some tail $\{x:s\le x<t\}$ with $s<t$.

## Proof

Suppose that $f$ is constant on no tail. We shall construct two increasing families converging to a common point with different images at each stage, then show that their images must eventually agree.

*The two families.* Regard $\kappa^+$ as the least [ordinal](../glossary/ordinal-and-cofinality.md) of that cardinality. For each $i<\kappa^+$ in turn put
$$
 x_i=\sup\{y_j:j<i\},
$$
taking $x_0$ to be the least element of $M$. We have $x_i<t$ by the supremum hypothesis. Choose $y_i$ with $x_i<y_i<t$ and $f(x_i)\ne f(y_i)$, possible since $f$ is nonconstant on the tail starting at $x_i$. Since $x_i<y_i\le x_{i+1}$, the two families have the same supremum $z$, and $z<t$ by the same hypothesis. Both converge to $z$ in the order topology. Indeed they never exceed $z$ and eventually lie above any point below $z$.

*Agreement of the images.* Write $\{f(z)\}=\bigcap\mathcal U$ with $\mathcal U$ a family of at most $\kappa$ open sets. For each $U\in\mathcal U$ there is an index $i_U<\kappa^+$ from which both images belong to $U$, by continuity. The supremum of the $i_U$ is still below $\kappa^+$, since the union of at most $\kappa$ ordinals of cardinality at most $\kappa$ has cardinality at most $\kappa$. From that index on both images equal $f(z)$, contradicting the choice of $y_i$. $\blacksquare$
