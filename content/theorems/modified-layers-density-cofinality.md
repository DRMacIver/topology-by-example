---
name: Density in modified layered spaces is controlled by cofinality
kind: general
concerns: {properties: [separable, countable-pi-weight]}
status: lean
lean: TopologyByExample.SpreadClosure.density_le_iff_cofinal
---
## Statement

Let $X$ be a nonempty regular Hausdorff space of countable
$\pi$-weight without isolated points. Let $\ell:X\to P$ be a labelling
by a preordered set such that each infinite subset accumulates in
every layer. Form the countable modification of the
[layered topology](../glossary/layered-topology.md).
For an infinite cardinal $\kappa$, the new space has density at most
$\kappa$ if and only if $P$ has a cofinal subset of size at most
$\kappa$.

## Proof

A dense set must meet every nonempty open set $X_{\ge p}$, hence its
labels are cofinal. Conversely take a cofinal $C$ of size at most
$\kappa$ and a countable $\pi$-base $\mathcal B$ in $X$. Every new
nonempty open set contains a [slice](modified-layers-local-pi-bases.md)
$B_{\ge p}$ with $B\in\mathcal B$. Choose $q\in C$ above $p$.
Then $B_{\ge q}$ is nonempty and contained in that slice. Thus the
sets $B_{\ge q}$ for $B\in\mathcal B$ and $q\in C$ form a
$\pi$-base of size at most $\kappa$. One point from each suffices. $\blacksquare$
