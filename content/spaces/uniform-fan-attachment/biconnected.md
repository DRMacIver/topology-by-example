---
value: true
status: lean
lean: TopologyByExample.UltrafilterAttachment.bands_biconnected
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

In a clopen partition of $X$, only one part can meet $A\cup K$,
since any two members of $\mathcal F$ intersect. The other part is
clopen in $D$ and misses $K$, so it is empty. Thus $X$ is connected.

Suppose $S\subseteq X$ is connected and $S\cap A\notin\mathcal F$.
Then $A\setminus S\in\mathcal F$. For $a\in S\cap A$, the open set
$\{a\}\cup(A\setminus S)$ isolates $a$ in $S$. Also $X\setminus\{a\}$
is open, so $S=\{a\}$. If $S$ misses $A$, it lies in $D$ and has at most
one point. Consequently every nondegenerate connected subset has trace
in $\mathcal F$, so any two such subsets meet. $\blacksquare$
