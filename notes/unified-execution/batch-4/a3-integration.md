# A3 first construction parcel: integration map

This parcel completes S21 and S22 with their actual inverse-limit models,
including every claim in the directly checked Nadler 2.8, 2.9 and Exercise
2.16 specifications. It does not discharge T09, T10, S23, S24 or Miller.
The solenoid is a compact abelian topological group, translations prove
homogeneity, and every proper nondegenerate subcontinuum is an arc. The
bucket-handle is the full tent-map inverse limit, is indecomposable, and its
proper nondegenerate subcontinua are also proved to be arcs.

## Canonical module map

All declaration namespaces remain unchanged.

| Worker module | Canonical destination | Role |
|---|---|---|
| `Wip.A3InverseContinua` | `Theorems.IndecomposableInverseLimits` | IndecomposableSpace, compact projection determination, injective-projection criterion, indecomposable bonding criterion |
| `Wip.A3BucketHandle` | `Spaces.BucketHandle` | Actual interval tent-map model and indecomposability |
| `Wip.A3DyadicSolenoid` | `Spaces.DyadicSolenoid` | Actual circle-squaring subgroup, topology, indecomposability, translations |
| `Wip.A3Indecomposable` | `Theorems.IndecomposableContinua` | Proper subcontinuum and local-connectedness consequences |
| `Wip.A3Composants` | `Theorems.Composants` | Dense composants, countable compact exhaustion, disjointness, Baire properness and path obstruction |
| `Wip.A3SubcontinuumArcs` | `Theorems.ContinuumArcs` and `Spaces.BucketHandleArcs` | Generic real-line injection criterion separated from the proper-subcontinuum arc proof |
| `Wip.A3SolenoidArcs` | `Spaces.DyadicSolenoidArcs` | Proper-subcontinuum arc proof via a proper circle projection and rotated argument |
| `Wip.A3ModelArcs` | `Spaces.IndecomposableExamples` | Both explicit arc witnesses and the negative connectedness-profile declarations |

The last module imports both stronger arc modules and the shared composant
results. Both canonical space records use it as their single import
endpoint. There is no copy of canonical A2 theory and no change of a pre-existing
carrier. The circle subgroup is definitionally the compatible-sequence subtype;
its explicit compactness, connectedness, metrizability and second-countability
instances bridge that presentation to the generic inverse-limit instances.

`Wip.A3ContentCheck` is a generated scratch check, not a promoted source module.
Keep the ignored saved copy and hash as evidence; regenerate canonical checks
once after integrating the complete batch.

## Content and references

Both space directories and the eleven generic theorem pages are promoted. Each space has eight direct values, and the
real content deduction settles all 57 main properties without contradiction.
The two profiles coincide; neither space is selected on a claim of a new
property signature. Their distinct defining constructions and the source
specifications justify both pages. No book or pi-Base cross-id is asserted.
No new bibliography entry is needed: `nadler-continuum-theory` is canonical.

The coordinator independently checked every proof, reader statement and source
identification before promotion; see `a3-review.md`. No extra source
identification theorem is needed here: the models use the specified maps and
carriers directly. The source's later geometric descriptions and uniqueness
characterization of solenoids are not asserted.

## Remaining obligations

The composant package does not yet prove continuum-many distinct composants,
a planar Cantor-strip model, the Jordan-curve selection lemma, or Miller's CH
recursion. These remain explicit in `research.md` and the retained Miller audit.
The bucket-handle's abstract inverse-limit construction does not itself supply
Miller's required planar region. T09/T10 and S23/S24 retain their full earlier
construction requirements.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
