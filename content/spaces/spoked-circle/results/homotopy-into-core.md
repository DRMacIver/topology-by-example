---
name: Deforming a map into the core relative to a subset
status: lean
lean: TopologyByExample.SpokedCircle.homotopicRel_core
order: 4
---
## Statement

If $D'$ is [locally connected](../../../properties/locally-connected.md),
$f\colon D'\to X$ is continuous and $S\subseteq D'$ satisfies
$f(S)\subseteq j(A)$, then $f$ is
[homotopic](../../../glossary/homotopy-and-retract.md) to
$j\circ\pi\circ f$ by a homotopy constant in time on $S$.

## Proof

The [radial formula](radial-contraction.md) gives a homotopy from
$R_0\circ f$ to $f$ fixing the images of all points in $S$. Composing
it with $j\circ\pi$ gives a homotopy from $R_0\circ f$ to
$j\circ\pi\circ f$, since $R_0$ takes all its values in $j(A)$.
Reverse the first homotopy and follow it by the second. $\blacksquare$
