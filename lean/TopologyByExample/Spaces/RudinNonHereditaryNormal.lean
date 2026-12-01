/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinNonExtremal
public import TopologyByExample.Spaces.RudinStationary

/-!
# Rudin's space is not hereditarily normal

Inside two coordinates lies the cofinality-filtered strip
`{(a,b) : a < ω₂, b ≤ ω₂, ω₀ < cf(a), ω₀ < cf(b)}`. Its diagonal and top
edge are disjoint closed sets. Pressing down the lower bounds of neighbourhoods
of the diagonal forces every proposed separation to meet near the top edge.

The argument follows the original proof posted by Jakobian in the answer to
“Is Rudin's Dowker space hereditarily normal?”, Mathematics Stack Exchange,
question 5013611. The source and exact attribution are recorded in the project
bibliography, entry `mathse-5013612`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Order
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- The two-coordinate strip with the top endpoint omitted in the first coordinate. -/
def plankSet : Set Space := {x | ordinal (x.coord 1) < Ordinal.omega 2 ∧
  ordinal (x.coord 2) ≤ Ordinal.omega 2 ∧
  ∀ n, n ≠ 1 → n ≠ 2 → x.coord n = constantOmegaOne.coord n}

/-- The cofinality-filtered ordinal strip with its subspace topology. -/
abbrev Plank : Type := plankSet

/-- A two-coordinate point lies in the strip when its first coordinate is below `ω₂`. -/
theorem pairPoint_mem_plank {a b : Ordinal.{0}} (ha : a < Ordinal.omega 2)
    (hb : b ≤ Ordinal.omega 2) (hca : ℵ₀ < a.cof) (hcb : ℵ₀ < b.cof) :
    pairPoint a b ha.le hb hca hcb ∈ plankSet := by
  refine ⟨?_, ?_, fun _ hn1 hn2 ↦ pairPoint_coord_of_ne _ _ _ _ _ _ hn1 hn2⟩
  · simpa only [ordinal_pairPoint_one] using ha
  · simpa only [ordinal_pairPoint_two] using hb

/-- Diagonal points indexed by ordinals of cofinality `ω₁`. -/
def plankDiagonal (a : cofinalityOne) : Plank :=
  ⟨pairPoint a.val.toOrd a.val.toOrd a.val.toOrd.property.le a.val.toOrd.property.le
    (a.property ▸ Cardinal.aleph0_lt_aleph_one) (a.property ▸ Cardinal.aleph0_lt_aleph_one),
    pairPoint_mem_plank a.val.toOrd.property _ _ _⟩

/-- Self-bounded boxes also form neighbourhoods in the strip. -/
theorem exists_box_plank {x : Plank} {U : Set Plank} (hU : IsOpen U) (hxU : x ∈ U) :
    ∃ lower : Ambient, x.val ∈ box lower x.val.coord ∧
      ∀ y : Plank, y.val ∈ box lower x.val.coord → y ∈ U := by
  obtain ⟨V, hV, hVU⟩ := isOpen_induced_iff.1 hU
  have hxV : x.val ∈ V := by rw [← hVU] at hxU; exact hxU
  obtain ⟨lower, hx, hsub⟩ := exists_box_self_subset hV hxV
  refine ⟨lower, hx, fun y hy ↦ ?_⟩
  rw [← hVU]
  exact hsub hy

/-- The strip's diagonal is closed. -/
theorem isClosed_plank_diagonal :
    IsClosed {x : Plank | ordinal (x.val.coord 1) = ordinal (x.val.coord 2)} := by
  have hc : IsClosed {x : Space | ordinal (x.coord 1) = ordinal (x.coord 2)} := by
    have he : {x : Space | ordinal (x.coord 1) = ordinal (x.coord 2)} =
        ({x : Space | ordinal (x.coord 1) < ordinal (x.coord 2)} ∪
          {x : Space | ordinal (x.coord 2) < ordinal (x.coord 1)})ᶜ := by
      ext x
      change ordinal (x.coord 1) = ordinal (x.coord 2) ↔
        ¬(ordinal (x.coord 1) < ordinal (x.coord 2) ∨
          ordinal (x.coord 2) < ordinal (x.coord 1))
      simp only [not_or, not_lt]
      exact ⟨fun h ↦ ⟨h.ge, h.le⟩, fun h ↦ le_antisymm h.2 h.1⟩
    rw [he]
    exact ((isOpen_ordinal_lt 1 2).union (isOpen_ordinal_lt 2 1)).isClosed_compl
  exact hc.preimage continuous_subtypeVal

