---
name: 'Which sets have an accumulation point?'
order: 6
status: lean
lean: TopologyByExample.OrdinalPatches.System.accumulation_iff
---
## Statement

A subset $E$ has an accumulation point in $X(K)$ if and only if
$E\cap K_\alpha$ is infinite for some $\alpha$.

## Proof

*An infinite intersection gives an accumulation point.*
Every infinite subset of a [compact patch](patches.md)
has an accumulation point there.

*An accumulation point gives an infinite intersection.*
The patch at such a point is a neighbourhood. If it contained
only finitely many points of $E$, removing all those other than
the given point would contradict accumulation by the
[Hausdorff property](../values/t2.md). $\blacksquare$
