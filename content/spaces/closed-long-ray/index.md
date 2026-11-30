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
  - {source: engelking, locator: "Problem 3.12.19, p. 237", note: "as the long segment"}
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
[linearly orderable](linearly-orderable.md), but it is [not path connected](path-connected.md): no path
leads from a point of the long ray to the top point $\infty$. The reason is that a sequence in $L$ has an
upper bound in $L$ and so cannot converge to $\infty$; thus $L$ is sequentially closed in $L^*$, but
not closed, and the space is [not sequential](sequential.md), hence not first countable. It is
nevertheless [sequentially compact](../../theorems/one-point-compactification-first-countable-sequentially-compact.md),
as the one-point compactification of the first countable long ray.

It is a compact connected linearly ordered space that is not path connected, like the
[lexicographically ordered square](../lexicographic-square/index.md).
