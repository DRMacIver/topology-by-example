---
name: Novák's ultrafilters with levels
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.NovakLevels.Space
  module: TopologyByExample.Spaces.NovakLevels
forms:
  subject: the space of Novák's ultrafilters with levels
---
## Definition

The notation is that of [Novák's space](../novak-space/index.md): $D\subseteq\beta\mathbb N$ is the set of principal ultrafilters, $(B_\alpha)_{\alpha<\kappa}$ enumerates the countably infinite subsets of $\beta\mathbb N$, where $\kappa$ is the initial ordinal of cardinality $2^{\mathfrak c}$, and $p_\alpha\in\overline{B_\alpha}\setminus(B_\alpha\cup D)$ are the distinct points that were chosen recursively. Let
$$
E=\{p_\alpha:\alpha<\kappa\}.
$$
The *level* $\ell(p_\alpha)$ is the number of elements of $B_\alpha\cap D$ if this set is finite, and $0$ if it is infinite.

For $x\in E$ and an open set $V\subseteq\beta\mathbb N$ with $x\in V$ put
$$
N(x,V)=\{y\in E\cap V:\ell(y)\ge\ell(x)\}.
$$
A set $U\subseteq E$ is open if for each $x\in U$ there is an open set $V\ni x$ in $\beta\mathbb N$ with $N(x,V)\subseteq U$. This defines a topology, because $N(x,V\cap V')=N(x,V)\cap N(x,V')$. If $y\in N(x,V)$, then $N(y,V)\subseteq N(x,V)$. So the sets $N(x,V)$ are open, and they form a neighbourhood base at $x$. The topology is finer than the subspace topology of $E\subseteq\beta\mathbb N$, and near points of level $0$ the two agree.

## Description

The space is [totally separated](totally-separated.md) and [countably compact](countably-compact.md), and [every compact subset is finite](anticompact.md). It has [cardinality $2^{\mathfrak c}$](cardinality-2-to-c.md). For each $n$ the points of level at least $n$ form a dense open set, and no point belongs to all these sets, so the space is [not a Baire space](baire.md). Since [countably compact regular spaces are Baire spaces](../../theorems/countably-compact-regular-implies-baire.md), it is not [regular](../../properties/regular.md).
