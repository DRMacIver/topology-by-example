---
name: A countable power of a semiregular space is semiregular
kind: transfer
operator: countable-power
rule: all-implies
property: semiregular
status: lean
lean: TopologyByExample.semiregularSpace_pi_nat
---
## Statement

If $X$ is [semiregular](../properties/semiregular.md), then $X^{\mathbb{N}}$ is semiregular.

## Proof

A set is *regular open* if it is the interior of its closure.

*Closure and interior of a product.* Let $A_n \subseteq X$ for $n \in \mathbb{N}$, with $A_n = X$ for all $n$ from some $m$ on. The closure of $\prod_n A_n$ is $\prod_n \overline{A_n}$, and its interior is $\prod_n \operatorname{int} A_n$. Indeed, $\prod_n \operatorname{int} A_n$ is a basic open set contained in $\prod_n A_n$. Conversely, if $z$ is in the interior, some basic open set $\prod_n W_n$ containing $z$ lies in $\prod_n A_n$; for each $n$ and each $w \in W_n$, the sequence obtained from $z$ by replacing $z_n$ with $w$ lies in $\prod_n W_n$, so $w \in A_n$; hence $z_n \in W_n \subseteq A_n$ with $W_n$ open, and $z_n \in \operatorname{int} A_n$.

*Products of regular open sets.* Let each $U_n$ be regular open in $X$, with $U_n = X$ for all $n$ from some $m$ on. By the above, the interior of the closure of $\prod_n U_n$ is $\prod_n \operatorname{int} \overline{U_n} = \prod_n U_n$, and $\prod_n U_n$ is regular open.

*A base.* Let $W$ be open in $X^{\mathbb{N}}$ and $z \in W$. Then $W$ contains a basic open set $\prod_n A_n$ containing $z$, with each $A_n$ open and $A_n = X$ for all $n$ from some $m$ on. For $n < m$ choose a regular open set $U_n$ of $X$ with $z_n \in U_n \subseteq A_n$, and let $U_n = X$ for $n \ge m$; the whole space is regular open. Then $\prod_n U_n$ is regular open and $z \in \prod_n U_n \subseteq W$. So the regular open sets form a base of $X^{\mathbb{N}}$. $\blacksquare$
