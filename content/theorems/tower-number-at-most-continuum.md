---
name: The tower number is at most the continuum
kind: general
status: lean
lean: TopologyByExample.towerNumber_le_continuum
references:
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), §3, p. 116", note: "the cardinals there, 𝔱 among them, are at most 𝔠"}
---
## Statement

The [tower number](../axioms/tower-number-aleph-one.md) satisfies
$\mathfrak{t} \le \mathfrak{c}$.

## Proof

Let $(T_i)_{i \in L}$ be a tower whose index set $L$ is an ordinal of cardinality
$\mathfrak{t}$. For $i < j$ in $L$ the set $T_i \setminus T_j$ is infinite, so
$T_i \ne T_j$. So $i \mapsto T_i$ is an injection of $L$ into the set of subsets
of $\mathbb{N}$, which has cardinality $2^{\aleph_0} = \mathfrak{c}$.
$\blacksquare$
