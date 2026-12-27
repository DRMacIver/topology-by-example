---
name: 'Relatively compact sets meet nowhere dense sets finitely'
order: 29
status: lean
lean: TopologyByExample.ThinDeletion.relative_finite
---
## Statement

Let $A\subseteq X_\kappa$ have the property that every open
cover of $X_\kappa$ has a finite subfamily covering $A$.
Then $A$ meets every nowhere dense subset of $X$ in finitely
many points.

## Proof

Otherwise take a countably infinite subset $D$ of the
intersection. All its subsets are
[refined closed](closed-discrete.md). The open cover
$\{X\setminus(D\setminus\{d\}):d\in D\}$ has no finite
subfamily covering $D$. $\blacksquare$
