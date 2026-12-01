# A2 integration map and proof scope

## Lean destinations

Promotion preserved namespaces and declaration names. Final modules:

| Staged module | Canonical destination |
| --- | --- |
| `Wip/PseudoArcChains` | `Theorems/PlaneChains` |
| `Wip/A2CompactLimits` | `Theorems/CompactLimits` |
| `Wip/A2InverseLimits` | `Theorems/SequentialInverseLimit` |
| `Wip/A2PlaneCharts` | `Theorems/PlaneChainCharts` |
| `Wip/A2CrookedWalks` | `Theorems/CrookedWalks` |
| `Wip/A2WalkRealization` | `Theorems/CrookedWalkRealization` |
| `Wip/A2RectangleChains` | `Theorems/RectangleChains` |
| `Wip/A2Indecomposability` | `Theorems/MetricCrookedChains` |
| `Wip/A2CrookedRefinement` | `Theorems/CrookedPlaneRefinement` |
| `Wip/A2PseudoArcConstruction` | `Spaces/PseudoArc` |
| `Wip/A2ContinuumConsequences` | `Theorems/NestedSubcontinua` |
| `Wip/A2ArcLike` | `Spaces/PseudoArcArcLike` |
| `Wip/A2PrescribedEndpoints` | `Spaces/PseudoArcEndpoints` |

`A2ContinuumConsequences` was split at its namespace boundary: generic
continuum theory lives in `Theorems/NestedSubcontinua`, with no pseudo-arc
import, and its specializations live in `Spaces/PseudoArcProperties`.
The endpoint module imports both the properties and arc-likeness modules.
No proof body or public declaration changed in this factoring.

No existing inverse-limit or crooked-chain library was duplicated. The metrizable
product step reuses `Operators.CountablePower`; Lipschitz real extension reuses
Mathlib; the non-biconnectedness proof reuses canonical boundary bumping and the
biconnected disjoint-subset obstruction.

## Content and source records

The promoted `content/spaces/pseudo-arc/` retains book example 130 and
pi-Base S000127. Seven direct values settle all 57 main properties; conditions
nonempty and nontrivial are actual instances. The nine general theorem
records were promoted to `content/theorems/`; both checked bibliography entries
were added to the source index. All new content is in the author's own words.

The [source correspondence](../../grid-completion/pseudo-arc-construction.md) records the
checked Bing characterization. This warrants one page for the constructed
carrier and the literature's pseudo-arc under the owner's convention. It does
not mark uniqueness, homogeneity, a homeomorphism to an independently defined
carrier, or relative crookedness in each specified coarse chain as Lean-proved.
The ordinary property values and result pages assert only actual declarations.

## T08 obligations

`SequentialInverseLimit.Limit f` is the subtype of the dependent product
satisfying all bonding equations. The API includes continuous coordinate maps,
finite-coordinate cylinders and their topological basis, compatible-family lifts,
and uniqueness from projections. Compactness needs compact Hausdorff factors;
nonemptiness additionally needs nonempty factors, but not onto bonding maps.
Connectedness additionally needs connected factors. Surjective projections need
onto bonding maps and nonempty factors, but not compactness. Metrizability and
second countability follow from the countable product and subtype instances.

This directly supplies T08's requested model and conclusions, independently of
the finite-chain pseudo-arc construction. Nadler's actual sections 2.2–2.4 (pp. 18–19) and Exercise 2.14 (p. 25)
were checked directly after the proofs were complete; they match these hypotheses.
The proof uses no additional axiom beyond the repository's ordinary Lean basis.

## A3 prerequisite audit

Miller's original paper was checked in full, including its explicit CH hypothesis
and the actual endpoint pagination 123–133. The precise composant, local planar
continuum and Jordan-curve requirements are saved in the ignored source notebook.
A pseudo-arc has no nondegenerate arcs, whereas Miller's ambient continuum has
a perfect-set-times-interval region. No substitution of the pseudo-arc for that
continuum is made. A3 still requires its separate construction and the CH
selection proof.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
