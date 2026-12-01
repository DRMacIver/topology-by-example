---
name: Compactness of sequential inverse limits
kind: general
status: lean
lean: TopologyByExample.SequentialInverseLimit.isCompact_carrier
concerns:
  properties: [compact, t2]
references:
  - {source: nadler-continuum-theory, locator: "2.2–2.4, pp. 18–19"}
---
## Statement

Let $(X_n)_{n\ge0}$ be a sequence of topological spaces with continuous
bonding maps $f_n:X_{n+1}\to X_n$. Their *inverse limit* is the subspace
$$L=\{x\in\prod_{n\ge0}X_n:f_n(x_{n+1})=x_n\text{ for every }n\}$$
of the product. Write $\pi_n(x)=x_n$ for its coordinate projections.

If each $X_n$ is compact Hausdorff, $L$ is compact.

## Proof

For each $n$, the equation $f_n(x_{n+1})=x_n$ defines a closed subset of
the product: both sides are continuous maps into the Hausdorff space $X_n$.
Their intersection $L$ is closed in the compact product, hence compact.
$\blacksquare$
