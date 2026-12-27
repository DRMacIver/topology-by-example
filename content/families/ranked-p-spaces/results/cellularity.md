---
name: 'Cellularity of the four spaces'
order: 24
status: lean
lean: TopologyByExample.RankedSigma.cellularity
---
## Statement

Each of the four spaces has cellularity $\mathfrak c$.

## Proof

The [partition by traces](../values/not-weakly-lindelof.md)
gives the lower bound. For a pairwise disjoint family of nonempty
open sets choose a basic open set inside each, given by a point
$x_i$ and countable test $K_i$.

Use the [closure lemma](hull.md) to take a set $M$ of at most
$\mathfrak c$ labels with the following property. For every
countable $K\subseteq M$ and every trace $x_i\cap K$, choose
one index $j$ with $x_j\cap K=x_i\cap K$ and put $K_j$ inside
$M$. There are at most $\mathfrak c$ traces per test, so the
number of chosen indices is at most $\mathfrak c$.

Fix $i$ and take the chosen $j$ for $K=K_i\cap M$ and the
trace of $x_i$. Since $K_j\subseteq M$, the two points agree
on $K_i\cap K_j$. The union
$(x_i\cap K_i)\cup(x_j\cap K_j)$ is a countable set of available
labels and hence a point. It belongs to both basic open sets,
forcing $j=i$. Every index has therefore been chosen. $\blacksquare$
