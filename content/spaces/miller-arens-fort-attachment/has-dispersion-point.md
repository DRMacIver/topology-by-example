---
value: false
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerArensFort.not_hasDispersionPoint
lean_proof: TopologyByExample.S2MillerRefinements.MillerArensFort.not_hasDispersionPoint required_pos_ch
---
## Proof

Let $p \in X = M^{\circ} \sqcup D$. Because $M$ is a nontrivial $T_1$ biconnected space with no dispersion point, removing any finite subset of $M$ leaves a connected subset with at least two points.

*Case $p \in D$.* The open subspace $M^{\circ} = M \setminus \{p_0\}$ is a connected subset of $X \setminus \{p\}$ with at least two points, so $X \setminus \{p\}$ is not totally disconnected.

*Case $p \in M^{\circ}$.* The subspace $M \setminus \{p_0, p\} = M^{\circ} \setminus \{p\}$ is a connected subset of $X \setminus \{p\}$ with at least two points, so $X \setminus \{p\}$ is not totally disconnected.

Hence no point of $X$ is a dispersion point. $\blacksquare$
