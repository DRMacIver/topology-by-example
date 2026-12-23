---
value: true
status: lean
lean: TopologyByExample.BucketHandle.Tower.TowerRefinement.countablyTightSpace
---
Let $x$ be in the closure of $A$ in $Y$ and $x\notin A$. We look for a countable subset of $A$ whose closure contains $x$.

*Case 1: $x=t_i$ for some $i=(s,k)\in I$ with $A\in\mathcal U_i$.* Let $W$ be an open neighbourhood of $t_i$ in $Y$. It contains a set $U\setminus E$ with $U$ open in $B$, $t_i\in U$ and $E\in\mathcal M\setminus\mathcal U_i$. The sets $U$, $B\setminus E$, $A$ and $\{s_m:m\in\mathbb N\}$ are in $\mathcal U_i$, so they have a common point. Hence $x$ is in the closure of the countable set $A\cap\{s_m:m\in\mathbb N\}$.

*Case 2: there is no such $i$.* Let $L=\{t_i:i\in I\}\setminus\{x\}$ and $E=(A\setminus D)\cup L$. We have $A\setminus D\in\mathcal M$ and $L\subseteq C\in\mathcal M$, so $E\in\mathcal M$. We show that $E$ is closed in $Y$. By the [basic properties](../../glossary/maximal-codense-ideal.md) of refinements it suffices that $E\in\mathcal J_z$ for every $z\notin E$. This holds if $\mathcal J_z=\mathcal M$. Otherwise $z=t_i$ for some $i\in I$. Then $z=x$, because $z\notin L$. Neither $A$ nor $L$ is in $\mathcal U_i$, because of the assumption of this case and since $L\cap G=\emptyset$. So $E\notin\mathcal U_i$ and $E\in\mathcal J_z$. The closed set $E$ contains $A\setminus D$ and does not contain $x$. So $x$ is in the closure of the countable set $A\cap D$. $\blacksquare$
