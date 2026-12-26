---
name: 'Countably metacompact meta-Lindelöf $C$-spaces are metacompact'
kind: implication
hypotheses: [c-space, countably-metacompact, meta-lindelof]
conclusion: metacompact
status: lean
lean: TopologyByExample.CSpace.metacompact_of_countablyMetacompact_metaLindelof
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md)
[$C$-space](../properties/c-space.md) is
[metacompact](../properties/metacompact.md).

## Proof

Let $\mathcal A$ consist of the open sets contained in some principal
upper set. These sets cover $X$ by the $C$-space property and refine
every open cover, since any open set containing $p$ contains $\uparrow p$.
Take a point-countable open refinement $\mathcal V$ of $\mathcal A$.

Fix $x\in X$. The members of $\mathcal V$ containing $x$ cover
$\overline{\{x\}}$ because every open set meeting this closure contains
$x$. Add $X\setminus\overline{\{x\}}$ to obtain a countable open cover
of $X$. Take a point-finite open refinement. Its finitely many members
containing $x$ still cover $\overline{\{x\}}$. Each lies in a member
of $\mathcal V$ since it cannot lie in the added set. Thus each belongs
to $\mathcal A$.

By the [finite cover argument](c-space-locally-relatively-compact-implies-strongly-paracompact.md)
with $T=\{x\}$, at least one and only finitely many inclusion-maximal
members of $\mathcal A$ contain $x$. Thus the maximal members form a
point-finite open refinement of every open cover. $\blacksquare$
