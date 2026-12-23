---
name: Every index is the limit of a sequence of natural numbers
status: lean
lean: TopologyByExample.FranklinRajagopalan.exists_tendsto_nat_index
---
## Statement

For each index $\alpha<\tau$ there is a sequence of natural numbers that converges to $\alpha$ in $X$.

## Proof

We find an infinite set $Y\subseteq C_\alpha$ such that $Y\cap C_\gamma$ is finite for every
$\gamma<\alpha$. If $\alpha=0$, take $Y=C_0$. Let $\alpha>0$ and suppose that there is no such set. Consider the family
$$C_\alpha\setminus C_\gamma,\qquad\gamma<\alpha.$$
By the [properties of the sets $C_\gamma$](../index.md), its members are infinite. For
$\gamma<\delta<\alpha$ the set $C_\gamma\setminus C_\delta$ is finite, so the member for $\delta$ is
contained in the member for $\gamma$ up to a finite set. The difference of the members for $\gamma$ and $\delta$ is
$(C_\alpha\cap C_\delta)\setminus C_\gamma$. It is infinite, because $C_\delta\setminus C_\gamma$ is infinite and
$C_\delta\setminus C_\alpha$ is finite. If an infinite set $Z$ were contained in every
member up to a finite set, then $Z\cap C_\alpha$ would be a set $Y$ as required. So the family is a tower indexed by $\alpha$. This
is a contradiction, since $\tau$ is the least ordinal that indexes a tower.

Enumerate $Y$ without repetition as $n_0,n_1,\dots$. Let $B(\gamma,\alpha,F)$ be a basic neighbourhood of $\alpha$, with
$-1\le\gamma<\alpha$ and $F\subseteq\mathbb N$ finite. The natural numbers in it are the elements of
$(C_\alpha\setminus C_\gamma)\setminus F$. They include all but finitely many elements of $Y$. So
$n_k\to\alpha$. $\blacksquare$
