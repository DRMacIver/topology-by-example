---
name: Open neighbourhoods of countable π-weight in P-spaces
kind: general
concerns: {properties: [p-space, sigma-locally-finite-pi-base, countable-pi-weight]}
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.exists_open_of_pSpace
---
## Statement

In a [P-space](../properties/p-space.md) with a
[σ-locally finite π-base](../properties/sigma-locally-finite-pi-base.md),
every point has an open neighbourhood of
[countable π-weight](../properties/countable-pi-weight.md).

## Proof

Write the π-base as $\bigcup_n\mathcal B_n$ with each $\mathcal B_n$
locally finite. At a point $x$ choose an open neighbourhood $V_n$
meeting only finitely many members of $\mathcal B_n$. Then
$U=\bigcap_n V_n$ is an open neighbourhood of $x$ meeting only
countably many members of the π-base. Those contained in $U$ form
a π-base for $U$, since each nonempty relatively open subset of $U$
is open in the whole space. $\blacksquare$
