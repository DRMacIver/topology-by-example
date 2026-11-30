---
name: Hyperconnected spaces are locally connected
kind: implication
hypotheses: [hyperconnected]
conclusion: locally-connected
status: lean
lean: TopologyByExample.locallyConnectedSpace_of_preirreducibleSpace
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md) space, that is, every
space in which any two nonempty open sets meet, is
[locally connected](../properties/locally-connected.md).

## Proof

Let $X$ be hyperconnected. Every open set $W \subseteq X$ is connected: if
$W = A \cup B$ with $A$ and $B$ disjoint, nonempty and open in $W$, then $A$ and
$B$ are open in $X$, since $W$ is, and they are disjoint nonempty open sets of $X$,
which is impossible. So if $N$ is a neighbourhood of $x$, its interior is an open
connected set containing $x$ and lying in $N$. $\blacksquare$
