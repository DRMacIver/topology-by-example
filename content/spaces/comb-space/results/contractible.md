---
name: The comb is contractible
status: lean
lean: TopologyByExample.CombSpace.instContractibleSpace
order: 2
---
## Statement

The comb is contractible: it is homotopy equivalent to a one-point space.

## Proof

It suffices to show that the identity map of $C$ is homotopic to a constant map,
that is, to find a continuous $H : [0, 1] \times C \to C$ with $H(0, p) = p$ and
$H(1, p) = (0, 0)$ for all $p \in C$: then the inclusion of the origin and the
constant map $C \to \{(0, 0)\}$ are homotopy inverses. Let
$$H(s, (x, y)) = \bigl(x \min(1, 2 - 2s),\ y \max(0, 1 - 2s)\bigr).$$
It is continuous, and $H(0, (x, y)) = (x, y)$, $H(1, (x, y)) = (0, 0)$. It maps
into $C$. For $s \le 1/2$ the first coordinate is unchanged and the second is
multiplied by $1 - 2s \in [0, 1]$, so a point of a tooth stays on its tooth and a
point of the base stays fixed. For $s \ge 1/2$ the second coordinate becomes $0$
and the first is multiplied by $2 - 2s \in [0, 1]$, so every point goes to the
base. $\blacksquare$
