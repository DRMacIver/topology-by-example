---
value: true
status: lean
lean: TopologyByExample.JoinedGolomb.example_closedPseudocharacter
---
Each summand of $Y$ has countable closed pseudocharacter. The first two
are submetrizable by the respective constructions of the
[Cantor levels](../cantor-column-limit/submetrizable.md) and the
[compact levels](../refined-limit-level/submetrizable.md). A coarser
metric supplies countably many balls whose closures isolate the point.
The [Bernstein double](../bernstein-double/index.md) is
[second countable](../bernstein-double/second-countable.md) and
[H-closed](../bernstein-double/h-closed.md), in particular Hausdorff.
The [earring](../hawaiian-earring/metrizable.md) and the
[projective plane](../real-projective-plane/metrizable.md) are metrizable.
Thus the remaining three summands are
[first countable and Hausdorff](../../theorems/t2-first-countable-imply-countable-closed-pseudocharacter.md).
These families of open sets also work in $Y$ since each summand is clopen.

Fix $[n,y]\in X$. Pulling back countably many open neighbourhoods of
$n$ from the [Golomb space](../golomb-space/index.md), which is first
countable and Hausdorff, confines the intersection of their closures
to the layer over $n$. For even $n$ this suffices. For odd $n$ take
in addition the strips $S(U)$ for a countable family of open
neighbourhoods $U$ of $y$ with $\bigcap_U\overline U=\{y\}$. If
$z\notin\overline U$, the open strip $S(Y\setminus\overline U)$
contains $[n,z]$ and misses $S(U)$. Thus the additional closures
isolate $[n,y]$ within this layer. $\blacksquare$
