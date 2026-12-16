---
value: true
status: lean
lean: TopologyByExample.UltrafilterAttachment.pointFans_dispersion
---
Every nonempty clopen subset of $D$ meets $K$. Indeed, its trace
on each $P_r$ is clopen, so if nonempty it
[contains a whole leg](../punctured-knaster-kuratowski-fan/results/quasi-components.md).
Both rational and irrational heights occur in $(1/4,1/2)$, so every leg
has marked points. The other summands are entirely marked.

The space $D$ is totally disconnected. Each
[punctured fan](../punctured-knaster-kuratowski-fan/totally-disconnected.md)
and the [two-limit sequence](../two-limit-sequence/totally-disconnected.md)
are totally disconnected. The diagonal sequence line is
[scattered](../diagonal-sequence-line/scattered.md) and has a
[continuous injection into the real line](../diagonal-sequence-line/submetrizable.md),
so it is $T_1$ and hence
[totally disconnected](../../theorems/scattered-t1-implies-totally-disconnected.md).
The remaining summand is discrete. Every connected subset meeting a
summand lies in it, as that summand is clopen.

In a clopen partition of $X$ the part missing $p$ cannot meet $K$.
It is clopen in $D$, so it is empty. This proves connectedness, and
removing $p$ leaves the totally disconnected subspace $D$. $\blacksquare$
