---
name: 'A rigid Jones graph'
order: 23
status: lean
lean: TopologyByExample.JonesGraph.exists_rigid
---
## Statement

There is a rigid Jones graph.

## Proof

Use the first [construction](construction.md). If a homeomorphism
$e$ moves some point, the set of moved points is nonempty and open,
so has [size continuum](open-size.md). The maps $p\mapsto\pi(p)$ and
$p\mapsto\pi(e(p))$ are injective. Consequently for any $B$ of size
less than $\mathfrak c$ they both avoid $B$ at some moved point,
and their values there are distinct.

Thus the closure of the graph of $e$ satisfies the first condition in
the construction. The resulting exclusion contradicts the
[closure obstruction](closure.md). $\blacksquare$
