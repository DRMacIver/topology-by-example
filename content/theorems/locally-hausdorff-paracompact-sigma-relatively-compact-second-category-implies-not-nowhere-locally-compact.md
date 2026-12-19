---
name: Compact neighbourhoods in paracompact locally Hausdorff σ-relatively compact spaces of second category
kind: implication
hypotheses: [locally-hausdorff, paracompact, sigma-relatively-compact, second-category]
conclusion: ~nowhere-locally-compact
status: lean
lean: TopologyByExample.LocallyHausdorffSpace.not_nowhere_of_paracompact_sigmaRelative
---
## Statement

A [locally Hausdorff](../properties/locally-hausdorff.md)
[paracompact](../properties/paracompact.md)
[σ-relatively compact](../properties/sigma-relatively-compact.md) space
of [second category](../properties/second-category.md) has a point with
a compact neighbourhood, so it cannot be
[nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

Refine a cover by open Hausdorff sets to a locally finite open cover
$(H_i)$. The union of their boundaries is closed and nowhere dense by
local finiteness. Each point $x$ of its open dense complement $G$ has
disjoint neighbourhoods from any other point $y$. Indeed, choose $H_i$
containing $y$. Either $x\in H_i$ and we can separate them there, or
$x\notin\overline{H_i}$.

Consequently each open neighbourhood $U$ of such an $x$ contains the
closure of a smaller open neighbourhood. Cover the space by $U$ and
open neighbourhoods of the points outside $U$ whose closures miss $x$.
Take a locally finite open refinement. The complement of the union of
the closures of the members not contained in $U$ is open, contains $x$
and has closure in $U$.

Write the space as a countable union of relatively compact sets.
Some such set $A$ has closure with nonempty interior by second category.
Choose a nonempty open $V$ with $K=\overline V\subseteq G\cap
\operatorname{int}\overline A$.

Given an ambient open cover of $K$, choose around each point of $K$
an open set whose closure lies in one cover member. Adjoin the
complement of $K$. Finitely many of these sets cover $A$ and hence
the ones other than the complement cover $V\cap A$. This is dense in
$K$, so their closures cover $K$. Thus the corresponding original
members cover $K$, proving compactness. $\blacksquare$
