# Partition topologies on all 312 properties

A partition topology consists of all unions of blocks of a partition.
The empty partition is allowed. Every complete assignment with
[partition-topology](../../content/properties/partition-topology.md)
true is decided, counting independence relative to a measurable cardinal
as a resolution. The 1,327 candidates at the
[starting revision](#replay) split as follows.

| Blocks | Impossible in ZFC | ZFC example | Independent using the consistency registry | Requires a measurable cardinal | Total |
|---|---:|---:|---:|---:|---:|
| Finitely many | 0 | 35 | 32 | 8 | 75 |
| Infinitely many, all of equal size | 0 | 15 | 30 | 7 | 52 |
| Infinitely many, of different sizes | 627 | 162 | 319 | 92 | 1,200 |
| **Total** | **627** | **212** | **381** | **107** | **1,327** |

Of the 700 surviving profiles, 488 have opposite outcomes in two
set-theoretic contexts. In 94 cases existence is equivalent to the
existence of a measurable cardinal. In another 13 it is equivalent
to the conjunction of a measurable cardinal and failure of CH.
These are relative conclusions. Neither positive large-cardinal
assumption is treated as a consistency result relative to ZFC alone.

## Lookup

Run the following from the repository root. With no arguments the
[lookup](classify.py) reports all counts. Give any number of signed
property identifiers to restrict the search. With `--all` it also gives
a decision and a construction or exclusion for every matching key.
Use `--show` to see the full assignments. The keys use the
[Artinian convention](../artinian/README.md#reproduction).

```sh
uv run python -m notes.partitions.classify
uv run python -m notes.partitions.classify '~below-measurable' '~countable-extent' \
    '~closed-discrete-continuum' --all
uv run python -m notes.partitions.classify locally-injectively-path-connected \
    '~finitely-many-orbits' cardinality-2-to-c --all
```

For a single assignment use `--key` with its 78 hexadecimal digits.
A profile outside the frozen search already violates the initial theory
or has the wrong ambient property. A refutation names the first new law
it violates. A surviving key gives a guard, sufficient assumptions,
a contrary context when applicable and the parameters for a witness.
For a finite number of blocks the witness key refers directly to the
[Artinian lookup and construction archive](../artinian/README.md#looking-up-a-profile).

## Exclusions

The [starting formula](baseline.cnf) consists of necessary conditions.
The following implications apply in order. The counts omit earlier
exclusions, so each eliminated key is counted once.

| Hypothesis in a partition space | Consequence | Removed |
|---|---|---:|
| Every homeomorphism has finite order | [Finitely many open sets](../../content/theorems/partition-torsion-finite-opens.md) | 173 |
| The homeomorphism group is abelian | [Finitely many open sets](../../content/theorems/partition-abelian-finite-opens.md) | 31 |
| Every homeomorphism has a fixed point | [Limit point compactness](../../content/theorems/partition-fixed-limit-point-compact.md) | 340 |
| There is a countable dispersion set | [Local countability](../../content/theorems/partition-dispersion-locally-countable.md) | 48 |
| In addition the space has size at least $c$ | [A closed discrete subset of size at least $c$](../../content/theorems/partition-dispersion-closed-discrete.md) | 20 |
| Local injective path connectedness and size at most $c$ | [Finitely many orbits](../../content/theorems/partition-local-paths-finite-orbits.md) | 15 |

Here $c=2^{\aleph_0}$ and $P=2^c$. Under GCH the
[orbit bound extends to size $P$](../../content/theorems/partition-local-paths-finite-orbits-gch.md).
This conditional law is used only for the negative side of an independence result.

## Constructions

With finitely many blocks the space is Artinian. With infinitely
many blocks one can remove a sequence of blocks one at a time to get
a strictly descending sequence of open sets. The first case is exactly
the 75 keys in the [Artinian classification](../artinian/README.md)
with the partition property. The two exceptional Artinian cardinal
conditions do not occur here.

For an infinite number of blocks there are four recipes.

| Lean theorem in `TopologyByExample.PartitionModels` | Blocks | Profiles |
|---|---|---:|
| [uniform_blocks](../../lean/TopologyByExample/Theorems/PartitionUniform.lean) | $d$ blocks of one positive size $a$ | 52 |
| [without_paths](../../lean/TopologyByExample/Theorems/PartitionPatterns.lean) | Sizes $2$ and $x$, adding every finite size above one if infinitely many orbits are required | 430 |
| [few_with_paths](../../lean/TopologyByExample/Theorems/PartitionPatterns.lean) | Nonsingleton sizes $c$ and $k$ | 79 |
| [many_with_paths](../../lean/TopologyByExample/Theorems/PartitionPatterns.lean) | Size $k$ and infinitely many distinct sizes in $[c,k]$ | 64 |

The [equal-block construction](../../content/theorems/partition-equal-blocks.md)
has total cardinality $k=\max(d,a)$. The other three use
[repeated blocks](../../content/theorems/partition-mixed-blocks.md).
Take $s$ singleton blocks and $b$ copies of each indicated nonsingleton
size, with $b$ infinite. Then $d=\max(s,b)$ is the number of blocks.
Choose $x=3,\aleph_0$ or $k$ to prescribe local finiteness, local
countability without local finiteness, or failure of local countability.
The total size is $k$ since either $d=k$ or a block has size $k$.
When $k=c$ and all nonsingleton blocks have size $c$, a mixed space
requires $s>0$.

The number of singleton blocks controls the fixed-point and accumulation
point tests. The number and sizes of the remaining blocks determine
countable dispersion. Orbits correspond to distinct sizes. The
[construction fields](../../lean/TopologyByExample/Theorems/PartitionModels.lean)
state these tests and the base and local properties. In particular,
infinite multiplicity of each nonsingleton size is a choice of convenient
representative. The tests do not require every partition to have this form.

## Cardinal conditions

The following are necessary and sufficient for the corresponding
surviving keys. The lookup uses the guard names in the table.
A suffix `+~ch` imposes the additional requirement $\aleph_1<c$.

| Guard | Condition | Profiles |
|---|---|---:|
| `zfc` | None | 212 |
| `ch` | $c=\aleph_1$ | 61 |
| `~ch` | $\aleph_1<c$ | 145 |
| `continuum-above-aleph-two` | $\aleph_2<c$ | 52 |
| `gap_c_power` | $c^+<P$ | 80 |
| `gap_c_power+~ch` | $c^+<P$ and $\aleph_1<c$ | 11 |
| `room_gap` | Some $c<k<P$ has infinitely many cardinals in $[c,k]$ | 14 |
| `room_gap+~ch` | The same, with $\aleph_1<c$ | 2 |
| `room_power` | Infinitely many cardinals in $[c,P]$ | 14 |
| `room_power+~ch` | The same, with $\aleph_1<c$ | 2 |
| `~no-measurable-cardinals` | A measurable cardinal exists | 94 |
| `~no-measurable-cardinals+~ch` | A measurable cardinal exists and $\aleph_1<c$ | 13 |

The size comparisons distinguish $k=\aleph_0$, $k=\aleph_1=c$,
$k=\aleph_1<c$, $\aleph_1<k<c$, $\aleph_1<k=c$, $c<k<P$,
$k=P$, and the two possibilities above $P$ according to
[measurability](../../content/properties/below-measurable.md).
For the first open interval take $k=\aleph_2$. For the second,
$c^+$ suffices unless infinitely many large block sizes are required.
An additional failure of CH is necessary if the singleton count
is uncountable but below $c$, or if equal nonsingleton blocks are
uncountable and too small for injective paths. Choose $\aleph_1$
for the relevant size. The replay checks the CH exclusion independently.

Local injective paths with infinitely many orbits
[require infinitely many sizes in $[c,k]$](../../lean/TopologyByExample/Theorems/PartitionPathOrbits.lean).
Conversely the fourth recipe uses any such sequence. To obtain a
recorded positive context for both intervals use $c<\aleph_\omega\le P$,
with failure of CH as needed. These combinations are in the
[consistency registry](../../content/consistency.yaml). The finite
alephs from $c$ upwards supply the sequence, and König's theorem gives
$\aleph_\omega<P$ since $\operatorname{cf}(P)>c$. Thus the lookup uses
$k=\aleph_\omega$ for infinite orbits with local injective paths
inside the gap in this sufficient context. Other constructions in the
gap use $c^+$. GCH
gives the opposite conclusion in both cases.

For $k>P$ below all measurable cardinals, take a countable product
of sets whose sizes are obtained by iterating the power set operation
from $c$. This gives the bound called `exists_room` in the lookup.
It dominates all the terms, while closure under power sets and
countable products keeps it below every measurable cardinal.
Consequently any measurable cardinal also has room for the sequence.
See the [cardinal constructions](../../lean/TopologyByExample/Theorems/PartitionLarge.lean).
The negative context for the last two guards is
[absence of measurable cardinals](../../content/axioms/no-measurable-cardinals.md).

## Replay

The starting revision is `68f154300d59751907cbba19dcd60e58b533097d`.
The baseline is its unconditional theory restricted to partition spaces.
To reproduce it, apply `irredundant_prefix` to the ZFC clauses of
`extract_theory_cnf`, enumerate the partition models, record their 111
common literals as units in property order, simplify the clauses by those
units and apply the same redundancy filter again. Each line is a
disjunction of signed property identifiers. The resulting 645 nonunit
clauses and the units have exactly the original 1,327 models.

After building the Lean library run

```sh
uv run python -m topology_by_example.catalogue
uv run python -m notes.partitions.classify --proofs
uv run pytest tests/test_partition_profiles.py
```

The catalogue checks the original implications. The
[interface checks](proofs.py) match the four existence theorems and
their profile fields to the property expressions. The lookup enumerates
the baseline and applies the six named laws. It independently enumerates
the current unconditional theory on the 312 coordinates of the baseline
and requires equality of the resulting sets. The baseline is frozen and
need not be regenerated. Laws added later cannot remove a surviving key,
which has a space in some consistent context or under a measurable
cardinal, and properties added later are projected away. The replay
fails if a law it uses is weakened or one of the 312 properties is
renamed or removed. For each of the 625 infinite-block keys
it consumes the unique matching signature of construction tests exactly
once. Thus those tests force every remaining bit by the unconditional
implications. For the 75 finite-block keys it checks membership and
the cardinal guard in the existing Artinian classification. It checks
the recorded positive contexts for consistency coverage and each
negative context for a violated implication. The
[tests](../../tests/test_partition_profiles.py) additionally reproduce
all 700 surviving keys with the Rust projector.

Lean proves the implications, the four existence theorems with their
property tests, and the cardinal bounds named above. As in the
[verification guide](../../docs/verification.md), the Boolean
calculations, the choice of parameters and the comparisons between their
sizes run outside Lean. No single Lean theorem states the counts or the
table of cardinal conditions. The consistency of the positive contexts
rests on the references cited in the registry. The lookup
does not register a new space record for each key. The generic row
engine uses the new implications, while the exhaustive witness decisions
are available through this lookup.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
