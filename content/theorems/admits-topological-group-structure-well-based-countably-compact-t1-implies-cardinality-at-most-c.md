---
name: Well-based countably compact T₁ topological groups have cardinality at most 𝔠
kind: implication
hypotheses:
  - admits-topological-group-structure
  - well-based
  - countably-compact
  - t1
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.cardinal_le_continuum_of_wellBased_countablyCompact_t1_topGroup
---
## Statement

Every [well-based](../properties/well-based.md), [countably compact](../properties/countably-compact.md), [T₁](../properties/t1.md) space that [admits a topological group structure](../properties/admits-topological-group-structure.md) has [cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md).

## Proof

Equip $X$ with a compatible topological group structure; in particular $X$ is nonempty with identity element $1 \in X$. By left translation, every point has a neighbourhood base homeomorphic to the neighbourhood base at $1$, so either $1$ has a countable neighbourhood base or it does not.

If $1$ has a countable neighbourhood base, then by left translation $X$ is first countable. By the Birkhoff–Kakutani theorem, a first countable topological group is pseudometrisable, and therefore has a $\sigma$-locally finite base. Because $X$ is countably compact, each locally finite layer of that base contains only finitely many nonempty sets (otherwise picking one point from each of infinitely many distinct nonempty members yields an infinite closed discrete set). Hence $X$ is second countable. Since $X$ is also T₁ (and therefore T₀), [every second countable T₀ space has cardinality at most $\mathfrak{c}$](second-countable-t0-implies-cardinality-at-most-c.md), giving $|X| \le \mathfrak{c}$.

If $1$ does not have a countable neighbourhood base, let $\mathcal{B}$ be a neighbourhood base at $1$ well-ordered by reverse inclusion. No countable subset of $\mathcal{B}$ is cofinal, so for any countable sequence of neighbourhoods $(U_n)_{n \in \mathbb{N}}$ of $1$, choosing $B_n \in \mathcal{B}$ with $B_n \subseteq U_n$ yields an upper bound $B \in \mathcal{B}$ with $B \subseteq \bigcap_n B_n \subseteq \bigcap_n U_n$. Thus every countable intersection of neighbourhoods of $1$ is a neighbourhood of $1$; by left translation, every $G_\delta$ set in $X$ is open, so $X$ is a P-space. In any T₁ P-space, every countable subset is closed and discrete. By countable compactness, $X$ cannot contain an infinite closed discrete subset, so $X$ is finite. A finite T₁ space is discrete, so $\{\{1\}\}$ is a countable neighbourhood base at $1$, a contradiction. $\blacksquare$
