---
name: Locally finite networks when countable sets are closed
kind: implication
hypotheses: [countable-sets-closed, sigma-locally-finite-network]
conclusion: sigma-closed-discrete
status: lean
lean: TopologyByExample.CountableSetsClosed.sigmaClosedDiscrete
---
## Statement

If [countable sets are closed](../properties/countable-sets-closed.md)
and the space has a
[σ-locally finite network](../properties/sigma-locally-finite-network.md),
then it is [σ-closed-discrete](../properties/sigma-closed-discrete.md).

## Proof

Let $\mathcal N=\bigcup_n\mathcal N_n$ be a network with each
$\mathcal N_n$ locally finite. Every singleton belongs to $\mathcal N$.
Indeed, if $\{x\}$ is missing, choose a point other than $x$ from
each network member containing $x$. Only countably many members contain
$x$, so the chosen points form a closed set. Its complement is an
open neighbourhood of $x$ containing no network member through $x$,
a contradiction.

For each $n$ put $D_n=\{x:\{x\}\in\mathcal N_n\}$. Every subset
of $D_n$ is closed as a locally finite union of closed singletons.
Thus the $D_n$ are closed discrete and cover the space. $\blacksquare$
