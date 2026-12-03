---
name: Compact subsets of concentrated sets are countable
kind: general
status: lean
lean: TopologyByExample.ScaleSets.countable_compact_of_concentrated
references:
- source: tsaban-2017-selection
  locator: Lemma 1.5
- source: tsaban-zdomskyy-2010-scales
  locator: Lemma 2.19 and Theorem 2.20
---
## Statement

Suppose $A \subseteq 2^{\mathbb{N}}$ is [$\kappa$-concentrated](bounding-scale-concentration.md) on a countable set $Q \subseteq 2^{\mathbb{N}}$, where $\kappa \le \mathfrak{c}$. Then every compact subset of $A$ is countable.

## Proof

Suppose for a contradiction that a compact subset $K \subseteq A$ is uncountable. We first extract a nonempty perfect subset of $K$. Fix a countable base $\mathcal{B}$ for $2^{\mathbb{N}}$, and let $U$ be the union of all $B \in \mathcal{B}$ such that $B \cap K$ is countable. Because $\mathcal{B}$ is countable, $U \cap K$ is countable. The remaining set $P = K \setminus U$ is closed in $K$ (hence closed in the compact Hausdorff space $2^{\mathbb{N}}$), and it is nonempty since $K$ is uncountable. Every neighbourhood of any point $x \in P$ contains some $B \in \mathcal{B}$ with $x \in B$; then $B \cap K$ is uncountable (otherwise $B \subseteq U$, contradicting $x \in P$), and removing the countable set $U \cap K$ leaves uncountably many points of $P$ in $B$. Thus $P$ has no isolated points, so $P$ is a nonempty perfect subset of the complete metric space $2^{\mathbb{N}}$.

By the [Cantor injection into a perfect complete metric set](perfect-complete-metric-cantor-injection.md), there is a continuous injection $f : 2^{\mathbb{N}} \to P$. Identify $2^{\mathbb{N}}$ with $2^{\mathbb{N}} \times 2^{\mathbb{N}}$ via a homeomorphism $h : 2^{\mathbb{N}} \times 2^{\mathbb{N}} \to 2^{\mathbb{N}}$ (for instance, interleaving coordinates). Because $f \circ h$ is injective and $Q$ is countable, the preimage $(f \circ h)^{-1}(Q)$ is countable, so its first-coordinate projection omits some $y \in 2^{\mathbb{N}}$ (as $2^{\mathbb{N}}$ is uncountable). The map $z \mapsto f(h(y, z))$ is then a continuous injection from $2^{\mathbb{N}}$ into $P \setminus Q$.

Let $C \subseteq P \setminus Q \subseteq K \subseteq A$ be the image of this injection. Because $2^{\mathbb{N}}$ is compact, $C$ is compact and hence closed in $2^{\mathbb{N}}$; because the map is injective, $|C| = \mathfrak{c}$. Since $C \cap Q = \emptyset$, the open set $2^{\mathbb{N}} \setminus C$ contains $Q$. Concentration of $A$ on $Q$ therefore yields
$$|C| = |A \cap C| = |A \setminus (2^{\mathbb{N}} \setminus C)| < \kappa \le \mathfrak{c},$$
contradicting $|C| = \mathfrak{c}$. $\blacksquare$
