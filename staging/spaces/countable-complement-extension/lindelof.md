---
value: true
status: lean
lean: TopologyByExample.CountableComplementExtension.lindelofSpace
---
Let $\mathcal{W}$ be an open cover of $\mathbb{R}$. By the description of the
[open sets](results/open-sets.md), each $W \in \mathcal{W}$ is $U_W \setminus C_W$ with $U_W$
Euclidean open and $C_W$ countable. The Euclidean open sets $U_W$ cover $\mathbb{R}$, and the
Euclidean line is second countable, hence Lindelöf, so countably many of them, say $U_W$ for
$W \in \mathcal{W}_0$, already cover $\mathbb{R}$. The set $D = \bigcup_{W \in \mathcal{W}_0} C_W$
is countable; choose for each $y \in D$ a member $W_y \in \mathcal{W}$ containing $y$. Then
$\mathcal{W}_0 \cup \{W_y : y \in D\}$ is a countable subfamily of $\mathcal{W}$ covering
$\mathbb{R}$: a point $x$ lies in $U_W$ for some $W \in \mathcal{W}_0$, and either $x \notin C_W$,
so $x \in W$, or $x \in C_W \subseteq D$, so $x \in W_x$. $\blacksquare$
