---
value: false
status: lean
lean: TopologyByExample.FilippovDisk.not_metrizableSpace
lean_proof: TopologyByExample.FilippovDisk.not_metrizableSpace required_pos_ch
---
## Proof

We show that $F(L)$ is not second countable. For each $p \in L$, let $x_p \in F(L)$ be the unique
point with $\pi(x_p) = p$ and $\omega(p) = 1$, and define the open neighbourhood
$$
W_p = \{(q, \omega) \in F(L) : \operatorname{Re}(\omega(p)) > 0\}
$$
of $x_p$. Suppose $\mathcal{B}$ is a base for $F(L)$, and for each $p \in L$ choose
$B_p \in \mathcal{B}$ with $x_p \in B_p \subseteq W_p$.

We claim that $p \mapsto B_p$ is injective on $L$. If $B_{p_1} = B_{p_2}$ for distinct
$p_1, p_2 \in L$, then $x_{p_1} \in B_{p_2} \subseteq W_{p_2}$ and
$x_{p_2} \in B_{p_1} \subseteq W_{p_1}$. Since $p_1 \ne p_2$, the $p_2$-coordinate of $x_{p_1}$ is
$(p_1 - p_2)/|p_1 - p_2|$, whose real part is positive, giving
$\operatorname{Re}(p_1) > \operatorname{Re}(p_2)$. Exchanging $p_1$ and $p_2$ gives
$\operatorname{Re}(p_2) > \operatorname{Re}(p_1)$, a contradiction.

Because $L$ is uncountable, $\mathcal{B}$ is uncountable, so $F(L)$ is not second countable. If
$F(L)$ were metrizable, then being [compact](compact.md) it would be Lindelöf (via
[compact spaces are $\sigma$-compact](../../theorems/compact-implies-sigma-compact.md) and
[$\sigma$-compact spaces are Lindelöf](../../theorems/sigma-compact-implies-lindelof.md)), hence
separable (by
[Lindelöf metrizable spaces are separable](../../theorems/lindelof-metrizable-implies-separable.md)),
and hence second countable (by
[separable metrizable spaces are second countable](../../theorems/separable-metrizable-implies-second-countable.md)),
a contradiction. Thus $F(L)$ is not metrizable. $\blacksquare$
