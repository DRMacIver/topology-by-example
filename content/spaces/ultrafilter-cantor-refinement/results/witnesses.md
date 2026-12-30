---
name: Choosing all the simultaneous limits
status: lean
lean: TopologyByExample.UltrafilterRows.assignment
order: 10
---
## Statement

One can assign all the distinct witnesses $x_q$ in the
[definition](../index.md), even when the continuum is singular.

## Proof

There are at most $\mathfrak c$ arrays. For each eligible array
the closed set $K_q$ is uncountable, so contains a Cantor set and
has size $\mathfrak c$. The ranks of its countably many entries
and of the points of $D$ have a strict upper bound below
$\mathfrak c$, by König's theorem on the cofinality of $2^{\aleph_0}$.

Handle the arrays in a well-order of type at most $\mathfrak c$.
At each stage exclude all ranks below the chosen bound for this
array and all witnesses used earlier. Each excluded set has size
less than $\mathfrak c$, so their union still leaves a point of $K_q$. $\blacksquare$
