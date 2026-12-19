---
name: Closed discrete sets in normal ccc spaces of countable π-character
kind: implication
hypotheses: [countable-pi-character, normal, countable-chain-condition]
conclusion: ~closed-discrete-continuum
status: lean
lean: TopologyByExample.PiExtent.normal
lean_proof: "@TopologyByExample.PiExtent.normal X t h1 h2 h3"
---
## Statement

A [normal](../properties/normal.md) space of
[countable $\pi$-character](../properties/countable-pi-character.md)
satisfying the [countable chain condition](../properties/countable-chain-condition.md)
has [no closed discrete subset of cardinality $\mathfrak c$](../properties/closed-discrete-continuum.md).

## Proof

Suppose $D$ is closed discrete of size $\mathfrak c$.
By the [local $\pi$-base argument](ccc-pi-character-countably-paracompact-extent.md),
there is a family $\mathcal T$ of size at most $\mathfrak c$ such that
every open $G$ admits $T\in\mathcal T$ with
$D\cap G\subseteq T\subseteq\overline G$. This step uses only countable
$\pi$-character and the countable chain condition.

For each $S\subseteq D$, the sets $S$ and $D\setminus S$ are closed.
By normality there is an open $G$ containing $S$ whose closure misses
$D\setminus S$. For the corresponding $T$ we have $T\cap D=S$.
This would give $2^{\mathfrak c}\leq|\mathcal T|\leq\mathfrak c$,
contrary to Cantor's theorem. $\blacksquare$
