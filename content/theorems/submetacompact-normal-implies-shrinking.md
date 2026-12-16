---
name: 'Shrinking open covers in normal submetacompact spaces'
kind: implication
hypotheses: [submetacompact, normal]
conclusion: shrinking
status: lean
lean: TopologyByExample.PiShrink.shrinking
cross_ids:
  pi-base: [T000545]
---
## Statement

Every normal submetacompact space is shrinking.

## Proof

Given an open cover $\mathcal U$, take open refinements $\mathcal V_n$
covering the space such that for each $x$ the family $M_n(x)$ of members
of $\mathcal V_n$ containing $x$ is finite for some $n$. Start with
$O_0=\varnothing$. We construct increasing open sets $O_k$ containing
every $x$ for which $M_n(x)$ is finite and $n+|M_n(x)|\le k$ for some $n$.

At stage $k$, fix $n\le k$ and put $r=k+1-n$. For each $r$-element
subfamily $s$ of $\mathcal V_n$ take the closed set
$$F_s=\{x\notin O_k:M_n(x)\subseteq s\}.$$
On $F_s$ we have equality. These sets form a discrete family. Indeed,
$O_k$ misses them all, and at any other point the intersection of any $r$
members containing it is a neighbourhood meeting at most one $F_s$.

Assign each $F_s$ to a member of $\mathcal U$ containing one member of $s$.
For each $U\in\mathcal U$ the union of the sets assigned to it is closed,
by discreteness for each $n$ and finiteness of the range $0\le n\le k$.
By normality take an open neighbourhood $W_{k,U}$ of this union with
closure in $U$. Adjoin all $W_{k,U}$ to $O_k$ to form $O_{k+1}$.
This gives the required bound at the next stage.

The $O_k$ cover the space. For each $U$ the sets
$\overline{W_{k,U}}\setminus O_k$ are locally finite in $k$, since $O_j$
misses all terms with $k\ge j$. Their union is a closed subset of $U$.
These unions cover by considering the first stage at which each point
enters. Normality expands them to the desired open shrinking.
$\blacksquare$
