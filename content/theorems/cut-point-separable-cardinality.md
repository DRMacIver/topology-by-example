---
name: Separable cut-point spaces have cardinality at most the continuum
kind: implication
hypotheses: [cut-point-space, separable]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.CutPointSpace.cardinality_of_separable
---
## Statement

Every [separable](../properties/separable.md)
[cut-point space](../properties/cut-point-space.md) has
[cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Take a countable dense subset $D$ of $X$. For each $x\notin D$ take open
sets $A,B$ in $X$ whose traces separate $X\setminus\{x\}$. Their
intersection is open and misses $D$, so is empty. Both closures contain
$x$. Indeed, if $x\notin\overline A$, then $A$ and
$B\cup(X\setminus\overline A)$ would disconnect $X$, and similarly for
$B$. Every other point lies in one of the two opens and hence outside
the closure of the other.

Since $A$ and $B$ are open, $A\cap D$ and $B\cap D$ are dense in them.
Thus
$$
\overline{A\cap D}\cap\overline{B\cap D}=\{x\}.
$$
There are at most continuum many pairs of subsets of $D$, so at most
continuum many points outside $D$. $\blacksquare$
