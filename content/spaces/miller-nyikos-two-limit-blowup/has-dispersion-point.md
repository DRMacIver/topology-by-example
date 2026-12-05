---
value: false
status: lean
lean: TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp.not_hasDispersionPoint
lean_proof: TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp.not_hasDispersionPoint required_pos_diamond
---
## Proof

Let $z \in X(D)$ and set $E = M \setminus \{p, \pi(z)\}$, where $\pi : X(D) \to M$ is the first projection. Removing one point from a nontrivial $T_1$ widely connected space leaves a widely connected space, so removing $p$ and $\pi(z)$ from $M$ leaves $E$ connected. Since $M$ is infinite, $E$ has at least two points. Its image under the continuous graph embedding $x \mapsto (x, g(x))$ is a connected subset of $X(D) \setminus \{z\}$ with at least two points, so $X(D) \setminus \{z\}$ is not totally disconnected. Thus $X(D)$ has no dispersion point. $\blacksquare$
