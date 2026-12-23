---
value: false
status: lean
lean: TopologyByExample.ThinProductHomogeneity.thinRim_not_baireSpace
---
The complement $U = X \setminus Z$ of the closed starting space $Z$ is
nonempty (it contains the apexes $a_n$) and open in $X$. For each
$n \in \mathbb{N}$, let $A_n = \{x \in U : \operatorname{depth}(x) \le n\}$.
Because $\{x : \operatorname{depth}(x) \le n\}$ is closed in the tree, the
closure of $A_n$ in $X$ contains only points of depth at most $n$. Every
nonempty open subset of $U$ meets the dense set of selected bridge attachments
and therefore contains points of $U$ of arbitrarily large depth; hence each
$A_n$ is nowhere dense in $X$. Thus $U = \bigcup_n A_n$ is a nonempty open
meagre subset of $X$, so $X$ is not a Baire space. $\blacksquare$
