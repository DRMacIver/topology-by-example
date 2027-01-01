# What each exact profile decides

The [key to the properties](../universe-properties.md) gives the statements and
the [summary by column](../universe-properties.md#the-state-of-the-calculation),
reproduced by adding `--summary` to the command below.
The 599 forced answers and 406 pairs of opposite witnesses settle 1,005 questions
without large cardinals. Assuming a supercompact cardinal gives the remaining
sign of A with a large tower number and a Souslin tree, bringing the total
to 1,006. Signs in different columns can come from different extensions.

Run `uv run python -m topology_by_example.universes matrix` for the table below.
Add `--csv` for the model declarations and the rules supporting each answer, or
`--row realised_hechler_noTree` to select one row. Use `--full` to list
the [complete assignments](#complete-assignments) witnessed by a single model. With `--full --csv`
each assignment has a model declaration and the rules needed to recover
all 27 signs. The [handoff](handoff.md) explains how to check the underlying claims.

The exact signs are in the order BN, X, D, C, Hu, Me, R, M, E, Z, Co, O, Pa.
Y and N mean implied and refuted. ± means both signs have witnesses. + and − give the only witnessed sign. ? means neither sign has a witness. † marks a witness requiring a supercompact cardinal.

Allowed counts the assignments to all further properties consistent with the rules. Full counts those witnessed by a single model.

| Profile | Exact | L | N | K | T | A | B | J | V | I | Hp | F | Mp | Al | Tr | Allowed | Full |
|---|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|---:|---:|
| `realised_continuumHypothesis_tree` | `+++-----+---+` | N | N | N | Y | N | − | Y | N | Y | ± | ± | N | N | N | 6 | 3 |
| `realised_continuumHypothesis_souslinHypothesis` | `+++-----+--++` | N | ± | N | Y | ± | ± | Y | N | Y | ± | ± | N | N | N | 18 | 2 |
| `realised_martinAxiom` | `---+++++--++-` | Y | Y | Y | ± | ± | + | ± | ± | − | Y | N | − | N | ± | 168 | 0 |
| `realised_largeTowerNumber_tree` | `---+++++-----` | N | Y | N | ± | ±† | +† | ± | ± | − | N | N | − | N | ± | 168 | 0 |
| `realised_largeTowerNumber_noTree` | `---+++++---+-` | ± | Y | ± | ± | ± | + | ± | ± | − | ± | N | − | N | ± | 1344 | 0 |
| `realised_all_large_power` | `-+--+++++----` | N | N | N | Y | N | − | Y | N | − | ± | ± | − | − | ± | 72 | 0 |
| `realised_all_large` | `----+++++----` | N | N | N | ± | N | ± | Y | ± | − | ± | ± | − | − | ± | 240 | 0 |
| `realised_all_large_noTree` | `----+++++--+-` | ± | ± | ± | ± | ± | ± | Y | ± | − | + | ± | − | − | ± | 2880 | 0 |
| `realised_tower_qset_tree` | `----++++-----` | N | ± | N | − | − | − | ± | ? | − | N | N | − | − | ± | 560 | 0 |
| `realised_tower_qset_noTree` | `----++++---+-` | ± | ± | ± | − | ± | ± | ± | ? | ? | − | N | − | − | ± | 4480 | 0 |
| `realised_mathias_cohen_noTree_power` | `-+--+++++--+-` | ± | ± | ± | Y | ± | ± | Y | N | ? | + | ± | − | − | ± | 792 | 0 |
| `realised_capture_power` | `-+--++-++----` | N | N | N | Y | N | ? | Y | N | ? | + | + | − | − | − | 72 | 0 |
| `realised_capture_power_noTree` | `-+--++-++--+-` | ? | ? | ? | Y | ? | ? | Y | N | ? | ? | ? | − | − | − | 792 | 0 |
| `realised_capture_plain` | `----++-++----` | N | N | N | ? | N | ? | Y | ? | ? | + | + | − | − | − | 240 | 0 |
| `realised_capture_plain_noTree` | `----++-++--+-` | ? | ? | ? | ? | ? | ? | Y | ? | ? | ? | ? | − | − | − | 2880 | 0 |
| `realised_capture_qset` | `----++-+-----` | N | ? | N | ? | ? | ? | ? | ? | ? | N | N | − | − | − | 560 | 0 |
| `realised_capture_qset_noTree` | `----++-+---+-` | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? | N | − | − | − | 4480 | 0 |
| `realised_mathias_power` | `-+--++-+++---` | N | N | N | Y | N | ? | Y | N | ? | ± | ± | − | − | ± | 72 | 0 |
| `realised_mathias` | `----++-+++---` | N | N | N | − | N | ? | Y | ? | ? | ± | ± | − | − | ± | 240 | 0 |
| `realised_mathias_noTree_power` | `-+--++-+++-+-` | ? | ± | ± | Y | ± | + | Y | N | ? | + | ± | − | − | ± | 792 | 0 |
| `realised_mathias_noTree` | `----++-+++-+-` | ? | ± | ± | − | ± | + | Y | ? | ? | + | ± | − | − | ± | 2880 | 0 |
| `realised_qSet_borel` | `----++-+-+---` | N | ± | N | ? | − | ? | ± | ? | ? | N | N | − | − | ± | 560 | 0 |
| `realised_qSet_borel_noSouslin` | `----++-+-+-+-` | ? | ± | ± | ? | ± | + | ± | ? | ? | ? | N | − | − | ± | 4480 | 0 |
| `realised_canjar_power` | `-+---++++----` | N | N | N | Y | N | ? | Y | N | ? | ± | ± | − | N | ± | 48 | 0 |
| `realised_canjar` | `-----++++----` | N | − | N | N | − | ? | Y | ? | ? | ± | ± | − | N | ± | 288 | 0 |
| `realised_qset_largeSplitting_tree` | `-----+++-----` | N | ± | N | N | − | ? | ± | ? | ? | N | N | − | N | ± | 224 | 0 |
| `realised_qset_largeSplitting_noTree` | `-----+++---+-` | ± | ± | N | N | ± | + | ± | ? | ? | ? | N | − | N | ± | 896 | 0 |
| `realised_bigFamilies_cohen_noTree_power` | `-+---++++--+-` | ± | ± | N | Y | ± | + | Y | N | ? | + | ± | − | N | ± | 288 | 0 |
| `realised_bigFamilies_cohen_noTree` | `-----++++--+-` | ± | ± | N | N | ± | + | Y | ? | ? | + | ± | − | N | ± | 576 | 0 |
| `realised_filterMiller_power` | `-+---+-++----` | N | N | N | Y | N | ? | Y | N | ? | ± | ± | ± | N | ± | 48 | 0 |
| `realised_filterMiller` | `-----+-++----` | N | − | N | N | − | ? | Y | ? | ? | ± | ± | ± | N | ± | 288 | 0 |
| `realised_filterMiller_noTree_power` | `-+---+-++--+-` | ? | ± | N | Y | ± | + | Y | N | ? | + | ± | ± | N | ± | 288 | 0 |
| `realised_filterMiller_noTree` | `-----+-++--+-` | ? | ± | N | N | ± | + | Y | ? | ? | + | ± | ± | N | ± | 576 | 0 |
| `realised_qSet_unsplit` | `-----+-+-----` | N | ± | N | N | − | ? | ± | ? | ? | N | N | − | N | ± | 224 | 0 |
| `realised_qSet_unsplit_noSouslin` | `-----+-+---+-` | ? | ± | N | N | ± | + | ± | ? | ? | ? | N | − | N | ± | 896 | 0 |
| `realised_hechler_power` | `-++-+++++----` | N | N | N | Y | N | − | Y | N | N | ± | ± | − | ± | ± | 36 | 0 |
| `realised_hechler` | `--+-+++++----` | N | N | N | N | N | − | Y | − | N | ± | ± | − | ± | ± | 72 | 0 |
| `realised_hechler_noTree` | `--+-+++++--+-` | ± | ± | ± | N | ± | ± | Y | − | N | + | ± | − | ± | ± | 864 | 0 |
| `realised_hechler_qset_tree` | `--+-++++-----` | N | ± | N | N | − | − | ± | − | N | N | N | − | ± | ± | 168 | 0 |
| `realised_hechler_qset_noTree` | `--+-++++---+-` | ± | ± | ± | N | ± | ± | ± | − | N | − | N | − | ± | ± | 1344 | 0 |
| `realised_hechler_noTree_power` | `-++-+++++--+-` | ± | ± | ± | Y | ± | ± | Y | N | N | + | ± | − | ± | ± | 396 | 0 |
| `realised_random_bounding_power` | `-++-++-++----` | N | N | N | Y | N | − | Y | N | N | + | + | − | − | + | 36 | 1 |
| `realised_random_bounding` | `--+-++-++----` | N | N | N | N | N | − | Y | ± | N | + | + | − | − | + | 72 | 1 |
| `realised_random_martin_power` | `-++-++-++--+-` | + | − | − | Y | − | − | Y | N | N | + | + | − | − | ? | 396 | 0 |
| `realised_random_martin` | `--+-++-++--+-` | + | − | − | N | − | − | Y | ± | N | + | + | − | − | ? | 864 | 0 |
| `realised_capture_random_qset` | `--+-++-+-----` | N | ? | N | N | ? | ? | ? | ? | N | N | N | − | ? | ? | 168 | 0 |
| `realised_signed_qset_noTree` | `--+-++-+---+-` | ? | ? | ? | N | ? | ? | ? | ? | N | ? | N | − | ? | − | 1344 | 0 |
| `realised_laver_power` | `-++-++-+++---` | N | N | N | Y | N | − | Y | N | N | ± | ± | − | ± | ± | 36 | 0 |
| `realised_laver` | `--+-++-+++---` | N | N | N | N | N | − | Y | + | N | ± | ± | − | ± | ± | 72 | 0 |
| `realised_laver_noTree_power` | `-++-++-+++-+-` | ? | ± | ± | Y | ± | ± | Y | N | N | + | ± | − | ± | ± | 396 | 0 |
| `realised_laver_noTree` | `--+-++-+++-+-` | ? | ± | ± | N | ± | ± | Y | + | N | + | ± | − | ± | ± | 864 | 0 |
| `realised_qSet_measured` | `--+-++-+-+---` | N | ± | N | N | − | ? | ± | ? | N | N | N | − | − | ± | 168 | 0 |
| `realised_qSet_measured_noSouslin` | `--+-++-+-+-+-` | ? | ± | ± | N | ± | + | ± | ? | N | ? | N | − | − | ± | 1344 | 0 |
| `realised_fsRandom_power` | `-++--++++----` | N | N | N | Y | N | − | Y | N | N | ± | ± | − | N | ± | 24 | 0 |
| `realised_fsRandom` | `--+--++++----` | N | − | N | N | − | − | Y | − | N | ± | ± | − | N | ± | 144 | 0 |
| `realised_noSouslin_narrow` | `--+--++++--+-` | ± | ± | N | N | ± | ± | Y | − | N | + | ± | − | N | ± | 288 | 0 |
| `realised_qset_narrow_tree` | `--+--+++-----` | N | ± | N | N | − | − | ± | − | N | N | N | − | N | ± | 112 | 0 |
| `realised_qset_narrow_noTree` | `--+--+++---+-` | ± | ± | N | N | ± | ± | ± | − | N | ? | N | − | N | ± | 448 | 0 |
| `realised_narrow_noTree_power` | `-++--++++--+-` | ± | ± | N | Y | ± | ± | Y | N | N | + | ± | − | N | ± | 144 | 0 |
| `realised_noSouslin_cohen_power` | `-++--++-+--+-` | N | ± | N | Y | ± | ± | Y | N | N | ± | ± | − | N | ± | 72 | 0 |
| `realised_cohen_power` | `-++--++-+----` | N | N | N | Y | N | − | Y | N | N | ± | ± | − | N | ± | 24 | 1 |
| `realised_cohen` | `--+--++-+----` | N | − | N | N | − | − | Y | ± | N | ± | ± | − | N | ± | 144 | 1 |
| `realised_qset_tree` | `--+--++------` | N | ± | N | N | − | − | ± | ± | N | N | N | − | N | ± | 112 | 0 |
| `realised_qset_noTree` | `--+--++----+-` | N | ± | N | N | ± | ± | ± | ± | N | N | N | − | N | + | 112 | 0 |
| `realised_noSouslin_cohen` | `--+--++-+--+-` | N | ± | N | N | ± | ± | Y | ± | N | ± | ± | − | N | ± | 144 | 1 |
| `realised_random_cohen_power` | `-++--+-++----` | N | N | N | Y | N | − | Y | N | N | ± | ± | − | N | ± | 24 | 0 |
| `realised_random_cohen` | `--+--+-++----` | N | − | N | N | − | − | Y | ± | N | ± | ± | − | N | ± | 144 | 0 |
| `realised_random_keeping_power` | `-++--+-++--+-` | ± | ± | N | Y | ± | ± | Y | N | N | + | ± | − | N | ± | 144 | 0 |
| `realised_random_keeping` | `--+--+-++--+-` | ± | ± | N | N | ± | ± | Y | ± | N | + | ± | − | N | ± | 288 | 0 |
| `realised_qSet_splitting` | `--+--+-+-----` | N | ± | N | N | − | ? | ± | ? | N | N | N | − | N | ± | 112 | 0 |
| `realised_qSet_splitting_noSouslin` | `--+--+-+---+-` | ? | ± | N | N | ± | + | ± | ? | N | ? | N | − | N | ± | 448 | 0 |
| `realised_miller_power` | `-++--+--+----` | N | N | N | Y | N | − | Y | N | N | ± | ± | ± | N | ± | 24 | 1 |
| `realised_miller` | `--+--+--+----` | N | − | N | N | − | − | Y | ± | N | ± | ± | ± | N | ± | 144 | 1 |
| `realised_noPartition_uniformity_power` | `-++----++----` | N | N | N | Y | N | − | Y | N | N | ± | ± | N | N | ± | 12 | 0 |
| `realised_noPartition_uniformity` | `--+----++----` | N | − | N | N | − | − | Y | + | N | ± | ± | N | N | ± | 72 | 0 |
| `realised_qSet_noPartition_uniformity` | `--+----+-----` | N | − | N | N | − | ? | ± | ? | N | N | N | N | N | ± | 56 | 0 |
| `realised_noPartition_uniformity_noTree_power` | `-++----++--+-` | ? | ± | N | Y | ± | ± | Y | N | N | + | ± | N | N | ± | 72 | 0 |
| `realised_noPartition_uniformity_noTree` | `--+----++--+-` | ? | ± | N | N | ± | ± | Y | + | N | + | ± | N | N | ± | 144 | 0 |
| `realised_qSet_noPartition_noSouslin_uniformity` | `--+----+---+-` | ? | ± | N | N | ± | + | ± | ? | N | ? | N | N | N | ± | 224 | 0 |
| `realised_random_power` | `-++----++---+` | N | N | N | Y | N | − | Y | N | N | ± | ± | N | N | ± | 12 | 0 |
| `realised_random` | `--+----++---+` | N | − | N | N | − | − | Y | ± | N | ± | ± | N | N | ± | 72 | 0 |
| `realised_partition_uniformity_noTree_power` | `-++----++--++` | ? | ± | N | Y | ± | ± | Y | N | N | + | ± | N | N | ± | 72 | 0 |
| `realised_partition_uniformity_noTree` | `--+----++--++` | ? | ± | N | N | ± | ± | Y | + | N | + | ± | N | N | ± | 144 | 0 |
| `realised_qSet_partition_uniformity` | `--+----+----+` | N | − | N | N | − | ? | ± | ? | N | N | N | N | N | ± | 56 | 0 |
| `realised_qSet_partition_noSouslin_uniformity` | `--+----+---++` | ? | ± | N | N | ± | + | ± | ? | N | ? | N | N | N | ± | 224 | 0 |
| `realised_miller_noTree_power` | `-++--+--+--+-` | N | ± | N | Y | ± | ± | Y | N | N | ± | ± | ± | N | ± | 72 | 0 |
| `realised_miller_noTree` | `--+--+--+--+-` | N | ± | N | N | ± | ± | Y | + | N | ± | ± | ± | N | ± | 144 | 2 |
| `realised_qSet_coding` | `--+--+-------` | N | − | N | N | − | ? | + | ? | N | N | N | ± | N | ± | 112 | 0 |
| `realised_qSet_coding_noSouslin` | `--+--+-----+-` | N | ± | N | N | ± | + | + | ? | N | N | N | ± | N | ± | 112 | 0 |
| `realised_noPartition_power` | `-++-----+----` | N | N | N | Y | N | − | Y | N | N | ± | ± | N | N | ± | 12 | 2 |
| `realised_noPartition` | `--+-----+----` | N | − | N | N | − | − | Y | + | N | ± | ± | N | N | ± | 72 | 2 |
| `realised_qSet_noPartition` | `--+----------` | N | − | N | N | − | ? | ± | ? | N | N | N | N | N | ± | 56 | 0 |
| `realised_noPartition_noTree_power` | `-++-----+--+-` | N | ± | N | Y | ± | ± | Y | N | N | ± | ± | N | N | ± | 36 | 0 |
| `realised_noPartition_noTree` | `--+-----+--+-` | N | ± | N | N | ± | ± | Y | + | N | ± | ± | N | N | ± | 72 | 1 |
| `realised_qSet_noPartition_noSouslin` | `--+--------+-` | N | ± | N | N | ± | + | ± | ? | N | N | N | N | N | ± | 56 | 0 |
| `realised_sacks_power` | `-++-----+---+` | N | N | N | Y | N | − | Y | N | N | ± | ± | N | N | ± | 12 | 2 |
| `realised_sacks` | `--+-----+---+` | N | − | N | N | − | − | Y | ± | N | ± | ± | N | N | ± | 72 | 2 |
| `realised_qSet_partition` | `--+---------+` | N | − | N | N | − | ? | ± | ? | N | N | N | N | N | ± | 56 | 0 |
| `realised_qSet_partition_noSouslin` | `--+--------++` | N | ± | N | N | ± | + | ± | ? | N | N | N | N | N | ± | 56 | 0 |
| `realised_sacks_noTree_power` | `-++-----+--++` | N | ± | N | Y | ± | ± | Y | N | N | ± | ± | N | N | ± | 36 | 0 |
| `realised_sacks_noTree` | `--+-----+--++` | N | ± | N | N | ± | ± | Y | + | N | ± | ± | N | N | ± | 72 | 1 |

## Complete assignments

Each row gives all signs in a single model. † marks a witness requiring a supercompact cardinal.

The exact signs are in the order BN, X, D, C, Hu, Me, R, M, E, Z, Co, O, Pa.

| Profile | Exact | L | N | K | T | A | B | J | V | I | Hp | F | Mp | Al | Tr | Witness |
|---|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|---|
| `realised_continuumHypothesis_tree` | `+++-----+---+` | − | − | − | + | − | − | + | − | + | − | − | − | − | − | `TopologyByExample.Forcing.exists_gch_tree_ladder_diamond (realised_continuumHypothesis_tree)` |
| `realised_continuumHypothesis_tree` | `+++-----+---+` | − | − | − | + | − | − | + | − | + | + | − | − | − | − | `TopologyByExample.Forcing.VariableLadders.exists_gch_unpredictable` |
| `realised_continuumHypothesis_tree` | `+++-----+---+` | − | − | − | + | − | − | + | − | + | + | + | − | − | − | `TopologyByExample.TrivialAutomorphisms.exists_ctm_diamond` |
| `realised_continuumHypothesis_souslinHypothesis` | `+++-----+--++` | − | − | − | + | − | − | + | − | + | + | + | − | − | − | `TopologyByExample.Forcing.RandomTrees.IdealChains.exists_gch_ranked (realised_continuumHypothesis_souslinHypothesis)` |
| `realised_continuumHypothesis_souslinHypothesis` | `+++-----+--++` | − | + | − | + | + | + | + | − | + | − | − | − | − | − | `TopologyByExample.Forcing.UniverseProfile.exists_gch_ladder_points` |
| `realised_random_bounding_power` | `-++-++-++----` | − | − | − | + | − | − | + | − | − | + | + | − | − | + | `TopologyByExample.RandomAutomorphisms.exists_random_bounding_power_induced (realised_random_bounding_power)` |
| `realised_random_bounding` | `--+-++-++----` | − | − | − | − | − | − | + | + | − | + | + | − | − | + | `TopologyByExample.RandomAutomorphisms.exists_random_bounding_induced (realised_random_bounding)` |
| `realised_cohen_power` | `-++--++-+----` | − | − | − | + | − | − | + | − | − | + | + | − | − | − | `TopologyByExample.Forcing.UniverseProfile.exists_cohen_separation_filtration (realised_cohen_power)` |
| `realised_cohen` | `--+--++-+----` | − | − | − | − | − | − | + | + | − | + | + | − | − | − | `TopologyByExample.Forcing.UniverseProfile.exists_cohen_separation_filtration (realised_cohen)` |
| `realised_noSouslin_cohen` | `--+--++-+--+-` | − | + | − | − | + | + | + | + | − | − | − | − | − | + | `TopologyByExample.Forcing.CompactPoints.exists_cohen_ladder_points (realised_noSouslin_cohen)` |
| `realised_miller_power` | `-++--+--+----` | − | − | − | + | − | − | + | − | − | + | + | + | − | − | `TopologyByExample.Forcing.Capturing.exists_miller_tree_fanGuessing (realised_miller_power)` |
| `realised_miller` | `--+--+--+----` | − | − | − | − | − | − | + | + | − | + | + | + | − | − | `TopologyByExample.Forcing.Capturing.exists_miller_tree_fanGuessing (realised_miller)` |
| `realised_miller_noTree` | `--+--+--+--+-` | − | + | − | − | + | + | + | + | − | − | − | − | − | − | `TopologyByExample.Forcing.CompactPoints.exists_miller_silver_ladder_points (realised_miller_noTree)` |
| `realised_miller_noTree` | `--+--+--+--+-` | − | + | − | − | + | + | + | + | − | − | − | + | − | − | `TopologyByExample.Forcing.CompactPoints.exists_miller_ladder_points (realised_miller_noTree)` |
| `realised_noPartition_power` | `-++-----+----` | − | − | − | + | − | − | + | − | − | − | − | − | − | − | `TopologyByExample.Forcing.FanIteration.exists_promise_ladder_guided (realised_noPartition_power)` |
| `realised_noPartition_power` | `-++-----+----` | − | − | − | + | − | − | + | − | − | + | + | − | − | − | `TopologyByExample.Forcing.FanIteration.exists_noPartition_guided (realised_noPartition_power)` |
| `realised_noPartition` | `--+-----+----` | − | − | − | − | − | − | + | + | − | − | − | − | − | − | `TopologyByExample.Forcing.FanIteration.exists_promise_ladder_guided (realised_noPartition)` |
| `realised_noPartition` | `--+-----+----` | − | − | − | − | − | − | + | + | − | + | + | − | − | − | `TopologyByExample.Forcing.FanIteration.exists_noPartition_guided (realised_noPartition)` |
| `realised_noPartition_noTree` | `--+-----+--+-` | − | + | − | − | + | + | + | + | − | − | − | − | − | − | `TopologyByExample.Forcing.CompactPoints.exists_promise_ladder_points (realised_noPartition_noTree)` |
| `realised_sacks_power` | `-++-----+---+` | − | − | − | + | − | − | + | − | − | − | − | − | − | − | `TopologyByExample.Forcing.FanIteration.exists_sacks_ladder_guided (realised_sacks_power)` |
| `realised_sacks_power` | `-++-----+---+` | − | − | − | + | − | − | + | − | − | + | + | − | − | − | `TopologyByExample.Forcing.Capturing.exists_sacks_tree_fanGuessing (realised_sacks_power)` |
| `realised_sacks` | `--+-----+---+` | − | − | − | − | − | − | + | + | − | − | − | − | − | − | `TopologyByExample.Forcing.FanIteration.exists_sacks_ladder_guided (realised_sacks)` |
| `realised_sacks` | `--+-----+---+` | − | − | − | − | − | − | + | + | − | + | + | − | − | − | `TopologyByExample.Forcing.Capturing.exists_sacks_tree_fanGuessing (realised_sacks)` |
| `realised_sacks_noTree` | `--+-----+--++` | − | + | − | − | + | + | + | + | − | − | − | − | − | − | `TopologyByExample.Forcing.CompactPoints.exists_sacks_ladder_points (realised_sacks_noTree)` |

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
The new forest results were integrated by Codex (OpenAI's AI model) under the direction of
Vinicius de Oliveira Rodrigues.
