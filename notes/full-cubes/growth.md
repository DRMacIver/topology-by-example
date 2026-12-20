# Bottom-up growth of full cubes

The largest replayed cubes have dimension **28**. In particular,
[grown28](grown28.json) has both weak infinite dimensionality and torsion
freeness of the fundamental group. There is no proof here of a global maximum.
The bound on the current stock of recipes below tells us when we need new
mathematics to make progress.

## Reproduction

From the repository root with an empty checkpoint path, run

```sh
mkdir -p work
uv run python tools/grow_cubes.py --state work/growth.json --steps 10000 --catalogue-bound
uv run python tools/grow_cubes.py --state work/growth.json --steps 1000
uv run python tools/grow_cubes.py --sum-bounds
for name in grown28 layers19 layers23; do
    uv run python tools/full_cubes.py --replay notes/full-cubes/$name.json
done
```

The second invocation takes **additional** steps. The checkpoint is a local
cache. A change of property order, input profiles, available constructions,
theory, deferrals or sampling budget causes a fresh search. Replay published
certificates from the original claims independently of this cache.

### Search invariant

1. Begin with the empty cube. Replay the existing certificates and use their
   projections on demand. Construct all singletons and pairs before branching.
   A property whose negative sign is ruled out in a certified consistency
   regime cannot even give a singleton full in ZFC.
2. For a validated set $C$, remove from $E(C)$ each property $p$ for which
   $C \cup \{p\}$ contains the support of a known forbidden row. Keep the
   entire signed row and the applicable assumptions for learned obstructions.
   The clause sets under different extra assumptions are tested separately.
3. Try one extension. A single sum certificate or a projection of a replayed
   cube proves every deletion by restriction. Otherwise demand every immediate
   deletion recursively before testing the new assignments. Suspend a branch
   at the first unresolved face. Store its dependency and keep its siblings.
4. Try direct examples and then sums separately for each assignment. One
   summand may supply several changes. Each unchanged coordinate must be
   neutral on every summand. A marked sum needs an admissible neutral marker
   and the changed signs distinguish its connected suppliers from the marker.
   The compact-open group coordinate uses the same clopen restrictions as
   the replay checker.
5. Try the constant patterns, one-bit changes, complements and a reproducible
   random sample. Enumerate the remaining patterns through `--limit` (default
   10). A successful sample in higher dimensions leaves a pending obligation.
   Missing constructions trigger a search for a smaller signed obstruction.
   If that fails, record the actual missing assignments.
6. The depth-first stack partitions extensions by the first selected property.
   At a prefix with $t$ remaining candidates, $|C|+t$ bounds the dimension.
   Partition candidates into classes of pairwise conflicts to count at most
   one addition per class. Discard a whole branch only when its bound cannot
   improve the incumbent or when a forbidden support is present.

The report includes untried and suspended branches in `rigorous_upper`.
A reviewed list of signed rows with a nonempty reason for each
(`--defer`, JSON objects with `row` and `reason`) can additionally remove
branches from `working_upper`. No deferrals are supplied by default.
An unanswered search query has no mathematical force. Rank the unresolved
faces by the number of live branches waiting on them. Prove obstructions as
soon as possible and feed them into the theory. For positive results first
check informally that the proposed examples cover a full face, then verify
the new inputs and replay. Use `--first` to explore another order without
restricting the universe. The `--within` option changes the universe itself.

## What the finite bounds mean

For a fixed pool of summands, write the conjunction coordinates with true
neutral and the disjunction coordinates with false neutral. In a sum the
set of changes is the union of the changes in the summands. To realise a
singleton change one needs some summand that makes this change while
keeping all other selected coordinates neutral. A missing sign cannot
serve as evidence. Conversely a neutral base and a supplier for each
singleton suffice, subject to the marker and group conditions.

`Pool.grow` extends the current set by one coordinate at a time, retaining
all possible suppliers in bit sets. It starts with greedy walks and exchanges.
It checks pairs and only then triples whose pairs work. When a witness set
becomes empty, shrink the failed intersection to a smaller set of coordinates.
Use these conflicts in a SAT decision asking whether the remaining children
can still beat the incumbent. Only a negative answer prunes. Search never
uses a model to choose a large set of coordinates.

