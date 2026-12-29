---
name: "The doubled real line with rational tips"
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.RationalTips.Point Bool"
  module: TopologyByExample.Spaces.RationalTips
forms:
  subject: the doubled real line with rational tips
---
## Definition

Over each $x\in\mathbb R$ take two *ground points* $g_{x,0}$ and
$g_{x,1}$. Over each rational $q$ add a single *tip* $t_q$.
Write $p$ for the projection to the [real line](../real-line/index.md)
given by $p(g_{x,i})=x$ and $p(t_q)=q$. The open sets are
$$
  p^{-1}(V)\cup\{t_q:q\in T\},
$$
where $V$ is open in $\mathbb R$ and $T\subseteq\mathbb Q$ is arbitrary.
The two ground points over $x$ therefore belong to exactly the same
open sets.

## Description

The tips form a [dense set of isolated points](dense-isolated-points.md).
Every singleton has another point in its closure, so there are
[no closed points](has-closed-point.md). This gives
[limit point compactness](../../theorems/not-has-closed-point-implies-limit-point-compact.md)
even though the projection witnesses the
[failure of pseudocompactness](pseudocompact.md).
The space is also [connected](connected.md),
[second countable](second-countable.md) and [paracompact](paracompact.md).
