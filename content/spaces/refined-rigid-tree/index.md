---
name: "Rigid tree layer with a closed first level"
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.RigidTreeRefinement.X"
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle05
forms:
  subject: "the rigid tree layer with a closed first level"
---
## Definition

Let $T$ be the set of finite words underlying the [rigid tree layer](../rigid-tree-layer/index.md),
with its free ultrafilters $u_x$ on the alphabet $D$, let $\varnothing$ be the empty word and let
$L \subseteq T$ be the set of one-letter words. A set $U \subseteq T$ is open when
1. for every nonempty word $x \in U$, the set of letters $d$ with $xd \in U$ belongs to $u_x$, and
2. if $\varnothing \in U$, then $V \setminus L \subseteq U$ for some open neighbourhood $V$ of
   $\varnothing$ in the rigid tree layer.

This is the topology of the rigid tree layer refined by declaring $T \setminus L$ open, so that the
first level $L$ becomes closed.

## Description

The space is [countable](countable.md), [totally separated](totally-separated.md),
[extremally disconnected](extremally-disconnected.md) and [rigid](rigid.md). The closure of every neighbourhood of the root contains a
neighbourhood of a point of the first level, so the space is [not semiregular](semiregular.md).
