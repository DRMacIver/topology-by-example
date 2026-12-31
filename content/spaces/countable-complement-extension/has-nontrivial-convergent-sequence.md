---
value: false
status: lean
lean: TopologyByExample.CountableComplementExtension.not_hasNontrivialConvergentSequence
---
Suppose an injective sequence $(x_n)_{n \in \mathbb{N}}$ converged to $x$. The set $C = \{x_n : n \in \mathbb{N}\} \setminus \{x\}$ is countable, so its complement $\mathbb{R} \setminus C$ is an open neighbourhood of $x$. By convergence, $x_n \notin C$ eventually, forcing $x_n = x$ for all sufficiently large $n$ and contradicting injectivity. $\blacksquare$
