---
name: Maps from modified layers into regular spaces
kind: general
concerns: {properties: [regular, extremally-disconnected, countable-pi-weight, rigid]}
status: lean
lean: TopologyByExample.SpreadClosure.continuous_iff
---
## Statement

Let $X$ be regular Hausdorff and extremally disconnected without
isolated points, of countable $\pi$-weight. Suppose $\ell:X\to P$
is a labelling by a join semilattice such that each infinite subset
accumulates in every layer. Form the countable modification $Y$ of
the [layered topology](../glossary/layered-topology.md).
A map into a regular space is continuous on $Y$ exactly when it is
continuous on the original $X$.

## Proof

The refined topology contains the original one, giving one direction.
Conversely, let $f$ be continuous on $Y$ and $U$ an open neighbourhood
of $f(x)$. Choose a closed neighbourhood $C$ of $f(x)$ inside $U$.
The inverse image of the interior of $C$ is open in $Y$ and its
closure there lies in $f^{-1}(C)$. By the
[closure formula](modified-layers-open-closures.md), this closure
is open in $X$ by extremal disconnectedness. It gives an original
neighbourhood of $x$ mapping inside $U$. $\blacksquare$
