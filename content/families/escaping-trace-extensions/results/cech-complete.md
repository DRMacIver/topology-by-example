---
name: 'Čech completeness, developability and the diagonal'
order: 40
when: [hausdorff, completely-regular, developable, adapted]
status: lean
lean: TopologyByExample.EscapingTraces.Data.develops_iff_cech
---
## Statement

Suppose $X$ is a developable Tychonoff space and the extension
is adapted. The following conditions are equivalent.

1. $Y$ has a $G_\delta$ diagonal.
2. $Y$ is Čech complete.
3. $X$ is Čech complete.
4. $Y$ is developable.

## Proof

*From the diagonal to completeness.* The extension is
[completely regular](../values/completely-regular.md),
[Hausdorff](../values/t2.md) and
[pseudocompact](../values/pseudocompact.md).
Thus a $G_\delta$ diagonal gives
[Čech completeness](../../../theorems/tychonoff-pseudocompact-gdelta-diagonal-implies-cech-complete.md).
This passes to the [closed copy of $X$](embedding.md).

*From completeness to developability.* Let $X$ be Čech complete.
Take the interiors of the neighbourhoods in the
[cover criterion](../../../theorems/cech-complete-cover-criterion.md)
on $X$. Each escaping ultrafilter misses all the members at some
level, since otherwise it would converge. Hence
[avoidance](avoidance.md) holds. Together with developability of
$X$ this [gives developability of $Y$](development.md).

*From developability to the diagonal.* At each level of a
development take the union of the squares of the members. These
open sets contain the diagonal, and for distinct $p,q$ some star
of $p$ misses $q$, excluding $(p,q)$ from the intersection. $\blacksquare$
