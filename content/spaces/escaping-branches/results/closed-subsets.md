---
name: Closed subsets lying in the original space
order: 1
status: lean
lean: TopologyByExample.EscapingBranches.isClosed_iff_compact
---
## Statement

A subset $K$ of $X$ is closed in the extension if and only if it is
compact in $X$.

## Proof

*Compact sets remain closed.* The space $X$ is
[Hausdorff](../../../families/psi-spaces/values/t2.md), so $K$ is
closed there. The point $p$ is isolated. At each vertex $(E,w)$,
all sufficiently late $E_n$ miss $K$, giving a neighbourhood
$B(E,w,m)$ disjoint from $K$.

*Closed sets contained in $X$ are compact.* Suppose $K$ is closed
in the extension. Then $K$ is closed in $X$. This Ψ-space has a
[base of compact open sets](../../../families/psi-spaces/values/compact-open-basis.md)
and admits a [continuous injection into the square of Cantor space](../../../theorems/psi-branches-submetrizable.md).
The target is first countable, compact and Hausdorff, and the fibres
are empty or singletons. If $K$ were noncompact, some
[escaping sequence](../../../theorems/escaping-compact-opens.md)
$E$ would meet $K$ in every term. Every neighbourhood of the root
of the tree for $E$ would then meet $K$, contradicting closedness.
$\blacksquare$
