---
value: false
status: lean
lean: TopologyByExample.FiniteSupportOrdinalPower.not_compactOpenHomeoGroup
---
## Proof

Let $o$ be the zero sequence. Given a neighbourhood $V$ of $o$ and a compact
set $K \subseteq X$, choose a finite set $I$ of coordinates such that every
sequence in $X$ vanishing on $I$ lies in $V$.

The open sets $\{x \in X : x(i)=0\}$ for $i \notin I$ cover $K$, since each
sequence has finite support. Choose a finite subcover with index set $F$.
Both $0$ and $1$ are isolated in $[0,\omega_1]$. Interchanging them in each
coordinate in $F$ gives a homeomorphism of $X$, since only finitely many
coordinates change and the map is its own inverse. It sends $o$ into $V$
but outside $K$.

At any point $h(o)$ of the orbit the same conclusion follows by pulling
the neighbourhood and the compact set back along $h$. Since $X$ is
[Hausdorff](t2.md) and [zero-dimensional](zero-dimensional.md), the
[orbit obstruction](../../theorems/orbit-obstruction-compact-open-homeo-group.md)
shows that composition is discontinuous. $\blacksquare$
