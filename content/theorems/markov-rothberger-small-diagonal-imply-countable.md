---
name: Markov Rothberger spaces with a small diagonal are countable
kind: implication
hypotheses: [markov-rothberger, small-diagonal]
conclusion: countable
status: lean
lean: TopologyByExample.CoverGames.countable_of_markov_smallDiagonal
---
## Statement

A [Markov Rothberger](../properties/markov-rothberger.md) space with
a [small diagonal](../properties/small-diagonal.md) is
[countable](../properties/countable.md).

## Proof

The empty space is countable. Otherwise take a sequence of
[point targets](markov-rothberger-point-targets.md) $a_n$.
Each $x\in X$ belongs to every neighbourhood of some $a_n$.
Thus $(a_n,a_n)$ lies in the closure of $\{(x,a_n)\}$ in $X^2$.

Only [countably many pairs of distinct points](small-diagonal-specialisation.md)
have a diagonal point in their closure. Hence $X$ is covered by the
countable set of targets and the countable set of first coordinates
of such pairs. $\blacksquare$
