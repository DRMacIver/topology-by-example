---
name: Markov single choices for arbitrary families of targets
kind: general
concerns:
  properties: [markov-rothberger, markov-k-rothberger]
status: lean
lean: TopologyByExample.CoverGames.Targets.markov_iff
---
## Statement

Let $\mathcal T$ be a family of subsets of a space $X$. For
$L\subseteq X$ let $N(L)$ be the intersection of all open sets
containing $L$. In the [target cover game](upper-vietoris-target-games.md)
with one choice per inning, the second player has a winning strategy
depending only on the current offer and inning number exactly when
there is a countable $\mathcal S\subseteq\mathcal T$ such that for
every $K\in\mathcal T$ some $L\in\mathcal S$ satisfies
$K\subseteq N(L)$. This holds whether or not $X$ is allowed as
a cover member.

## Proof

Apply the [countable test for labelled covers](labelled-markov-single.md)
to $Y=\mathcal T$ with the permitted open sets $U$ labelling the
sets $\{K\in\mathcal T:K\subseteq U\}$. The test requires that for
each $K$ some $L\in\mathcal S$ have every permitted open set
containing $L$ contain $K$ as well. The implication always holds for
$U=X$, so this is exactly $K\subseteq N(L)$ under either convention.
$\blacksquare$
