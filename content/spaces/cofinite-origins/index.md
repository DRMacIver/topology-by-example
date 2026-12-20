---
name: Half-line with a cofinite set of origins
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofiniteOrigins.Space
  module: TopologyByExample.Spaces.CofiniteOrigins
forms:
  subject: the half-line with a cofinite set of origins
---
## Definition

Adjoin countably infinitely many origins $o_n$, $n\in\mathbb N$,
to the positive real ray $(0,\infty)$. Take the usual open intervals
in the ray as basic neighbourhoods at positive points. At $o_n$ take
the sets
$$
\{o_j:j\notin F\}\cup(0,r)
$$
for $r>0$ and finite $F\subseteq\mathbb N$ with $n\notin F$.
These sets give a base since the intersection of two of them takes
the union of the excluded indices and the smaller radius.

Write $h$ for the *height* sending each origin to $0$ and each
positive point to itself. This function is continuous by the
neighbourhood description.

## Description

This [$T_1$ space](t1.md) is [locally contractible](locally-contractible.md).
A contraction can move all the origins of a neighbourhood onto the
same positive point at each positive time. Yet
[no injective path joins distinct origins](locally-injectively-path-connected.md),
so the space fails local injective path connectedness.
