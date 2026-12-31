---
name: 'From $\alpha_4$ to $\alpha_1$ by the $k$-Menger game under $\mathfrak t=\mathfrak c$'
kind: implication
hypotheses: [completely-normal, t1, sigma-discrete, alpha-4, strategically-k-menger]
conclusion: alpha-1
axioms: [tower-number-continuum]
status: lean
lean: TopologyByExample.Alpha.one_of_bounding_game
lean_proof: "@TopologyByExample.Alpha.one_of_bounding_game X t h1 h2 h3 h4 (TopologyByExample.Alpha.bounding_of_tower a1) h5"
---
## Statement

Assume [$\mathfrak t=\mathfrak c$](../axioms/tower-number-continuum.md).
Every [completely normal](../properties/completely-normal.md)
[$\sigma$-discrete](../properties/sigma-discrete.md)
[$T_1$](../properties/t1.md) space that is
[strategically $k$-Menger](../properties/strategically-k-menger.md)
and has [$\alpha_4$](../properties/alpha-4.md) also has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

The inequalities [$\mathfrak t\le\mathfrak b$](tower-number-le-bounding-number.md)
and [$\mathfrak b\le\mathfrak c$](bounding-number-bounds.md) give
$\mathfrak b=\mathfrak c$. For countable $C\subseteq X$ the closure
$\overline C$ is separable and completely normal. By
[Jones's inequality](jones-lemma-completely-normal-separable.md), every
discrete subspace $D$ of $\overline C$ satisfies
$|D|<2^{|D|}\le\mathfrak c=\mathfrak b$.

The space $X$ is Hausdorff. At each point the
[winning strategy and $\alpha_4$](alpha-4-strategic-k-menger-absorption.md)
give a relatively compact set containing almost all of each set
converging to that point. Apply the
[criterion for $\alpha_1$](sigma-discrete-small-layers-alpha-1.md).
$\blacksquare$
