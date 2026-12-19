---
name: Markov single choices and countable cofinality in a $T_1$ space
kind: general
concerns:
  properties: [t1, markov-rothberger, markov-k-rothberger, hemicompact]
status: lean
lean: TopologyByExample.CoverGames.Targets.markov_t1_iff
---
## Statement

Let $\mathcal T$ be any family of subsets of a [$T_1$ space](../properties/t1.md).
In the [target cover game](upper-vietoris-target-games.md) with
one choice per inning there is a winning strategy for the second
player depending only on the current offer and inning number exactly
when $\mathcal T$ has a countable cofinal subfamily under inclusion.
This holds under either convention for allowing the whole space as
a cover member.

## Proof

For any $L\in\mathcal T$ and $x\notin L$ the open complement of
$\{x\}$ contains $L$ and omits $x$. Thus the intersection of all
open sets containing $L$ equals $L$. The
[Markov criterion for target covers](target-family-markov.md) gives
the equivalence. $\blacksquare$
