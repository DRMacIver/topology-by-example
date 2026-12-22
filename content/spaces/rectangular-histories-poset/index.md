---
name: "Rectangular histories upper-set space"
construction: base
lean:
  type: TopologyByExample.Rectangles.X
  module: TopologyByExample.Spaces.Rectangles
forms:
  subject: the rectangular histories upper-set space
---
## Definition

Take the preorder $X$ of triples $(h, f, r)$ where $h \in \mathbb{Z} \times \mathbb{Z}$, $f \colon \mathbb{Z} \times \mathbb{Z} \to \mathbb{R}$ vanishes below some grid point, and $r \in \mathbb{R}$, ordered by $(h, f, r) \le (h', f', r')$ if $h \le h'$ coordinatewise and $f(i) = f'(i)$ for all $i \le h$. Equip $X$ with the upper-set topology.

## Description

The space is [homogeneous](homogeneous.md), [ultraconnected](ultraconnected.md), [semiregular](semiregular.md), [locally injectively path connected](locally-injectively-path-connected.md), [locally compact](locally-compact.md), [$\sigma$-compact](sigma-compact.md), and [Alexandrov](alexandrov.md), yet fails the [countable chain condition](countable-chain-condition.md), and is not [hyperconnected](../../properties/hyperconnected.md), [not extremally disconnected](extremally-disconnected.md), [not regular](regular.md), [not coherent](coherent.md), [not locally relatively compact](locally-relatively-compact.md), and [not Baire](baire.md).
