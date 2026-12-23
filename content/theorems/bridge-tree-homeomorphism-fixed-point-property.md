---
name: Fixed points of homeomorphisms of ultrafilter bridge trees
kind: transfer
operator: biconnected-bridge-tree
clauses:
  - [~arg1.totally-disconnected, result.homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.BiconnectedBridgeTree.homeomorphismFixedPointProperty
lean_proof: "fun _ ↦ TopologyByExample.BiconnectedBridgeTree.homeomorphismFixedPointProperty"
---
## Statement

For any [totally disconnected](../properties/totally-disconnected.md) space $S$,
the [ultrafilter bridge tree](../operators/biconnected-bridge-tree.md) over $S$
has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Call a set of indices *large* if it belongs to the free ultrafilter $\mathcal U$
used in the construction. The [biconnectedness argument](../spaces/bridge-tree-point/biconnected.md)
shows that deleting the apices $a_n$ for any large set of indices leaves a
totally disconnected space. Given a fixed-point-free homeomorphism $f$, we
will find a nondegenerate connected set missing the images of all those
apices for some large set of indices.

*Choosing the indices.* Give $a_n$ the label $n$, each point of $S$ the
label $0$, and each child its parent's label. Write $r(x)$ for the label of
$x$ and put $g(n)=r(f(a_n))$. There is a large set $D$ such that
$$
n,g(n)\in D \quad\Longrightarrow\quad g(n)=n.
$$
Indeed, one of the sets where $g(n)<n$, $g(n)=n$ or $g(n)>n$ is large.
In the equality case take that set. In the decreasing case colour the
natural numbers in order with two colours, giving $n$ the opposite colour
to $g(n)$ whenever $g(n)<n$ and an arbitrary colour otherwise.
In the increasing case, for each $k$ colour $k,k-1,\ldots,0$ in that order,
giving $n$ the opposite colour to $g(n)$ whenever $n<g(n)\le k$.
Give $n$ the colour it receives for a large set of $k\ge n$.
For $n<g(n)$ the two final colours differ, since the colours differ at
every stage $k\ge g(n)$. In either colouring take the intersection of
the large colour class with the large set of indices satisfying the
chosen inequality.

*Avoiding the images.* Put
$$
C=\{x:r(x)\in D,\ x\ne f(a_{r(x)})\}.
$$
This set contains $a_n$ for every $n\in D$ since $f$ has no fixed point.
It omits $f(a_n)$ for every $n\in D$, for membership would give
$g(n)\in D$ and hence $g(n)=n$, so that $x=f(a_n)$ would satisfy
$x=f(a_{r(x)})$, which is excluded.

*Connectedness.* At each $w\in C$ at most one child is missing from $C$,
since all the children have label $r(w)$. In the
[bridge](../spaces/bridge-tree-point/index.md) attached at $w$, retain the
point $e$ and the copies $Z\times\{n\}$ of the punctured fan with $n\in D$,
omitting also the copy containing the missing child if necessary.
The retained indices still form a large set, and the attaching map now
takes values in $C$. A clopen subset of $C$ containing $w$ pulls back to
a clopen neighbourhood of $e$. Thus it contains the foot $p$
in a large set of the retained copies, and hence also
[the marked point $q$ on the same leg](../spaces/punctured-knaster-kuratowski-fan/results/quasi-components.md)
in those copies. Its image at these marked points gives $a_n$ in the
original clopen set for a large set of indices. Two disjoint nonempty
clopen subsets of $C$ are therefore impossible.

Now $f^{-1}(C)$ is connected and has at least two points since $D$ is
infinite. It misses all $a_n$ with $n\in D$, a contradiction. $\blacksquare$
