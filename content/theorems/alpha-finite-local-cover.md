---
name: 'Finite local covers for all five $\alpha$-properties'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.Selects.of_finite_cover
---
## Statement

Let $E_1,\ldots,E_m$ be subspaces of $X$ **all containing $x$**.
Suppose their union contains a neighbourhood of $x$.
For any of the [five $\alpha$-properties](alpha-properties-hereditary.md),
if each $E_i$ has that property at $x$, then so does $X$.

## Proof

Write $\alpha_k$ for the given property. Leave the neighbourhoods
of $x$ unchanged and make all other points isolated. Explicitly, a set is open in the new
topology if it misses $x$ or is an old neighbourhood of $x$.
No convergence test at $x$ changes, even in a subspace containing $x$.

In the new topology every $E_i$ is closed and has $\alpha_k$,
since only $x$ needs testing. Put $E=\bigcup_i E_i$. The subspace
$\{x\}\cup(X\setminus E)$ is also closed and is discrete because
$E$ is a neighbourhood of $x$. These finitely many closed sets cover
$X$, so the [closed cover theorem](alpha-closed-cover.md) gives
$\alpha_k$. Returning to the original topology preserves this
conclusion at $x$. $\blacksquare$

The converse follows by
[restriction to a subspace](alpha-properties-hereditary.md),
whose proof uses the property only at the given point. Neither
direction requires the $E_i$ to be open or closed.
