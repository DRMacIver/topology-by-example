---
name: Uniform cone over the Tychonoff corkscrew
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UniformConeCorkscrew.Space
  module: TopologyByExample.Spaces.UniformCorkscrewCone
forms:
  subject: the uniform cone over the Tychonoff corkscrew
---
## Definition

Let $X$ be the [Tychonoff corkscrew](../tychonoff-corkscrew/index.md).
The **uniform cone over $X$** is
$$C(X)=\{v\}\cup\bigl(X\times(0,1]\bigr).$$
A subset $U$ is open if its intersection with $X\times(0,1]$ is open in
the product topology and, whenever $v\in U$, there is an $\varepsilon>0$
such that $X\times(0,\varepsilon)\subseteq U$.
The point $v$ is the apex. The height function is $h(v)=0$ and $h(x,t)=t$.

## Description

The space is [regular](regular.md), [Hausdorff](t2.md) and
[arc connected](arc-connected.md). Its closed height-one copy of the
corkscrew prevents [functional Hausdorffness](functionally-hausdorff.md)
and [countable paracompactness](countably-paracompact.md).
It is nevertheless [pseudocompact](pseudocompact.md) and
[countably metacompact](countably-metacompact.md).
The height function is continuous and nonconstant, so the space is
[not strongly connected](strongly-connected.md).
