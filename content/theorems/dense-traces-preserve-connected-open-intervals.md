---
name: Connected open intervals in refinements of the Euclidean topology
kind: general
concerns: {properties: [connected, biconnected]}
status: lean
lean: TopologyByExample.RealExtension.DenseTrace.isPreconnected_preimage_of_isOpen
---
## Statement

Let $e : X \to \mathbb{R}$ be a continuous bijection, and let $D \subseteq \mathbb{R}$ be dense in the Euclidean topology. Suppose that every neighbourhood of each $x \in X$ contains $e^{-1}(D \cap W)$ for some Euclidean neighbourhood $W$ of $e(x)$. Then $e^{-1}(V)$ is [connected](../properties/connected.md) whenever $V \subseteq \mathbb{R}$ is a connected Euclidean open set.

## Proof

Use the bijection $e$ to identify $X$ with $\mathbb{R}$, so that $X$ carries a topology $\tau$ finer than the Euclidean topology $\tau_E$ on $\mathbb{R}$.

*Every nonempty $\tau$-open set meets $D$.* Given a nonempty $O \in \tau$ and $x \in O$, the hypothesis supplies a $\tau_E$-open neighbourhood $W$ of $x$ with $D \cap W \subseteq O$. Because $D$ is $\tau_E$-dense and $W$ is nonempty and $\tau_E$-open, $D \cap W$ is nonempty, so $O \cap D \ne \emptyset$.

*Equality of closures for $\tau$-open sets.* Let $O \in \tau$. Because $\tau$ is finer than $\tau_E$, every $\tau_E$-closed set is $\tau$-closed, so $\overline{O}^{\tau} \subseteq \overline{O}^{\tau_E}$. Conversely, let $x \in \overline{O}^{\tau_E}$ and let $N$ be any $\tau$-neighbourhood of $x$. Choose a $\tau_E$-open neighbourhood $W$ of $x$ with $D \cap W \subseteq N$. Then $O \cap W$ is nonempty (as $x \in \overline{O}^{\tau_E}$) and belongs to $\tau$ (as $O \in \tau$ and $W \in \tau_E \subseteq \tau$), so $O \cap W$ meets $D$. Any point in $O \cap W \cap D$ belongs to $O \cap N$, whence $x \in \overline{O}^{\tau}$. Thus $\overline{O}^{\tau} = \overline{O}^{\tau_E}$.

*Connectedness of $V$ in $\tau$.* Let $V \subseteq \mathbb{R}$ be a connected $\tau_E$-open set, and suppose $V = A \cup B$ is a partition of $V$ into disjoint sets $A$ and $B$ that are open in the subspace $(V, \tau|_V)$. Since $V \in \tau_E \subseteq \tau$, both $A$ and $B$ belong to $\tau$, and being complements in $V$, both are closed in $(V, \tau|_V)$. By the equality of closures,
$$A = \overline{A}^{\tau} \cap V = \overline{A}^{\tau_E} \cap V,$$
so $A$ is closed in $(V, \tau_E|_V)$, and likewise $B$ is closed in $(V, \tau_E|_V)$. Because $V$ is connected in $\tau_E$, one of $A$ or $B$ must be empty. Hence $V$ is connected in $\tau$. $\blacksquare$
