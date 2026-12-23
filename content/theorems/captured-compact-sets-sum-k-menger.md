---
name: Adding a space with captured compact sets to a k-Menger space
kind: general
concerns:
  properties: [k-menger]
  operators: [sum]
status: lean
lean: TopologyByExample.CoverGames.Capturing.sum_kMenger
---
## Statement

Say that the compact sets of a space $X$ are *captured* if the following holds. For every choice of open sets
$\Phi_n(K)\supseteq K$ for $n\in\mathbb N$ and compact $K\subseteq X$ there are compact sets $C_0,C_1,\dots$ such that
every compact set lies in $\bigcap_n\Phi_n(C_l)$ for some $l$.

If the compact sets of $X$ are captured and $Y$ is [$k$-Menger](../properties/k-menger.md), then the [disjoint
sum](../operators/sum.md) $X\sqcup Y$ is $k$-Menger.

## Proof

Let $(\mathcal U_n)_{n\in\mathbb N}$ be a sequence of $k$-covers of $X\sqcup Y$, and partition $\mathbb N$ into infinite
sets $N_l$ for $l\in\mathbb N$.

*Selections for a fixed compact set.* Let $K\subseteq X$ be compact and $l\in\mathbb N$. We choose finite sets
$\mathcal S^{K,l}_n\subseteq\{U\in\mathcal U_n:K\subseteq U\}$ for $n\in N_l$ such that every compact subset of $Y$ lies
in a member of $\bigcup_{n\in N_l}\mathcal S^{K,l}_n$. If some $U\in\mathcal U_n$ with $n\in N_l$ contains $K\cup Y$,
select only this $U$. Otherwise the sets $U\cap Y$ with $K\subseteq U\in\mathcal U_n$ form a $k$-cover of $Y$ for every
$n\in N_l$, because $K\cup L$ is compact for every compact $L\subseteq Y$. As $Y$ is $k$-Menger, finitely many can be
selected for each $n\in N_l$ so that together they form a $k$-cover.

*Capturing.* For $n\in N_l$ let $\Phi_n(K)$ be the intersection of $X$ and all members of $\mathcal S^{K,l}_n$. This is an
open set containing $K$. Let $C_0,C_1,\dots$ be compact sets as in the definition for this choice. For $n\in N_l$ let
$\mathcal S_n=\mathcal S^{C_l,l}_n$. This is a finite subset of $\mathcal U_n$.

Let $M\subseteq X\sqcup Y$ be compact. Then $M\cap X$ is compact, so $M\cap X\subseteq\bigcap_n\Phi_n(C_l)$ for some $l$.
The set $M\cap Y$ is compact too, so it lies in some $U\in\mathcal S_n$ with $n\in N_l$. Since $\Phi_n(C_l)\subseteq U$, we
have $M\subseteq U$. So the members of $\bigcup_n\mathcal S_n$ form a $k$-cover. $\blacksquare$
