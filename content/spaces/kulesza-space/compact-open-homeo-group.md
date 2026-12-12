---
value: false
status: lean
lean: TopologyByExample.OpenProblems.Solutions.Kulesza.not_compactOpen
---
Let $o$ be the sequence of zeroes. Given a neighbourhood $V$ of $o$, choose
$m$ so that the clopen cylinder of sequences vanishing at every $i<m$
lies in $V$. For a compact set $K$, the projection of $K$ onto coordinate
$m$ is compact in $\omega_1$ and hence bounded by some $\beta<\omega_1$.

Inside the cylinder interchange $0$ and $\beta+1$ at coordinate $m$,
leaving all other coordinates unchanged. This preserves the defining
conditions. There is no earlier limit coordinate whose code could be
disturbed, and the interchange neither changes a limit value nor creates
one. Both ordinals are isolated, so this involution is continuous and
extends by the identity off the cylinder to a homeomorphism. Its image
of $o$ lies in $V$ and outside $K$.

Pulling back the neighbourhood and compact set along any homeomorphism
gives the same conclusion at every point of the orbit of $o$. Since
the space is [metrizable](metrizable.md) and
[zero-dimensional](zero-dimensional.md), the
[orbit obstruction](../../theorems/orbit-obstruction-compact-open-homeo-group.md)
shows that composition is discontinuous. $\blacksquare$
