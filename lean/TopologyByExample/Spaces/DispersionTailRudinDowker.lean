/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinNonScattered
public import TopologyByExample.Spaces.RudinStatements
public import TopologyByExample.Theorems.DispersionTail
public import TopologyByExample.Theorems.NormalCountablyMetacompact

/-!
# The dispersion tail over Rudin's Dowker space

Applying `TopologyByExample.DispersionTail` to `TopologyByExample.RudinDowker.Space` produces a
ZFC example of a `T₀`, non-`T₁`, non-normal, strongly connected, non-scattered, non-countably
metacompact space with a closed dispersion point that is neither locally connected nor path
connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

/-- The dispersion tail over Rudin's Dowker space. -/
abbrev DispersionTailRudinDowker : Type := DispersionTail RudinDowker.Space

namespace DispersionTailRudinDowker

private theorem totallySeparatedSpace_rudin : TotallySeparatedSpace RudinDowker.Space := by
  refine ⟨fun x _ y _ hxy ↦ ?_⟩
  have hne : ∃ n : ℕ, x.coord n ≠ y.coord n := by
    by_contra hall
    push Not at hall
    exact hxy (RudinDowker.Space.ext (funext hall))
  obtain ⟨n, hn⟩ := hne
  rcases lt_or_gt_of_ne hn with hlt | hgt
  · have hcl := RudinDowker.isClopen_coordinate_le n (x.coord n)
    refine ⟨{z : RudinDowker.Space | z.coord n ≤ x.coord n},
      {z : RudinDowker.Space | z.coord n ≤ x.coord n}ᶜ,
      hcl.isOpen, hcl.isClosed.isOpen_compl,
      show x.coord n ≤ x.coord n from le_rfl,
      show ¬y.coord n ≤ x.coord n from not_le.mpr hlt,
      by simp, disjoint_compl_right⟩
  · have hcl := RudinDowker.isClopen_coordinate_le n (y.coord n)
    refine ⟨{z : RudinDowker.Space | z.coord n ≤ y.coord n}ᶜ,
      {z : RudinDowker.Space | z.coord n ≤ y.coord n},
      hcl.isClosed.isOpen_compl, hcl.isOpen,
      show ¬x.coord n ≤ y.coord n from not_le.mpr hgt,
      show y.coord n ≤ y.coord n from le_rfl,
      by simp, disjoint_compl_left⟩

/-- `DispersionTailRudinDowker` is nonempty. -/
theorem nonempty : Nonempty DispersionTailRudinDowker := inferInstance

/-- `DispersionTailRudinDowker` is nontrivial. -/
theorem nontrivial : Nontrivial DispersionTailRudinDowker := inferInstance

/-- `DispersionTailRudinDowker` is `T₀`. -/
theorem t0Space : T0Space DispersionTailRudinDowker := inferInstance

/-- `DispersionTailRudinDowker` is not `T₁`. -/
theorem not_t1Space : ¬T1Space DispersionTailRudinDowker := DispersionTail.not_t1Space

/-- `DispersionTailRudinDowker` is not normal. -/
theorem not_normalSpace : ¬NormalSpace DispersionTailRudinDowker :=
  DispersionTail.not_normalSpace

/-- `DispersionTailRudinDowker` has a closed point. -/
theorem hasClosedPoint : HasClosedPoint DispersionTailRudinDowker := inferInstance

/-- `DispersionTailRudinDowker` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace DispersionTailRudinDowker :=
  inferInstance

/-- `DispersionTailRudinDowker` has a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint DispersionTailRudinDowker := by
  let _ := totallySeparatedSpace_rudin
  infer_instance

/-- `DispersionTailRudinDowker` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace DispersionTailRudinDowker := by
  let _ := totallySeparatedSpace_rudin
  exact DispersionTail.not_locallyConnectedSpace

/-- `DispersionTailRudinDowker` is not path connected. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace DispersionTailRudinDowker := by
  let _ := totallySeparatedSpace_rudin
  exact DispersionTail.not_pathPreconnectedSpace

/-- `DispersionTailRudinDowker` is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace DispersionTailRudinDowker :=
  fun h ↦ RudinDowker.not_scatteredSpace (DispersionTail.scatteredSpace_iff.mp h)

/-- `DispersionTailRudinDowker` is not countably metacompact. -/
theorem not_countablyMetacompactSpace :
    ¬CountablyMetacompactSpace DispersionTailRudinDowker := by
  refine DispersionTail.not_countablyMetacompactSpace_of_not fun h ↦ ?_
  let := h
  exact RudinDowker.not_countablyParacompactSpace
    countablyParacompactSpace_of_normal_countablyMetacompact

end DispersionTailRudinDowker

end TopologyByExample
