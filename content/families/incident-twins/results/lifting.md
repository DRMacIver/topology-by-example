---
name: 'Extending a clopen set with constraints'
order: 13
status: lean
lean: TopologyByExample.IncidentTwins.Graph.constrained
---
## Statement

Let $T$ be clopen in $K$, and assume
$$
 C_T=\overline{p[T]}\cap\overline{p[K\setminus T]}
$$
is countable in Cantor space. Let $B,D$ be disjoint closed
subsets of $X$ with $B\cap K\subseteq T$ and
$D\cap K\subseteq K\setminus T$. There is a clopen $V$ in $X$
with $V\cap K=T$, $B\subseteq V$ and $V\cap D=\varnothing$.

## Proof

*Cutting crossings.* On $A$ form an auxiliary graph, joining
distinct $a,b$ whenever $a_i$ and $b_i$ lie on opposite sides
of $T$ for some $i$. For each $a\notin C_T$ choose $n(a)$ so that
the cylinder of length $n(a)$ about $a$ misses one of the two
projected sets. No edge of the auxiliary graph incident at $a$
can reach this level. Give codes in $C_T$ threshold zero.
All edges reaching both thresholds now have endpoints in the
countable set $C_T$. Thus [cutoffs exist](thinning.md) for
the auxiliary graph.

*Lifting the trace.* In $X$ use these cutoffs on the original
graph. Take the union $W$ of $T$ with the corresponding
[tails](tails.md) of its anchors. At every anchor outside $T$
the corresponding tail misses $W$. Otherwise one edge simultaneously
reaches both cutoffs and joins same-labelled anchors on opposite
sides, contrary to their choice. Hence $W$ is clopen.

*Respecting the closed sets.* The set $W\cup B$ is closed and is
also open because every point of $B\setminus W$ is an isolated
vertex. Removing $D$ gives an open set, still closed because
$D\cap(W\cup B)$ consists of isolated vertices. This is the
required lift. $\blacksquare$
