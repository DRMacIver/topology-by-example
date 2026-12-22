---
name: Split spokes
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SplitSpokes.Space
  module: TopologyByExample.Spaces.SplitSpokes
forms:
  subject: the split spokes space
---
## Definition

There are isolated points $d(i,n,b)$ with $i,n\in\mathbb N$ and
$b\in\{0,1\}$, a point $y_i$ for each row $i$ and a point $p_b$
for each colour $b$. Write
$$
R_i=\{y_i\}\cup\{d(i,n,b):n\in\mathbb N,\ b\in\{0,1\}\},
\qquad
C_b=\{p_b\}\cup\{d(i,n,b):i,n\in\mathbb N\}.
$$
At $y_i$ take $R_i$ with finitely many isolated points deleted as
basic neighbourhoods. At $p_b$ do the same with $C_b$. The finite
exception at $p_b$ applies across all rows together. These sets,
together with the isolated singletons, form a basis since at any
common limit point the two finite exceptions can be combined.

## Description

The basis elements are both [compact](locally-compact.md) and
[regular open](semiregular.md). The two colour sets have dense union,
which makes the space [pseudocompact](pseudocompact.md).
Yet the row limits form an infinite closed discrete set in the
[closure of every neighbourhood of either colour limit](locally-relatively-compact.md).
