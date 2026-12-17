# Wheel without its hub: current-grid integration

Ready for independent review and integration. The actual generated topology is formalised,
not merely a proposed homeomorphic model. Source checked: Steen–Seebach second edition,
Example 132, printed p. 150. The topology is the punctured closed unit disc with Euclidean
opens and open radial intervals added. The `a < b` restriction is absent from the generator
predicate only because reversed endpoints generate the already-open empty set.

## Files and verification

- `lean/TopologyByExample/Wip/WheelWithoutHub.lean`: 824 lines, complete proofs, no sorry.
- `staging/spaces/wheel-without-hub/`: definition and eight direct value files.
- `lake build TopologyByExample.Wip.WheelWithoutHub`: passes without warnings.
- `remaining wheel-without-hub --format json`: 45/45 current main cells settled; zero
  contradictions, source disagreements or unpredicted cells. Output in
  `work/wheel-without-hub/remaining.json`.
- Real content generator validated a scratch copy with the space added and its intended
  final module path. Generated `ContentCheck.lean` compiled successfully without warnings
  against a scratch canonical-layout build of the wheel module. Logs and generated outputs:
  `work/wheel-without-hub/check/`. Generator `render` used the scratch Lean tree explicitly;
  no generated files were hand edited.

## Mathematical structure

The space is the subtype of complex points with norm in `(0,1]`, with the topology
`generateFrom` Euclidean inverse images plus open radial intervals. Continuous radial
parametrisations and rim inclusion give path connectedness. Normalised direction is continuous.

Complete metrizability is proved by a homeomorphism `graphHomeomorph` onto a closed subset
of complex plane times `RadialMetric`. The second coordinate of `z=r*u` is `(1/r-1)*u`.
The closed equations are `norm z * (norm w+1)=1` and `norm z • w = norm w • z`.
Both continuity directions are proved: at the rim graph depth tends to zero; inside,
open spokes fix direction. Conversely positive rays are open in RadialMetric, so radial
intervals pull back to open sets in the graph. The book's bounded shortest-arc metric is
NOT used as a complete metric (it is incomplete at the missing hub).

Interior level circles are closed discrete. Every rim neighbourhood contains a Euclidean
neighbourhood, which meets a nearby level circle in an infinite set. Thus a compact rim
neighbourhood would contain an infinite compact discrete subset, impossible.

Local path connectedness uses open radial intervals inside and collars over small open
path-connected circle neighbourhoods at the rim. The collar theorem, openness, and basis
property are all proved. The middle level circle supplies the closed discrete continuum
value. The whole set has cardinality continuum by bounds between the open real interval
and the complex plane.

## Integration

Move module to `Spaces/WheelWithoutHub.lean` and update staged index module accordingly.
Promote space, add library root import, space-group entry and Lean README entry; regenerate
checks. No new source disagreement is expected. No shared files have been edited by this parcel.
The eight direct values are functional Hausdorff, cardinality continuum, not countable,
closed discrete continuum, complete metrizability, path connected, locally path connected,
and not weakly locally compact.

## Expanded columns still pending

Staged theory already derives metacompactness, countable metacompactness, fully T4 and a
sigma-locally finite base. Injective path connectedness, local injective path connectedness, biconnectedness and
having a dispersion point still require proofs. This parcel does not claim an expanded
row is complete. Further work will use a separate additional-properties module so this
first delivery stays stable during review.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.

## Additional delivery: complete

`Wip/WheelAdditionalProperties.lean` proves injective path connectedness, local arc
connectedness, failure of biconnectedness and absence of a dispersion point.
The four direct value records are staged beside this handback. Both additional
modules compile without warnings with `lake build
TopologyByExample.Wip.WheelAdditionalProperties`.

`Wip/ArcPathTools.lean` supplies circle injective path connectedness and local arc
connectedness, injectivity of concatenated arcs meeting only at their common
endpoint, an injectively path connected section/fiber theorem, continuous-bijection and image
transfers, and inheritance of local injective path connectedness by open subspaces.

The wheel local arc proof uses injectively path connected radial intervals and collars over
injectively path connected subsets of the rim. The collar proof invokes the section/fiber
theorem with the rim as section and radial intervals as fibers. The openness and
neighborhood basis estimates reuse the same mathematics as the canonical local
path proof.

The module imports `Spaces.WheelWithoutHub`, already canonical. Integrate the
support module under Theorems and the wheel extension under Spaces (or merge
with the canonical wheel), update the one Wip import, add library imports, and
copy the four staged values into the canonical wheel directory. Remaining
expanded values should follow from integrated covering, sigma-base, separation
and cardinality theory; the complete expanded-row closure should be measured
with the inventory tooling after integration.

No shared or canonical files were edited by this extension. Independent
mathematical/prose review and the actual generator check of the additional
values remain for the coordinator before publication.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
