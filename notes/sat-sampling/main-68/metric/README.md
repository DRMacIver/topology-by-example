# The 68 main properties on metrizable spaces

The [restricted search](../quadruples/resolutions/search.cnf) has 406 models
with metrizability true. Exactly **383** have examples. The [metric
formula](metric.cnf) describes these 383 assignments, with one variable per
main property in the original order. Its last four clauses require
metrizability and exclude three patterns. The original restrictions concerning
consistency and declared open problems remain in force. The count concerns
distinct assignments, so several nonhomeomorphic spaces can contribute just one.

| Group | Witnessed | Impossible in ZFC |
|---|---:|---:|
| [Previously known](prior.txt) | 109 | 0 |
| [Remaining Polish rows](coverage.csv) | 10 | 0 |
| Other remaining metrizable rows | 264 | 23 |
| Total | 383 | 23 |

The 297 lines after the header of [rows.csv](rows.csv) are numbered from zero
in the original enumeration order. Each [ledger entry](coverage.csv) gives a
named space, a construction on named spaces, or a theorem ruling the row out.
All 297 decisions use ZFC. No further question was set aside.

## Three forbidden patterns

In the metrizable setting the following conjunctions are impossible.
Counts are successive, removing the patterns in order.

| Conjunction | Removed |
|---|---:|
| Locally connected, countable dispersion set, nonseparable, meagre | 15 |
| Locally connected, countable dispersion set, nonseparable, connected | 6 |
| Locally connected, totally path disconnected, σ-compact, of second category, connected, nondiscrete | 2 |

For the first two, a locally connected space with no isolated points has
[every dispersion set dense](../../../../content/theorems/locally-connected-dispersion-no-isolated-implies-separable.md).
Indeed, every nonempty open set contains a nonempty connected open set.
With no isolated points it must contain two points and hence meet the dispersion
set. A meagre space has no isolated points, and neither does a connected
nonseparable metric space.

For the last pattern, the interior of a compact subset would be locally
connected and completely metrizable. Total path disconnectedness forces
such an interior to be discrete. Since a connected nondiscrete metric
space has no isolated points, [each compact subset has empty interior](../../../../content/theorems/locally-connected-metrizable-pathless-no-isolated-implies-nowhere-locally-compact.md).
A countable compact cover would make the space meagre.

## Witnesses

The first ten targets were Polish. For 232 and 233 take the disjoint sum
of a point with the complete rationally branching tree or the countable
metric hedgehog. For 295 and 296 wedge those spaces with the comb instead.
For 239 and 241 wedge the closed topologist's sine curve with the tree or
the real line. For 237 and 238 delete part of a horizontal line in the
[pseudo-arc square](../../../../content/spaces/pseudo-arc-square-deleted-line/index.md),
retaining enough disjoint connected copies to avoid any countable set.
For 240 and 242 make analogous deletions from an
[arcless comb](../../../../content/spaces/deleted-arcless-comb/index.md)
whose countably many teeth admit a common countable dispersion set.

Three closely related examples handle 222–224. The
[sine continuum network](../../../../content/spaces/sine-continuum-network/index.md)
is a countable union of compact connected sets arranged so that every
intermediate subspace between it and the ambient vector space is connected
and locally connected. Adding [one horizontal section](../../../../content/spaces/horizontal-sine-network/index.md)
of a partial Bernstein graph destroys σ-compactness but preserves meagreness.
Adding [the whole graph](../../../../content/spaces/bernstein-sine-network/index.md)
gives a Baire space. Neither addition creates a nonconstant path or destroys
the existence of a countable dispersion set.

## Replay

Run `uv run python notes/sat-sampling/main-68/metric/replay.py` from the
repository root. The [replay](replay.py) independently enumerates the original
metric models, checks the partition into 109 and 297, and reconstructs each
recipe using unconditional catalogue facts and transfer rules. It checks
all 68 signs, verifies the exclusions by SAT, checks each additional clause
against the current theory and verifies that the final DIMACS models
coincide exactly with the witnessed assignments. No cached profiles are needed.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
