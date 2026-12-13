---
name: A product of two nonempty spaces is sequentially compact iff both factors are
kind: transfer
operator: product
rule: iff-all
property: sequentially-compact
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.instSeqCompactSpaceProd
axioms: []
status: lean
lean: TopologyByExample.CoreProductTransfers.seqCompactSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [sequentially compact](../properties/sequentially-compact.md) if and only if $X$ and $Y$ are both sequentially compact.

## Proof

*If $X$ and $Y$ are sequentially compact.* Let $(x_n, y_n)$ be a sequence in $X \times Y$. Since $X$ is sequentially compact, some subsequence $(x_{n_k})$ converges to a point $x$. Since $Y$ is sequentially compact, the sequence $(y_{n_k})$ has a subsequence $(y_{n_{k_j}})$ converging to a point $y$. Then $(x_{n_{k_j}})$ still converges to $x$, and a sequence in $X \times Y$ converges to $(x, y)$ when both coordinates converge (a basic neighbourhood $U \times V$ of $(x, y)$ contains the terms once $U$ contains the first coordinates and $V$ the second). So $(x_{n_{k_j}}, y_{n_{k_j}})$ converges to $(x, y)$.

*If $X \times Y$ is sequentially compact.* Since $Y$ is nonempty, choose $y_0 \in Y$. Given any sequence $(x_n)$ in $X$, the sequence $(x_n, y_0)$ in $X \times Y$ has a subsequence $(x_{n_k}, y_0)$ converging to some point $(a, b) \in X \times Y$. By continuity of the first projection, $(x_{n_k})$ converges to $a$ in $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$, using the nonemptiness of $X$. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction only: if $Y$ is empty, then $X \times Y$ is empty and therefore sequentially compact, whatever $X$ is.
