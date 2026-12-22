---
name: Rooted fork
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: "⟨by constructor!⟩"}
lean:
  type: TopologyByExample.RootedFork
  module: TopologyByExample.Spaces.RootedFork
forms:
  subject: the rooted fork
---
## Definition

Take a least element $r$, two incomparable points $a,b$ above it,
and maximal elements $p_a,p_b$ and $v_n$ for $n\in\mathbb N$.
Both $a$ and $b$ lie below every shared vertex $v_n$.
Of the two fork points, only $a$ lies below $p_a$ and only $b$ lies
below $p_b$. The open sets are the upper sets of this order.
Write $\uparrow x$ for the least open neighbourhood of $x$.

## Description

The private vertices $p_a,p_b$ make the least open neighbourhoods
[regular open](semiregular.md). The shared vertices form the
[noncompact intersection](coherent.md) of the two compact open sets
$\uparrow a$ and $\uparrow b$.
