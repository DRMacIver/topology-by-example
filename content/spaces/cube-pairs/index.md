---
name: Labelled pairs in a Cantor cube
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CubePairs.Space
  module: TopologyByExample.Spaces.CubePairs
forms:
  subject: the space of labelled pairs in a Cantor cube
---
## Definition

Fix a free ultrafilter $\mathcal U$ on $\mathbb N$. Let
$I=\{D\subseteq\mathbb N:D\notin\mathcal U\}$ and let
$C=\{0,1\}^I$ have the product topology with discrete factors.
For $n\in\mathbb N$ define $f_n:C\to C$ by
$$
f_n(x)(D)=
\begin{cases}
1-x(D) & n\in D,\\
x(D) & n\notin D.
\end{cases}
$$

Take $X=C\times(\{\ast\}\cup\mathbb N)$, where $\ast\notin\mathbb N$.
Write $L_r=C\times\{r\}$ for the layer with label $r$. Associate to
each point a finite subset of $C$ by
$$
P(x,\ast)=\{x\},\qquad P(x,n)=\{x,f_n(x)\}.
$$
Distinct points may [represent the same pair](t0.md).
For every open $V\subseteq C$ let
$$
[V]=\{p\in X:P(p)\subseteq V\}.
$$
These sets form a basis for the topology on $X$ since $[C]=X$
and $[V]\cap[W]=[V\cap W]$.

## Description

Each [compact subset meets only finitely many layers](results/finite-layers.md).
Each layer is itself [compact](hemicompact.md), so finite initial
unions give hemicompactness. Every nonempty open set meets
[infinitely many layers](nowhere-locally-compact.md), leaving no
point with a compact neighbourhood.

The singleton layer $L_\ast$ is a dense copy of $C$ and makes $X$
a [Baire space](baire.md). The clopen subsets of $C$ give a
[regular open basis](semiregular.md) for $X$.
