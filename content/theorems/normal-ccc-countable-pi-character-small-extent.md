---
name: A Jones bound from normality and countable π-character
kind: implication
hypotheses: [normal, countable-chain-condition, countable-pi-character]
conclusion: ~closed-discrete-continuum
status: lean
lean: TopologyByExample.JonesPiCharacter.no_continuum
---
## Statement

A [normal](../properties/normal.md) space satisfying the
[countable chain condition](../properties/countable-chain-condition.md)
and having [countable π-character](../properties/countable-pi-character.md)
has no [closed discrete subset of size continuum](../properties/closed-discrete-continuum.md).

## Proof

Suppose $D$ is closed and discrete of size $\mathfrak c$ and take
the [family of closed sets](ccc-local-pi-bases-closed-traces.md)
$\mathcal K$ for $D$. Each $A\subseteq D$ is closed in the space, as is
$D\setminus A$. Choose an open $U$ containing $A$ with closure disjoint
from $D\setminus A$. For a member $K$ with
$D\cap U\subseteq K\subseteq\overline U$ we have $K\cap D=A$.
This gives $2^{\mathfrak c}$ distinct traces of at most $\mathfrak c$
sets, a contradiction.

In particular, assume [CH](../axioms/ch.md) and let $X$ be Čech complete,
perfectly normal and weakly Lindelöf. It is
[Baire](cech-complete-implies-completely-baire.md),
[first countable](cech-complete-perfectly-normal-implies-first-countable.md)
and satisfies the [countable chain condition](weakly-lindelof-baire-gdelta-imply-ccc.md).
The bound just proved gives
[countable extent](ch-uncountable-extent-implies-closed-discrete-continuum.md), hence
[strong star-Lindelöfness](t1-countable-extent-imply-strongly-star-lindelof.md)
since $X$ is [Tychonoff](cech-complete-implies-tychonoff-space.md). $\blacksquare$
