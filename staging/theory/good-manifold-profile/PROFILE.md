# Conditional Good manifold profile

Historical profile parcel, now integrated. Current module paths are recorded in
`notes/study-automation/batch-5/good-promotion-map.json`; the actual construction
and final verification are recorded in `integration-3.json` beside it.

This parcel proves consequences of actual `StageData D`, an origin topology
`OriginProfile G S`, and `SurfaceControl D P`. It does not construct these data,
assert the existence of the surface, publish a new space, or count study gains.

The implementation is `TopologyByExample.Spaces.GoodManifoldPart04`. Its two
declarations are in the namespace `TopologyByExample.GoodManifold.SurfaceControl`:

- `study_facts H` gives the six direct facts below.
- `study_profile H` gives the first 28 property expressions of
  `content/slices/connectedness-separation-covering.md` in order.

Both take the actual surface control `H` as an explicit argument. The club
guessing sequence and stationary partition are parameters, not new axioms.

## Minimal direct facts

| Property | Value | Existing proof used |
| --- | --- | --- |
| Hausdorff | true | `StageData.local_properties`, from coherent open plane stages |
| Normal | true | `SurfaceControl.normalSpace` |
| Completely normal | false | `OriginStageData.not_completelyNormalSpace` |
| Injectively path connected | true | the `StageData.Space` instance, joining points within one plane stage |
| Locally injectively path connected | true | the `StageData.Space` instance, using open plane charts |
| Countably metacompact | false | `OriginStageData.not_countablyMetacompactSpace` |

These six are inclusion-minimal for coverage of all 28 coordinates under the
current verified canonical implication clauses: omitting any one leaves at
least one coordinate unresolved. This is a statement about the recorded
deduction rules, not a claim of logical independence or global minimum size.
No additional countable-chain-condition fact is needed.

## Complete profile

The surface is T₀, T₁, Hausdorff, Urysohn, functionally Hausdorff, regular,
completely regular, and normal. It is not completely normal or perfectly normal.
It is connected, path connected, injectively path connected, locally connected, locally path
connected, and locally injectively path connected. It is not biconnected, has no dispersion
point, and is not strongly connected. It is not totally path disconnected,
totally disconnected, totally separated, zero-dimensional, scattered, discrete,
metrizable, completely metrizable, or countably metacompact.

The proof uses the existing general theorems. Normality and Hausdorffness give
the remaining positive separation properties. Failure of complete normality
excludes a singleton space. Injective path connectedness then excludes biconnectedness,
scatteredness, and total path disconnectedness. Dispersion points imply
biconnectedness. Strong connectedness together with functional Hausdorffness
would force a singleton. Connected zero-dimensional spaces are indiscrete,
which in a Hausdorff space also forces a singleton. The remaining negative
properties follow by their existing implications.

## Validation and integration

`check_profile.py` reads the six direct facts, computes their closure and checks
inclusion minimality. The catalogue verifier checks the two conjunctions against
the compiled `study_facts` and `study_profile` theorems with explicit parameters
`D`, `P` and `H`. The script writes only a JSON report.

After existence is proved, the integrator should add only these six direct
values to the actual surface. The other 22 values are obtained by existing
canonical deduction and must not be stored as direct values. No new deduction
clause is needed. The closed-subspace theorem record factors a general argument
from the countable-metacompactness proof and cites its existing declaration.
The existing staged source claims remain unchanged until the construction has
been completed.

The exact profile, deduction paths, minimality checks, input fingerprints,
endpoint validation, and independent review are recorded in `HANDOFF.json`.

This note and the accompanying implementation were written by Codex (OpenAI's
AI model) working under the direction of David R. MacIver, who reviews them and
is responsible for them.
