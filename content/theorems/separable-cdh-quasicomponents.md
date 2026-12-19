---
name: Clopen separators in separable countable dense homogeneous spaces
kind: implication
hypotheses: [separable, countable-dense-homogeneous]
conclusion: connected-quasicomponents
status: lean
lean_proof: "⟨fun {_ _} hy ↦ TopologyByExample.CdhStabilizer.exists_isClopen_of_notMem_connectedComponent hy⟩"
lean: TopologyByExample.CdhStabilizer.exists_isClopen_of_notMem_connectedComponent
---
## Statement

In a [separable](../properties/separable.md)
[countable dense homogeneous](../properties/countable-dense-homogeneous.md) space,
points in different components can be separated by a clopen set. Equivalently,
the space has [connected quasicomponents](../properties/connected-quasicomponents.md).

## Proof

Let $Q$ be the intersection of all clopen neighbourhoods of a point $x$. For any
$p \in Q$, the clopen neighbourhoods of $p$ are exactly those of $x$. Indeed,
a clopen set containing $p$ and missing $x$ would have a clopen complement
containing $x$ and missing $p$. Thus every homeomorphism fixing $p$ preserves
$Q$ and its boundary.

Suppose $Q$ has at least two points. Since $Q$ is closed, its boundary has
empty interior. The complement of the boundary is dense and open, so its
intersection with a countable dense set is still dense. If $y$ were on the
boundary, choose $p \in Q$ distinct from $y$. A
[homeomorphism fixing $p$](cdh-finite-stabiliser-countable-sets.md) could
then carry $y$ into this countable dense intersection, a contradiction.

Hence $Q$ is clopen whenever it has at least two points. Any separation of
such a $Q$ would partition it into two nonempty sets clopen in the whole
space. The part containing $x$ would then have to contain all of $Q$.
Thus every quasicomponent is connected. $\blacksquare$
