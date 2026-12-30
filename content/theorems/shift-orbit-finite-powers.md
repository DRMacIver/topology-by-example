---
name: 'Finite powers with only discrete common subspaces'
kind: general
concerns:
  properties: [countable, homogeneous, discrete, countable-pi-weight]
status: lean
lean: TopologyByExample.ShiftOrbit.Action.Separated.common_powers
---
## Statement

For any two distinct members $X_\alpha,X_\beta$ of the
[well-ordered family](ordered-shift-orbit-family.md), no nondiscrete
space embeds in both $X_\alpha^m$ and $X_\beta^n$ for finite $m,n$.

## Proof

Suppose $\alpha<\beta$ and $Z$ embeds in both powers. Each coordinate
of the second embedding is a continuous map from a subspace of the
first power into $X_\beta$. It is therefore locally constant.
Intersecting finitely many neighbourhoods shows that the entire
second embedding is locally constant. Its injectivity makes $Z$
discrete. $\blacksquare$
