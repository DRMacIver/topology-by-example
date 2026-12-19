---
name: Pseudonormal R₀ spaces without nontrivial convergent sequences are regular
kind: implication
hypotheses: [pseudonormal, r0, ~has-nontrivial-convergent-sequence]
conclusion: regular
status: lean
lean: TopologyByExample.QuotientCoherence.regular_of_no_sequence
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md) [$R_0$](../properties/r0.md)
space without a [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [regular](../properties/regular.md).

## Proof

Fix $x$ and write $C=\overline{\{x\}}$. By $R_0$, every neighbourhood
of $x$ contains $C$. If $C$ were infinite, a sequence of distinct points
of $C$ would converge to $x$. Hence $C$ is finite.

For every closed set $F$ missing $x$, its open complement contains $C$.
The disjoint closed sets $C,F$ therefore have disjoint open neighbourhoods
by pseudonormality, giving the required separation of $x$ and $F$.
$\blacksquare$
