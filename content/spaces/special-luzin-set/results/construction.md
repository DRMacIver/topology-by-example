---
name: Luzin property
status: lean
lean: TopologyByExample.SpecialLuzinSpace.isLuzinSet
---
## Statement

Assuming the [continuum hypothesis](../../../axioms/ch.md), the set $L$ is uncountable and meets every meagre subset of $G = \mathbb{Z}^{\mathbb{N}}$ in a countable set.

## Proof

A subset of $G$ is *meagre* if it is a countable union of nowhere-dense sets. Equip $G$ with the metric $d(x, x) = 0$ and $d(x, y) = 2^{-n}$ for $x \ne y$, where $n \in \mathbb{N}$ is the least index with $x(n) \ne y(n)$. This is a metric (symmetry and positivity are immediate, and the strong triangle inequality $d(x, z) \le \max(d(x, y), d(y, z))$ holds because agreement on an initial segment of coordinates is transitive), it is compatible with the product topology (the open balls are the initial-segment cylinders), and it is complete (a Cauchy sequence is eventually constant in each coordinate). By the Baire category theorem, no nonempty open subset of $G$ is meagre. Every singleton in $G$ is closed and nowhere dense (every nonempty cylinder contains infinitely many points).

*Existence of the recursive choices and uncountability.* At each countable stage $\alpha < \omega_1$, the forbidden set
$$
M_\alpha = \left(\bigcup_{\beta \le \alpha} F_\beta\right) \cup \{x_\beta, y_\beta : \beta < \alpha\}
$$
is a countable union of closed nowhere-dense sets and hence meagre. Because the map $x \mapsto r_\alpha - x$ is a homeomorphism of $G$, the translate $r_\alpha - M_\alpha$ is also meagre, and so is $M_\alpha \cup (r_\alpha - M_\alpha)$. By the Baire category theorem, there exists $x_\alpha \in G \setminus (M_\alpha \cup (r_\alpha - M_\alpha))$; setting $y_\alpha = r_\alpha - x_\alpha$ gives $x_\alpha + y_\alpha = r_\alpha$ with neither $x_\alpha$ nor $y_\alpha$ in $M_\alpha$. Since $x_\alpha \notin \{x_\beta : \beta < \alpha\}$ for every $\alpha < \omega_1$, the points $x_\alpha$ ($\alpha < \omega_1$) are pairwise distinct, so $L$ is uncountable.

*Countable intersection with meagre sets.* For any closed nowhere-dense set $F_\beta \subseteq G$, only the countably many points $\{x_\alpha, y_\alpha : \alpha < \beta\}$ chosen before stage $\beta$ can belong to $F_\beta$, so $L \cap F_\beta$ is countable. Every meagre subset of $G$ is contained in a countable union of closed nowhere-dense sets (taking the closures of the nowhere-dense pieces), so its intersection with $L$ is a countable union of countable sets and hence countable. $\blacksquare$
