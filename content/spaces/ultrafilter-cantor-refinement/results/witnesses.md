---
name: Choosing all the simultaneous limits
status: lean
lean: TopologyByExample.UltrafilterRows.assignment
order: 10
---
## Statement

In the notation of the [definition](../index.md), one can choose for every
array $q$ with $K_q$ uncountable a point $x_q\in K_q\setminus D$ such that
$r(x_q)>r(q(i,n))$ for all $i,n$, with $x_q\ne x_{q'}$ whenever $q\ne q'$.

## Proof

There are at most $\mathfrak c$ arrays. For each eligible array
the closed set $K_q$ is uncountable, so contains a Cantor set and
has size $\mathfrak c$. The ranks of its countably many entries
and of the points of $D$ have a strict upper bound below
$\mathfrak c$, by König's theorem on the cofinality of $2^{\aleph_0}$.

Handle the arrays in a well-order of type at most $\mathfrak c$.
At each stage exclude all ranks below the chosen bound for this
array and all witnesses used earlier. Each excluded set has size
less than $\mathfrak c$, so their union still leaves a point of $K_q$.
The argument does not need $\mathfrak c$ to be regular. $\blacksquare$
