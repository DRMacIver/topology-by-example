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
[ZFC witnesses](../../content/certificates/non-hausdorff-domain-theory/witnesses-27.json)
is checked against its full signed profile.

## Sixteen implications determine the extensions

There is a short way to check the upper bound starting from the old
classification. Pair each of the 1,494 old profiles with each of the
five possibilities above. Of these 7,470 combinations, exactly 1,973
satisfy the following implications. Write $Q$ for quasi-metrizability,
$M$ for complete quasi-metrizability, $G$ for convergent strong Choquet
play and $P$ for quasi-Polishness. The ambient hypothesis is $T_0$.

| Hypotheses | Conclusion and proof | Extra profiles if omitted |
| --- | --- | ---: |
| Alexandrov | [$Q$](../../content/theorems/alexandrov-t0-implies-quasi-metrizable.md) | 25 |
| Second countable | [$Q$](../../content/theorems/second-countable-t0-implies-quasi-metrizable.md) | 510 |
| C-space, $d$-space | [$G$](../../content/theorems/c-space-d-space-implies-convergently-strongly-choquet.md) | 13 |
| First countable, compact-open basis, Scott, $d$-space | [$G$](../../content/theorems/first-countable-compact-open-basis-scott-d-space-implies-convergently-strongly-choquet.md) | 4 |
| $Q$ | [First countable](../../content/theorems/quasi-metrizable-implies-first-countable.md) | 548 |
| Compact, $T_1$, $Q$ | By [$\sigma$-compactness](../../content/theorems/compact-implies-sigma-compact.md), [second countable](../../content/theorems/sigma-compact-t1-quasi-metrizable-implies-second-countable.md) | 13 |
| Locally compact, well-filtered, $Q$ | [$G$](../../content/theorems/locally-compact-well-filtered-quasi-metrizable-implies-convergently-strongly-choquet.md) | 65 |
| $G$ | [Completely Baire](../../content/theorems/convergently-strongly-choquet-implies-completely-baire.md), hence [Baire](../../content/theorems/completely-baire-implies-baire.md) | 154 |
| $G$, $T_D$ | [First countable](../../content/theorems/convergently-strongly-choquet-t-d-implies-first-countable.md) and [completely Baire](../../content/theorems/convergently-strongly-choquet-implies-completely-baire.md), hence [sober](../../content/theorems/first-countable-t-d-completely-baire-implies-sober.md) | 47 |
| $d$-space, $G$ | [Sober](../../content/theorems/d-space-convergently-strongly-choquet-implies-sober.md) | 43 |
| Core-compact, $G$ | [Locally compact](../../content/theorems/core-compact-convergently-strongly-choquet-implies-locally-compact.md) | 16 |
| Countable, $G$ | [First countable](../../content/theorems/countable-convergently-strongly-choquet-implies-first-countable.md) | 25 |
| Compact, $T_1$, $G$ | [Second countable](../../content/theorems/compact-t1-convergently-strongly-choquet-implies-second-countable.md) | 5 |
| $M$ | [Sober](../../content/theorems/completely-quasi-metrizable-implies-sober.md) | 124 |
| Second countable, $G$ | [$P$](../../content/theorems/second-countable-t0-convergently-strongly-choquet-implies-quasi-polish.md) | 98 |
| $P$ | [Second countable](../../content/theorems/quasi-polish-implies-second-countable.md) | 56 |

The last column counts combinations that fail just that line. Thus no
line can be dropped from this list. The
[projection test](../../tests/test_sparse_study_data.py) applies the
linked theorems in each line from left to right and compares the surviving
profiles with the full catalogue projection.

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

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
