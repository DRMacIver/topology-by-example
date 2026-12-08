---
name: A disjoint sum embeds in the real line iff both summands do
kind: transfer
operator: sum
rule: iff-all
property: embeddable-in-real-line
status: lean
lean: TopologyByExample.PolishSpaces.sum_embeddableInRealLine_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [embeddable in the real line](../properties/embeddable-in-real-line.md) if and only if both $X$ and $Y$ are embeddable in the real line.

## Proof

Embeddings of $X$ and $Y$ into $\mathbb{R}$ can be composed with homeomorphisms $\mathbb{R} \cong (0, 1)$ and $\mathbb{R} \cong (2, 3)$ to produce an embedding of $X \sqcup Y$ into $\mathbb{R}$; conversely, an embedding restricts to each summand. $\blacksquare$
