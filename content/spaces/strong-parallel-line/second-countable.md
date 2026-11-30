---
value: false
status: lean
lean: TopologyByExample.StrongParallelLine.not_secondCountableTopology
---
## Proof

Suppose that $\mathcal{B}$ is a countable base of $X$. For $p \in B$ the ray $\{s : s \ge p\}$ is
open in $D$ (see the [base](results/base.md)), so $W_p = \{s \in B : s \ge p\}$ is open in $X$ and
contains $p$. Choose $C_p \in \mathcal{B}$ with $p \in C_p \subseteq W_p$; then $p$ is the least
element of $C_p$. So $p \mapsto C_p$ is injective on $B$, and $B$ is countable. But $B$ is
uncountable, since its first coordinates fill $[0, 1)$. $\blacksquare$
