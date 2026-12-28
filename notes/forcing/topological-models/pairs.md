# Implications between the fourteen topological properties

**The one implication proved so far is $F ⇒ J$.** Every normal first countable
$T_1$ space being $\aleph_1$-collectionwise Hausdorff implies that every
separable completely normal compact Hausdorff space has countable tightness.

The [fourteen statements](../universe-properties.md#fourteen-properties-without-a-known-translation)
give $14·13=182$ questions $P ⇒ Q$ with $P$ and $Q$ distinct. Here both letters occur
positively. For conclusions such as $Al ⇒ ¬Mp$ see the
[signed implications](../universe-implications.md).

## Why F implies J

The intermediate property $E$ says there is no uncountable $Q$-set of reals.
In a $Q$-set every subset is relatively $F_σ$.

* [F implies E](../../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/TranslatedPropertyRules.lean).
  Given an uncountable $Q$-set, take a subset of size $\aleph_1$ and use it
  as the axis of a Niemytzki plane. The resulting space is normal, first
  countable and Hausdorff. The axis is closed and discrete. Pairwise disjoint
  open neighbourhoods of its points would contradict separability.
* [E implies J](../../../lean/TopologyByExample/Theorems/CompletelyNormalTightness.lean).
  A separable completely normal compactum of uncountable tightness yields
  an increasing $\omega_1$-tower with completely normal tower space.
  In the open subspace consisting of the natural numbers and the points of
  successor index, the latter form an uncountable closed discrete set.
  Coding these points by sequences from the dense countable set gives
  an uncountable $Q$-set.

## The implication table

The rules imply 1 of the 182 implications. Countermodels refute 166, leaving 15 undecided.

Read from row to column. Y means implied, a number identifies a countermodel and ? means undecided. The diagonal is omitted.

| ⇒ | L | N | K | T | A | B | J | V | I | Hp | F | Mp | Al | Tr |
|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| L | — | 4 | 4 | 4 | 4 | 4 | 7 | 8 | 4 | ? | 7 | 4 | 4 | 12 |
| N | 1 | — | 1 | 1 | 11 | ? | 7 | 8 | 1 | 1 | 1 | 7 | 1 | 1 |
| K | ? | ? | — | 7 | 11 | ? | 7 | 8 | 7 | ? | 7 | 7 | 7 | 10 |
| T | 2 | 2 | 2 | — | 2 | 2 | 8 | 2 | 2 | 6 | 6 | 5 | 2 | 2 |
| A | 1 | ? | 1 | 1 | — | ? | 13 | 10 | 1 | 1 | 1 | 10 | 1 | 1 |
| B | 1 | 5 | 1 | 1 | 5 | — | 8 | 5 | 1 | 1 | 1 | 5 | 1 | 1 |
| J | 1 | 2 | 1 | 1 | 2 | 2 | — | 2 | 1 | 1 | 1 | 3 | 1 | 1 |
| V | 1 | 3 | 1 | 1 | 3 | 3 | 7 | — | 1 | 1 | 1 | 3 | 1 | 1 |
| I | 6 | 6 | 6 | ? | 6 | 6 | ? | 6 | — | 6 | 6 | 6 | 6 | 6 |
| Hp | 2 | 2 | 2 | 3 | 2 | 2 | 7 | 2 | 2 | — | 7 | 3 | 2 | 2 |
| F | 2 | 2 | 2 | 3 | 2 | 2 | Y | 2 | 2 | ? | — | 3 | 2 | 2 |
| Mp | 1 | 2 | 1 | 1 | 2 | 2 | ? | 2 | 1 | 1 | 1 | — | 1 | 1 |
| Al | 14 | 14 | 14 | 14 | 14 | ? | ? | 10 | 10 | 14 | 14 | 10 | — | 10 |
| Tr | 3 | 3 | 3 | 3 | 3 | 3 | ? | 9 | 3 | 9 | 9 | 3 | 3 | — |

Each string uses the column order above. A question mark leaves that property unspecified.

| No. | Signs | Countermodel |
|---:|---|---|
| 1 | `-+--++++---+--` | `TopologyByExample.Forcing.CompactPoints.exists_miller_ladder_points (realised_miller_noTree)` |
| 2 | `---+--+--+++--` | `TopologyByExample.Forcing.Capturing.exists_miller_tree_fanGuessing (realised_miller_power)` |
| 3 | `------++-++--+` | `TopologyByExample.RandomAutomorphisms.exists_random_bounding_induced (realised_random_bounding)` |
| 4 | `+-----++-++--?` | `TopologyByExample.Forcing.RandomFree.exists_keeping_readings_free (realised_random_keeping)` |
| 5 | `---+-++-?++--?` | `TopologyByExample.Forcing.UniverseProfile.exists_all_large_free (realised_all_large)` |
| 6 | `---+--+-+-----` | `TopologyByExample.Forcing.exists_ch_tree_ladder_diamond (realised_continuumHypothesis_tree)` |
| 7 | `+++-??-+-+---?` | `TopologyByExample.Forcing.Tall.exists_martin_columns_nsv (realised_martinAxiom)` |
| 8 | `++++?+--?+---?` | `TopologyByExample.Forcing.UniverseProfile.realised_martinAxiom_labelledCrossing_tower (realised_martinAxiom)` |
| 9 | `-+-+??+-?----+` | `TopologyByExample.Forcing.CompactPoints.exists_largeTowerNumber_induced (realised_largeTowerNumber_tree)` |
| 10 | `?++++++--??-+-` | `TopologyByExample.Forcing.FarRelationRows.exists_laver_joint_hitting (realised_laver_noTree_power)` |
| 11 | `++++-??-?+---?` | `TopologyByExample.Forcing.DowCompacta.exists_martin (realised_martinAxiom)` |
| 12 | `++++???-?+----` | `TopologyByExample.Forcing.UniverseProfile.exists_largeTowerNumber_noTree_filling (realised_largeTowerNumber_noTree)` |
| 13 | `-+--+?-?------` | `TopologyByExample.Forcing.UniverseProfile.exists_qSet_uniformisingTower_points (realised_qSet_noPartition_noSouslin)` |
| 14 | `-----???----+?` | `TopologyByExample.Forcing.exists_qSet_hechler_compactDenseSystem (realised_hechler_qset_tree)` |

The fourteen records suffice for every refutation in the table, without
large cardinal assumptions. To check an entry, look up its number. The
string has a plus at the premise and a minus at the conclusion. For
example, $L ⇒ N$ fails in a model with $L$ and $¬N$. That same model
also refutes $L ⇒ K$. The [self-projecting tree](../../../lean/TopologyByExample/Forcing/SelfTree/Model.lean)
provides a single model with $B$, $¬N$ and $¬A$.
The [Dow compactum model](handoff.md#a-nonsequential-compactum-with-martins-axiom)
refutes both $N ⇒ A$ and $K ⇒ A$. Martin's axiom at $\aleph_1$ gives $K$
and $N$ there. The compactum is countably tight and fails to be sequential.
In [four models with a uniformising tower](handoff.md#a-without-j), $A$
and $N$ hold but $J$ fails.
The [random extension](handoff.md#tr-without-b) gives $Tr$ with $¬B$.
[Labelled crossing and a tower](handoff.md#b-without-j) give $B$ with $¬J$.

## Where evidence is missing

For $Al ⇒ B$ the proposed [Hechler countermodel, §5](../universe-principles/property-B-2.md)
has had a second reading. It is separate from the Lean counts.

For the remaining fourteen questions even the informal arguments recorded here
give no answer. Each entry on the right is a separate proposed conclusion.

| Premise | Conclusions |
|---|---|
| L | Hp |
| N | B |
| K | L, N, B, Hp |
| A | N, B |
| I | T, J |
| F | Hp |
| Mp | J |
| Al | J |
| Tr | J |

## Reproduce the table

```sh
uv run python -m topology_by_example.universes pairs
uv run python -m topology_by_example.universes pairs --csv
```

The CSV gives the name of the model theorem and every rule needed for
the two signs, or the rules proving the implication. A countermodel
must follow from a single existential assertion. Two examples sharing
all thirteen cardinal and tree properties can still differ on $P$ or $Q$.

For each refuted implication, collect the model records witnessing both
signs. Discard conditional witnesses whenever an unconditional one exists.
A minimum hitting set for these lists gives the numbered key. The minimum
is relative to these records and their checked consequences. A model
realising a permitted completion of a partial assignment might shorten the
list, but permitting the completion does not supply such a model.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
