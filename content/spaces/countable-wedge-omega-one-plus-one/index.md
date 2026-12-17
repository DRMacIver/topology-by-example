---
name: 'Countable wedge of $[0, \omega_1]$ at $\omega_1$'
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CountableWedgeOmegaOne
  module: TopologyByExample.Spaces.CountableWedgeOmegaOnePlusOne
forms:
  subject: 'the countable wedge of $[0, \omega_1]$ at $\omega_1$'
---
## Definition

Let $X$ be the quotient of $\mathbb{N} \times [0, \omega_1]$ obtained by identifying the set $\mathbb{N} \times \{\omega_1\}$ to a single point $p$, where $\mathbb{N}$ is discrete and $[0, \omega_1]$ carries the order topology. Write $(n, \alpha)$ for the image of $(n, \alpha)$ with $\alpha < \omega_1$, and $[0, \omega_1]_n$ for the image of $\{n\} \times [0, \omega_1]$. A set $U \subseteq X$ is open if and only if its trace on each copy $[0, \omega_1)_n$ is open in the [first uncountable ordinal](../omega-one/index.md) $\omega_1$ and, whenever $p \in U$, there is a countable ordinal $\alpha < \omega_1$ such that $(n, \beta) \in U$ for every $n \in \mathbb{N}$ and every $\beta > \alpha$. Since any countable family of countable ordinals has a countable upper bound, requiring one uniform $\alpha$ across all copies is equivalent to requiring an ordinal $\alpha_n < \omega_1$ in each copy.

For each $\alpha < \omega_1$, the set
$$U_\alpha = \{p\} \cup \{(n, \beta) : n \in \mathbb{N},\; \alpha < \beta < \omega_1\}$$
is clopen, and the family $\{U_\alpha : \alpha < \omega_1\}$ is a decreasing neighbourhood base at $p$. Each copy $[0, \omega_1)_n$ is an open subspace homeomorphic to $\omega_1$.

## Description

The space is a [$k_{\omega,3}$-space](k-omega-3-space.md), witnessed by the increasing compact Hausdorff stages $K_N = \{p\} \cup \bigcup_{n < N} [0, \omega_1]_n$, so it is [Hausdorff](../../theorems/k-omega-3-space-implies-t2.md), [normal](../../theorems/k-omega-3-space-implies-normal.md), and [hemicompact](../../theorems/regular-k-omega-1-space-implies-hemicompact.md). It is also [well-based](well-based.md), [zero-dimensional](zero-dimensional.md) and [scattered](scattered.md).

Because every neighbourhood of $p$ contains some $U_\alpha$ and hence meets infinitely many copies off $p$ in a closed discrete set, the space is [not weakly locally compact](weakly-locally-compact.md), so it is not locally compact, not σ-locally compact, and together with hemicompactness is [not Čech complete](../../theorems/cech-complete-hemicompact-implies-weakly-locally-compact.md) and [not a $W$-space](../../theorems/w-space-hemicompact-implies-weakly-locally-compact.md). The $0$-th copy $[0, \omega_1)_0$ is countably compact with $p$ in its closure, so the space is [not strongly KC](strongly-kc.md). It is [not pseudocompact](pseudocompact.md), does [not have countable tightness](countable-tightness.md), and is [not separable](separable.md).
