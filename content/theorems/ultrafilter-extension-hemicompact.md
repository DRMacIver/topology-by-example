---
name: 'An ultrafilter closed extension is hemicompact iff the original space is'
kind: general
concerns:
  operators: [ultrafilter-attachment]
  properties: [hemicompact]
status: lean
lean: TopologyByExample.CantorUltrafilter.hemicompact_iff
---
## Statement

The [ultrafilter attachment](../operators/ultrafilter-attachment.md)
$E=R\sqcup\mathbb N$ with every point of $R$ marked is
[hemicompact](../properties/hemicompact.md) exactly when $R$ is.

## Proof

*If $E$ is hemicompact.* Intersecting a cofinal sequence of compact
subsets of $E$ with the closed copy of $R$ gives one for $R$.

*If $R$ is hemicompact.* Given a cofinal sequence $(K_i)$ of compact
subsets of $R$, enumerate the compact sets
$$
K_i\cup\{0,\ldots,j\},\qquad i,j\in\mathbb N.
$$
These are cofinal by the
[description of compact subsets](ultrafilter-extension-compacta.md). $\blacksquare$
