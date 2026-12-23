---
name: Adding a space with captured compact sets to a k-Lindelöf space
kind: general
concerns:
  properties: [k-lindelof]
  operators: [sum]
status: lean
lean: TopologyByExample.CoverGames.Capturing.sum_kLindelof
---
## Statement

If the compact sets of $X$ are [captured](captured-compact-sets-sum-k-menger.md) and $Y$ is
[$k$-Lindelöf](../properties/k-lindelof.md), then the [disjoint sum](../operators/sum.md) $X\sqcup Y$ is $k$-Lindelöf.

## Proof

Let $\mathcal U$ be a $k$-cover of $X\sqcup Y$, and let $K\subseteq X$ be compact. We choose a sequence
$(U^K_n)_{n\in\mathbb N}$ of members of $\mathcal U$ containing $K$ such that every compact subset of $Y$ lies in some
$U^K_n$. If some member of $\mathcal U$ contains $K\cup Y$, take the constant sequence. Otherwise the sets $U\cap Y$ with
$K\subseteq U\in\mathcal U$ form a $k$-cover of $Y$, because $K\cup L$ is compact for every compact $L\subseteq Y$. It has
a countable subfamily which is a $k$-cover. This subfamily is nonempty, because $\varnothing$ is compact. List it, with
repetitions if necessary, as $(U^K_n\cap Y)_{n\in\mathbb N}$ with $K\subseteq U^K_n\in\mathcal U$.

The sets $\Phi_n(K)=U^K_n\cap X$ are open and contain $K$. As the compact sets of $X$ are captured, there are compact sets
$C_0,C_1,\dots$ such that every compact subset of $X$ lies in $\bigcap_n\Phi_n(C_l)$ for some $l$. We show that the countable
family of all $U^{C_l}_n$ is a $k$-cover. Let $M\subseteq X\sqcup Y$ be compact. Then $M\cap X$ is compact and lies in
$\bigcap_nU^{C_l}_n$ for some $l$. The compact set $M\cap Y$ lies in $U^{C_l}_n$ for some $n$. Hence $M\subseteq U^{C_l}_n$.
$\blacksquare$
