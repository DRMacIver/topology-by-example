---
name: Compact sets of countable character in R₁ spaces with a compact neighbourhood
kind: implication
hypotheses: [r1, ~nowhere-locally-compact]
conclusion: has-compact-set-of-countable-character
status: lean
lean: TopologyByExample.compactCountableCharacter_of_r1_compactNeighbourhood
---
## Statement

Every [R₁](../properties/r1.md) space in which
[some point has a compact neighbourhood](../properties/nowhere-locally-compact.md)
has a [nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md).

## Proof

Take a compact set $K$ with nonempty interior $U_0$ in $X$. As in the
[proof of second category](r1-compact-neighbourhood-implies-second-category.md),
the subspace $K$ is regular. Choose nonempty relatively open sets
$U_{n+1}$ successively so that $F_n=\operatorname{cl}_K U_{n+1}$
lies in $U_n$. All the $U_n$ are open in $X$, since they are open in
$K$ and contained in its interior.

The decreasing nonempty closed subsets $F_n$ of $K$ have a nonempty
compact intersection $F$. Each $U_n$ contains $F$. If $W$ is an open
neighbourhood of $F$ in $X$, compactness of $K$ forces some
$F_n\setminus W$ to be empty, as these closed sets decrease to the
empty set. Then $U_{n+1}\subseteq W$, proving countable character in
$X$. $\blacksquare$
