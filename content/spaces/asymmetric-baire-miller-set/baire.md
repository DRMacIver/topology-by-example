---
value: true
status: lean
lean: TopologyByExample.AsymmetricBaireMillerSet.baireSpace
lean_proof: TopologyByExample.AsymmetricBaireMillerSet.baireSpace required_pos_ch
---
## Proof

Let $(U_n)_{n \in \mathbb{N}}$ be dense open subsets of $M$, and let $V$ be a nonempty open subset of
$M$. We show that $V \cap \bigcap_n U_n$ is nonempty. Write $V = O \cap M$ and $U_n = W_n \cap M$
with $O$ and $W_n$ open in $K$. Then $O$ is nonempty, and each $W_n$ is dense in $K$, because $M$ is
dense in $K$ and $W_n \cap M$ is dense in $M$. So $(O, (W_n)_n)$ is a Baire target, equal to
$(O_\alpha, (W_{\alpha, n})_n)$ for some $\alpha < \omega_1$. The point $q_\alpha$ lies in $M$ and in
$O \cap \bigcap_n W_n$, hence in $V \cap \bigcap_n U_n$. $\blacksquare$
