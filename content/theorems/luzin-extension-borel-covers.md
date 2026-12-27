---
name: Enlarging a Luzin set to extend countable Borel covers
kind: general
concerns:
  properties: [second-countable, t1]
axioms: [ch]
status: lean
lean: TopologyByExample.GroupableLuzin.exists_extension
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). Let $X$ be a
[second countable](../properties/second-countable.md) [$T_1$](../properties/t1.md)
space. A *Luzin set* in $X$ is an uncountable subset meeting each
[meagre](../properties/baire.md) set in a countable set.

Every Luzin set $L$ in $X$ lies in a Luzin set $Y$ with the following property.
Whenever a sequence $(U_n)$ of Borel subsets of $X$ contains each finite subset
of $Y$ in some $U_n$, there is a comeager Borel set $T\supseteq Y$ such that
each finite subset of $T$ lies in some $U_n$.

## Proof

A countable base generates the Borel sets. There are at most $\mathfrak c$
such sets, since at each countable stage of closing the base under complements
and countable unions there are at most $\mathfrak c^{\aleph_0}=\mathfrak c$
choices. The union of these stages is closed under both operations. Thus
we can list all sequences of Borel sets as $(U^\alpha_n)_{n\in\mathbb N}$,
$\alpha<\omega_1$. Also list the closed nowhere dense sets as $F_\alpha$,
allowing repetitions.

*Choosing witnesses.* Construct finite sets $A_\alpha$ by recursion. Put
$$
M_\alpha=\bigcup_{\beta\le\alpha}F_\beta,\qquad
P_\alpha=L\cup\bigcup_{\beta<\alpha}A_\beta,\qquad
T_\alpha=P_\alpha\cup(X\setminus M_\alpha).
$$
The set $T_\alpha$ is comeager since $M_\alpha$ is meagre. It is Borel because
$M_\alpha$ is Borel and $P_\alpha\cap M_\alpha$ is countable. Indeed $L$ is a
Luzin set, only countably many points have been added, and singletons are closed.

If some finite $H\subseteq T_\alpha$ lies in no $U^\alpha_n$, choose one such
$H$ and put $A_\alpha=H\setminus M_\alpha$. Otherwise take $A_\alpha=\varnothing$.

*The resulting set.* Let $Y=L\cup\bigcup_{\alpha<\omega_1}A_\alpha$.
For each $\alpha$, every addition from stage $\alpha$ onwards misses $M_\alpha$.
Consequently $Y\cap F_\alpha\subseteq P_\alpha\cap M_\alpha$ is countable.
Every meagre set is contained in a countable union of closed nowhere dense
sets. Since $L\subseteq Y$, the set $Y$ is Luzin.

Also $Y\subseteq T_\alpha$. Any finite witness $H$ chosen at stage $\alpha$
lies in $P_\alpha\cup A_\alpha\subseteq Y$. Hence if the sequence indexed by
$\alpha$ covers the finite subsets of $Y$, it must already cover those of
$T_\alpha$. Take $T=T_\alpha$. $\blacksquare$
