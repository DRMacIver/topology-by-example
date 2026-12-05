---
value: false
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.not_hasDispersionPoint
lean_proof: TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.not_hasDispersionPoint required_pos_ch
---
## Proof

Let $p \in X = M^{\circ} \sqcup D$. Because [Miller's biconnected set](../miller-biconnected-set/index.md) is a nontrivial $T_1$ biconnected space with no dispersion point, removing any finite subset of $M$ leaves a connected subset with at least two points. If $p \in D$, then $M^{\circ} = M \setminus \{p_0\} \subseteq X \setminus \{p\}$ is connected with at least two points; if $p \in M^{\circ}$, then $M^{\circ} \setminus \{p\} = M \setminus \{p_0, p\} \subseteq X \setminus \{p\}$ is connected with at least two points. Hence no point of $X$ is a dispersion point. $\blacksquare$
