---
name: Every nondegenerate subcontinuum contains a branch point
status: lean
lean: TopologyByExample.UniversalDendriteConstruction.subcontinuum_contains_branch
references:
  - {source: nadler-continuum-theory, locator: "10.37 and the characterization following it, pp. 181–185"}
---
## Statement

Every nondegenerate subcontinuum of $D_\omega$ contains a branch point.
In particular, branch points are dense in every nondegenerate arc.

## Proof

Let $C$ be such a subcontinuum. Some coordinate image $C_n\subseteq X_n$
is nondegenerate; otherwise all coordinate functions would be constant
on $C$, making $C$ a singleton. Every later coordinate image is then
nondegenerate as well.

A connected subset of one interval attachment with nondegenerate
projection contains the retained copy of every projected point.
The only point requiring proof is the attachment center: if the subset
meets the positive new interval and projects to another point, the
two closed pieces force it to contain their common center.
Iteration shows that the forward retained copy of $C_n$ belongs to
every later coordinate image. Compactness of $C$ then puts the full
retained copy $\iota_n(C_n)$ inside $C$.

The rational ports of $X_n$ meet every nondegenerate subcontinuum:
its compact arc cover and the
[rational-coordinate density theorem](../../../theorems/countable-linear-cover-continuumwise-dense.md)
give this directly.
Choose such a port in $C_n$. Its retained image belongs to $C$ and
to $P$, so it is a [branch point](branch-points.md).
Applying this result to each closed subarc proves density along arcs.
$\blacksquare$
