---
name: Wedges with a locally compact summand
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.locally-compact, ~arg1.nondegenerate, ~result.nowhere-locally-compact]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.locally-compact, ~arg1.nondegenerate, ~arg2.nowhere-locally-compact, ~result.homogeneous]
exchange: true
status: lean
lean: TopologyByExample.PolishSpaces.wedge_not_nowhereLocallyCompact_of_locallyCompact_left
lean_proof: "⟨fun _ _ _ _ ↦ TopologyByExample.PolishSpaces.wedge_not_nowhereLocallyCompact_of_locallyCompact_left, fun _ _ _ _ _ ↦ TopologyByExample.PolishSpaces.wedge_not_homogeneous_of_locallyCompact_nowhereLocallyCompact⟩"
---
## Statement

Let $X$ and $Y$ be spaces with [closed points](../properties/has-closed-point.md), and let $X$ be
[locally compact](../properties/locally-compact.md) with [at least two
points](../properties/nondegenerate.md). Then the [wedge](../operators/wedge.md) $X\vee Y$ is not
[nowhere locally compact](../properties/nowhere-locally-compact.md). If $Y$ is nowhere locally
compact, then $X\vee Y$ is not [homogeneous](../properties/homogeneous.md).

The same holds with the two summands exchanged.

## Proof

Let $x_0\in X$ and $y_0\in Y$ be the closed basepoints, identified to the point $g$. Choose $x\in
X\setminus\{x_0\}$. The set $X\setminus\{x_0\}$ is open in $X$, so it contains a compact
neighbourhood of $x$ by local compactness. It is also open in $X\vee Y$, with the same topology. So
$x$ has a compact neighbourhood in the wedge, which proves the first statement.

Suppose that $Y$ is nowhere locally compact. If $g$ had a compact neighbourhood $N$ in the wedge,
then $N\cap Y$ would be a compact neighbourhood of $y_0$ in $Y$, because $Y$ is a closed subspace of
the wedge. This is impossible. Since $x$ has a compact neighbourhood and $g$ has none, no
homeomorphism maps $x$ to $g$.

Exchanging the two summands changes the wedge only by a homeomorphism, which gives the same for the
other order. $\blacksquare$
