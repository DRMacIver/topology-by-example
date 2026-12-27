---
name: Choosing compatible indices on entire fibres of a proper map
kind: general
concerns:
  properties: [paracompact, normal, compact]
status: lean
lean: TopologyByExample.HasPropertyC.compatible_functions_of_proper
---
## Statement

Let $p:Y\to X$ be a continuous closed map with compact fibres, where
$X$ is normal, paracompact and has [Haver's property $C$](haver-compatible-indices.md).
For each $i\in\mathbb N$ let $(E_{ij})_{j\in\mathbb N}$ be an increasing
open cover of $Y$. There are continuous $u_i:X\to[0,1]$ such that
$u_i(x)=1$ infinitely often for every $x$, and
$$
i<j,\quad u_i(x),u_j(x)>0
\quad\Longrightarrow\quad p^{-1}(\{x\})\subseteq E_{ij}.
$$

## Proof

For each fixed $i$ put
$$
D_{ij}=X\setminus p(Y\setminus E_{ij}).
$$
These sets are open by closedness of $p$. They increase with $j$ and
cover $X$, since each compact fibre is covered by a single member
of the increasing cover $(E_{ij})_j$. Apply the
[compatible index theorem](haver-compatible-indices.md) to $(D_{ij})$.
$\blacksquare$
