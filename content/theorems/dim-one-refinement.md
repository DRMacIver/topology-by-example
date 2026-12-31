---
name: 'Subparacompactness of countably metacompact, almost hereditarily Lindelöf, Lindelöf $R_0$ spaces of dimension at most one'
kind: implication
hypotheses: [r0, dim-at-most-one, almost-hereditarily-lindelof, lindelof, countably-metacompact]
conclusion: subparacompact
status: lean
lean: TopologyByExample.DimensionOneRefinements.subparacompact
---
## Statement

Let $X$ be a [Lindelöf](../properties/lindelof.md)
[$R_0$ space](../properties/r0.md) of
[covering dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [countably metacompact](../properties/countably-metacompact.md)
and [almost hereditarily Lindelöf](../properties/almost-hereditarily-lindelof.md),
then it is [subparacompact](../properties/subparacompact.md).

## Proof

First let two open sets $U,V$ cover a closed set $F$. Put $C=F\setminus U$
and $D=F\setminus V$. For each $x$ outside $C\cup D$, the three closed
sets $C,D,\overline{\{x\}}$ are pairwise disjoint by $R_0$. Enlarge them
to open sets $A_x,B_x,W_x$ with empty triple intersection. Indeed, cover
$X$ by the complements of the pairwise unions of the three closed sets.
Each closed set lies in just one of the three open sets and stays there
when the cover is shrunk to order at most two.

Now $\overline{W_x}$ misses $A_x\cap B_x$. Countably many of the
$\overline{W_x}$ cover $X\setminus(C\cup D)$ by almost hereditary
Lindelöfness. For these indices take
$F\setminus A_x\subseteq U$ and $F\setminus B_x\subseteq V$.
Together with $C$ and $D$ these give a countable closed refinement
covering $F$. Splitting off one member at a time gives the same result
for every finite open cover of a closed set.

For an arbitrary open cover of $X$, take a countable subcover, a
point-finite open refinement of it and a countable subcover $\mathcal W$
of this refinement. Each finite $\mathcal T\subseteq\mathcal W$ covers
the closed set
$$
X\setminus\bigcup(\mathcal W\setminus\mathcal T).
$$
These countably many closed sets cover $X$ by point finiteness.
Applying the finite case to each gives a countable closed refinement
of the original cover.

For each closed piece in turn, keep one original member containing it
and subtract the piece from all the other members. This open refinement
of the original cover has exactly one member at each point of the piece.
Every point of $X$ lies in some piece, so the countably many refinements
obtained in this way show that $X$ is subparacompact. $\blacksquare$
