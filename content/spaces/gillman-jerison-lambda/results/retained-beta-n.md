---
name: A retained copy of βℕ
status: lean
lean: TopologyByExample.GillmanJerisonLambda.isClosedEmbedding_retainedNaturals
---
## Statement

The map $\beta\mathbb{N} \to \Lambda$ obtained by extending $n \mapsto -n - 1$ is a closed embedding.

## Proof

The reflection $x \mapsto -x - 1$ on $\mathbb{R}$ extends to a continuous map $r : \beta\mathbb{R} \to \beta\mathbb{R}$ satisfying $r \circ r = \mathrm{id}_{\beta\mathbb{R}}$ (since this holds on the dense set $\mathbb{R}$), so $r$ is a homeomorphism. Composing $r$ with the [homeomorphism $\beta\mathbb{N} \to H$](natural-hull.md) gives a continuous injection $\psi : \beta\mathbb{N} \to \beta\mathbb{R}$ extending $n \mapsto -n - 1$.

Since $\psi(\mathbb{N}) \subseteq (-\infty, -1]$ and $\mathbb{N}$ is dense in $\beta\mathbb{N}$, the image $\psi(\beta\mathbb{N})$ lies in $\overline{(-\infty, -1]}^{\,\beta\mathbb{R}}$. Because $(-\infty, -1]$ and $\mathbb{N}$ are disjoint closed subsets of the normal space $\mathbb{R}$, their closures in $\beta\mathbb{R}$ are disjoint because [disjoint closed sets have disjoint compactification hulls](../../../theorems/disjoint-stone-cech-hulls.md). Hence $\psi(\beta\mathbb{N})$ avoids $H$ and therefore lies in $\Lambda$. As a continuous injection from the compact space $\beta\mathbb{N}$ to the [Hausdorff](../t2.md) space $\Lambda$, $\psi : \beta\mathbb{N} \to \Lambda$ is a closed embedding. $\blacksquare$
