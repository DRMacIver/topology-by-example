---
name: Connected Hausdorff locally Euclidean (possibly with boundary) spaces have cardinality at most continuum
kind: implication
hypotheses: [connected, t2, locally-euclidean-half-space]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.card_le_continuum_of_connected_of_locallyEuclideanHalf_of_t2
---
## Statement

Every [connected](../properties/connected.md), [Hausdorff](../properties/t2.md), [locally Euclidean (possibly with boundary)](../properties/locally-euclidean-half-space.md) space has [cardinality at most continuum](../properties/cardinality-at-most-c.md).

## Proof

If $X$ is empty, then $|X| = 0 \le \mathfrak{c}$; otherwise pick $x_0 \in X$. Every point has a second-countable open neighbourhood (homeomorphic to an open subset of a Euclidean half-space), so $X$ is first countable and each chosen chart neighbourhood has cardinality at most $\mathfrak{c}$. Build a transfinite sequence $(A_\alpha)_{\alpha < \omega_1}$ starting from $A_0 = \{x_0\}$ and, for $\alpha>0$, letting $A_\alpha$ be the closure of the union of all chosen chart neighbourhoods centred at points in $\bigcup_{\beta < \alpha} A_\beta$. By transfinite induction, for each $\alpha < \omega_1$ the union $\bigcup_{\beta < \alpha} A_\beta$ is a countable union of sets of cardinality at most $\mathfrak{c}$, so the union of the corresponding chart neighbourhoods has cardinality at most $\aleph_0 \cdot \mathfrak{c} \cdot \mathfrak{c} = \mathfrak{c}$; by first countability and Hausdorffness, every point of its closure is the limit of a sequence in it, so $|A_\alpha| \le \mathfrak{c}^{\aleph_0} = \mathfrak{c}$. Their union $M = \bigcup_{\alpha < \omega_1} A_\alpha$ is nonempty, open (each point brings its chart neighbourhood into the next stage), and closed (every sequence in $M$ lies in some $A_\alpha$ by the uncountable cofinality of $\omega_1$, and by first countability its limit lies in the closed set $A_\alpha \subseteq M$). By connectedness $M = X$, and since $\aleph_1 \le \mathfrak{c}$ we obtain $|X| \le \aleph_1 \cdot \mathfrak{c} = \mathfrak{c}$. $\blacksquare$
