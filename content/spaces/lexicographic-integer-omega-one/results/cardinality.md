---
name: Cardinality
status: lean
lean: TopologyByExample.LexicographicIntegerOmegaOne.cardinality_eq
order: 1
---
## Statement

The space has cardinality $2^{\aleph_1}$.

## Proof

Its underlying set is $\mathbb{Z}^{\omega_1}$, so its cardinality is $\aleph_0^{\aleph_1}$. The inequalities $2 \le \aleph_0 \le 2^{\aleph_0}$ give
$$
2^{\aleph_1} \le \aleph_0^{\aleph_1} \le (2^{\aleph_0})^{\aleph_1} = 2^{\aleph_0 \cdot \aleph_1} = 2^{\aleph_1}.
$$
Thus equality holds. $\blacksquare$
