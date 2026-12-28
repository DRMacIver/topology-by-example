---
name: 'Active anchors determine first countability'
order: 19
status: lean
lean: TopologyByExample.IncidentTwins.Graph.sequence_criteria
---
## Statement

The following three conditions are equivalent.

1. $X$ is first countable.
2. $X$ is Fréchet–Urysohn.
3. The set of active anchors is closed in $K$.

## Proof

*Closedness gives first countability.* The complement of the
active anchors in $K$ is open also in $X$. Its trace is open,
and at each of its anchors some tail is just the singleton.
Use the [first countability of $K$](../../isolated-twin-deletions/values/first-countable.md)
there, the [tail bases](tails.md) at active anchors, and singleton
neighbourhoods at vertices.

*First countability gives the Fréchet–Urysohn property.* At each
closure point take a decreasing countable local base and choose
one point of the given set in each member.

*The Fréchet–Urysohn property gives closedness.* Let $N$ be the
set of vertices. Every active anchor lies in $\overline N$, while
inactive anchors are isolated. No sequence of vertices can converge
to an old nonanchor $x$. For each $a_i$ the
[clopen tail](tails.md) $V(a,i,0)$ misses $x$, so a convergent
sequence would have only finitely many terms there. Choose a
threshold at each anchor above the levels of those terms. The
complement of the entire sequence is then open, contradicting
convergence. Thus for a Fréchet–Urysohn space $\overline N\cap K$
is exactly the set of active anchors. $\blacksquare$
