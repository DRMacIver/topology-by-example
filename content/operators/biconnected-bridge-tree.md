---
name: Ultrafilter bridge tree
arity: 1
lean: TopologyByExample.BiconnectedBridgeTree {arg1}
notation: 'T({arg1})'
phrase: the ultrafilter bridge tree over {arg1}
---
## Definition

Use the bridge $H$ with distinguished points $e,r_0,r_1,\ldots$ defined in the
[bridge tree over a point](../spaces/bridge-tree-point/index.md).
Start with the disjoint union of $X$ and a sequence of distinct apices $a_n$.
For each point $w$ of this union attach a copy of $H$ by sending $e$ to $w$
and $r_n$ to $a_n$. All other points of the copy are new. Repeat the attachment
at each new point in turn, through all finite stages.

A set in the **ultrafilter bridge tree** $T(X)$ is open if its trace on $X$
is open and its inverse image under every attaching map from $H$ is open.
