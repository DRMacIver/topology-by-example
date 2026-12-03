---
value: false
status: lean
lean: TopologyByExample.Ellentuck.not_countableChainCondition
---
Encode finite binary strings injectively by natural numbers. For each infinite
binary sequence $x$, let $A_x$ be the set of codes of all its finite initial
segments. This set is infinite, since the initial segments have different
lengths. Distinct sequences have only finitely many common initial segments,
so $A_x\cap A_y$ is finite when $x\ne y$.

The basic open sets $[\emptyset, A_x]$ are nonempty (each contains $A_x$) and pairwise disjoint:
an infinite subset cannot lie in a finite intersection $A_x \cap A_y$.
There are continuum many binary sequences, giving an uncountable disjoint
family of nonempty open sets. $\blacksquare$
