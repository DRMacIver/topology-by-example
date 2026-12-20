---
name: Cantor duplicate with a fan point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.DuplicateFan.Space
  module: TopologyByExample.Spaces.DuplicateFan
forms:
  subject: the Cantor duplicate with a fan point
---
## Definition

Let $C=\{0,1\}^{\mathbb N}$ be the Cantor set and $Y$ its
[Alexandroff duplicate](../alexandroff-duplicate-cantor/index.md).
Fix an injection $e:C\times\mathbb N\to C$ and write
$d(x,n)=(e(x,n),1)$ for the corresponding isolated points of $Y$.

Adjoin one new point $p$ to $Y$. Keep $Y$ open with its original
topology. At $p$ take the basic open neighbourhoods
$$
U_f=\{p\}\cup\{d(x,n):x\in C,\ n\ge f(x)\}
\qquad(f:C\to\mathbb N).
$$
Their traces on $Y$ are open and $U_f\cap U_g=U_{\max(f,g)}$,
where the maximum is taken pointwise.

## Description

The space is [compact](compact.md) with
[$G_\delta$ points](gdelta-points.md) and
[countable $\pi$-character](countable-pi-character.md).
Nevertheless its [weight exceeds the continuum](weight-at-most-c.md).
