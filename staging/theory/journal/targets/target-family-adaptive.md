---
name: Single selections against adaptive offers of target covers
kind: general
concerns:
  properties: [rothberger, omega-rothberger, k-rothberger]
status: lean
lean: TopologyByExample.CoverGames.Targets.escapes_iff
---
## Statement

Fix a family $\mathcal T$ of subsets of a space $X$ and either
convention for allowing $X$ in a
[target cover](upper-vietoris-target-games.md). An adaptive rule
specifies an initial state, a target cover at each state and a next
state for each choice of a member of that cover.

The following are equivalent.

* From every prescribed sequence of target covers one can select
  one member per cover so that every target is contained in a
  selected member.
* For every adaptive rule there is a play of single choices with
  the same covering property.

## Proof

*From prescribed sequences to adaptive rules.* Give $\mathcal T$ the
[upper Vietoris topology](upper-vietoris-target-games.md). By the
equivalence with ordinary open covers this space is
[Rothberger](../properties/rothberger.md).
If $\mathcal T$ is empty any legal choices work. Otherwise at
each state $s$ apply the hypothesis to the constant sequence
repeating the offer there. This gives members $U(s,j)$ for
$j\in\mathbb N$ such that $\{\Box U(s,j):j\in\mathbb N\}$ covers
$\mathcal T$. Let the transition at $j$ be that of the original
rule at $U(s,j)$. The
[adaptive selection theorem](adaptive-open-cover-selection.md)
gives a play whose boxes cover $\mathcal T$, as required.

*From adaptive rules to prescribed sequences.* For a prescribed
sequence take the inning number as the state, starting at zero and
increasing by one after every choice. $\blacksquare$
