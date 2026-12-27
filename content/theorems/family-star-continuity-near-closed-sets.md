---
name: 'Selections of cover members under a map continuous near a closed set'
kind: general
concerns:
  properties: [star-compact, star-lindelof]
status: lean
lean: TopologyByExample.StarCover.FamilyStar.of_closed
---
## Statement

Let $S,R$ be closed in $X$ and $U$ open with
$S\subseteq\operatorname{int} R\subseteq R\subseteq U$.
Suppose $f:X\to Y$ is continuous on $U$ and $f[S]=Y$.
If $X$ is [star-compact](../properties/star-compact.md) or
[star-Lindelöf](../properties/star-lindelof.md), then $Y$ has the
same property.

## Proof

For an open cover $\mathcal W$ of $Y$, take the open sets $V$ of
$X$ satisfying the two conditions
$$
V\cap S\ne\varnothing\ \Longrightarrow\ V\subseteq R,\qquad
V\cap R\subseteq f^{-1}[W_V]\quad\text{for some }W_V\in\mathcal W.
$$
They cover $X$. Indeed, at $x$ take a member $W$ through $f(x)$.
Inside $S$ intersect $U\cap f^{-1}[W]$ with $\operatorname{int}R$.
On $R\setminus S$ intersect it with $X\setminus S$ instead, and
outside $R$ use $X\setminus R$.

Fix a choice of $W_V$ for each $V$. Select finitely or countably
many $V$ whose union has full star, and take the corresponding
$W_V$. Given $y\in Y$, choose $x\in S$ above it. Some $V$ through
$x$ meets a selected $V'$ at a point $a$. Now $V\subseteq R$, so
$W_V$ contains $y$ and meets $W_{V'}$ at $f(a)$. $\blacksquare$
