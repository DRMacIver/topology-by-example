---
name: Connectedness of sequential inverse limits
kind: general
status: lean
lean: TopologyByExample.SequentialInverseLimit.isConnected_carrier
concerns:
  properties: [compact, connected, t2]
references:
  - {source: nadler-continuum-theory, locator: "2.2–2.4, pp. 18–19"}
---
## Statement

Let $(X_n)_{n\ge0}$ be a sequence of topological spaces with continuous
bonding maps $f_n:X_{n+1}\to X_n$. Their *inverse limit* is the subspace
$$L=\{x\in\prod_{n\ge0}X_n:f_n(x_{n+1})=x_n\text{ for every }n\}$$
of the product. Write $\pi_n(x)=x_n$ for its coordinate projections.

If each $X_n$ is nonempty compact connected Hausdorff, $L$ is nonempty
and connected. The bonding maps need not be surjective.

## Proof

The set $K_m$ of points satisfying the first $m$ compatibility equations
is the image of the full product under the backward-filling map: keep
coordinates $m,m+1,\ldots$ and successively apply bonding maps to fill
coordinates $m-1,\ldots,0$. This map is continuous, and every point of
$K_m$ is fixed by it. Thus $K_m$ is nonempty, compact and connected.
The decreasing intersection of these sets is
[connected and nonempty](decreasing-compact-connected-intersection.md).
$\blacksquare$
