---
name: Every base for a splitting refinement has size at least $2^{\mathfrak c}$
order: 18
when: [splitting]
status: lean
lean: TopologyByExample.LevelRefinement.Beta.basis_lower
---
## Statement

If $h$ is splitting, every base for $X_h$ has at least $2^{\mathfrak c}$
members.

## Proof

Suppose $\mathcal B$ is a smaller base. For every $B\in\mathcal B$ and
$A\subseteq\mathbb N$, take the set $\widehat A\setminus B$ if it is
countable. The union $C$ of all these countable sets has cardinality
at most
$$
\max\{|\mathcal B|,\mathfrak c\}<2^{\mathfrak c}.
$$

*Away from $C$ the two topologies agree.*
For $p\notin C$ in a refined open set, take a member $B$ of $\mathcal B$
containing $p$ inside that set. By the definition of the refinement
there is a basic clopen $\widehat A$ about $p$ with
$\widehat A\setminus S\subseteq B$ for a small set $S$.
Thus $\widehat A\setminus B$ is countable and lies in $C$.
The trace of $\widehat A$ off $C$ therefore lies in $B$.

*An infinite compact set survives.*
Choose an [infinite ordinary compact set](compact-outside.md) disjoint
from $C$. Since the two topologies agree on it, it remains compact in
$X_h$. This contradicts [anticompactness](../values/anticompact.md).
$\blacksquare$
