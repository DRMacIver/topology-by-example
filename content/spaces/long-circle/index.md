---
name: Long circle
aliases: [quotient of the closed long ray]
cross_ids:
  pi-base: S000196
construction:
  operator: one-point-compactification
  args: [open-long-ray]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: OnePoint TopologyByExample.OpenLongRay
  module: TopologyByExample.Spaces.LongCircle
forms:
  subject: the long circle
---
## Definition

Let $L = \omega_1 \times [0, 1)$ be the [long ray](../long-ray/index.md), with the lexicographic order
$(\alpha, s) < (\beta, t)$ iff $\alpha < \beta$, or $\alpha = \beta$ and $s < t$, and its order
topology, and let $M = L \setminus \{0\}$ be the [open long ray](../open-long-ray/index.md), where
$0 = (0, 0)$. The **long circle** $M^*$ is the one-point compactification of $M$: the set
$M \cup \{\infty\}$, in which a set is open if its intersection with $M$ is open in $M$ and, in case it
contains $\infty$, its complement is compact.

For $a, b \in M$ write $[a, b] = \{x \in M : a \le x \le b\}$. Every nonempty compact subset of $M$
has a least and a greatest element, so it lies in some $[a, b]$; since each interval $[a, b]$ is
closed and compact in $M$, the sets
$$N(a, b) = \{\infty\} \cup \{x \in M : x < a\} \cup \{x \in M : x > b\}, \qquad a, b \in M,$$
form a neighbourhood base at $\infty$. The point $\infty$ closes up both ends of $M$: the short end,
near the missing point $0$, and the long end.

## Description

The long circle is the [quotient of the closed long ray](results/closed-long-ray-quotient.md) by the
identification of its two end points. It is [compact](../../theorems/one-point-compactification-compact.md),
[Hausdorff](../../theorems/one-point-compactification-t2.md),
[completely normal](../../theorems/one-point-compactification-completely-normal-of-t2.md),
[injectively path connected](injectively-path-connected.md) and [locally connected](locally-connected.md), but
[not locally path connected](locally-path-connected.md) and [not sequential](sequential.md): for
$p \in M$ the point $\infty$ lies in the closure of the long end $\{x \in M : x \ge p\}$, but a
sequence in that set is bounded, so it lies in a closed interval $[p, c]$, which is closed in $M^*$,
and cannot converge to $\infty$.
