---
name: Pointed contractions along the countable ordinals
kind: general
concerns:
  properties: [alexandrov, countably-compact, ultraconnected, cardinality-aleph-one, pointed-contractions]
status: lean
lean: TopologyByExample.PointedContractions.of_le_aleph_one
---
## Statement

Let $X$ be a [countably compact](../properties/countably-compact.md)
[ultraconnected](../properties/ultraconnected.md)
[Alexandrov space](../properties/alexandrov.md) of size at most
$\aleph_1$. Then $X$ admits
[pointed contractions at every point](../properties/pointed-contractions.md).

## Proof

Fix $e \in X$ and write $x \leq y$ when $x \in \overline{\{y\}}$.
List the points of $X$ as $(a_\alpha)_{\alpha < \omega_1}$, allowing
repetitions. Here $\omega_1$ is the first uncountable ordinal.

Choose points $c_\alpha$ by transfinite recursion. At stage $\alpha$
take $c_\alpha$ to be a
[common specialisation](countably-compact-ultraconnected-common-specialisation.md)
of $e$, $a_\alpha$ and all $c_\beta$ with $\beta < \alpha$. This is
possible because each $\alpha < \omega_1$ is countable.

The list beginning with $e$ and continuing with the $c_\alpha$ in
ordinal order is decreasing in the specialisation preorder, allowing
equality. Every $a_\alpha$ lies above $c_\alpha$. Thus the
[chain criterion](alexandrov-pointed-contraction-from-chain.md)
gives a contraction fixing $e$. $\blacksquare$
