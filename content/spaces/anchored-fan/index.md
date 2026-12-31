---
name: Anchored fan
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.AnchoredFan.Space
  module: TopologyByExample.Spaces.AnchoredFan
forms:
  subject: the anchored fan
---
## Definition

Take a sequence of distinct isolated points $D=\{d_n:n\in\mathbb N\}$
and two further points $r$ and $q$. A set $U$ is open if it satisfies
both conditions below.

* If $r\in U$, then $D\subseteq U$.
* If $q\in U$, then $d_0\in U$ and $d_n\in U$ for all sufficiently
  large $n$.

## Description

The point $d_0$ anchors $q$ to the rest of the fan. Its presence in
every neighbourhood of $q$ gives a [path](path-connected.md) from
$d_0$ to $q$, while the tail condition leaves $q$ with
[no least open neighbourhood](alexandrov.md). The fan is
[countable](countable.md) and [submaximal](submaximal.md).
