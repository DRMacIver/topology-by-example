---
name: A map from a modified layered space to a regular space is continuous exactly when it is continuous on the original space
kind: general
concerns: {properties: [regular, extremally-disconnected, countable-pi-weight, rigid]}
status: lean
lean: TopologyByExample.SpreadClosure.continuous_iff
---
## Statement

Let $X$ be a [regular](../properties/regular.md) [Hausdorff](../properties/t2.md)
[extremally disconnected](../properties/extremally-disconnected.md)
space without isolated points, of
[countable $\pi$-weight](../properties/countable-pi-weight.md).
Let $\ell:X\to P$ be a labelling by a join semilattice such that every
infinite subset of $X$ accumulates in every layer $\ell^{-1}(p)$. Let $Y$
be the [countable modification](countable-modification-local-pi-bases.md)
of the [layered topology](../glossary/layered-topology.md) on $X$.

A map from the common underlying set to a regular space is continuous on
$Y$ if and only if it is continuous on $X$.

## Proof

The refined topology contains the original one, giving one direction.
Conversely, let $f$ be continuous on $Y$ and $U$ an open neighbourhood
of $f(x)$. Choose a closed neighbourhood $C$ of $f(x)$ inside $U$.
The inverse image of the interior of $C$ is open in $Y$ and its
closure there lies in $f^{-1}(C)$. By the
[closure formula](modified-layers-open-closures.md), this closure
is open in $X$ by extremal disconnectedness. It gives an original
neighbourhood of $x$ mapping inside $U$. $\blacksquare$
