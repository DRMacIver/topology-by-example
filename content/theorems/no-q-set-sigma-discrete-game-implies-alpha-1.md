---
name: 'From $\alpha_4$ to $\alpha_1$ by the $k$-Menger game without uncountable $Q$-sets'
kind: implication
hypotheses: [completely-normal, t1, sigma-discrete, alpha-4, strategically-k-menger]
conclusion: alpha-1
axioms: [~uncountable-q-set]
status: lean
lean: TopologyByExample.Alpha.one_of_no_largeQ_game
lean_proof: "@TopologyByExample.Alpha.one_of_no_largeQ_game X t h1 h2 h3 h4 a1 h5"
---
## Statement

Assume [there is no uncountable $Q$-set](../axioms/uncountable-q-set.md).
Every [completely normal](../properties/completely-normal.md)
[$\sigma$-discrete](../properties/sigma-discrete.md)
[$T_1$](../properties/t1.md) space that is
[strategically $k$-Menger](../properties/strategically-k-menger.md)
and has [$\alpha_4$](../properties/alpha-4.md) also has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

For every countable relatively compact set $C$ each point of
$\overline C$ is [the limit of a sequence from $C$](sigma-discrete-relative-closure.md).
Every discrete subspace of $\overline C$ can then be
[coded by a $Q$-set](discrete-limits-q-set.md). It is therefore countable
and smaller than [the bounding number](bounding-number-bounds.md).

The space is Hausdorff. At each point the
[winning strategy and $\alpha_4$](alpha-4-strategic-k-menger-absorption.md)
give a relatively compact set containing almost all of each set converging
to that point. The [criterion for $\alpha_1$](sigma-discrete-small-layers-alpha-1.md)
applies. $\blacksquare$
