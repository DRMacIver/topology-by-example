---
value: true
status: lean
lean: TopologyByExample.TaggedLevels.Blocks.strongly_frechet
---
First apply the [Fréchet criterion for almost disjoint closed blocks](../../theorems/almost-disjoint-closed-blocks-frechet.md).
The space is [$T_1$](t1.md), the closed subbase is
[almost disjoint](noetherian.md) and $0$ lies on no infinite block.

Suppose $A$ meets infinitely many traces in infinite sets. Given
finitely many traces, choose a different trace meeting $A$ infinitely.
After removing its intersections with the given traces, infinitely
many points of $A$ remain. Thus no finite family of traces covers
all but finitely many points of $A$.

The [tagged level compactum](../tagged-level-compactum/index.md)
is [strongly Fréchet–Urysohn](../tagged-level-compactum/strongly-frechet-urysohn.md)
and hence [Fréchet–Urysohn](../../theorems/strongly-frechet-urysohn-implies-frechet-urysohn.md).
By the [compactified Ψ-space criterion](../../theorems/compact-psi-frechet-test.md),
$A$ has an infinite subset meeting every trace finitely. This proves
the required condition for the closed blocks and gives the
Fréchet–Urysohn property here.

The space also has [$\alpha_3$](alpha-3.md), hence
[$\alpha_4$](../../theorems/alpha-3-implies-alpha-4.md).
The Fréchet–Urysohn property and $\alpha_4$ give
[strong Fréchet selection](../../theorems/frechet-urysohn-alpha-4-implies-strongly-frechet-urysohn.md).
$\blacksquare$

They also give
[countable strong fan tightness](../../theorems/frechet-urysohn-alpha-4-implies-countable-strong-fan-tightness.md).