* `--sum-bounds` uses the expanded supplier list in `cube_recipes.suppliers`
  with full sign closure plus the repeatable product of the discrete naturals
  and the real line. Give a neutral base for free, ignore clopen restrictions
  and include the compact-open coordinate. The optimum of this relaxation is
  27. A homeomorphism fixed point marker adds at most one. For the separate
  group-marker method allow a free switch on each group property and require
  all selected positive group signs on each connected supplier. The relaxed
  optimum is 26.
* `--catalogue-bound` also considers the extra products, sums and nested
  extension in `tools/grow_cubes.py`. It works with the actual indexed signs.
  A proof by projection has size bounded by the largest seed. For a cube
  outside the sum coordinates and the marker, every assignment needs a direct
  recipe, so $2^k$ cannot exceed the number of direct inputs. Otherwise
  forget the marker, include the direct profiles as potential summands, and
  allow all the pools to mix freely. Even a different construction for each
  row must pass the singleton test in this larger pool. Add at most one for
  the marker. This argument applies even with unlimited enumeration.
  The maximum across these cases is 28.

Both bounds are specific to their inputs and rules. Adding a theorem,
a supplier or a new way of combining spaces can change them.

## First run over 312 properties

Of 48,516 pairs, 39,862 have witnesses, 8,526 are excluded and 128
are unresolved. After 10,000 child attempts there are 25 untried prefixes.
The coarse bound from the remaining branches is 81 with or without
deferrals. The mixed catalogue bound uses 225 columns and 33,065 distinct
signatures in its relaxation. The direct-input count alone gives at most
15 dimensions outside the sum and marker coordinates.

The most frequent obstruction to progress at that checkpoint was a missing
construction, with 308 branches waiting for a compactly generated space
that is simultaneously countable-dimensional, pseudoradial and contains
a copy of $\beta\mathbb N$. The next was a non-Lindelöf subparacompact
weakly locally compact space with finitely generated integral homology
(178 branches). These counts depend on the branch order and the stock
of constructions.

## Following the missing faces

The positive signs of containing a copy of $\beta\mathbb N$, pseudoradiality
and countable dimensionality were missing together. All three pairs and
the other seven assignments had witnesses. The
[radial layers construction](../../content/spaces/radial-layers/index.md)
embeds any zero-dimensional space in a countable-dimensional pseudoradial
space. Applying it to $\beta\mathbb N$ fills that gap. The construction also
allows $T_0$ and quasi-sobriety. Transport through the closed extension gives
a [19-cube](layers19.json) including local connectedness and these two
separation properties. An additional open extension gives a different
[23-cube](layers23.json) on the original triple. These are alternative
projections, with different sets of coordinates.

```sh
uv run python tools/full_cubes.py --grow --expanded --marked \
    --require contains-beta-nat pseudoradial countable-dimensional t0 quasi-sober locally-connected
uv run python tools/full_cubes.py --grow --expanded --marked \
    --require contains-beta-nat pseudoradial countable-dimensional \
    --supplier 'open-extension(closed-extension(radial-layers))'
uv run python tools/full_cubes.py --grow --expanded --marked --restarts 8 --swaps 60 \
    --require compact-open-homeo-group --repeat 'product(discrete-naturals,real-line)'
```

In another branch, finitely generated integral homology gives finitely
many path components. In a weakly locally compact para-Lindelöf space,
refine a cover by interiors of compact neighbourhoods to a locally
countable open cover. Each member meets at most countably many other
members, by compactness of its enclosing neighbourhood. Finite chains
from a single member suffice on each path component. This gives a
countable subcover, and enlarging back to the compact neighbourhoods
gives $\sigma$-compactness. The
[Lean results](../../lean/TopologyByExample/Theorems/ParaLindelofComponents.lean)
also give Lindelöfness under strong paracompactness or under core compactness
and para-Lindelöfness. Replacing para-Lindelöfness by meta-Lindelöfness
requires a separate argument.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
