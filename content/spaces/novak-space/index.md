---
name: Novak space
cross_ids:
  pi-base: S000109
  steen-seebach: [112]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.NovakSpace.Carrier
  module: TopologyByExample.Spaces.SetTheoretic.Bundle04
references:
  - {source: steen-seebach-2e, locator: 'Example 112, pp. 134–135'}
  - {source: gillman-jerison, locator: 'Example 9.15, pp. 135–136'}
forms:
  subject: Novak's space
---
## Definition

In the [Stone–Čech compactification $\beta\mathbb{N}$](../stone-cech-naturals/index.md), write $\hat{n}$ for the principal ultrafilter $\{A \subseteq \mathbb{N} : n \in A\}$, let $D = \{\hat{n} : n \in \mathbb{N}\}$ be the set of principal ultrafilters, and for each $A \subseteq \mathbb{N}$ write $\widehat{A} = \{u \in \beta\mathbb{N} : A \in u\}$ for the corresponding basic clopen set. Let $f : \beta\mathbb{N} \to \beta\mathbb{N}$ be the self-homeomorphism obtained by extending the permutation of $\mathbb{N}$ that swaps $2n$ and $2n + 1$ for every $n \in \mathbb{N}$. Then $f$ is a fixed-point-free involution: it swaps the complementary clopen sets $\widehat{E}$ and $\widehat{O}$ determined by the even and odd natural numbers, and it maps $D$ onto $D$ and the remainder $\mathbb{N}^* = \beta\mathbb{N} \setminus D$ onto $\mathbb{N}^*$.

Let $\kappa$ be the initial ordinal of cardinality $2^{\mathfrak{c}}$. Since $|\beta\mathbb{N}| = 2^{\mathfrak{c}}$, there are $(2^{\mathfrak{c}})^{\aleph_0} = 2^{\mathfrak{c}}$ countably infinite subsets of $\beta\mathbb{N}$; enumerate them without repetitions as $(B_\alpha)_{\alpha < \kappa}$. Recursively choose, for each $\alpha < \kappa$, a point
$$
p_\alpha \in \overline{B_\alpha} \setminus \bigl(B_\alpha \cup D \cup \{p_\beta, f(p_\beta) : \beta < \alpha\}\bigr),
$$
where the closure is taken in $\beta\mathbb{N}$. At every stage $\alpha < \kappa$, the [eligible set $\overline{B_\alpha} \setminus (B_\alpha \cup D)$ has cardinality $2^{\mathfrak{c}}$](results/selection.md), whereas $|\{p_\beta, f(p_\beta) : \beta < \alpha\}| < 2^{\mathfrak{c}}$ because $\kappa$ is an initial ordinal, so such a choice is always possible.

Put
$$
P = \{p_\alpha : \alpha < \kappa\}, \qquad X = D \cup P,
$$
and give **Novak's space** $X$ the subspace topology from $\beta\mathbb{N}$. By construction, $P$ is disjoint from $D$, the points $p_\alpha$ are pairwise distinct, and $P \cap f(P) = \emptyset$ (since $f$ is a fixed-point-free involution: $p_\alpha = f(p_\beta)$ is ruled out for $\beta < \alpha$ by the choice of $p_\alpha$, for $\alpha < \beta$ by applying $f$ to get $p_\beta = f(p_\alpha)$, and for $\alpha = \beta$ because $f$ has no fixed points).

## Description

Novak's space is [Hausdorff](t2.md), [completely regular](completely-regular.md), [separable](separable.md), [extremally disconnected](extremally-disconnected.md), and [countably compact](countably-compact.md), with [cardinality $2^{\mathfrak{c}}$](results/cardinality.md). Yet its square $X \times X$ is [not countably compact](results/square.md) and even [not pseudocompact](results/square-not-pseudocompact.md), showing that neither countable compactness nor pseudocompactness is preserved by finite products. Together with its image $f(X)$, it forms a [Novák–Terasaka pair](results/novak-terasaka-pair.md) of countably compact subspaces of $\beta\mathbb{N}$ meeting precisely in $D$ whose product is not countably compact.

Every [compact subset of $X$ is finite](results/compact-subsets.md), so the space is [not weakly locally compact](weakly-locally-compact.md) and [not σ-compact](sigma-compact.md). It is also [not sequentially compact](sequentially-compact.md), [not scattered](scattered.md), [not normal](normal.md), and [not completely normal](completely-normal.md).
