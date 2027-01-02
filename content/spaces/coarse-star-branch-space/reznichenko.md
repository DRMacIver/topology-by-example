---
value: true
status: lean
lean: TopologyByExample.Alpha.TransversalStars.Coarse.reznichenko
---
Suppose $x\in\overline A\setminus A$. Then $x$ is [the root](almost-discrete.md).
Use the increasing compact families of neighbourhoods $K_n$ from the
[finite fan game](results/fan-game.md). List the words as
$w_0,w_1,\dots$ and put $A_n=A\setminus\{w_0,\dots,w_n\}$.
Since the space is [Hausdorff](t2.md), deleting finitely many points
other than $x$ preserves $x\in\overline{A_n}$.

Take a finite response $F_n\subseteq A_n$ meeting every member of
$K_n$. Every point occurs in only finitely many $F_n$, and every
neighbourhood of $x$ belongs to all sufficiently late $K_n$, so it
meets all sufficiently late $F_n$. The
[point-finite block criterion](../../theorems/reznichenko-point-finite.md)
gives the Reznichenko property. $\blacksquare$

In particular the space has [countable tightness](../../theorems/reznichenko-implies-countable-tightness.md).
