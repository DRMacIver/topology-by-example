---
value: true
status: lean
lean: TopologyByExample.TaggedLevels.Space.strongly_frechet
---
First consider the [Fréchet–Urysohn property](../../properties/frechet-urysohn.md).
Only $0$ is [nonisolated](almost-discrete.md).
Suppose $0\in\overline A\setminus A$. Then $\mathbb N\setminus A$ is
not open. By the open-set rule there is a set $B$ meeting each $C_f$
in a finite set with $B\cap A$ infinite. An enumeration of $B\cap A$
without repetition [converges to $0$](results/convergence.md).
A point of $A$ itself is the limit of a constant sequence in $A$.

The space has [$\alpha_3$](alpha-3.md), hence
[$\alpha_4$](../../theorems/alpha-3-implies-alpha-4.md).
Together with the Fréchet–Urysohn property, this gives
[strong Fréchet selection](../../theorems/frechet-urysohn-alpha-4-implies-strongly-frechet-urysohn.md).
$\blacksquare$

The same hypotheses give
[countable strong fan tightness](../../theorems/frechet-urysohn-alpha-4-implies-countable-strong-fan-tightness.md).
