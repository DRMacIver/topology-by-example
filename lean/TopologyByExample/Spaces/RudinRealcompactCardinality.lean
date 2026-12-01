/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinRealcompactClosed
public import TopologyByExample.Spaces.RudinCardinalCases

/-!
# Properness and cardinality of Rudin's realcompactification

The all-top endpoint is new, so the original space is not realcompact. The
realcompactification nevertheless has the same exact cardinality as the
original space and hence the same explicit conditional cardinal comparisons.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal
open TopologyByExample.RudinDowker

namespace TopologyByExample.RudinRealcompactification

/-- The all-top endpoint belongs to the unrestricted space. -/
def topPoint : Space := ⟨top, fun n ↦ by
  rw [RudinDowker.cof_top]
  exact Cardinal.aleph0_lt_aleph.2 (by positivity)⟩

/-- The all-top endpoint violates every finite uniform cofinality bound. -/
theorem topPoint_not_mem_range : topPoint ∉ range inclusion := by
  rintro ⟨x, hx⟩
  obtain ⟨i, hi⟩ := x.cofinalities
  have he : x.coord i = top i := congrFun (congrArg Space.coord hx) i
  have hc : Cardinal.aleph (i + 1) < Cardinal.aleph i := by
    simpa only [he, RudinDowker.cof_top] using (hi i).2
  exact (Cardinal.aleph.monotone le_self_add).not_gt hc

/-- The original Rudin space is not realcompact. -/
theorem not_realcompactSpace_original : ¬RealcompactSpace RudinDowker.Space := by
  intro h
  let := h
  let e : Space → C(RudinDowker.Space, ℝ) → ℝ :=
    HewittRealcompactification.comparison realExtension
  have he : Continuous e := HewittRealcompactification.continuous_comparison realExtension
  have hcomp : e ∘ inclusion = realEvaluation := by
    funext x f
    exact realExtension_inclusion f x
  have hclosed : IsClosedEmbedding (e ∘ inclusion) :=
    hcomp ▸ RealcompactSpace.isClosedEmbedding_realEvaluation
  have hp := isProperMap_of_comp_of_t2 isEmbedding_inclusion.continuous he hclosed.isProperMap
  have hrange : range inclusion = univ :=
    (hp.isClosedMap.isClosed_range.closure_eq).symm.trans denseRange_inclusion.closure_eq
  exact topPoint_not_mem_range (hrange.symm ▸ mem_univ topPoint)

/-- The unrestricted space has the same cardinality as the original Rudin space. -/
theorem cardinality_eq_original : Cardinal.mk Space = Cardinal.mk RudinDowker.Space := by
  apply le_antisymm
  · rw [RudinDowker.cardinality]
    exact (Cardinal.mk_le_of_injective (fun x y h ↦ Space.ext h)).trans cardinal_ambient_le
  · exact Cardinal.mk_le_of_injective inclusion_injective

/-- The exact cardinality of the realcompactification is `ℵ_ω ^ ℵ₀`. -/
theorem cardinality : Cardinal.mk Space = Cardinal.aleph.{0} ω ^ ℵ₀ :=
  cardinality_eq_original.trans RudinDowker.cardinality

/-- The realcompactification is not smaller than the continuum. -/
theorem not_cardinality_less_than_continuum : ¬Cardinal.mk Space < Cardinal.continuum := by
  rw [cardinality_eq_original]
  exact RudinDowker.continuum_le_cardinal.not_gt

/-- Equality to the continuum is precisely the large-continuum comparison. -/
theorem cardinal_eq_continuum_iff :
    Cardinal.mk Space = Cardinal.continuum.{0} ↔ Cardinal.aleph.{0} ω ≤ Cardinal.continuum := by
  rw [cardinality_eq_original]
  exact RudinDowker.cardinal_eq_continuum_iff

/-- The bound by the continuum's power set is precisely its corresponding comparison. -/
theorem cardinal_le_two_power_continuum_iff :
    Cardinal.mk Space ≤ 2 ^ Cardinal.continuum.{0} ↔
      Cardinal.aleph.{0} ω ≤ 2 ^ Cardinal.continuum := by
  rw [cardinality_eq_original]
  exact RudinDowker.cardinal_le_two_power_continuum_iff

/-- The positive continuum case. -/
theorem cardinalityContinuum_of_alephOmega_le
    (h : Cardinal.aleph.{0} ω ≤ Cardinal.continuum) : Cardinal.mk Space = Cardinal.continuum :=
  cardinal_eq_continuum_iff.2 h

/-- The negative continuum case. -/
theorem not_cardinalityContinuum_of_not_alephOmega_le
    (h : ¬Cardinal.aleph.{0} ω ≤ Cardinal.continuum) : ¬Cardinal.mk Space = Cardinal.continuum :=
  fun he ↦ h (cardinal_eq_continuum_iff.1 he)

/-- The positive power-set case. -/
theorem cardinalityAtMostPowerContinuum_of_alephOmega_le
    (h : Cardinal.aleph.{0} ω ≤ 2 ^ Cardinal.continuum) :
    Cardinal.mk Space ≤ 2 ^ Cardinal.continuum := cardinal_le_two_power_continuum_iff.2 h

/-- The negative power-set case. -/
theorem not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le
    (h : ¬Cardinal.aleph.{0} ω ≤ 2 ^ Cardinal.continuum) :
    ¬Cardinal.mk Space ≤ 2 ^ Cardinal.continuum :=
  fun he ↦ h (cardinal_le_two_power_continuum_iff.1 he)

end TopologyByExample.RudinRealcompactification
