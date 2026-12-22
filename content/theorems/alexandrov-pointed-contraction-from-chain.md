---
name: A pointed contraction from a chain of specialisations
kind: general
concerns:
  properties: [alexandrov, pointed-contractions]
status: lean
lean: TopologyByExample.PointedContractions.of_specialization_chain
---
## Statement

Let $X$ be an [Alexandrov space](../properties/alexandrov.md), with
$x \leq y$ meaning $x \in \overline{\{y\}}$. Suppose $(c_i)_{i \in I}$
is indexed by a well-ordered set with least element $0$, and
$c_j \leq c_i$ whenever $i \leq j$. If every $x \in X$ lies above some
$c_i$, allowing equality, then $X$ admits a
[pointed contraction](../properties/pointed-contractions.md) at $c_0$.

## Proof

Let $i(x)$ be the least index with $c_{i(x)} \leq x$ and put
$f(x)=c_{i(x)}$. If $x \leq y$, then $i(y) \leq i(x)$ and
$f(x) \leq f(y)$. Thus $f$ is continuous, since the open sets are the
upward closed sets in this preorder. Indeed, each point's least open
neighbourhood consists of all points above it.

We have $f(c_0)=c_0$, and $f(x)$ lies below both $x$ and $c_0$.
For $g$ either the identity or the constant at $c_0$, use $g$ at
times $t < 1$ and $f$ at time $1$. This defines a homotopy fixing
$c_0$, since the inverse image of an open set $U$ is the open set
$$
([0,1) \times g^{-1}(U)) \cup ([0,1] \times f^{-1}(U)).
$$
Follow the homotopy from the identity to $f$ by the reverse of the
one from the constant map to $f$. $\blacksquare$
