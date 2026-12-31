---
name: Connectedness from a translate of the paired rows
kind: general
concerns:
  properties: [connected, pseudocompact]
status: lean
lean: TopologyByExample.Alpha.Torus.Matrix.connected_extension
---
## Statement

For nonempty $S\subseteq K$, the space
[$E(S)$](circle-matrix-sequential-copies.md) is
[connected](../properties/connected.md).

## Proof

Fix $x\in S$. The translate $\{(x,0)+r_i:i\in I\}$ of the
[connected set of rows](circle-matrix-connected-rows.md) lies in
$E(S)$ by taking coefficient one at a single index. The translate
is still full, since we can subtract $x$ from a prescription in
the first factor. In particular it meets every nonempty basic open
set of $K\times K$. Hence $E(S)$ has a dense connected subspace and
is connected. $\blacksquare$
