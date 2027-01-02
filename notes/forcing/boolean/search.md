# Searching for forcing constructions

The [thirteen-property classification](../universe-combinations.md) specifies which profiles occur.
For a construction from a given ground, the next question is which forcing to use and what must
survive until the next step. The [constructor index](../../../lean/TopologyByExample/Forcing/UniverseSpectrum/Search/Constructors.lean)
keeps the intermediate hypotheses. A path through it comes with a proof of `CTM.Builds`: over every
countable transitive model of ZFC which satisfies the hypotheses of the ground, there is a recipe of
successive strict forcing extensions, of a fixed finite length, which works for every choice of generics.

## A reconstruction

Run these commands from `lean/`.

```sh
lake build TopologyByExample.Forcing.UniverseSpectrum.Search.Coverage \
  TopologyByExample.Forcing.UniverseSpectrum.Search.Signed \
  TopologyByExample.Forcing.UniverseSpectrum.Search.Named
lake env lean --run ../tools/forcing_search.lean --summary
lake env lean --run ../tools/forcing_search.lean --without preserving_cohen \
  '~BN' '~X' D '~C' '~Hu' Me '~R' M E '~Z' '~Co' '~O' '~Pa'
```

The second query asks for the profile usually obtained by random forcing over Cohen reals,
with a binary Souslin tree and $2^{\aleph_1}=\mathfrak c$. The Cohen constructor is unavailable.
One answer uses the following four steps.

1. `builds_powerBase` adds $\aleph_3$ subsets of $\omega_1$. It gives CH and diamond,
   with $2^{\aleph_1}>\aleph_2$.
2. `preserving_fsRandom` iterates random forcing with finite support. It keeps a tree,
   makes $\mathfrak c=\aleph_2$, keeps $\mathfrak b=\aleph_1$ and gives
   $\operatorname{cov}(\mathcal M)>\aleph_1$.
3. `next_random` adds $\aleph_2$ random reals. The previous covering inequality is a
   hypothesis here. The result has small covering and the previous bounding sign.
4. `Holds.collapse` changes the power sign while preserving the other twelve.

[Random](../../../lean/TopologyByExample/Forcing/UniverseSpectrum/Search/Random.lean) checks a
smaller search, independent of the classification table. Its three possible inputs to the last
random step are Cohen, iterated random and Hechler. With the Cohen constructor hidden, three
constructors give no result and four give exactly the path above. `reconstructed` proves that every
common ground admits a uniform strict recipe with the requested endpoint for every choice of
generics. The full index also finds a route through Canjar stages.

## Queries and grounds

Use the codes in [universe-properties.yaml](../universe-properties.yaml), putting `~` before a
negative sign. Each printed row gives the entire exact profile followed by a path. Multiple
paths can give the same row.

Every ground is a countable transitive model of ZFC with the following further hypotheses.

| Ground | What is available before the first step |
| --- | --- |
| `common` | GCH and a binary Souslin tree |
| `power` | CH, diamond and $2^{\aleph_1}>\aleph_2$ |
| `prepared` | GCH and a binary Souslin tree, with a smaller transitive model of CH having the same $\aleph_1$, its reals as labels and $\aleph_1$ reals escaping its codes, as after a Cohen preparation |
| `diamond` | GCH and diamond, hence also the common ground hypothesis |

```sh
lake env lean --run ../tools/forcing_search.lean --ground power --via preserving_hechler --match random --details
lake env lean --run ../tools/forcing_search.lean --ground prepared O --json
lake env lean --run ../tools/forcing_search.lean --list
```

`--via` requires a named constructor. `--without` removes it wherever the index would use it.
This operates on registrations. It does not inspect the proofs of other constructors for
dependencies. `--match` searches the descriptions of the ground, witnesses, preservation and
limits and the declaration names, ignoring case. `--details` gives the hypotheses of each
step and any recorded dense sets, size bounds or symmetries. Each reference concerns the
indicated forcing. For example, homogeneity of a Cohen step makes no assertion about the
symmetries of a whole iteration containing it. The types of the edges and the proof of
`CTM.Builds` certify the composition. The descriptions and declaration names point to
the proofs to inspect when adapting a step.

`--depth` counts registered constructors. Some are themselves finite recipes. A continuation
uses the actual intermediate extension. For example, the coding steps after `prepare_cohen`
consume its old labels. After a step raising the continuum, the collapse needs both the
profile and the extra cardinal equality retained at that vertex.

The command returns status 0 for a match, 1 for an empty search and 2 for an invalid
query. Lean itself also returns 1 if it cannot load the modules, for example before the build above.
In that case there is an error message. Each JSON line contains a profile, the additional signs, and the complete sequence
of constructor records with their Lean declaration names.

[Coverage](../../../lean/TopologyByExample/Forcing/UniverseSpectrum/Search/Coverage.lean)
proves that with the default depth four and the unrestricted common ground index a partial
query for the thirteen signs returns exactly the realised profiles satisfying it. In particular
all 101 are found. An empty search with restricted constructors, different initial hypotheses
or a smaller depth carries no such impossibility conclusion.

## Keep the additional predicates together

[Signed](../../../lean/TopologyByExample/Forcing/UniverseSpectrum/Search/Signed.lean)
indexes the twenty entries of
[`Signed.requests`](../../../lean/TopologyByExample/Forcing/UniverseSpectrum/Joint/Requests.lean).
A projection check compares the actual target propositions in order. With `--joint` the search
uses these entries over the diamond ground. Asking for an additional predicate also selects
this mode. `--help` lists the predicate names.

```sh
lake env lean --run ../tools/forcing_search.lean --joint Co SplittingColumnsIn \
  ExistsSigmaCentredNSVTowerIn '~ContinuumEqAleph2In'
lake env lean --run ../tools/forcing_search.lean Co NontrivialAutomorphismIn SplittingColumnsIn
```

The first query finds `builds_martin_columns_nsv`. The second gives no path. There are
Martin profiles with the automorphism and Martin profiles with the columns, but the
index contains no joint certificate for those two predicates. Missing signs are unknown.
[Additional](../../../lean/TopologyByExample/Forcing/UniverseSpectrum/Search/Additional.lean)
interprets the predicates and proves that a returned construction satisfies the full target
together with all requested facts on the same endpoint.

## One order and one generic

When names have already been chosen for a forcing $P$ over a fixed ground, the relevant test
is in [Named](../../../lean/TopologyByExample/Forcing/UniverseSpectrum/Search/Named.lean).
For a profile $v$ and a list $R$ of signed requests on names, form

$$v.\operatorname{value}(P)\wedge\operatorname{Joint.value}(R).$$

By `possible_iff`, this meet is nonzero exactly when a single generic gives that profile and
all of the requested answers. For a splitting order it is also equivalent to a strict recipe
retaining the original generic. This is a mathematical test in the Boolean completion. The
command line enumerates the available proved constructions.

If $P$ is densely homogeneous, any known nonzero profile has value one. Thus `prune_iff`
allows us to keep just that profile before testing the named requests. In
[Cohen forcing](../../../lean/TopologyByExample/Forcing/Cohen/Homogeneity.lean) the transposition
of the values of two conditions at each coordinate is an involutive automorphism coded in the
ground. This gives the symmetry needed in `prune_preparation` for the Cohen preparation.
The named requests still require a joint meet. The theorem `cohen_named_collision`
gives two positive requests with the very same profile which separately succeed and jointly fail.

For a comparison of the named models against other hypotheses and open problems, see the
[discovery engine](../discovery-engine.md).

Written by Codex (OpenAI's AI model) under the direction of Vinicius de Oliveira Rodrigues.
