---
name: Baireness of dense sets meeting large compacta
kind: general
concerns: {properties: [baire, polish, compact, countable]}
status: lean
lean: TopologyByExample.CompletelyBaire.baire_of_dense_hits
---
## Statement

Suppose $E$ is a dense subspace of a [Polish](../properties/polish.md)
space $Y$ and meets every uncountable compact subset of $Y$.
Then $E$ is [Baire](../properties/baire.md).

## Proof

Every dense open subset of $E$ is the trace of a dense open subset of $Y$.
Take countably many such extensions and let $D$ be their intersection.
Suppose that some nonempty open $U$ in $Y$ satisfies $D\cap U\cap E=\varnothing$.
The $G_\delta$ subspace $D\cap U$ is Polish. If it were uncountable, it would
[contain a Cantor set](uncountable-polish-contains-cantor-set.md), which would
be an uncountable compact subset of $Y$ missing $E$.

Thus $D\cap U$ is countable. Its complement is a $G_\delta$ set containing
$E$, so is dense. By the Baire category theorem its intersection with $D$
is dense and must meet $U$, a contradiction. $\blacksquare$
