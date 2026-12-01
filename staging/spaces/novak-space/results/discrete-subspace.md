---
name: A discrete subspace of cardinality continuum
status: lean
lean: TopologyByExample.NovakSpace.exists_discrete_continuum
---
## Statement

There is a discrete subspace $S\subseteq X$ of cardinality $\mathfrak c$.

## Proof

Encode finite binary sequences by distinct natural numbers. For each
infinite binary sequence $b$, let $A_b$ be the set of codes of its finite
initial segments. Each $A_b$ is infinite, and $A_b\cap A_d$ is finite
whenever $b\ne d$.

The construction supplies a point $p_b\in P$ in the closure of the
principal ultrafilters on $A_b$. Hence $A_b\in p_b$. A nonprincipal
ultrafilter contains no finite set, so $A_b\notin p_d$ for $d\ne b$:
otherwise it would contain the finite intersection $A_b\cap A_d$.
Thus the points $p_b$ are distinct, and the basic clopen set
$\widehat{A_b}$ meets $S=\{p_b:b\in\{0,1\}^{\mathbb N}\}$ only at $p_b$.
This makes $S$ discrete, with cardinality $\mathfrak c$. $\blacksquare$
