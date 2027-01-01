# Quasi-Polish spaces and convergent play

The [study](../../content/slices/non-hausdorff-domain-theory.md) keeps the
ambient $T_0$ hypothesis. Four uncounted properties follow the original
23 in [study.yaml](study.yaml). Projecting away these four coordinates
recovers all 1,494 old profiles, each still with a ZFC example. Of the
original profiles, 1,113 have a unique extension, 298 have two extensions,
68 have three and 15 have four. These counts include the independent cases.

## The five possibilities

On a quasi-metrizable space, a convergent strong Choquet strategy
[gives a compatible Smyth-complete quasi-metric](../../content/theorems/quasi-metrizable-convergently-strongly-choquet-implies-completely-quasi-metrizable.md).
The converse holds as well. Quasi-Polishness adds second countability.
These implications cut the last four coordinates down to five possibilities.

| Quasi-metrizable | Completely quasi-metrizable | Convergently strongly Choquet | Quasi-Polish | ZFC | Independent |
| --- | --- | --- | --- | ---: | ---: |
| No | No | No | No | 885 | 4 |
| Yes | No | No | No | 756 | 0 |
| No | No | Yes | No | 174 | 0 |
| Yes | Yes | Yes | No | 56 | 0 |
| Yes | Yes | Yes | Yes | 98 | 0 |

All 27 properties hold on a binary disjoint sum exactly when they hold
on both summands. For any desired profile, keep only spaces with all
the required positive properties. Their sets of known failures must
cover the required negative properties. The resulting finite covering
problem gives short constructions. Each of the 1,969 selected
[ZFC witnesses](../../content/certificates/non-hausdorff-domain-theory/witnesses.json)
is checked against its full signed profile.

## The independence argument

The [sobriety theorem](first-countable-scott-sobriety.md) applies to every
first-countable locally compact Scott dcpo. Whether all such spaces
admit a convergent strong Choquet strategy is independent of ZFC, assuming
its consistency. Exactly four profiles violate this implication.

* Under [Martin’s axiom at $\aleph_1$](../../content/axioms/martins-axiom-aleph-one.md),
  [countably many upper cones](../../content/theorems/ma-aleph-one-scott-countable-predecessors.md)
  generated in any open neighbourhood of a compact set suffice to cover
  any $\aleph_1$ of its points. First countability and sobriety turn
  these covers into a [convergent strategy](../../content/theorems/convergent-choquet-predecessor-covers.md).
* Given [a Luzin set](../../content/axioms/exists-luzin-set.md),
  [tagged products](../../content/spaces/luzin-tagged-products/index.md)
  give a noncompact coherent counterexample. The bound on the number of
  labels in a product of proper alphabets gives first countability.
  A compact $G_\delta$ subspace contains uncountably many designated
  pairs of closed points, of which any open set separates at most
  countably many. This [prevents a convergent strategy](../../content/spaces/luzin-tagged-products/convergently-strongly-choquet.md).
  Summing with the rooted fork destroys coherence. Adjoining a least
  point to either space makes it compact. These choices give all four
  profiles.

Lean checks the conditional theorem and the construction with their
respective hypotheses. The axiom pages give the relative consistency
references. No extra axiom is used in a ZFC witness.

## Reproducing the counts

The first command recomputes the SAT projection and replays the
constructions. The next two also account for conditional exclusions.

~~~sh
uv run python -m topology_by_example.study_replay non-hausdorff-domain-theory
uv run python -m topology_by_example.rows summary --studies non-hausdorff-domain-theory
uv run python -m topology_by_example.rows axioms non-hausdorff-domain-theory --status independent
~~~

The projection has 1,973 candidates, 1,969 unconditional witnesses and
four conditional witnesses. The conditional exclusions apply to exactly
the same four profiles, leaving no unresolved cases.
