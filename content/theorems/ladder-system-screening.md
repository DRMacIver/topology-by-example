---
name: 'Screening bounded sets of tips'
kind: general
concerns:
  properties: [pseudonormal]
status: lean
lean: TopologyByExample.LadderSystems.Ladders.SeparatesInitial.screens
---
## Statement

Consider [ordinal ladders](ladder-system-ordinals.md) on
$S\subseteq\Gamma$ such that each bounded initial family of tips
admits disjoint tails. Then every bounded set of tips can be
screened. In particular, when $\Gamma$ has uncountable cofinality,
the space is pseudonormal.

## Proof

For $B\subseteq S$ bounded by $\gamma<\Gamma$, choose disjoint tails
on all ladders with tips at most $\gamma$. At every higher tip choose
a tail with all first coordinates above $\gamma$.
No such tail can meet one chosen for $B$, since a rung projects
strictly below its tip. This gives a screen for $B$.

When the cofinality of $\Gamma$ is uncountable, all countable sets
of tips are bounded. Apply the [criterion for pseudonormality](../families/ladder-systems/results/pseudonormality.md). $\blacksquare$
