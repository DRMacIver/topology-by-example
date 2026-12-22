---
name: Weakly locally compact spaces with KC square are Hausdorff
kind: implication
hypotheses: [weakly-locally-compact, kc-square]
conclusion: t2
status: lean
lean: TopologyByExample.t2Space_of_weaklyLocallyCompactSpace_of_kcSquare
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md) space
with a [KC square](../properties/kc-square.md) is [Hausdorff](../properties/t2.md).

## Proof

Let $x$ and $y$ be distinct points of $X$. Because $X$ is weakly locally compact,
there is a compact neighbourhood $K$ of $x$. The diagonal image
$\Delta(K) = \{(z, z) : z \in K\}$ is compact in $X \times X$, hence closed
because $X \times X$ is a KC space. Since $x \ne y$, we have
$(x, y) \notin \Delta(K)$, so there exist neighbourhoods $U$ of $x$ and $V$ of
$y$ with $(U \times V) \cap \Delta(K) = \emptyset$. Then $U \cap K$ and $V$ are
disjoint neighbourhoods of $x$ and $y$. $\blacksquare$
