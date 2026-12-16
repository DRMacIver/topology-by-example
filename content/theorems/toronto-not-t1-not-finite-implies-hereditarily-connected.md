---
name: Infinite Toronto spaces that fail $T_1$ are hereditarily connected
kind: implication
hypotheses: [toronto, ~t1, ~finite]
conclusion: hereditarily-connected
status: lean
lean: TopologyByExample.TorontoSpace.hereditarilyConnected_of_not_t1
cross_ids:
  pi-base: [T000819]
---
## Statement

An infinite [Toronto](../properties/toronto.md) space that fails
[$T_1$](../properties/t1.md) is
[hereditarily connected](../properties/hereditarily-connected.md).

## Proof

Write $x\preceq y$ when $x$ lies in the closure of $\{y\}$. This
relation restricts to subspaces and is preserved by homeomorphisms.
Consider two graphs on the space $X$, one joining distinct points
comparable under $\preceq$, the other joining incomparable points.
In each graph the subgraph induced by any subset of cardinality $|X|$
is isomorphic to the whole graph.

In either graph, if there is an edge then every vertex has a neighbour.
Indeed, let $D$ consist of the vertices with neighbours. If $|D|<|X|$,
then $X\setminus D$ has cardinality $|X|$ and induces a graph without
edges, a contradiction. Thus $|D|=|X|$. Every vertex of $D$ has a
neighbour in $D$, so by isomorphism the same holds throughout $X$.

Failure of $T_1$ gives an edge in the comparability graph. Fix $x$ and
let $C$ consist of all points comparable with $x$, including $x$ itself.
If $|C|<|X|$, then $(X\setminus C)\cup\{x\}$ has cardinality $|X|$,
but $x$ has no neighbour there in the comparability graph. Thus
$|C|=|X|$. In the incomparability graph on $C$, the vertex $x$ has
no neighbour. By the preceding argument this graph has no edges, so
neither does the incomparability graph on $X$.

Thus every two points are comparable, which is equivalent to hereditary
connectedness. $\blacksquare$
