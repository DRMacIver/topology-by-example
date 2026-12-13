---
name: A countable power is semiregular iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: semiregular
status: lean
lean: TopologyByExample.CorePowerTransfers.semiregularSpace_pi_nat_iff
---
## Statement

$X^{\mathbb{N}}$ is [semiregular](../properties/semiregular.md) if and only if $X$ is semiregular.

## Proof

A set is *regular open* if it is the interior of its closure.

*If $X$ is semiregular.* Let $A_n \subseteq X$ for $n \in \mathbb{N}$, with $A_n = X$ for all $n$ outside a finite set $F$. The closure of $\prod_n A_n$ is $\prod_n \overline{A_n}$, and its interior is $\prod_n \operatorname{int} A_n$. Consequently, if each $U_n$ is regular open in $X$ and $U_n = X$ outside $F$, then $\operatorname{int} \overline{\prod_n U_n} = \prod_n \operatorname{int} \overline{U_n} = \prod_n U_n$, so $\prod_n U_n$ is regular open. Given an open set $W \subseteq X^{\mathbb{N}}$ and $z \in W$, choose a basic open set $\prod_n A_n$ with $z \in \prod_n A_n \subseteq W$ and $A_n = X$ outside a finite set $F$. For each $n \in F$, choose a regular open set $U_n$ with $z_n \in U_n \subseteq A_n$, and set $U_n = X$ for $n \notin F$. Then $\prod_n U_n$ is regular open and $z \in \prod_n U_n \subseteq W$, so the regular open sets form a base of $X^{\mathbb{N}}$.

*If $X^{\mathbb{N}}$ is semiregular.* Let $U$ be open in $X$ and $x \in U$. The set $\pi_0^{-1}(U)$ is an open neighbourhood of the constant sequence $\delta(x) = (x, x, \dots)$, so there is a regular open set $W \subseteq X^{\mathbb{N}}$ with $\delta(x) \in W \subseteq \pi_0^{-1}(U)$. Choose a basic open set $B = \prod_n T_n$ with $\delta(x) \in B \subseteq W$ and $T_n = X$ outside a finite set $F \subseteq \mathbb{N}$. Put $T_0' = T_0$ if $0 \in F$ and $T_0' = U$ otherwise, and set $V = \operatorname{int} \overline{T_0'}$. Then $V$ is regular open and $x \in T_0' \subseteq V$. To show $V \subseteq U$, let $y \in V$ and let $z$ be the sequence with $z_0 = y$ and $z_n = x$ for $n \ge 1$. If $0 \notin F$, then $z \in B \subseteq W \subseteq \pi_0^{-1}(U)$, so $y \in U$. If $0 \in F$, then the open set $\prod_{n \in F} \operatorname{int} \overline{T_n} \times \prod_{n \notin F} X$ contains $z$ and lies in $\prod_n \overline{T_n} = \overline{B} \subseteq \overline{W}$, so $z \in \operatorname{int} \overline{W} = W \subseteq \pi_0^{-1}(U)$, giving $y \in U$. Thus the regular open sets form a base of $X$. $\blacksquare$
