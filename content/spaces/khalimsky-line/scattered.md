---
value: true
status: lean
lean: TopologyByExample.KhalimskyLine.scatteredSpace
---
Order $\mathbb{Z}$ by the reverse of the zigzag order: $m \preceq n$ if $m = n$, or $n$ is even and
$m = n \pm 1$. In this order there is no chain of three distinct points, since an element strictly
below another is odd and an element strictly above another is even. So every nonempty subset has
a minimal element. For each $n$, the set $\{m : m \preceq n\}$ is $U_n$, which is open. So the
space is scattered, by the theorem that
[a space ordered so that every nonempty set has a minimal element and closed initial rays are open is scattered](../../theorems/well-founded-order-closed-rays-open-scattered.md).
$\blacksquare$

Concretely: a nonempty set containing an odd integer has that point isolated in it, since odd
points are open; and a nonempty set of even integers is discrete, since $U_n$ contains no even
integer other than $n$.
