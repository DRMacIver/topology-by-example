/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathlessConeRegular
public import TopologyByExample.Theorems.PathlessConeConnected
public import TopologyByExample.Theorems.PathlessConeDowker
public import TopologyByExample.Spaces.RudinStatements
public import TopologyByExample.Theorems.NormalCountablyMetacompact
public import TopologyByExample.Theorems.PathlessConeLocal
public import TopologyByExample.Spaces.RudinCardinalCases

/-!
# The lexicographic cone over Rudin's Dowker space

This completely regular Hausdorff connected space has only constant paths.
It is neither normal nor locally connected nor countably metacompact.
It has the cardinality of Rudin's space, so its cardinal comparisons with `𝔠`
and `2 ^ 𝔠` reduce to those of `ℵ_ω`.

This file was written by Codex (OpenAI's AI model) and extended by Claude
(Anthropic's AI model), working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
open scoped Cardinal Ordinal
namespace TopologyByExample

/-- The uniform pathless-height cone over Rudin's original Dowker space. -/
def LexicographicDowkerCone := PathlessCone RudinDowker.Space

namespace LexicographicDowkerCone

instance : TopologicalSpace LexicographicDowkerCone :=
  inferInstanceAs (TopologicalSpace (PathlessCone RudinDowker.Space))

instance : T2Space LexicographicDowkerCone :=
  inferInstanceAs (T2Space (PathlessCone RudinDowker.Space))

instance : CompletelyRegularSpace LexicographicDowkerCone :=
  inferInstanceAs (CompletelyRegularSpace (PathlessCone RudinDowker.Space))

instance : ConnectedSpace LexicographicDowkerCone :=
  inferInstanceAs (ConnectedSpace (PathlessCone RudinDowker.Space))

instance : TotallyPathDisconnectedSpace LexicographicDowkerCone :=
  inferInstanceAs (TotallyPathDisconnectedSpace (PathlessCone RudinDowker.Space))

instance : Nontrivial LexicographicDowkerCone :=
  inferInstanceAs (Nontrivial (PathlessCone RudinDowker.Space))

/-- A closed positive slab and the Dowker obstruction prevent normality. -/
theorem not_normalSpace : ¬NormalSpace LexicographicDowkerCone :=
  PathlessCone.not_normalSpace RudinDowker.not_countablyParacompactSpace

/-- The closed copy of Rudin's space prevents countable metacompactness. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace LexicographicDowkerCone := by
  apply PathlessCone.not_countablyMetacompactSpace
  intro h
  let := h
  exact RudinDowker.not_countablyParacompactSpace
    countablyParacompactSpace_of_normal_countablyMetacompact

/-- The open cylinder reflects local connectedness to the nondiscrete Rudin space. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace LexicographicDowkerCone := by
  intro h
  let : LocallyConnectedSpace (PathlessCone RudinDowker.Space) := h
  let : LocallyConnectedSpace RudinDowker.Space := PathlessCone.locallyConnectedSpace_of
  let : DiscreteTopology RudinDowker.Space := discreteTopology_of_locallyConnectedSpace
  exact RudinDowker.not_scatteredSpace inferInstance

/-- A nondegenerate height fibre prevents biconnectedness. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace LexicographicDowkerCone :=
  PathlessCone.not_biconnectedSpace

/-- The cone has the cardinality of Rudin's space, which is at least the continuum. -/
theorem cardinality_eq : Cardinal.mk LexicographicDowkerCone = Cardinal.mk RudinDowker.Space :=
  PathlessCone.cardinal_eq_of_continuum_le RudinDowker.continuum_le_cardinal

/-- The cone has cardinality `ℵ_ω ^ ℵ₀`, like Rudin's space. -/
theorem cardinality : Cardinal.mk LexicographicDowkerCone = Cardinal.aleph.{0} ω ^ ℵ₀ :=
  cardinality_eq.trans RudinDowker.cardinality

/-- If `ℵ_ω ≤ 𝔠`, the cone has cardinality continuum. -/
theorem cardinalityContinuum_of_alephOmega_le
    (h : Cardinal.aleph.{0} ω ≤ Cardinal.continuum) :
    Cardinal.mk LexicographicDowkerCone = Cardinal.continuum :=
  cardinality_eq.trans (RudinDowker.cardinalityContinuum_of_alephOmega_le h)

/-- If `𝔠 < ℵ_ω`, the cone does not have cardinality continuum. -/
theorem not_cardinalityContinuum_of_not_alephOmega_le
    (h : ¬Cardinal.aleph.{0} ω ≤ Cardinal.continuum) :
    ¬Cardinal.mk LexicographicDowkerCone = Cardinal.continuum := fun he ↦
  RudinDowker.not_cardinalityContinuum_of_not_alephOmega_le h (cardinality_eq.symm.trans he)

/-- If `ℵ_ω ≤ 2 ^ 𝔠`, the cone has cardinality at most `2 ^ 𝔠`. -/
theorem cardinalityAtMostPowerContinuum_of_alephOmega_le
    (h : Cardinal.aleph.{0} ω ≤ 2 ^ Cardinal.continuum) :
    Cardinal.mk LexicographicDowkerCone ≤ 2 ^ Cardinal.continuum :=
  cardinality_eq.trans_le (RudinDowker.cardinalityAtMostPowerContinuum_of_alephOmega_le h)

/-- If `2 ^ 𝔠 < ℵ_ω`, the cone has more than `2 ^ 𝔠` points. -/
theorem not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le
    (h : ¬Cardinal.aleph.{0} ω ≤ 2 ^ Cardinal.continuum) :
    ¬Cardinal.mk LexicographicDowkerCone ≤ 2 ^ Cardinal.continuum := fun he ↦
  RudinDowker.not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le h
    (cardinality_eq.symm.trans_le he)

end LexicographicDowkerCone
end TopologyByExample
