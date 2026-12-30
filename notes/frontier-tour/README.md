# A tour of 100 minimal gaps

Start with the unconditional theory at
[`efc3048a7e`](https://github.com/DRMacIver/topology-by-example/commit/efc3048a7e4aedc474346ac9b23afc6e9fdc6748).
Which combinations of properties can a space have? The numbered notes
record the questions in signed form. A tilde means that the property
fails. Each question links to an implication ruling it out or to a space
realising all its signs.

The tour gives **86 impossibility proofs and 14 examples**. The
questions involve 127 properties. There are 87 triples and 13
quadruples, giving 313 one-sign deletions with 81 distinct spaces
serving as witnesses.

## Three places to start

* [Question 57](10-multiplications.md) asks how connected an H-space
  can be while still having a nonabelian fundamental group at a point
  outside the path component of the unit.
* [Questions 94–95](30-cw-volterra.md) use alternating concentric
  spheres to detect category in a CW-complex. [Question 96](31-finned-direct-sum.md)
  shows how far the first player in the strong Choquet game can get
  even when the complex is Baire.
* [Questions 99–100](33-kc-refinements.md) put a covering theorem
  next to a compact counterexample. Asking for a KC square instead
  of KC makes the difference.

## Guide to the questions

The last column lists the questions answered by examples. All the
others have negative answers.

| Questions | Topic | Examples |
|---|---|---|
| 1–7 | [Compact neighbourhoods and category](01-compact-regions.md) | |
| 8–15 | [Networks, generic points and discrete subspaces](02-generic-points.md) | |
| 16–21 | [Continua and paths under weak separation](03-continua.md) | |
| 22–29 | [Resolvability without closed points](04-resolvability.md) | |
| 30–35 | [Open orbits and specialisation](05-open-orbits.md) | 30 |
| 36–45 | [Local bases in ordered spaces](06-ordered-bases.md) | |
| 46–51 | [Moving points along an interval](07-motions.md) | |
| 52–53 | [Rigid submaximal spaces](08-rigid-stars.md) | 52, 53 |
| 54–56 | [Rigid components and locally finite bases](09-rigid-fences.md) | 54 |
| 57 | [The base point of an H-space](10-multiplications.md) | 57 |
| 58–60 | [Cantor sets in compact spaces](11-cantor-compacta.md) | |
| 61–64 | [Cantor space as an image](12-cech-complete.md) | |
| 65–68 | [Sequences revisiting a compact set](13-sequences.md) | |
| 69 | [Paths through an isolated point](14-anchored-fan.md) | 69 |
| 70–71 | [Homotopy at height one](15-height-one.md) | |
| 72 | [The first time a path hits a level](16-path-values.md) | |
| 73 | [An ordinal threshold in a covering game](17-ordinal-threshold.md) | 73 |
| 74–77 | [Path images in σ-discrete spaces](18-small-paths.md) | |
| 78–79 | [Stars of points in a hyperconnected space](19-single-star.md) | 79 |
| 80 | [Splitting an ordinal corner](20-split-corner.md) | 80 |
| 81 | [A closed Cantor set inside a Cantor set](21-closed-cantor.md) | |
| 82 | [Counting compact sets in a Lindelöf Σ-space](22-lindelof-sigma.md) | |
| 83–84 | [Cantor sets and the Rothberger game](23-cantor-games.md) | 83 |
| 85–86 | [Testing closedness on compact sets](24-compact-tests.md) | 86 |
| 87–88 | [Dispersion sets and cardinality](25-dispersion.md) | |
| 89–90 | [Homeomorphisms with small supports](26-local-motions.md) | |
| 91 | [The size of a space with Lindelöf deleted square](27-deleted-square.md) | 91 |
| 92 | [Countable bases from local pseudometrics](28-metric-charts.md) | |
| 93 | [A Gδ diagonal and a countable network](29-diagonal-networks.md) | |
| 94–95 | [Dense Gδ sets in CW-complexes](30-cw-volterra.md) | |
| 96 | [A game on the even coordinates](31-finned-direct-sum.md) | 96 |
| 97–98 | [Indispensable members of a base](32-indispensable.md) | |
| 99–100 | [KC squares and subparacompactness](33-kc-refinements.md) | 100 |

## How to read the count

Each assignment passes three tests against the same starting evidence.

* It has a Boolean model of the theory.
* None of the screened spaces, existence results or constructions gives a witness.
* Omitting **any** one sign leaves a list with a named witness. This proves
  minimality, since every proper sublist omits at least one sign.

Each assignment still has a Boolean model after forbidding **all
99 other assignments** in the starting theory, including the ones
eventually realised by examples. This prevents counting exclusions
that follow from the others by SAT alone. Each of the 14 examples
has its own space. A mathematical argument may still do several jobs.
For instance, in the
[first stop](01-compact-regions.md) the same nested sets explain a category
conclusion and a statement about countable character.

The [sampler](../../docs/frontier-tour.md) describes the finite scope of
the search for witnesses. The starting screen covered 9,186 spaces and
existence results, 118,709 additional recipes and 39,296 clauses. It
cannot rule out a construction elsewhere in the literature.

## How to reproduce the checks

The [sampler revision](https://github.com/DRMacIver/topology-by-example/commit/0ff98434cdd66f88e4d082069efc887afb98eadc)
contains the original mathematical data and the sampling code. Run the
following from the repository root, with a fresh path for the worktree.
Keep the snapshot for every subsequent check.

```sh
mkdir -p work/tour
git worktree add --detach work/tour/initial-checkout 0ff98434cdd66f88e4d082069efc887afb98eadc
snapshot="$PWD/work/tour/base.json"
(cd work/tour/initial-checkout && uv run python -m topology_by_example.frontier_tour snapshot "$snapshot")
uv run python notes/frontier-tour/audit.py "$snapshot" --expect 100 >work/tour/answers.jsonl
```

The audit checks the whole numbered series and its length. Each line of output gives the
assignment, the answer and the witnesses after each deletion. The
audit matches an excluded assignment exactly to the hypotheses and
negated conclusion of a checked theorem. For an example it requests
each sign from the unconditional verified profile. The separate
[claim checks](../../docs/verification.md) check the proofs themselves.

## Choosing questions

I drew triples with seeds 61172 (18,000 random proposals, proof bias)
and 7177 (50,000, example bias), quadruples with seed 85382 (90,000,
proof bias) and pairs with seed 958 (45,000, mixed). I also considered
weakenings of known implications and related questions suggested by the
arguments. I looked for hypotheses that could be pulled apart, examples
that exploit the difference, and proofs with uses beyond the initial
question. Scores and numbers of affected rows have no part in the draw.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
