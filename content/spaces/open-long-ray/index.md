---
name: Open long ray
aliases: [open long line]
cross_ids:
  pi-base: S000153
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.OpenLongRay
  module: TopologyByExample.Spaces.LongRay
forms:
  subject: the open long ray
---
## Definition

Let $L = \omega_1 \times [0, 1)$ be the [long ray](../long-ray/index.md), with the lexicographic order
$(\alpha, s) < (\beta, t)$ iff $\alpha < \beta$, or $\alpha = \beta$ and $s < t$, and its order
topology, and let $0 = (0, 0)$ be its least point. The open long ray is $M = L \setminus \{0\}$ with the
subspace topology.

Equivalently, $M$ carries the order topology of the restriction of the order of $L$: an open ray of $M$
is the trace on $M$ of an open ray of $L$, and conversely the trace on $M$ of an open ray of $L$ is an
open ray of $M$, or $M$ itself, or empty. For $p \le q$ in $M$ write $[p, q] = \{x \in M : p \le x \le q\}$,
and for $n \in \mathbb{N}$ let $r_n = (0, 2^{-(n+1)})$, so that $r_0 > r_1 > r_2 > \dots$ approach the
missing point $0$.

## Description

The open long ray is [linearly orderable](linearly-orderable.md),
[path connected](path-connected.md), [first countable](first-countable.md) and
[weakly locally compact](weakly-locally-compact.md), like the long ray. Unlike the long ray it is
[not countably compact](countably-compact.md): the open rays $\{x : x > r_n\}$ form a countable open
cover with no finite subcover. Every ray $\{x : x \ge p\}$, on the other hand,
[is countably compact](results/rays-countably-compact.md): towards its left end the space is like the
open interval $(0, 1)$, towards its right end like the long ray. The open long ray is
[countably paracompact](countably-paracompact.md) but [not paracompact](paracompact.md).

It [does not satisfy the countable chain condition](countable-chain-condition.md), and it is
[completely normal](../../theorems/linearly-orderable-implies-completely-normal.md) but
[not perfectly normal](perfectly-normal.md). It is
[an open subspace of the long line](../long-line/results/open-long-ray-open.md), namely the set of
points above $0$. It is not homeomorphic to the [long ray](../long-ray/index.md), which is
[sequentially compact](../long-ray/sequentially-compact.md), nor to the
[long line](../long-line/index.md), which is [sequentially compact](../long-line/sequentially-compact.md)
too, since [sequentially compact spaces are countably compact](../../theorems/sequentially-compact-implies-countably-compact.md).
