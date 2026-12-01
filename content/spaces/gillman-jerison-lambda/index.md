---
name: Gillman–Jerison’s Λ
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
lean:
  type: TopologyByExample.GillmanJerisonLambda
  module: TopologyByExample.Spaces.LambdaProfile
references:
- source: gillman-jerison
  locator: 6P, p. 97
---
## Definition

Let $\beta\mathbb R$ be the Stone–Čech compactification of the real line, with canonical embedding $j:\mathbb R\to\beta\mathbb R$. Put
$$
H=\overline{j(\mathbb N)}^{\,\beta\mathbb R}.
$$
The space **Λ** is the subspace
$$
\Lambda=\beta\mathbb R\setminus\bigl(H\setminus j(\mathbb N)\bigr).
$$
We identify real numbers with their images under $j$.

## Description

The dense real subspace makes Λ [connected](connected.md) and [separable](separable.md). It is [Hausdorff](t2.md), [locally compact](locally-compact.md) and [pseudocompact](pseudocompact.md), but [not countably paracompact](countably-paracompact.md). Nevertheless, it is [countably metacompact](countably-metacompact.md).

The space has [more than continuum many points](cardinality-c.md) and is [not first countable](first-countable.md). It is [not locally connected](locally-connected.md). Although its real subspace contains nonconstant paths, so Λ is [not totally path disconnected](totally-path-disconnected.md), no path starting at a real point reaches a nonreal point. Thus Λ is [not path connected](path-connected.md).

Its [Stone–Čech compactification](results/compactification.md) is $\beta\mathbb R$. The natural numbers form a [closed discrete subspace](results/closed-naturals.md) that is a [$G_\delta$](results/natural-gdelta.md) but [not a zero-set](results/natural-not-zero-set.md). Every bounded real function on it [extends continuously](results/bounded-extension.md), while $n\mapsto n$ [does not](results/unbounded-extension-obstruction.md).

The retained remainder is a [zero-set](results/remainder-zero-set.md), is [countably compact](results/remainder-countable-compactness.md), and is [dense in the full real remainder](results/remainder-density.md).
