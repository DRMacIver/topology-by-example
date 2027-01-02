---
property: t2
value: false
status: lean
lean: TopologyByExample.ContactRigid.FusedContact.not_t2
---
By the [facts about $R$](../results/relation.md) there are $x\ne y$ with
$x\mathrel R y$. We show that they have no disjoint neighbourhoods. Basic
neighbourhoods of $x$ and $y$ have the form $V\cap L$ and $V'\cap L'$, with
$V,V'$ open in the coarse topology and $L,L'$ in every member of $F$.

*$V\cap V'$ is nonempty.* There is a finite $J\subseteq G$ such that $V$
contains all $v$ with $t(gv)=t(gx)$ for all $g\in J$ with $t(gx)\ne2$, and $V'$
contains all $v$ with $t(gv)=t(gy)$ for all $g\in J$ with $t(gy)\ne2$. Since
$gx\mathrel R gy$, the values $t(gx)$ and $t(gy)$ agree whenever neither is
$2$. So the conditions are consistent, and since $c$ is rich some $v$ meets all
of them.

Every nonempty set open in the coarse topology contains some $gz$, and then it
belongs to $g_*p$. So some member of $F$ contains $V\cap V'$. It also contains
$L$ and $L'$, so $V\cap L$ and $V'\cap L'$ intersect. $\blacksquare$
