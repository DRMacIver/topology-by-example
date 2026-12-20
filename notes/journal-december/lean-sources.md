# Finding the Lean declarations

The [December papers](README.md) list 1,462 declaration references.
The site links 1,386 of them to individual declarations. The remaining
76 are also checked against the compiled library. The tables below
locate their sources. For an unnamed instance, look for the class name
rather than the name that Lean assigns when compiling the file.

## Instances, projections and an additive theorem

| Paper | Source | What to look for |
| --- | --- | --- |
| 74 | [CrossFan](../../lean/TopologyByExample/Spaces/CrossFan.lean) | The `T1Space` instance on the fan |
| 75 | [Plan](../../lean/TopologyByExample/Theorems/CantorTree/Plan.lean) | The fields `meet` and `witness` of `MetricZFC.Plan` |
| 82 | [GapWedge](../../lean/TopologyByExample/Spaces/GapWedge.lean) | `T1Space`, `NormalSpace` and `FrechetUrysohnSpace` on the wedge |
| 86 | [ScatterSpace](../../lean/TopologyByExample/Spaces/ScatterSpace.lean) | `ZeroDimensionalSpace`, `PerfectlyNormalSpace` and `ScatteredSpace` |
| 86 | [ScatterQuotients](../../lean/TopologyByExample/Spaces/ScatterQuotients.lean) | `PerfectlyNormalSpace`, `T2Space` and `ScatteredSpace` on both `Single` and `Double`, and `TotallySeparatedSpace` on `Single` |
| 86 | [ScatteredQuotientExtension](../../lean/TopologyByExample/Theorems/ScatteredQuotientExtension.lean) | `T1Space` on the extension |
| 87 | [Graph](../../lean/TopologyByExample/Theorems/TwistedDisk/Graph.lean), [Fibres](../../lean/TopologyByExample/Theorems/TwistedDisk/Fibres.lean), [Local](../../lean/TopologyByExample/Theorems/TwistedDisk/Local.lean), [Normal](../../lean/TopologyByExample/Theorems/TwistedDisk/Normal.lean) | Respectively compactness, connectedness, local connectedness and perfect normality of `P.Space` |
| 89 | [GammaOperations](../../lean/TopologyByExample/Theorems/GammaOperations.lean) | The `to_additive` attribute on `OmegaGamma.subgroup_closure` produces `OmegaGamma.addSubgroup_closure` |

## Paper 92 and the recurrence proofs

These 54 names belong to the [imported proof projects](../../lean/Farhangi/README.md).
The table gives the final component of each name. The
[manifest](../../journal/00092-glasner/paper.yaml) supplies its namespace.
For the conclusion about characters, start with `no_characters` in
[Result](../../lean/Farhangi/Glasner/Result.lean).

| Source | Declarations |
| --- | --- |
| [Sphere](../../lean/Farhangi/Katznelson/Sphere.lean) | `cyclic_sphere` |
| [Rotation](../../lean/Farhangi/Katznelson/Rotation.lean) | `finite_sphere` |
| [TorusRotation](../../lean/Farhangi/Katznelson/TorusRotation.lean) | `torus_rotations` |
| [FreePhases](../../lean/Farhangi/Katznelson/FreePhases.lean) | `free_phases` |
| [MultipleHits](../../lean/Farhangi/Katznelson/MultipleHits.lean) | `multiple_of_short` |
| [GridApprox](../../lean/Farhangi/Katznelson/GridApprox.lean) | `grid_approx`, `close_grid` |
| [RealWord](../../lean/Farhangi/Katznelson/RealWord.lean) | `real_word` |
| [SimpleTests](../../lean/Farhangi/Katznelson/SimpleTests.lean) | `hit_simple` |
| [Dynamics](../../lean/Farhangi/Katznelson/Dynamics.lean) | `finite_cover` |
| [Quats](../../lean/Farhangi/Katznelson/Quats.lean) | `rot_join`, `rot_add` |
| [Angles](../../lean/Farhangi/Katznelson/Angles.lean) | `flatten_cont`, `flatten_onto`, `flatten_fiber`, `flatten_shift` |
| [Signal](../../lean/Farhangi/Glasner/Signal.lean) | `signal` |
| [Smooth](../../lean/Farhangi/Glasner/Smooth.lean) | `stable_reducer`, `smooth` |
| [Clock](../../lean/Farhangi/Glasner/Clock.lean) | `slow_lift`, `clock` |
| [Join](../../lean/Farhangi/Glasner/Join.lean) | `glue_cont`, `glue_eq`, `glue` |
| [Bridge](../../lean/Farhangi/Glasner/Bridge.lean) | `bridge` |
| [Stages](../../lean/Farhangi/Glasner/Stages.lean) | `sep_pos`, `advance`, `ladder` |
| [Bounds](../../lean/Farhangi/Glasner/Bounds.lean) | `long`, `apart`, `held` |
| [Compact](../../lean/Farhangi/Glasner/Compact.lean) | `closed`, `stable`, `inhabited`, `compactSpace`, `transfer` |
| [Limit](../../lean/Farhangi/Glasner/Limit.lean) | `gap`, `free`, `near` |
| [Convergence](../../lean/Farhangi/Glasner/Convergence.lean) | `map_limit`, `converge` |
| [Aut](../../lean/Farhangi/Glasner/Aut.lean) | `graph_emb`, `graph_closed`, `aut_group`, `aut_complete`, `eval_cont` |
| [Hull](../../lean/Farhangi/Glasner/Hull.lean) | `powers`, `dense_powers`, `hull_polish`, `hull_comm` |
| [Result](../../lean/Farhangi/Glasner/Result.lean) | `glasner`, `simultaneous`, `no_characters`, `act_cont` |

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
