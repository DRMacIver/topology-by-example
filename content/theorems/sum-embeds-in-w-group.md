---
name: A disjoint sum embeds in a W-group iff both summands do
kind: transfer
lean_universe: shared
operator: sum
rule: iff-all
property: embeds-in-w-group
status: lean
lean: TopologyByExample.SumExtendedTransfers.embedsInWGroup_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ [embeds in a W-group](../properties/embeds-in-w-group.md) if and only if both $X$ and $Y$ do.

## Proof

*If $X$ and $Y$ embed in W-groups.* Choose topological embeddings $f : X \hookrightarrow G$ and $k : Y \hookrightarrow H$ into topological groups $G$ and $H$ that are W-spaces. Let $K$ be a discrete two-element group with elements $1$ and $\tau$. Then $(G \times H) \times K$ is a topological group and a finite product of W-spaces, hence a W-space. Mapping $x \in X$ to $((f(x), 1), 1)$ and $y \in Y$ to $((1, k(y)), \tau)$ embeds $X \sqcup Y$ into $(G \times H) \times K$, because the discrete third coordinate separates the images of $X$ and $Y$.

*If $X \sqcup Y$ embeds in a W-group.* Composing an embedding $X \sqcup Y \hookrightarrow G$ with the inclusions of $X$ and $Y$ embeds each summand into the same W-group $G$. $\blacksquare$
