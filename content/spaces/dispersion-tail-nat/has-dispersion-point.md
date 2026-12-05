---
value: true
status: lean
lean: TopologyByExample.DispersionTailNat.hasDispersionPoint
---
## Proof

We show that $X$ is connected and that $X \setminus \{p\}$ is totally disconnected.

*Connectedness of $X$.* Every nonempty open set contains some point $(n, k)$, and every open neighbourhood of $p$ contains every $(n, k)$, so $p$ lies in the closure of every nonempty open set. Thus $X$ cannot be partitioned into two disjoint nonempty open sets.

*Total disconnectedness of $X \setminus \{p\}$.* For each $n \in \mathbb{N}$, the set $C_n = \{\ell(n)\} \cup \{(n, k) : k \in \mathbb{N}\}$ is clopen in $X \setminus \{p\}$. Inside $C_n$, every point $(n, k)$ is clopen in $X \setminus \{p\}$ (since $\{(n, k)\}$ is open and its complement in $X \setminus \{p\}$ is also open). Hence every connected subset of $X \setminus \{p\}$ contains at most one point. Therefore $p$ is a dispersion point of $X$. $\blacksquare$
