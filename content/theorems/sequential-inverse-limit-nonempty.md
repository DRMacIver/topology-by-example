---
name: Nonemptiness of sequential inverse limits
kind: general
status: lean
lean: TopologyByExample.SequentialInverseLimit.nonempty_carrier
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

If each $X_n$ is nonempty compact Hausdorff, $L$ is nonempty. The bonding
maps need not be surjective.

## Proof

Let $K_m$ be the set of product points satisfying the compatibility
equations for $n<m$. It is closed in the compact product. It is nonempty:
start with any product point, keep its $m$th and later coordinates, and
replace earlier coordinates successively by their required backward images.
The sets $K_m$ decrease, so their intersection $L$ is nonempty by the
finite intersection property. $\blacksquare$
