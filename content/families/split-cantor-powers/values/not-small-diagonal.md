---
property: small-diagonal
value: false
status: lean
lean: TopologyByExample.MartinPower.no_small
lean_proof: 'TopologyByExample.MartinPower.no_small A I'
---
In the factor consider the uncountable set of pairs
$(y^-,y^+)$, one for each $y\in Y$. Any compact subset of
$X\times X$ disjoint from the diagonal can contain only finitely
many of these pairs. Indeed, the open sets of pairs distinguished
by one of the [binary coordinates](compact.md) cover it, so
finitely many coordinates suffice. No base digit separates a
pair of twins, and each split bit separates just one such pair.

Thus no uncountable subset of these pairs has closure disjoint
from the diagonal, as that closure would be compact. The factor
embeds in $X^I$ by constant tuples, and a small diagonal passes
to subspaces by taking relative closures. $\blacksquare$
