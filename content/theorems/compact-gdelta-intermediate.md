---
name: Enlarging a compact set inside a countable union of $G_\delta$ sets
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.GDeltaCover.exists_intermediate
---
## Statement

Let $K$ be a [compact](../properties/compact.md) subset of $X$,
and let $\mathcal D$ be a countable family of $G_\delta$ sets
covering $K$. There is a $G_\delta$ set $H$ with
$K\subseteq H\subseteq\bigcup\mathcal D$.

## Proof

Write each $D\in\mathcal D$ as $\bigcap_n U_{D,n}$ with the
$U_{D,n}$ open. Form all finite unions of these open sets that
contain $K$. There are only countably many such unions, so their
intersection $H$ is a $G_\delta$ set containing $K$.

If $x\notin\bigcup\mathcal D$, choose for each $D$ one $U_{D,n}$
omitting $x$. These open sets cover $K$, so finitely many suffice.
Their union is one of those defining $H$ and misses $x$. $\blacksquare$
