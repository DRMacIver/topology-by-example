---
name: Cardinality
status: lean
lean: TopologyByExample.OrdinalCardinalityRemainder.vaughan
order: 10
---
## Statement

The space has cardinality $\aleph_1$.

## Proof

Each countable ordinal $\alpha$ contributes countably many column points $(\alpha, i)$ ($i \in \mathbb{N}$) and at most two additional points ($t_\alpha$, or $h_\alpha$ and $k_\alpha$), so the cardinality is at most $\aleph_1 \cdot \aleph_0 = \aleph_1$. Conversely, the map $\alpha \mapsto (\alpha, 0)$ embeds $\omega_1$ into $V$, giving cardinality at least $\aleph_1$. Hence $|V| = \aleph_1$. $\blacksquare$
