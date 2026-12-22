---
name: A finite set with cocountable neighbourhoods gives the ω-Rothberger property
kind: general
status: lean
lean: TopologyByExample.omegaRothberger_of_countable_compl
---
## Statement

Let $S$ be a finite subset of a space $X$. If every open set containing $S$ has a countable complement, then $X$ is
[ω-Rothberger](../properties/omega-rothberger.md).

## Proof

Let $(\mathcal U_n)_{n\in\mathbb N}$ be a sequence of $\omega$-covers. If $X$ is empty, any choices will do. Let $X$ be
nonempty. Choose $U_n\in\mathcal U_n$ recursively. Each chosen $U_i$ will contain $S$, so we may fix a sequence
$(e_{i,k})_{k\in\mathbb N}$ in $X$ whose terms include all points of $X\setminus U_i$. Given $U_i$ for $i<n$, choose
$U_n\in\mathcal U_n$ containing the finite set
$$
S\cup\{e_{i,k}:i,k<n\}.
$$

Every point $x\in X$ belongs to $U_n$ for all sufficiently large $n$. This is clear if $x$ lies in all the $U_i$.
Otherwise $x\notin U_i$ for some $i$, so $x=e_{i,k}$ for some $k$, and $x\in U_n$ for all $n>\max(i,k)$. Hence each
finite subset of $X$ is contained in some $U_n$, and each $U_n$ is a proper subset of $X$. $\blacksquare$
