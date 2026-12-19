---
name: Completely normal spaces without nontrivial convergent sequences are well-filtered
kind: implication
hypotheses: [completely-normal, ~has-nontrivial-convergent-sequence]
conclusion: well-filtered
status: lean
lean: TopologyByExample.FiniteUpperCones.wellFiltered_of_completelyNormal
---
## Statement

Every [completely normal](../properties/completely-normal.md) space without
a [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [well-filtered](../properties/well-filtered.md).

## Proof

Write $x\le y$ if every open neighbourhood of $x$ contains $y$.
Each upper cone $\mathord\uparrow x$ is finite, since any sequence in it
converges to $x$. Incomparable points have disjoint neighbourhoods by
complete normality applied to their singletons.

Let $\mathcal K$ be a filtered family of compact saturated sets whose
intersection is contained in an open set $U$. Suppose every member meets
$F=X\setminus U$. Then some $x\in F$ belongs to the closure of $K\cap F$
for every $K\in\mathcal K$. Indeed, these closures have the finite
intersection property even after restriction to any one fixed compact
set $K_0\cap F$, by filteredness.

Each of the finitely many points in $F\cap\mathord\uparrow x$ is absent
from some member of $\mathcal K$. By filteredness a single $K$ misses
all of them. Thus no $y\in K\cap F$ lies above $x$. Nor can $y$ lie below
$x$, since saturation would give $x\in K$.

Consequently $x$ has disjoint neighbourhoods from each point of
$K\cap F$. Compactness of $K\cap F$ gives a single neighbourhood of $x$
missing that set, contradicting the choice of $x$. $\blacksquare$
