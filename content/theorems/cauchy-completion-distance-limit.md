---
name: The completion distance is the limit of representative distances
kind: general
status: lean
lean: TopologyByExample.CauchySequenceCompletion.distance_limit
references:
  - {source: steen-seebach-2e, locator: 'Example 137, p. 154'}
---
## Statement

For any two Cauchy sequences $(x_n)_{n \in \mathbb{N}}$ and $(y_n)_{n \in \mathbb{N}}$ in a metric space $(X, d)$, the sequence of distances $d(x_n, y_n)$ converges to the distance between their equivalence classes in the [Cauchy completion](cauchy-sequence-completion.md):
$$d(x_n, y_n) \longrightarrow d^*\bigl([(x_n)], [(y_n)]\bigr).$$

## Proof

Map both sequences isometrically into a metric completion $\widehat{X}$ via its dense isometric embedding $j : X \to \widehat{X}$. Then $(j(x_n))$ and $(j(y_n))$ are Cauchy sequences in the complete metric space $\widehat{X}$, so they converge to limits $a, b \in \widehat{X}$. Because $j$ is an isometry and the metric on $\widehat{X}$ is continuous,
$$d(x_n, y_n) = d\bigl(j(x_n), j(y_n)\bigr) \longrightarrow d(a, b).$$
By the isometric identification of the sequence quotient $X^*$ with $\widehat{X}$ established in the [Cauchy completion construction](cauchy-sequence-completion.md), $d(a, b) = d^*([(x_n)], [(y_n)])$. $\blacksquare$
