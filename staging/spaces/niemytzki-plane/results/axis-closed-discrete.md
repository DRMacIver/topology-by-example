---
name: The axis is closed, discrete, of cardinality continuum
status: lean
lean: TopologyByExample.Niemytzki.isClosed_discreteTopology_mk_axis
order: 3
references:
  - {source: willard, locator: "Exercise 6A.5, Exercise 6B.2, 15.3(b)"}
---
## Statement

The $x$-axis $L$ is closed in $N$, the subspace topology on $L$ is discrete, and $L$ has
cardinality $\mathfrak{c}$.

## Proof

The complement of $L$ is $H$, which [is open](open-half-plane-euclidean.md), so $L$ is closed. For
$x \in \mathbb{R}$ the set $\{(x, 0)\} \cup D_1(x)$ is open in $N$ and meets $L$ only in $(x, 0)$,
since $D_1(x) \subseteq H$; so every point of $L$ is open in the subspace $L$. Finally
$x \mapsto (x, 0)$ is a bijection from $\mathbb{R}$ onto $L$, so $|L| = \mathfrak{c}$.
$\blacksquare$
