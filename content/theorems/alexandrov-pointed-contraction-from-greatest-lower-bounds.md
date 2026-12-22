---
name: A pointed contraction from greatest lower bounds with a basepoint
kind: general
concerns:
  properties: [alexandrov, pointed-contractions]
status: lean
lean: TopologyByExample.PointedContractions.of_common_specialization
---
## Statement

Let $e$ be a point of an [Alexandrov space](../properties/alexandrov.md)
$X$. In the specialisation preorder $x \leq y$ if
$x \in \overline{\{y\}}$. If every pair $x,e$ has a greatest lower
bound, then $X$ admits a
[pointed contraction](../properties/pointed-contractions.md) at $e$.

## Proof

Choose a greatest lower bound $f(x)$ of $x$ and $e$ for each $x$,
taking $f(e)=e$. If $x \leq y$, then $f(x)$ is a lower bound for
$y,e$, so $f(x) \leq f(y)$. This makes $f$ continuous, since the open
sets are precisely the upward closed sets. Indeed the least open
neighbourhood of $x$ consists of the points $y$ with $x \leq y$.

Let $g$ be either the identity or the constant map at $e$.
Since $f(x) \leq g(x)$, using $g$ up to time $1$ and switching to $f$
at time $1$ gives a homotopy. The inverse image of any open $U$ is
$$
([0,1) \times g^{-1}(U)) \cup ([0,1] \times f^{-1}(U)),
$$
which is open. Both homotopies fix $e$. Following the first by the
reverse of the second gives a pointed contraction. $\blacksquare$
