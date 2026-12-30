---
name: 'Torsion-free fundamental groups of $T_{1/2}$ spaces without nontrivial convergent sequences'
kind: implication
hypotheses: [t-half, ~has-nontrivial-convergent-sequence]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.THalfSpace.torsionFree_fundamentalGroup_of_no_sequence
---
## Statement

Every [$T_{1/2}$](../properties/t-half.md) space $X$ with no
[nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

At every basepoint $x$, the group $\pi_1(X,x)$ is
[free](t-half-no-injective-convergent-sequence-free-fundamental-groups.md).
For any nonidentity element, take a reduced word representing it.
Removing inverse letters at opposite ends until this is no longer
possible gives a conjugate with a nonempty reduced word. Concatenating
any positive number of copies of that word causes no cancellation.
Thus no positive power of the original element is the identity.
$\blacksquare$
