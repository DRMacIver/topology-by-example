---
name: No null-homotopic self-surjection
status: lean
lean: TopologyByExample.SpokedCircle.not_nullhomotopic_of_surjective
order: 2
---
## Statement

No continuous surjection $g\colon X\to X$ is
[homotopic](../../../glossary/homotopy-and-retract.md) to a constant map.

## Proof

Suppose $H\colon I\times X\to X$ is a homotopy from a constant map
to $g$. Put $h=\pi\circ H$. By compactness choose
$0=t_0<\dots<t_n=1$ so that all the differences
$h(t_{i+1},x)-h(t_i,x)$ lie in the open arc of residues of
$(-1/2,1/2)$. The representative of each difference in that interval
depends continuously on $x$, since reduction modulo one is open and
injective there. Adding these representatives to a real representative
of the constant $h(0,x)$ gives a continuous real-valued function with
residue $\pi(g(x))$. This contradicts the
[lifting obstruction for surjections](../../../theorems/spoked-circle-lift-obstruction.md).
$\blacksquare$
