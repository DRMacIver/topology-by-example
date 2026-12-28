---
name: Recovering a network from a separating family
kind: general
concerns: {properties: [lindelof-sigma, countable-network]}
status: lean
lean: TopologyByExample.LindelofSigma.exists_network
---
## Statement

Let $X$ be a [Lindelöf Σ-space](../properties/lindelof-sigma.md).
Suppose $\mathcal S$ is a family of subsets of $X$ such that for
$x\ne y$ some $S\in\mathcal S$ contains $x$ and has $y\notin\overline S$.
There is a countable family $\mathcal N$ such that the sets
$$
N\cap\bigcap\mathcal F,\qquad
N\in\mathcal N,\quad \mathcal F\subseteq\mathcal S\text{ finite},
$$
form a network for $X$. The empty intersection means $X$.

## Proof

Take the family $\mathcal N$ from the definition. For $x$ in an
open set $U$ choose a member $K$ of the compact cover containing $x$.
The sets $X\setminus\overline S$ with $x\in S\in\mathcal S$ cover
$K\setminus U$. Finitely many suffice by compactness. Their union with
$U$ is an open neighbourhood of $K$, so contains a member $N$ of
$\mathcal N$ with $K\subseteq N$. Intersecting $N$ with those finitely
many $S$ gives a set between $\{x\}$ and $U$. $\blacksquare$