/-- The strip's top edge is closed. -/
theorem isClosed_plank_edge :
    IsClosed {x : Plank | ordinal (x.val.coord 2) = Ordinal.omega 2} := by
  let c : Coordinate 2 := coordinate 2 (Ordinal.omega 2) (Ordinal.omega.monotone le_self_add)
  have he : {x : Space | ordinal (x.coord 2) = Ordinal.omega 2} = {x | x.coord 2 = c} := by
    ext x
    change ordinal (x.coord 2) = Ordinal.omega 2 ↔ x.coord 2 = c
    rw [← show ordinal c = Ordinal.omega 2 from ordinal_coordinate _ _ _]
    exact ordinal_injective.eq_iff
  exact (he ▸ isClosed_coordinate_eq 2 c).preimage continuous_subtypeVal

/-- The two closed subsets of the strip cannot be separated. -/
theorem not_normalSpace_plank : ¬NormalSpace Plank := by
  classical
  intro hnormal
  let := hnormal
  let D : Set Plank := {x | ordinal (x.val.coord 1) = ordinal (x.val.coord 2)}
  let E : Set Plank := {x | ordinal (x.val.coord 2) = Ordinal.omega 2}
  have hDE : Disjoint D E := by
    rw [disjoint_left]
    intro x hxD hxE
    exact x.property.1.ne (hxD.trans hxE)
  obtain ⟨U, V, hU, hV, hDU, hEV, hUV⟩ :=
    normal_separation isClosed_plank_diagonal isClosed_plank_edge hDE
  have hdiag (a : cofinalityOne) : plankDiagonal a ∈ U := hDU (by
    change ordinal ((plankDiagonal a).val.coord 1) = ordinal ((plankDiagonal a).val.coord 2)
    simp only [plankDiagonal, ordinal_pairPoint_one, ordinal_pairPoint_two])
  choose lower hbox hsub using fun a : cofinalityOne ↦ exists_box_plank hU (hdiag a)
  have hl (a : cofinalityOne) : max (ordinal (lower a 1)) (ordinal (lower a 2)) < a.val.toOrd := by
    apply max_lt
    · simpa only [plankDiagonal, ordinal_pairPoint_one] using ordinal_lt_ordinal.2 ((hbox a 1).1)
    · simpa only [plankDiagonal, ordinal_pairPoint_two] using ordinal_lt_ordinal.2 ((hbox a 2).1)
  let bound (a : cofinalityOne) : Index 1 := Ordinal.ToType.mk
    ⟨max (ordinal (lower a 1)) (ordinal (lower a 2)), (hl a).trans a.val.toOrd.property⟩
  have hbound (a : cofinalityOne) : bound a < a.val := by
    have h : (⟨max (ordinal (lower a 1)) (ordinal (lower a 2)),
        (hl a).trans a.val.toOrd.property⟩ :
        Iio (Ordinal.omega ((↑(1 : ℕ) : Ordinal.{0}) + 1))) < a.val.toOrd := hl a
    have he : Ordinal.ToType.mk a.val.toOrd = a.val :=
      Ordinal.ToType.mk.apply_symm_apply a.val
    have h' := Ordinal.ToType.mk.strictMono h
    rw [he] at h'
    exact h'
  let f : Index 1 → Index 1 := fun a ↦ if ha : a ∈ cofinalityOne then bound ⟨a, ha⟩ else a
  have hf : ∀ a ∈ cofinalityOne, f a < a := by
    intro a ha
    simpa only [f, dite_eq_left ha] using hbound ⟨a, ha⟩
  have hcof : Order.cof (Index 1) ≠ ℵ₀ := by
    rw [cof_index]
    exact (Cardinal.aleph0_lt_aleph.2 (by norm_num)).ne'
  obtain ⟨a, ha⟩ := exists_isStationary_preimage_singleton hcof isStationary_cofinalityOne hf
  obtain ⟨b, hab, hb, hbc⟩ := exists_cofinality_one_below_omegaTwo a.toOrd.property
  have hcb : ℵ₀ < b.cof := hbc ▸ Cardinal.aleph0_lt_aleph_one
  let edge : Plank := ⟨pairPoint b (Ordinal.omega 2) hb.le le_rfl hcb
    uncountable_cofinality_omegaTwo, pairPoint_mem_plank hb _ _ _⟩
  have hedge : edge ∈ V := hEV (by
    change ordinal (edge.val.coord 2) = Ordinal.omega 2
    dsimp only [edge]
    exact ordinal_pairPoint_two _ _ _ _ _ _)
  obtain ⟨edgeLower, hebox, hesub⟩ := exists_box_plank hV hedge
  have hel : ordinal (edgeLower 2) < Ordinal.omega 2 := by
    simpa only [edge, ordinal_pairPoint_two] using ordinal_lt_ordinal.2 ((hebox 2).1)
  let c : Index 1 := Ordinal.ToType.mk ⟨max b (ordinal (edgeLower 2)) + 1,
    (Cardinal.isSuccLimit_omega 2).add_one_lt (max_lt hb hel)⟩
  obtain ⟨d, hd, hcd⟩ := ha.isCofinal c
  have hd1 : d ∈ cofinalityOne := hd.1
  have hfd : f d = a := hd.2
  have hba : bound ⟨d, hd1⟩ = a := by simpa only [f, dite_eq_left hd1] using hfd
  have hlmax : max (ordinal (lower ⟨d, hd1⟩ 1)) (ordinal (lower ⟨d, hd1⟩ 2)) = a.toOrd := by
    have h := congrArg (fun z : Index 1 ↦ z.toOrd.val) hba
    simpa only [bound, Ordinal.ToType.toOrd, OrderIso.symm_apply_apply] using h
  have hcdo : max b (ordinal (edgeLower 2)) + 1 ≤ d.toOrd := by
    have h : (c.toOrd : Ordinal.{0}) ≤ d.toOrd := Ordinal.ToType.mk.symm.monotone hcd
    have he : (c.toOrd : Ordinal.{0}) = max b (ordinal (edgeLower 2)) + 1 := by
      simp only [c, Ordinal.ToType.toOrd, OrderIso.symm_apply_apply]
    rw [he] at h
    exact h
  have hbd : b < d.toOrd := (le_max_left _ _).trans_lt ((lt_add_one _).trans_le hcdo)
  have hled : ordinal (edgeLower 2) < d.toOrd :=
    (le_max_right _ _).trans_lt ((lt_add_one _).trans_le hcdo)
  have hdc : ℵ₀ < (d.toOrd : Ordinal.{0}).cof := hd1 ▸ Cardinal.aleph0_lt_aleph_one
  let y : Plank := ⟨pairPoint b d.toOrd hb.le d.toOrd.property.le hcb hdc,
    pairPoint_mem_plank hb _ _ _⟩
  have hyU : y ∈ U := by
    apply hsub ⟨d, hd1⟩ y
    change pairPoint b d.toOrd hb.le d.toOrd.property.le hcb hdc ∈
      box (lower ⟨d, hd1⟩) (plankDiagonal ⟨d, hd1⟩).val.coord
    refine pairPoint_mem_box (hbox ⟨d, hd1⟩) (plankDiagonal ⟨d, hd1⟩).property.2.2
      b d.toOrd hb.le d.toOrd.property.le hcb hdc ?_ ?_ ?_ ?_
    · exact ((le_max_left _ _).trans_eq hlmax).trans_lt hab
    · simpa only [plankDiagonal, ordinal_pairPoint_one] using hbd.le
    · exact (((le_max_right _ _).trans_eq hlmax).trans_lt hab).trans hbd
    · simp only [plankDiagonal, ordinal_pairPoint_two, le_refl]
  have hyV : y ∈ V := by
    apply hesub y
    change pairPoint b d.toOrd hb.le d.toOrd.property.le hcb hdc ∈ box edgeLower edge.val.coord
    refine pairPoint_mem_box hebox edge.property.2.2
      b d.toOrd hb.le d.toOrd.property.le hcb hdc ?_ ?_ ?_ ?_
    · simpa only [edge, ordinal_pairPoint_one] using ordinal_lt_ordinal.2 ((hebox 1).1)
    · simp only [edge, ordinal_pairPoint_one, le_refl]
    · exact hled
    · simpa only [edge, ordinal_pairPoint_two] using d.toOrd.property.le
  exact disjoint_left.1 hUV hyU hyV

/-- Rudin's space is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace Space := by
  intro h
  let := h
  exact not_normalSpace_plank inferInstance

end TopologyByExample.RudinDowker
