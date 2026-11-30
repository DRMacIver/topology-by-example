---
name: Lindelöf if and only if there is a countable coinitial subset
status: lean
lean: Topology.IsUpper.lindelofSpace_iff
order: 9
---
## Statement

Let $X$ be a linearly ordered set with its right order topology. Then $X$ is Lindelöf if and only
if some countable subset $C \subseteq X$ is coinitial: every $x \in X$ has some $c \in C$ with
$c \le x$.

## Proof

*If $C$ is countable and coinitial.* Let $\mathcal{U}$ be an open cover of $X$. For each $c \in C$
choose $U_c \in \mathcal{U}$ containing $c$. Every $x \in X$ has some $c \in C$ with $c \le x$, and
then $x \in U_c$, since [every open set is an upper set](open-sets-chain.md). So the countably many
sets $U_c$ cover $X$.

*If $X$ is Lindelöf.* If $X$ has a least element $m$, then $\{m\}$ is countable and coinitial.
Otherwise every $x \in X$ has some $a < x$, so the open rays $(a, \to)$, $a \in X$, cover $X$; let
$(a, \to)$, $a \in C$, be a countable subcover. Each $x \in X$ lies in some $(a, \to)$ with
$a \in C$, so $a < x$, and $C$ is coinitial. $\blacksquare$
