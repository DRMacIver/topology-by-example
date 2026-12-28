---
name: Ungraded paired ladder systems in which every uncountable node set contains an uncountable subset meeting each ladder finitely
family: ladder-systems
hypothesis: [uncountable-nodes, paired, thin, ungraded]
hypothesis_phrase: the nodes are uncountable and paired, there is no grading, and each uncountable set of nodes has an uncountable subset meeting each ladder only finitely often
order: 7
witness:
  I: TopologyByExample.LadderSystems.Coordinates.Tips TopologyByExample.LadderSystems.Coordinates.coord
  N: TopologyByExample.LadderSystems.FirstTips × Fin 2
  A: TopologyByExample.LadderSystems.Coordinates.exampleSystem
witness_proofs:
  uncountable-nodes: TopologyByExample.LadderSystems.Coordinates.example_uncountable
  paired: 'TopologyByExample.LadderSystems.Data.paired_doubleNodes _'
  thin: TopologyByExample.LadderSystems.Coordinates.example_thin
  ungraded: TopologyByExample.LadderSystems.Coordinates.example_ungraded
example: 'a system on two copies of the nonzero countable limit ordinals obtained from a maximal almost disjoint family with finite coordinate images'
example_name: the doubled ladder space from cofinal sequences
construction: base
lean:
  module: TopologyByExample.Spaces.LadderWitness
forms:
  subject: a paired ladder system without a grading and with the thinning property
references:
- source: gruenhage-small-diagonal
  locator: Lemma 5.1 and Theorem 5.2, pp. 13–14
  note: The example here uses the same cofinal sequences, with finite coordinate images and a pressing down argument.
---
## Definition

Take a [ladder system](../../families/ladder-systems/index.md) with
uncountably many nodes. Partition the nodes into pairs so that each
ladder is a union of pairs. Require that there be no grading and
that every uncountable set of nodes contain an uncountable subset
meeting each ladder only finitely often.

Here is an example. For each nonzero countable limit ordinal
$\alpha$ fix an increasing sequence $y_\alpha$ cofinal in $\alpha$.
Consider countably infinite sets $D$ of these ordinals satisfying
$$
\{y_\alpha(n):\alpha\in D\}\text{ is finite for every }n\in\mathbb N.
$$
Choose a maximal almost disjoint family of such sets by Zorn's
lemma. Indeed the union of any chain of such families is again
almost disjoint. Make each member into a ladder by enumerating
it without repetitions. Finally replace every node $\alpha$ by
$(\alpha,0),(\alpha,1)$, inserting both copies in succession
wherever $\alpha$ occurs.

To check the thinning property, take any uncountable set of nodes.
Some coordinate $y_\alpha(n)$ assumes uncountably many values
there. Otherwise the countable union of the sets of values would
be bounded in $\omega_1$, bounding all the ordinals $\alpha$ in
the set. Choose one node for each value at that coordinate.
Only finitely many of the chosen nodes can lie on any one ladder.

To rule out a grading, colour each $\alpha$ by the proposed grade
of $(\alpha,0)$. The countable limit ordinals form a stationary
set, so some colour class is stationary. Starting with this class,
construct decreasing stationary sets $S_n$ by making $y_\alpha(n)$
constant on $S_{n+1}\subseteq S_n$. This is possible by the
pressing down lemma since $y_\alpha(n)<\alpha$.
Choose strictly increasing $\alpha_n\in S_n$. Each coordinate
is eventually constant along this sequence, so its range satisfies
the finiteness condition above. By maximality some ladder contains
infinitely many of these ordinals. The corresponding doubled
ladder therefore has infinitely many nodes of one grade.

## Description

These [locally compact](../../families/ladder-systems/values/locally-compact.md)
[Hausdorff](../../families/ladder-systems/values/t2.md) spaces are
[first countable](../../families/ladder-systems/values/first-countable.md).
They have [a small diagonal](../../families/ladder-systems/values/small-diagonal.md)
but [no $G_\delta$-diagonal](../../families/ladder-systems/values/not-gdelta-diagonal.md).
