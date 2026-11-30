---
name: Closed long ray
aliases: [extended long line, one-point compactification of the long ray]
cross_ids:
  steen-seebach: [46]
  pi-base: S000039
construction:
  operator: one-point-compactification
  args: [long-ray]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: OnePoint TopologyByExample.LongRay
  module: TopologyByExample.Spaces.LongRay
references:
  - {source: steen-seebach-2e, locator: "Example 46", note: "as the extended long line"}
forms:
  subject: the closed long ray
---
## Definition

Let $L = \omega_1 \times [0, 1)$ be the [long ray](../long-ray/index.md), with the lexicographic order
$(\alpha, s) < (\beta, t)$ iff $\alpha < \beta$, or $\alpha = \beta$ and $s < t$, and its order topology.
The closed long ray $L^*$ is the one-point compactification of $L$: the set $L \cup \{\infty\}$, in which
a set is open if its intersection with $L$ is open in $L$ and, in case it contains $\infty$, its
complement is compact.

Equivalently, $L^*$ is $L$ with a greatest point $\infty$ added, with the order topology:
[the two topologies agree](results/long-ray-with-top.md). So a neighbourhood base at $\infty$ consists
of the tails $\{x : x > p\} \cup \{\infty\}$, $p \in L$.

## Description

The closed long ray is [compact](../../theorems/one-point-compactification-compact.md),
[Hausdorff](../../theorems/one-point-compactification-t2.md),
[connected](../../theorems/one-point-compactification-connected.md) and
[linearly orderable](linearly-orderable.md). It is
[not path connected](path-connected.md): no path reaches the point $\infty$ from the long ray, since a
sequence of points of $L$ is bounded in $L$ and cannot converge to $\infty$. For the same reason the
long ray is a sequentially closed subset that is not closed, and $L^*$ is
[not sequential](sequential.md), so not first countable. Being compact, it is
[sequentially compact](../../theorems/one-point-compactification-first-countable-sequentially-compact.md)
nonetheless, like the long ray. It is a compact connected linearly ordered space that is not
path connected, as is the [lexicographically ordered square](../lexicographic-square/index.md).
