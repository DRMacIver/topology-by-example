---
name: Cardinality
status: lean
lean: TopologyByExample.TychonoffCorkscrew.cardinality
order: 30
---
## Statement

The Tychonoff corkscrew $X$ has cardinality $\aleph_1$.

## Proof

Each [deleted Tychonoff plank](../../deleted-tychonoff-plank/results/cardinality.md) has cardinality $\aleph_1$. The pre-gluing space $Z$ consists of countably many copies $P_n$ ($n \in \mathbb{Z}$) and two ends $a^-, a^+$, so $|Z| = \aleph_0 \cdot \aleph_1 + 2 = \aleph_1$. Because $q : Z \to X$ is surjective, $|X| \le \aleph_1$. Conversely, the [embedding of a single plank quadrant](closed-plank.md) $q_0 : P \to X$ gives $\aleph_1 = |P| \le |X|$. Therefore $|X| = \aleph_1$. $\blacksquare$
