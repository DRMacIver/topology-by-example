---
value: true
status: lean
lean: TopologyByExample.RigidBaireMillerSet.baireSpace
lean_proof: TopologyByExample.RigidBaireMillerSet.baireSpace required_pos_ch
---
## Proof

Let $(U_n)_{n \in \mathbb{N}}$ be dense open subsets of $R$, and let $V$ be a nonempty open subset of
$R$. We show that $V \cap \bigcap_n U_n$ is nonempty. Write $V = O \cap R$ and $U_n = W_n \cap R$
with $O$ and $W_n$ open in $K$. Then $O$ is nonempty, and each $W_n$ is dense in $K$, because $R$ is
dense in $K$ and $W_n \cap R$ is dense in $R$. So $(O, (W_n)_n)$ is a Baire target, equal to
$(O_\alpha, (W_{\alpha, n})_n)$ for some $\alpha < \omega_1$. The point $q_\alpha$ lies in $R$ and in
$O \cap \bigcap_n W_n$, hence in $V \cap \bigcap_n U_n$. $\blacksquare$
