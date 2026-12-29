---
name: Finite labels over the nowhere dense refinement of the rationals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LabelledCones.Space
  module: TopologyByExample.Spaces.LabelledCones
forms:
  subject: the space of finite labels over the refined rationals
---
## Definition

Let $Y$ be the [nowhere dense refinement](../../operators/nowhere-dense-refinement.md)
of the [rationals](../rationals/index.md). A point of $X$ is a pair
$(y,s)$ with $y\in Y$ and $s$ a finite subset of $\mathbb R$. For
$V\subseteq Y$ write
$$
 C(s,V)=\{(z,t)\in X:z\in V,\ s\subseteq t\}.
$$
A neighbourhood base at $(y,s)$ consists of the sets
$$
 \{(y,s)\}\cup C(s,U\setminus\{y\})
$$
as $U$ runs through the open neighbourhoods of $y$ in $Y$.

These sets are closed under finite nonempty intersections at a fixed
point. At any other point $(z,t)$ of the displayed neighbourhood, use
$U\setminus\{y\}$ as the open neighbourhood of $z$, since
[$Y$ is Hausdorff](../../theorems/nowhere-dense-refinement-t2.md).
In particular $C(s,V)$ is open whenever $V$ is open.

## Description

Unions of finite labels give common extensions, which yield the
[countable chain condition](countable-chain-condition.md). On the other
hand, a single unused label shows that the space is
[not locally separable](locally-separable.md). It has
[countable $\pi$-character](countable-pi-character.md).
The [closed discrete fibres](sigma-closed-discrete.md) supply a
[σ-locally finite network](../../theorems/sigma-closed-discrete-implies-sigma-locally-finite-network.md),
which is a [$k$-network](../../theorems/anticompact-sigma-locally-finite-network-implies-sigma-locally-finite-k-network.md)
by [anticompactness](anticompact.md).
