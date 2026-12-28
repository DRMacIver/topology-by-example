---
name: Locally finite families of singleton closures in almost P-spaces
kind: general
concerns: {properties: [almost-p-space, sigma-locally-countable-base, sigma-locally-finite-pi-base]}
status: lean
lean: TopologyByExample.HasSigmaLocallyCountableBase.cover_of_almostP
---
## Statement

An [almost P-space](../properties/almost-p-space.md) with a
[σ-locally countable base](../properties/sigma-locally-countable-base.md)
admits such a base $\mathcal B$ and a cover by countably many locally
finite families of sets, each set meeting only countably many members
of $\mathcal B$.

## Proof

Take a [σ-locally finite $\pi$-base](almost-p-space-sigma-locally-countable-base-imply-sigma-locally-finite-pi-base.md).
For each member $P$ choose $p_P\in P$ and replace $P$ by
$\overline{\{p_P\}}$. Local finiteness of each family is preserved
since an open set meeting the closure must contain $p_P$.

Every singleton saturation has
[nonempty interior](almost-p-space-sigma-locally-finite-pi-base-criterion.md).
For each $x$ choose $P$ inside this interior for $\{x\}$. Then $p_P$
belongs to every open neighbourhood of $x$, so $x\in\overline{\{p_P\}}$.

Use the given σ-locally countable base as $\mathcal B$. It is
[point-countable](sigma-locally-countable-base-implies-point-countable-base.md),
so each singleton closure meets only countably many basic sets.
$\blacksquare$
