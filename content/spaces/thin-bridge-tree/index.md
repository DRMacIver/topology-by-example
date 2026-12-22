---
name: Thin ultrafilter bridge tree
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ThinBridgeTree.Thin
  module: TopologyByExample.Spaces.ThinBridgeTree
forms:
  subject: the thin ultrafilter bridge tree
---
## Definition

In the [ultrafilter bridge tree over a point](../bridge-tree-point/index.md),
let $H$ denote the bridge with lower port $e$ and upper ports $r_n$.
Write $h_w$ for the attachment map at $w$, so $h_w(e)=w$ and
$h_w(r_n)=a_n$. Fix a countable dense set $D$ in $H$. Such a set exists
since $H$ is the union of countably many second-countable rows and one point.

Start with the initial point and all the apexes $a_n$. Whenever $w$ has
been chosen, choose every point of $h_w[D]$. Let $P$ consist of the points
chosen in these finite stages. The **thin ultrafilter bridge tree** is
the subspace
$$
X=\bigcup_{w\in P}h_w[H].
$$

## Description

This [separable](separable.md) [Lindelöf](lindelof.md) space is
[biconnected](biconnected.md) and has [no dispersion point](has-dispersion-point.md).
The set of all apexes is a [countable dispersion set](has-countable-dispersion-set.md).
