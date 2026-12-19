---
name: Alexandrov spaces with a σ-locally finite network are countable-dimensional
kind: implication
hypotheses: [alexandrov, sigma-locally-finite-network]
conclusion: countable-dimensional
status: lean
lean: TopologyByExample.countableDimensional_of_alexandrov_sigmaNetwork
---
## Statement

Every [Alexandrov](../properties/alexandrov.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [countable-dimensional](../properties/countable-dimensional.md).

## Proof

Write $U_x$ for the smallest open neighbourhood of $x$, and write the
network as a countable union of locally finite families $\mathcal N_i$.
Let $T_i(x)$ consist of the nonempty members of $\mathcal N_i$ contained
in $U_x$. This is finite since some neighbourhood of $x$ meets only
finitely many members of $\mathcal N_i$ and contains $U_x$.

For $i,k\in\mathbb N$, take the set $A_{i,k}$ of points $x$ with
$|T_i(x)|=k$ such that some member of $T_i(x)$ contains $x$. These
sets cover the space by the network property applied to each $U_x$.

If $x,y\in A_{i,k}$ and $y\in U_x$, then $U_y\subseteq U_x$.
Consequently $T_i(y)\subseteq T_i(x)$, and equality follows from their
common finite cardinality. A member of $T_i(x)$ containing $x$ therefore
lies in $U_y$, giving $x\in U_y$. Thus membership in each other's
smallest neighbourhoods is symmetric within $A_{i,k}$. The complement
of any relatively open set is then relatively open too, so $A_{i,k}$
is [zero-dimensional](../properties/zero-dimensional.md).
$\blacksquare$
