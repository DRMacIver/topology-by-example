# Next study parcel: Miller's remaining separator bridge

**Support checkpoint:** the actual local-curve/fresh-point stage extension and
the Baire-section/non-completeness parcel are now proved and independently
reviewed; see [the checkpoint](miller-support.md). The global connected-separator
criterion and final CH recursion remain outstanding. There is no new study
resolution. The original assessment below is retained as its dispatch brief.


Read-only assessment, 2 December 2026. Recommend resuming **one bounded Miller
separator/fresh-point parcel**, with the CH construction as its subsequent
client. The inspected opportunity report still records **479 checked resolutions
and 598 remaining**. This assessment adds no resolution.

## Exact targets and priority

| Study pattern | Missing result | Recommended disposition |
|---|---|---|
| `1111111111100000100100000101` | A nontrivial metrizable biconnected space with no dispersion point, not completely metrizable | Resume the source-backed Miller construction under the existing CH assumption. One direct conditional row is the intended endpoint; propagation gains are unmeasured. |
| `1111111111100000100100000111` | The same requirements, with complete metrizability | Keep as an unresolved target. Miller does not supply it. No bounded construction supported by the inspected sources is ready to dispatch. |

The metric stratum has 33 candidates and 31 checked witnesses; the complete
metric stratum has 16 and 15. The two rows differ only at complete metrizability.
Existing biconnected Hausdorff obstructions supply total path disconnectedness
and rule out local connectedness for a nontrivial example. Metric separation
and the existing implication theory supply the other study coordinates once
the actual construction and its non-completeness are established.

The report has **zero compatible missing-fact recipes** and zero one-fact row
gains. Its leading combination, regular + not completely regular + locally
connected, touches 70 unresolved rows, but that number is neither a theorem
nor a construction payoff. The biconnected/no-dispersion combinations touch
63 and 35 rows; a Miller witness does not settle all of them. No immediate
transfer-record repair is supported by this report.

## What already exists

There are **25 retained `Wip/A3Miller*.lean` modules**, not merely an abstract
construction interface. The older notebook's final paragraph understates them.

* `A3MillerPlaneContinuum`: `MillerPlane.carrierHomeomorph` identifies the actual
  planar carrier with the bucket handle; `isConnected_carrier` and
  `indecomposable_carrier` are proved. The literal Cantor strip is retained.
* `A3MillerAvoidingCurves` and `A3MillerGraphCircles`: actual compact graph
  separators, countable avoidance, two-point fibres, and a circle embedding.
  `A3MillerCurveTraces.isNowhereDense_curve_projection` supplies the relevant
  projection obstruction for a closed set avoiding the dense trace.
* `A3MillerVerticalFibres`: `vertical_fibre_saturated` and
  `isOpen_verticalStrip`. `A3MillerComposantProjections` proves meagre projected
  composants and `exists_vertical_fibre_avoiding_composants`.
* `A3MillerWideConnected` converts countable composant intersections to wide
  connectedness and proves absence of dispersion points. `A3MillerBoundaries`
  proves the property-B obstruction and `biconnected_no_dispersion`.

Historical build/lint/review evidence is retained for the main parcels. The
later successful composant-projections build supersedes an earlier failed
vertical-fibres log. Current hashes are recorded in `work/study-next-targets/miller-inputs.json`; this
review ran no Lean check and grants no new build evidence.

## Bounded next implementation parcel

Target the **stage-level geometric extension**, not another general continuum
framework or an assumed final-space profile. Limit the parcel to three linked
obligations:

1. Instantiate the existing graph-curve machinery on a nonempty compact clopen
   Cantor window. Prove that the resulting curve separates the actual carrier
   K, retains the dense prescribed trace, and meets continuum many fibres.
   Plane separation alone does not establish separation of K.
2. Prove the missing connected-separator criterion needed to infer connectedness
   of the selected subset of K. Existing `BernsteinPlane.exists_closed_separator`
   and `PlaneRectangle.exists_compact_connected_outside_within` provide weaker
   inputs; they do not prove that the connected subset found separates K.
   Preserve this as an explicit obligation, not a supplied topological premise.
3. Prove the actual fresh-point lemma: a relevant closed connected plane
   separator B missing the fixed dense set has a point in B∩K outside countably
   many previous curves and occupied composants. Use the source's outside-strip,
   vertical-segment, and cross-fibre cases. The existing nowhere-dense projection
   and fibre-saturation results should discharge the Baire part.

Acceptance is a checked stage-extension theorem with these inputs and an actual
point/curve output, plus an exact client on `MillerPlane.carrier`. If the
connected-separator theorem remains missing, report that precise remaining
obligation; no supplied-data implication counts as the Miller space.

After that gate, assemble the CH history recursion with canonical
`exists_wellFounded_recursive_choice`; `BernsteinRecursion.Index` and
`cardinal_initial` already expose the continuum-length stage bound. Retain CH
explicitly so each proper history is countable. Enumerate the separator and
dense-subset requirements, prove the final boundary family has no property B,
then apply the existing endpoint implications.

One additional profile bridge is still needed: **non-complete metrizability**.
Canonical `isGδ_of_dense_of_completelyMetrizable` is available. A useful bounded
route is a Baire section lemma: a dense Gδ subset of the open Cantor×interval
strip has an uncountable vertical section somewhere, contradicting countable
intersection with every composant. This is a proposed proof route, not an
already checked theorem. It is reusable for other countable-fibre metric
constructions. The separator and property-B lemmas likewise have independent
reuse; no numerical cross-row gain is claimed.

## Source boundary

The existing primary audit `notes/unified-execution/batch-3/miller-prerequisites.md`
checks Miller's original Theorem 8 and the CH uses on pp. 131–133. The literature
index entry `enc_d-21-miller` agrees on CH; `enc_d-21-rudin` is a separate MA
lead, with no comparable retained formal construction identified here. Use the
already developed Miller route rather than switching sources.

`work/study-automation/metric-stratum/audit.md` records the checked Lipham
2017/2018 sources. The 2018 question is about **separable** completely metrizable
biconnected spaces, while this study has no separability coordinate. The
complete widely connected example in that paper is proved not biconnected.
Neither that example nor Miller resolves the complete-metric row. These are
dated source statements; this assessment makes no claim that the full question
is open today or independent of ZFC.

Only files under `work/study-next-targets/` were written. No source, canonical,
tool, or Lean input changed; no build, pytest, or study search was run.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
