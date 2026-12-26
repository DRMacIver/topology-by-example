---
name: 'Submetacompact $C$-spaces are metacompact'
kind: implication
hypotheses: [c-space, submetacompact]
conclusion: metacompact
status: lean
lean: TopologyByExample.CSpace.metacompact_of_submetacompact
---
## Statement

Every [submetacompact](../properties/submetacompact.md)
[$C$-space](../properties/c-space.md) is
[metacompact](../properties/metacompact.md).

## Proof

Let $\mathcal A$ consist of the open sets contained in some principal
upper set. These sets cover $X$ by the $C$-space property and refine
every open cover, since any open set containing $p$ contains $\uparrow p$.

By submetacompactness take a sequence of open covers refining
$\mathcal A$ such that each $x\in X$ belongs to only finitely many
members of some cover in the sequence. All members of these covers
belong to $\mathcal A$. Fix $x$ and take the finitely many members
containing $x$ at such a stage. They cover $\overline{\{x\}}$ because
every open set meeting $\overline{\{x\}}$ contains $x$.

By the [finite cover argument](c-space-locally-relatively-compact-implies-strongly-paracompact.md)
with $T=\{x\}$, at least one and only finitely many inclusion-maximal
members of $\mathcal A$ contain $x$. Thus the maximal members form a
point-finite open refinement of every open cover. $\blacksquare$
