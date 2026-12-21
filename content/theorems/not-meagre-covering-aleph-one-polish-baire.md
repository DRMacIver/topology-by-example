---
name: 'The $\aleph_1$-Baire category theorem for crowded Polish spaces under $\mathrm{cov}(\mathcal{M}) > \aleph_1$'
kind: general
status: lean
axioms: ['~meagre-covering-aleph-one']
lean: TopologyByExample.CohenAndRandomTopology.not_meagreCoveringNumber_eq_aleph_one_polish_baire_aleph_one
concerns:
  properties: [polish, has-isolated-point]
references:
- source: blass-2003-combinatorial-cardinal
  locator: §5
- source: kunen-1980-independence-proofs
  locator: Chapter II, §2
---
## Statement

Assume [$\mathrm{cov}(\mathcal{M}) > \aleph_1$](../axioms/meagre-covering-aleph-one.md). In every [Polish](../properties/polish.md) space $P$ with [no isolated points](../properties/has-isolated-point.md), the intersection $\bigcap_{i \in I} U_i$ of any family $(U_i)_{i \in I}$ of at most $\aleph_1$ dense open subsets of $P$ is dense in $P$.

## Proof

Let $V \subseteq P$ be any nonempty open subset. Because $V$ is an open subspace of a Polish space with no isolated points, $V$ is itself a nonempty Polish space with no isolated points. By the [dense $G_\delta$ Baire-space embedding theorem](crowded-polish-baire-embedding.md), there is an embedding $e : \mathbb{N}^{\mathbb{N}} \to V$ with dense range.

For each $i \in I$, the open set $V \cap U_i$ is dense in $V$, so $V \setminus U_i$ is closed and nowhere dense in $V$. Because $e$ is an embedding with dense range, the preimage $F_i = e^{-1}(V \setminus U_i)$ is nowhere dense in $\mathbb{N}^{\mathbb{N}}$, hence meagre. Since $|I| \le \aleph_1 < \mathrm{cov}(\mathcal{M})$, the family $\{F_i : i \in I\}$ does not cover $\mathbb{N}^{\mathbb{N}}$. Picking $b \in \mathbb{N}^{\mathbb{N}} \setminus \bigcup_{i \in I} F_i$ gives $e(b) \in V \cap \bigcap_{i \in I} U_i$. As $V$ was arbitrary, $\bigcap_{i \in I} U_i$ is dense in $P$. $\blacksquare$
