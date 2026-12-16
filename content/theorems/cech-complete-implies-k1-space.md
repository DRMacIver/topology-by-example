---
name: 'Compact subspaces detect closedness in Čech-complete spaces'
kind: implication
hypotheses: [cech-complete]
conclusion: k1-space
status: lean
lean: TopologyByExample.CechCompleteSpace.coherent
cross_ids:
  pi-base: [T000623]
---
## Statement

Every Čech-complete space is a $k_1$-space.

## Proof

Suppose $A$ meets every compact set in a relatively closed set.
Each point $x$ outside $A$ belongs to a compact set $C$ with a decreasing
countable neighbourhood base $W_n$. Indeed, write the space as a
$G_\delta$ in a compact Hausdorff space, then take successively smaller
open neighbourhoods of $x$ with each closure inside the preceding
neighbourhood and the next defining open set. Their intersection $C$
is also the intersection of their closures. Compactness gives the base
property after restricting the neighbourhoods to the original space.

Choose a closed neighbourhood $D$ of $x$ missing the compact set
$C\cap A$. If $x$ belongs to $\overline A$, take $y_n$ in
$A\cap D\cap W_n$. Then $K=C\cup\{y_n:n\in\mathbb N\}$ is compact,
since any finite family of open sets covering $C$ already covers a tail.
But $K\cap A\cap D$ is compact and disjoint from $C$, so some $W_n$
misses it, contrary to the choice of $y_n$. Thus $A$ is closed. $\blacksquare$
