---
name: 'Closed ordinal space $[0, \omega_1]$'
aliases: ['$\omega_1 + 1$', 'closed ordinal space $[0, \Omega]$', 'one-point compactification of $\omega_1$']
cross_ids:
  steen-seebach: [43]
  pi-base: S000036
construction:
  operator: one-point-compactification
  args: [omega-one]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: OnePoint TopologyByExample.OmegaOne
  module: TopologyByExample.Spaces.OmegaOnePlusOne
forms:
  subject: 'the closed ordinal space $[0, \omega_1]$'
---
## Definition

Let $\omega_1$ be the [first uncountable ordinal](../omega-one/index.md), the set of
countable ordinals with its order topology. The space $[0, \omega_1]$ is the
one-point compactification of $\omega_1$: the set $\omega_1 \cup \{\omega_1\}$ of
ordinals at most $\omega_1$, in which a set is open if its intersection with
$\omega_1$ is open in $\omega_1$ and, in case it contains $\omega_1$, its complement
is compact. For $\alpha \le \beta \le \omega_1$ write
$[\alpha, \beta] = \{s : \alpha \le s \le \beta\}$.

Equivalently, $[0, \omega_1]$ is the set of ordinals at most $\omega_1$ with its order
topology: [the two topologies agree](results/ordinal-space.md). So $[0, \omega_1]$ is
the ordinal space $\omega_1 + 1$, and a neighbourhood base at the point $\omega_1$
consists of the tails $\{s : \alpha < s \le \omega_1\}$, $\alpha < \omega_1$.

## Description

It is [compact](../../theorems/one-point-compactification-compact.md), as every
one-point compactification is, and since $\omega_1$ is Hausdorff and weakly locally
compact, it is [Hausdorff](../../theorems/one-point-compactification-t2.md). It is
[linearly orderable](linearly-orderable.md) and
[scattered](../../theorems/one-point-compactification-scattered.md).

The countable ordinals form a dense subset that is sequentially closed but not
closed, since a sequence of countable ordinals is bounded by a countable ordinal; so
the space is [not sequential](sequential.md). The point $\omega_1$ lies in the closure
of the countable ordinals but is the limit of no sequence of them, and the space is not
first countable.

[Every continuous real function on $\omega_1$ is eventually constant](../omega-one/results/eventually-constant.md),
so it extends continuously to $[0, \omega_1]$; more generally
[every continuous map from $\omega_1$ to a compact Hausdorff space extends](results/extension.md),
and $[0, \omega_1]$ is [the Stone–Čech compactification of $\omega_1$](results/stone-cech.md).
The space is a factor of the [Tychonoff plank](../tychonoff-plank/index.md)
$[0, \omega_1] \times [0, \omega]$ and of [$\omega_1 \times [0, \omega_1]$](../omega-one-times-successor/index.md).
