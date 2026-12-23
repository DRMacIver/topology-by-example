---
name: Two sheets over a Hausdorff gap with one apex
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.GapSheets {true}"
  module: TopologyByExample.Spaces.GapSheets
forms:
  subject: the space of two sheets over a Hausdorff gap with one apex
---
## Definition

Let $X$ be the space of [two sheets over a Hausdorff gap with two apices](../gap-sheets-two-apices/index.md). It is built from a Hausdorff gap $(A_\alpha,B_\alpha)_{\alpha<\omega_1}$. Its points are the isolated points $(n,l)$ with $n\in\mathbb N$ and $l\in\{0,1\}$, the points $e_\alpha$ for the countable ordinals $\alpha$, and the apices $\infty_0$ and $\infty_1$.

The space is the subspace $Y=X\setminus\{\infty_0\}$. It is open in $X$, since $X$ is [Hausdorff](../gap-sheets-two-apices/t2.md). So the points of $Y$ have the same basic neighbourhoods as in $X$: the sets $N(\beta,\alpha,F)$ for $e_\alpha$ with $\alpha>0$, and the sets $V_1(S)$ for $\infty_1$.

## Description

The space is [totally separated](totally-separated.md) and [semiregular](semiregular.md), but it is [not regular](regular.md): the apex and the closed set of all points $e_\alpha$ do not have disjoint neighbourhoods. It is [Fréchet–Urysohn](frechet-urysohn.md) and has [countable strong fan tightness](countable-strong-fan-tightness.md).

The space is [separable](separable.md), [scattered](scattered.md) and [countably paracompact](countably-paracompact.md). It is [not pseudocompact](pseudocompact.md), since the sheet without an apex contains an infinite clopen discrete set.
