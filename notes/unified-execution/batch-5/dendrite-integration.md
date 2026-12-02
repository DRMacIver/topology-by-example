# Monotone dendrite inverse-limit parcel

This parcel supplies the full standard-definition dendrite inverse-limit
part of T10, including bonding maps that are not onto. T10's arc-like
inverse-limit representation and planar embedding remain separate obligations.
S23, S24 and Miller remain separate construction obligations.

## Canonical destinations

All declarations keep their namespaces and names. Suggested destinations:

| Wip module | Canonical module |
| --- | --- |
| A3DendriteRestrictions | Theorems.HereditaryUnicoherence |
| A3DendriteMonotone | Theorems.MonotoneMapsAndLimits |
| A3DendriteSubcontinua | Theorems.HereditarilyUnicoherentSubcontinua |
| A3DendriteInverseLimit | Theorems.MonotoneInverseLimits |
| A3DendriteNoCircle | Theorems.SimpleClosedCurves |
| A3DendriteCircleGluing | Theorems.ArcCircleGluing |
| A3DendriteArcUniqueness | Theorems.UniqueArcs |
| A3DendriteCharacterization | Theorems.Dendrites |

The nine theorem pages belong in content/theorems. No new bibliography
entry, property, source-layer modification or space is needed. The generated
A3DendriteContentCheck module is scratch proof evidence and must not be promoted.

## Exact hypotheses and boundaries

- HereditaryUnicoherentSpace is a proposition: intersections of compact
  preconnected subsets are preconnected. Empty intersections are allowed.
  It is inherited by arbitrary subspaces. In compact Hausdorff continua this
  is the standard hereditary-unicoherence condition.
- Its preservation by inverse limits needs Hausdorff factors but does not
  require compact factors or onto bonds: the restricted coordinate images
  of the two compact subsets supply the compactness actually used.
- The closed-map connected-preimage theorem requires the target set to lie
  in the map's range. It does not assume continuity, which the proof does
  not use. Applications use continuous maps from compact spaces to Hausdorff
  spaces and hence closed maps.
- The onto monotone local-connectedness theorem needs compact Hausdorff
  locally connected factors, without connectedness or nonemptiness; when
  proving a neighbourhood assertion, the chosen limit point supplies
  nonempty factors. Empty limits are handled vacuously.
- The non-onto reduction uses nonempty connected factors, hereditary
  unicoherence and local connectedness. Actual coordinate images are compact
  connected locally connected; restricted fibers are intersections of two
  compact connected sets. Onto restrictions have exactly the original limit.
- NoSimpleClosedCurve means no continuous injective Circle map. Two endpoint-only
  arcs give an actual such injection through AddCircle's interval quotient,
  not a hypothesis asserting one exists. The arc-excursion argument uses the
  canonical IntervalGaps construction, then proves uniqueness of arc ranges.
- Connected subsets in an LPC Hausdorff no-circle space contain any endpoint
  arc. The proof uses open connected components of a punctured set and the
  canonical path-to-arc theorem. The Peano case consequently has HUC.
- DendriteSpace is the standard conjunction: nonempty, compact, metrizable,
  connected, locally connected, and no simple closed curve. Nonemptiness is
  supplied by ConnectedSpace. It permits the singleton. HUC is proved
  equivalent in the Peano setting, not substituted as an unproved definition.

## Source correspondence

Directly checked Nadler10.1,10.5–10.10 pp165–170,10.34–10.36 pp180–181 and
8.46–8.47 p137. The arc-excursion/circle construction implements the classical
arc uniqueness mechanism. The standard dendrite definition and10.35
characterization are actual theorems here. The10.36 non-surjective bonding
scope is retained exactly, through the actual projection-image restriction.
The subcontinuum corollary is10.6 p168;10.36 spans pp180–181.
The proof of subcontinuum local connectedness uses the checked HUC intersection
argument rather than assuming an arbitrary subcontinuum of a Peano continuum
is locally connected.

The representation/planarity source audit has read12.17–12.20 pp241–248 and
2.34–2.36 pp32–33. Neither a supplied inverse system nor a supplied planar
embedding will count as the corresponding existence construction.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
