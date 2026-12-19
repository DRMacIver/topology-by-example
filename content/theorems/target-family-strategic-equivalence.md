---
name: Winning strategies for single choices from covers of arbitrary targets
kind: general
concerns:
  properties: [rothberger, omega-rothberger, k-rothberger, strategically-menger, strategically-rothberger, strategically-k-menger, strategically-k-rothberger]
status: lean
lean: TopologyByExample.CoverGames.Targets.strategic_iff
---
## Statement

Fix any family of subsets of a space and either convention for allowing
the whole space in a [target cover](upper-vietoris-target-games.md).
The second player has a winning strategy for single choices from
target covers exactly when both of the following hold.

* Single choices suffice for every sequence of target covers given
  in advance.
* The second player has a winning strategy for finite choices from
  target covers.

## Proof

*Obtaining the strategy.* Take the permitted open sets as labels.
The goal of covering every target is preserved by adding labels.
By the [adaptive selection theorem for targets](target-family-adaptive.md),
the first hypothesis gives a successful play of single choices against
every adaptive rule. The
[finite response theorem](monotone-selection-blocks.md)
now converts the winning strategy for finite choices to one for
single choices.

*Recovering the hypotheses.* A singleton is finite. Playing the
single-choice strategy against any prescribed sequence gives a
successful selection. $\blacksquare$
