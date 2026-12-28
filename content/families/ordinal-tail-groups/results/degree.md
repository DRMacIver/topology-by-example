---
name: 'Lindelöf degree'
order: 2
status: lean
lean: TopologyByExample.OrdinalTail.degree
---
## Statement

For each infinite cardinal $\kappa$, the Lindelöf degree of
$G$ is at most $\kappa$ if and only if $\operatorname{cf} I\le\kappa$.

## Proof

*From cofinality to degree.* The [Lindelöf levels](levels.md)
$G_b$ with $b$ in a cofinal subset of $I$ cover $G$. Use
countably many members of a given cover on each such level.

*From degree to cofinality.* The open sets
$$
U_i=\{x\in G:x(\infty)=0\text{ or }x(i)=1\},\qquad i\in I,
$$
cover $G$ by eventual constancy. Since $t_a\in U_i$ requires
$a\le i$, the indices of any subcover are cofinal. $\blacksquare$
