---
name: Gillman–Jerison’s Λ
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
lean:
  type: TopologyByExample.GillmanJerisonLambda
  module: TopologyByExample.Spaces.General.Bundle18
references:
- source: gillman-jerison
  locator: 6P, p. 97
---
## Definition

Let $\beta\mathbb{R}$ be the Stone–Čech compactification of the real line, with canonical embedding $j : \mathbb{R} \to \beta\mathbb{R}$. Writing
$$
H = \overline{j(\mathbb{N})}^{\,\beta\mathbb{R}}
$$
for the closure of $j(\mathbb{N})$ in $\beta\mathbb{R}$, the space **$\Lambda$** is the subspace
$$
\Lambda = \beta\mathbb{R} \setminus \bigl(H \setminus j(\mathbb{N})\bigr),
$$
obtained by deleting from $\beta\mathbb{R}$ the non-natural points in the closure of $j(\mathbb{N})$. Since $\mathbb{N}$ is closed in $\mathbb{R}$, every real point $j(x)$ belongs to $\Lambda$, and we identify $\mathbb{R}$ with $j(\mathbb{R}) \subseteq \Lambda$. Under this identification, $\Lambda \setminus \mathbb{R} = (\beta\mathbb{R} \setminus \mathbb{R}) \setminus H$ is the part of the Stone–Čech remainder $\beta\mathbb{R} \setminus \mathbb{R}$ retained in $\Lambda$.

## Description

Because $\mathbb{R}$ is dense in $\Lambda$, the space $\Lambda$ is [connected](connected.md) and [separable](separable.md). It is [Hausdorff](t2.md), [locally compact](locally-compact.md) and [pseudocompact](pseudocompact.md), yet [not countably paracompact](countably-paracompact.md), although it is [countably metacompact](countably-metacompact.md).

The space does [not have cardinality continuum](cardinality-c.md) (it has at least $2^{\mathfrak{c}}$ points) and is [not first countable](first-countable.md) and [not locally connected](locally-connected.md). Its real subspace contains nonconstant paths, so $\Lambda$ is [not totally path disconnected](totally-path-disconnected.md), but no path starting at a real point reaches $\Lambda \setminus \mathbb{R}$, so $\Lambda$ is [not path connected](path-connected.md).

Its [Stone–Čech compactification](results/compactification.md) is $\beta\mathbb{R}$, [compatibly with the subspace inclusion](results/compactification-inclusion.md) $\Lambda \hookrightarrow \beta\mathbb{R}$. The natural numbers form a [closed discrete subspace](results/closed-naturals.md) of $\Lambda$ that is a [$G_\delta$ set](results/natural-gdelta.md) but [not a zero-set](results/natural-not-zero-set.md). Every bounded real function on $\mathbb{N}$ [extends continuously to $\Lambda$](results/bounded-extension.md), whereas the function $n \mapsto n$ [does not](results/unbounded-extension-obstruction.md).

The remainder $\Lambda \setminus \mathbb{R}$ is a [zero-set in $\Lambda$](results/remainder-zero-set.md), is [countably compact](results/remainder-countable-compactness.md), and is [dense in $\beta\mathbb{R} \setminus \mathbb{R}$](results/remainder-density.md).
