---
name: Choosing compatible indices by Haver's property C
kind: general
concerns:
  properties: [paracompact, normal]
status: lean
lean: TopologyByExample.HasPropertyC.compatible_functions
---
## Statement

A space has **Haver's property $C$** if, given a sequence of open
covers $\mathcal U_n$, one can choose for each $n$ a pairwise disjoint
family $\mathcal V_n$ of open sets refining $\mathcal U_n$ so that
$\bigcup_n\mathcal V_n$ covers the space.

Suppose $X$ is normal and paracompact and has this property. For each
$i\in\mathbb N$ let $(E_{ij})_{j\in\mathbb N}$ be an increasing open
cover of $X$. There are continuous $u_i:X\to[0,1]$ such that

* each $x\in X$ satisfies $u_i(x)=1$ for infinitely many $i$,
* if $i<j$ and $u_i(x),u_j(x)>0$, then $x\in E_{ij}$.

## Proof

Build locally finite open covers $(U_{ni})_i$ inductively, starting
with $U_{00}=X$ and $U_{0i}=\varnothing$ for $i>0$. At stage $n+1$
take a locally finite open refinement, indexed by $j$, of the sets
$$
B_j=\{x:\text{whenever }x\in\overline{U_{ni}},
       \ i<j\text{ and }x\in E_{kj}\text{ for every }k\le i\}.
$$
Here $U_{n+1,j}\subseteq B_j$. The $B_j$ cover $X$ since each point
belongs to only finitely many of the indicated closures. Near that
point no other closures occur, so the finitely many open conditions
also show that each $B_j$ is open.

Consequently the indices of members containing a fixed point strictly
increase from one cover to the next. In particular $x\in U_{ni}$
implies $i\ge n$. If $n<m$ and $x\in U_{ni}\cap U_{mj}$, apply the
test defining $B_j$ with a member of the preceding cover containing $x$.
Its index is at least $i$, so $x\in E_{ij}$.

Split the stages into infinitely many disjoint infinite subsequences
and apply property $C$ separately to each. Assign every selected set
at stage $n$ an index $i$ with the set contained in $U_{ni}$. Let
$V_i$ be the union of all sets assigned $i$. Each point lies in $V_i$
for arbitrarily large $i$. Sets meeting at that point with different
indices must come from different stages, so $V_i\cap V_j\subseteq E_{ij}$
when $i<j$.

For each $m$ shrink $(V_i)_{i\ge m}$ to a closed cover using
paracompactness and normality. Take $K_i$ to be the union of the
closed sets assigned to $V_i$ in the finitely many shrinkings with
$m\le i$. Then $K_i$ is closed and every point belongs to $K_i$
arbitrarily late. Take $u_i$ equal to one on $K_i$ and zero outside
$V_i$ by Urysohn's lemma. $\blacksquare$
