---
name: 'Discrete kernels in $T_0$ $C$-spaces with compact point closures'
kind: implication
hypotheses: [compact-point-closures, t0, c-space]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.CompactPointClosures.vanDouwen_of_cSpace
---
## Statement

If a [$T_0$](../properties/t0.md) space with
[compact point closures](../properties/compact-point-closures.md) is a
[$C$-space](../properties/c-space.md), it is a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.

## Proof

At any point $x$, take a neighbourhood contained in a principal
upper set $\uparrow y$ for the specialisation order. This upper set
contains no closed point other than possibly $y$. For $x$ closed
we have $x=y$, and for $x$ not closed we can remove $y$ if $y$ is
closed. Thus the closed points form a closed discrete subspace.

Every point has a
[closed specialisation](compact-point-closures-closed-specialisations.md).
Any neighbourhood assigned to that specialisation contains the
original point. All closed points together therefore form a kernel. $\blacksquare$
