/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Spaces.SeqCompactTychonoffCorkscrew
public import TopologyByExample.Theorems.Compactness

/-!
# TBE-OP-5173: regular, totally disconnected, not zero-dimensional, countably compact

We prove the row using `RegularNotCompletelyRegular.SquareCorkscrew.Corkscrew`. It is regular,
`T₁`, sequentially compact (hence countably compact), and not completely regular (hence not
zero-dimensional, as every zero-dimensional `T₁` space is completely regular). We show it is
totally disconnected: every non-ideal point has saturated clopen neighbourhoods contained in at
most two adjacent layers separating it from any other point, while the two ideal ends are
separated by disjoint open neighbourhoods. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open scoped OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5173

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.RegularNotCompletelyRegular.SquareCorkscrew

private noncomputable def cone (α : OmegaOne) : Set (OnePoint OmegaOne) :=
  ((↑) : OmegaOne → OnePoint OmegaOne) '' Set.Iic α

private theorem isClopen_cone (α : OmegaOne) : IsClopen (cone α) := by
  have hIicComp : IsCompact (Set.Iic α) := by
    have : Set.Iic α = Set.Icc ⊥ α := by ext x; simp
    rw [this]
    exact isCompact_Icc
  have hIicOpen : IsOpen (Set.Iic α) := by
    rw [← Order.Iio_succ]
    exact isOpen_Iio
  exact ⟨(hIicComp.image OnePoint.continuous_coe).isClosed, OnePoint.isOpen_image_coe.2 hIicOpen⟩

private theorem coe_mem_cone_iff {α β : OmegaOne} :
    (β : OnePoint OmegaOne) ∈ cone α ↔ β ≤ α := by
  simp [cone, OnePoint.coe_injective.eq_iff]

private theorem infty_notMem_cone (α : OmegaOne) : (∞ : OnePoint OmegaOne) ∉ cone α := by
  rintro ⟨_, _, h⟩
  exact OnePoint.coe_ne_infty _ h

private theorem exists_clopen_onePoint_omegaOne (x y : OnePoint OmegaOne) (hxy : x ≠ y) :
    ∃ U : Set (OnePoint OmegaOne), IsClopen U ∧ x ∈ U ∧ y ∉ U := by
  induction x using OnePoint.rec with
  | coe α =>
    induction y using OnePoint.rec with
    | infty =>
      exact ⟨cone α, isClopen_cone α, coe_mem_cone_iff.2 le_rfl, infty_notMem_cone α⟩
    | coe β =>
      have hαβ : α ≠ β := fun h ↦ hxy (by rw [h])
      rcases lt_or_gt_of_ne hαβ with hlt | hgt
      · exact ⟨cone α, isClopen_cone α, coe_mem_cone_iff.2 le_rfl,
          fun h ↦ not_lt_of_ge (coe_mem_cone_iff.1 h) hlt⟩
      · exact ⟨(cone β)ᶜ, (isClopen_cone β).compl,
          fun h ↦ not_lt_of_ge (coe_mem_cone_iff.1 h) hgt,
          fun h ↦ h (coe_mem_cone_iff.2 le_rfl)⟩
  | infty =>
    induction y using OnePoint.rec with
    | infty => exact (hxy rfl).elim
    | coe β =>
      exact ⟨(cone β)ᶜ, (isClopen_cone β).compl, infty_notMem_cone β,
        fun h ↦ h (coe_mem_cone_iff.2 le_rfl)⟩

private theorem shrink_plank_clopen (y : Plank) (W : Set Plank) (hW : IsClopen W) (hyW : y ∈ W)
    (q : Corkscrew) :
    ∃ V : Set Plank, IsClopen V ∧ y ∈ V ∧ V ⊆ W ∧
      ∀ k' z, q = DoubleJones.Space.point k' z → z ∈ V → z = y := by
  rcases q with _ | _ | ⟨k', z⟩
  · exact ⟨W, hW, hyW, Set.Subset.rfl, fun _ _ h _ ↦ by cases h⟩
  · exact ⟨W, hW, hyW, Set.Subset.rfl, fun _ _ h _ ↦ by cases h⟩
  · by_cases hyz : y = z
    · refine ⟨W, hW, hyW, Set.Subset.rfl, fun _ w h _ ↦ ?_⟩
      exact ((DoubleJones.Space.point.inj h).2.symm).trans hyz.symm
    · have hval : y.val ≠ z.val := fun h ↦ hyz (Subtype.ext h)
      by_cases h1 : y.val.1 ≠ z.val.1
      · obtain ⟨A, hA, hyA, hzA⟩ := exists_clopen_onePoint_omegaOne y.val.1 z.val.1 h1
        let V : Set Plank := W ∩ {w : Plank | w.val.1 ∈ A}
        have hV : IsClopen V :=
          hW.inter (hA.preimage (continuous_fst.comp continuous_subtypeVal))
        refine ⟨V, hV, ⟨hyW, hyA⟩, Set.inter_subset_left, fun _ w hw hwV ↦ ?_⟩
        exact (hzA ((DoubleJones.Space.point.inj hw).2.symm ▸ hwV.2)).elim
      · push Not at h1
        have h2 : y.val.2 ≠ z.val.2 := fun h2 ↦ hval (Prod.ext h1 h2)
        obtain ⟨B, hB, hyB, hzB⟩ := exists_clopen_onePoint_omegaOne y.val.2 z.val.2 h2
        let V : Set Plank := W ∩ {w : Plank | w.val.2 ∈ B}
        have hV : IsClopen V :=
          hW.inter (hB.preimage (continuous_snd.comp continuous_subtypeVal))
        refine ⟨V, hV, ⟨hyW, hyB⟩, Set.inter_subset_left, fun _ w hw hwV ↦ ?_⟩
        exact (hzB ((DoubleJones.Space.point.inj hw).2.symm ▸ hwV.2)).elim

private theorem isClopen_of_bounded_layers (U : Set Corkscrew)
    (hneg : DoubleJones.Space.neg ∉ U) (hpos : DoubleJones.Space.pos ∉ U)
    (M : ℤ) (hbd : ∀ n : ℤ, |n| > M → gluing.chart n ⁻¹' U = ∅)
    (hcl : ∀ n : ℤ, IsClopen (gluing.chart n ⁻¹' U)) : IsClopen U := by
  rw [← gluing.isQuotientMap.isClopen_preimage]
  refine ⟨DoubleJones.Raw.isClosed_iff.2 ⟨fun n ↦ (hcl n).isClosed, ?_, ?_⟩,
    DoubleJones.Raw.isOpen_iff.2 ⟨fun n ↦ (hcl n).isOpen, ?_, ?_⟩⟩
  · intro _
    refine ⟨-(max M 0) - 1, fun n hn y hy ↦ ?_⟩
    have habs : |n| > M := by
      have : n ≤ -M - 1 := by omega
      rw [abs_of_neg (by omega)]
      omega
    have hmem : y ∈ gluing.chart n ⁻¹' U := hy
    rw [hbd n habs] at hmem
    exact hmem
  · intro _
    refine ⟨max M 0 + 1, fun n hn y hy ↦ ?_⟩
    have habs : |n| > M := by
      have : n ≥ M + 1 := by omega
      rw [abs_of_nonneg (by omega)]
      omega
    have hmem : y ∈ gluing.chart n ⁻¹' U := hy
    rw [hbd n habs] at hmem
    exact hmem
  · intro h
    exact (hneg h).elim
  · intro h
    exact (hpos h).elim

private theorem isClopen_pair_layers (V : Set Plank) (hV : IsClopen V) (m₁ m₂ : ℤ)
    (hpre : ∀ n : ℤ, gluing.chart n ⁻¹'
      {p : Corkscrew | ∃ w ∈ V, p = gluing.chart m₁ w ∨ p = gluing.chart m₂ w} =
      if n = m₁ ∨ n = m₂ then V else ∅) :
    IsClopen {p : Corkscrew | ∃ w ∈ V, p = gluing.chart m₁ w ∨ p = gluing.chart m₂ w} := by
  refine isClopen_of_bounded_layers _ (by rintro ⟨_, _, h | h⟩ <;> cases h)
    (by rintro ⟨_, _, h | h⟩ <;> cases h) (max |m₁| |m₂| + 1) (fun n hn ↦ ?_) fun n ↦ ?_
  · rw [hpre n]
    have : ¬(n = m₁ ∨ n = m₂) := by
      rintro (h1 | h2)
      · rw [h1] at hn
        linarith [le_max_left |m₁| |m₂|]
      · rw [h2] at hn
        linarith [le_max_right |m₁| |m₂|]
    simp [this]
  · rw [hpre n]
    split_ifs
    · exact hV
    · exact isClopen_empty

private theorem exists_clopen_point_sep (k : ℤ) (y : Plank) (q : Corkscrew)
    (hq : q ≠ DoubleJones.Space.point k y) :
    ∃ U : Set Corkscrew, IsClopen U ∧ DoubleJones.Space.point k y ∈ U ∧ q ∉ U := by
  by_cases hH : y ∈ gluing.H
  · have hy1 : y.val.1 ≠ ∞ := fun h1 ↦ y.property (Prod.ext h1 hH)
    obtain ⟨α, hα⟩ : ∃ α : OmegaOne, y.val.1 = α := by
      rcases h : y.val.1 with _ | α
      · exact (hy1 h).elim
      · exact ⟨α, rfl⟩
    let W : Set Plank := {w : Plank | w.val.1 ∈ cone α}
    have hW : IsClopen W :=
      (isClopen_cone α).preimage (continuous_fst.comp continuous_subtypeVal)
    have hWdisjK : ∀ w ∈ W, w ∉ gluing.K := fun w hw hwK ↦ by
      have : w.val.1 ∈ cone α := hw
      rw [show w.val.1 = ∞ from hwK] at this
      exact infty_notMem_cone α this
    obtain ⟨V, hV, hyV, hVW, hqV⟩ :=
      shrink_plank_clopen y W hW (by simp [W, hα, coe_mem_cone_iff]) q
    let U : Set Corkscrew :=
      {p : Corkscrew | ∃ w ∈ V, p = gluing.chart (2 * k) w ∨ p = gluing.chart (2 * k + 1) w}
    have hpre : ∀ n : ℤ, gluing.chart n ⁻¹' U =
        if n = 2 * k ∨ n = 2 * k + 1 then V else ∅ := fun n ↦ by
      ext w
      simp only [Set.mem_preimage, U, Set.mem_ofPred_eq]
      constructor
      · rintro ⟨w', hw'V, h1 | h1⟩
        · obtain ⟨hs, rfl⟩ := DoubleJones.Space.point.inj h1
          have hwK : w ∉ gluing.K := hWdisjK w (hVW hw'V)
          by_cases hwH : w ∈ gluing.H
          · simp only [DoubleJones.Data.slot, hwH, ↓reduceIte] at hs
            have : n = 2 * k ∨ n = 2 * k + 1 := by omega
            simp [this, hw'V]
          · simp only [DoubleJones.Data.slot, hwH, hwK, ↓reduceIte] at hs
            simp [hs, hw'V]
        · obtain ⟨hs, rfl⟩ := DoubleJones.Space.point.inj h1
          have hwK : w ∉ gluing.K := hWdisjK w (hVW hw'V)
          by_cases hwH : w ∈ gluing.H
          · simp only [DoubleJones.Data.slot, hwH, ↓reduceIte] at hs
            have : n = 2 * k ∨ n = 2 * k + 1 := by omega
            simp [this, hw'V]
          · simp only [DoubleJones.Data.slot, hwH, hwK, ↓reduceIte] at hs
            simp [hs, hw'V]
      · split_ifs with hn
        · intro hwV
          rcases hn with rfl | rfl
          · exact ⟨w, hwV, Or.inl rfl⟩
          · exact ⟨w, hwV, Or.inr rfl⟩
        · intro h; exact h.elim
    refine ⟨U, isClopen_pair_layers V hV (2 * k) (2 * k + 1) hpre,
      ⟨y, hyV, Or.inl (by simp [DoubleJones.Data.chart, DoubleJones.Data.slot, hH])⟩, ?_⟩
    rintro ⟨w, hwV, h1 | h1⟩
    · have hwy : w = y := hqV _ w h1 hwV
      subst hwy
      exact hq (h1.trans (by simp [DoubleJones.Data.chart, DoubleJones.Data.slot, hH]))
    · have hwy : w = y := hqV _ w h1 hwV
      subst hwy
      have hdiv : (2 * k + 1) / 2 = k := by omega
      exact hq (h1.trans (by simp [DoubleJones.Data.chart, DoubleJones.Data.slot, hH, hdiv]))
  · by_cases hK : y ∈ gluing.K
    · have hy2 : y.val.2 ≠ ∞ := fun h2 ↦ y.property (Prod.ext hK h2)
      obtain ⟨β, hβ⟩ : ∃ β : OmegaOne, y.val.2 = β := by
        rcases h : y.val.2 with _ | β
        · exact (hy2 h).elim
        · exact ⟨β, rfl⟩
      let W : Set Plank := {w : Plank | w.val.2 ∈ cone β}
      have hW : IsClopen W :=
        (isClopen_cone β).preimage (continuous_snd.comp continuous_subtypeVal)
      have hWdisjH : ∀ w ∈ W, w ∉ gluing.H := fun w hw hwH ↦ by
        have : w.val.2 ∈ cone β := hw
        rw [show w.val.2 = ∞ from hwH] at this
        exact infty_notMem_cone β this
      obtain ⟨V, hV, hyV, hVW, hqV⟩ :=
        shrink_plank_clopen y W hW (by simp [W, hβ, coe_mem_cone_iff]) q
      let U : Set Corkscrew :=
        {p : Corkscrew | ∃ w ∈ V, p = gluing.chart (2 * k - 1) w ∨ p = gluing.chart (2 * k) w}
      have hpre : ∀ n : ℤ, gluing.chart n ⁻¹' U =
          if n = 2 * k - 1 ∨ n = 2 * k then V else ∅ := fun n ↦ by
        ext w
        simp only [Set.mem_preimage, U, Set.mem_ofPred_eq]
        constructor
        · rintro ⟨w', hw'V, h1 | h1⟩
          · obtain ⟨hs, rfl⟩ := DoubleJones.Space.point.inj h1
            have hwH : w ∉ gluing.H := hWdisjH w (hVW hw'V)
            by_cases hwK : w ∈ gluing.K
            · simp only [DoubleJones.Data.slot, hwH, hwK, ↓reduceIte] at hs
              have : n = 2 * k - 1 ∨ n = 2 * k := by omega
              simp [this, hw'V]
            · simp only [DoubleJones.Data.slot, hwH, hwK, ↓reduceIte] at hs
              simp [hs, hw'V]
          · obtain ⟨hs, rfl⟩ := DoubleJones.Space.point.inj h1
            have hwH : w ∉ gluing.H := hWdisjH w (hVW hw'V)
            by_cases hwK : w ∈ gluing.K
            · simp only [DoubleJones.Data.slot, hwH, hwK, ↓reduceIte] at hs
              have : n = 2 * k - 1 ∨ n = 2 * k := by omega
              simp [this, hw'V]
            · simp only [DoubleJones.Data.slot, hwH, hwK, ↓reduceIte] at hs
              simp [hs, hw'V]
        · split_ifs with hn
          · intro hwV
            rcases hn with rfl | rfl
            · exact ⟨w, hwV, Or.inl rfl⟩
            · exact ⟨w, hwV, Or.inr rfl⟩
          · intro h; exact h.elim
      have hdiv2 : (2 * k + 1) / 2 = k := by omega
      refine ⟨U, isClopen_pair_layers V hV (2 * k - 1) (2 * k) hpre,
        ⟨y, hyV, Or.inr (by simp [DoubleJones.Data.chart, DoubleJones.Data.slot, hH, hK, hdiv2])⟩,
        ?_⟩
      rintro ⟨w, hwV, h1 | h1⟩
      · have hwy : w = y := hqV _ w h1 hwV
        subst hwy
        exact hq (h1.trans (by simp [DoubleJones.Data.chart, DoubleJones.Data.slot, hH, hK]))
      · have hwy : w = y := hqV _ w h1 hwV
        subst hwy
        exact hq (h1.trans (by simp [DoubleJones.Data.chart, DoubleJones.Data.slot, hH, hK, hdiv2]))
    · obtain ⟨α, hα⟩ : ∃ α : OmegaOne, y.val.1 = α := by
        rcases h : y.val.1 with _ | α
        · exact (hK h).elim
        · exact ⟨α, rfl⟩
      obtain ⟨β, hβ⟩ : ∃ β : OmegaOne, y.val.2 = β := by
        rcases h : y.val.2 with _ | β
        · exact (hH h).elim
        · exact ⟨β, rfl⟩
      let W : Set Plank := {w : Plank | w.val.1 ∈ cone α ∧ w.val.2 ∈ cone β}
      have hW : IsClopen W :=
        ((isClopen_cone α).preimage (continuous_fst.comp continuous_subtypeVal)).inter
          ((isClopen_cone β).preimage (continuous_snd.comp continuous_subtypeVal))
      have hWdisjH : ∀ w ∈ W, w ∉ gluing.H := fun w hw hwH ↦ by
        have : w.val.2 ∈ cone β := hw.2
        rw [show w.val.2 = ∞ from hwH] at this
        exact infty_notMem_cone β this
      have hWdisjK : ∀ w ∈ W, w ∉ gluing.K := fun w hw hwK ↦ by
        have : w.val.1 ∈ cone α := hw.1
        rw [show w.val.1 = ∞ from hwK] at this
        exact infty_notMem_cone α this
      obtain ⟨V, hV, hyV, hVW, hqV⟩ :=
        shrink_plank_clopen y W hW (by simp [W, hα, hβ, coe_mem_cone_iff]) q
      let U : Set Corkscrew := {p : Corkscrew | ∃ w ∈ V, p = gluing.chart k w}
      have hpre : ∀ n : ℤ, gluing.chart n ⁻¹' U = if n = k then V else ∅ := fun n ↦ by
        ext w
        simp only [Set.mem_preimage, U, Set.mem_ofPred_eq]
        constructor
        · rintro ⟨w', hw'V, h1⟩
          obtain ⟨hs, rfl⟩ := DoubleJones.Space.point.inj h1
          have hwH : w ∉ gluing.H := hWdisjH w (hVW hw'V)
          have hwK : w ∉ gluing.K := hWdisjK w (hVW hw'V)
          simp only [DoubleJones.Data.slot, hwH, hwK, ↓reduceIte] at hs
          simp [hs, hw'V]
        · split_ifs with hn
          · intro hwV; subst hn; exact ⟨w, hwV, rfl⟩
          · intro h; exact h.elim
      have hUcl : IsClopen U := by
        refine isClopen_of_bounded_layers U (by rintro ⟨_, _, h⟩; cases h)
          (by rintro ⟨_, _, h⟩; cases h) (|k| + 1) (fun n hn ↦ ?_) fun n ↦ ?_
        · rw [hpre n]
          have : n ≠ k := fun h ↦ by subst h; linarith
          simp [this]
        · rw [hpre n]
          split_ifs
          · exact hV
          · exact isClopen_empty
      refine ⟨U, hUcl, ⟨y, hyV, by simp [DoubleJones.Data.chart, DoubleJones.Data.slot, hH, hK]⟩,
        ?_⟩
      rintro ⟨w, hwV, h1⟩
      have hwy : w = y := hqV _ w h1 hwV
      subst hwy
      exact hq (h1.trans (by simp [DoubleJones.Data.chart, DoubleJones.Data.slot, hH, hK]))

private theorem totallyDisconnectedSpace_corkscrew : TotallyDisconnectedSpace Corkscrew := by
  refine ⟨fun S _ hS x hx y hy ↦ ?_⟩
  by_contra hxy
  have hnotPt : ∀ (k : ℤ) (z : Plank), DoubleJones.Space.point k z ∈ S →
      ∀ q ∈ S, q = DoubleJones.Space.point k z := by
    intro k z hmem q hqS
    by_contra hne
    obtain ⟨U, hU, hzU, hqU⟩ := exists_clopen_point_sep k z q hne
    rcases isPreconnected_iff_subset_of_disjoint.1 hS U Uᶜ hU.isOpen hU.isClosed.isOpen_compl
      (fun w _ ↦ em (w ∈ U)) (by simp) with h1 | h2
    · exact hqU (h1 hqS)
    · exact h2 hmem hzU
  rcases x with _ | _ | ⟨k, z⟩
  · rcases y with _ | _ | ⟨k, z⟩
    · exact hxy rfl
    · obtain ⟨U, V, hUo, hVo, hnegU, hposV, hUV⟩ := t2_separation hxy
      have hcov : S ⊆ U ∪ V := fun w hw ↦ by
        rcases w with _ | _ | ⟨k, z⟩
        · exact Or.inl hnegU
        · exact Or.inr hposV
        · exact (by cases hnotPt k z hw .neg hx)
      rcases isPreconnected_iff_subset_of_disjoint.1 hS U V hUo hVo hcov
        (Set.eq_empty_of_subset_empty (Set.inter_subset_right.trans
          (Set.disjoint_iff_inter_eq_empty.1 hUV).subset)) with h1 | h2
      · exact Set.disjoint_left.1 hUV (h1 hy) hposV
      · exact Set.disjoint_left.1 hUV hnegU (h2 hx)
    · exact hxy (hnotPt k z hy .neg hx)
  · rcases y with _ | _ | ⟨k, z⟩
    · obtain ⟨U, V, hUo, hVo, hposU, hnegV, hUV⟩ := t2_separation hxy
      have hcov : S ⊆ U ∪ V := fun w hw ↦ by
        rcases w with _ | _ | ⟨k, z⟩
        · exact Or.inr hnegV
        · exact Or.inl hposU
        · exact (by cases hnotPt k z hw .pos hx)
      rcases isPreconnected_iff_subset_of_disjoint.1 hS U V hUo hVo hcov
        (Set.eq_empty_of_subset_empty (Set.inter_subset_right.trans
          (Set.disjoint_iff_inter_eq_empty.1 hUV).subset)) with h1 | h2
      · exact Set.disjoint_left.1 hUV (h1 hy) hnegV
      · exact Set.disjoint_left.1 hUV hposU (h2 hx)
    · exact hxy rfl
    · exact hxy (hnotPt k z hy .pos hx)
  · exact hxy (hnotPt k z hx y hy).symm

/-- TBE-OP-5173 holds: `RegularNotCompletelyRegular.SquareCorkscrew.Corkscrew` witnesses the
row. -/
theorem proved :
    OtherPropertiesRowMUA4x030RegularAndTotallyDisconnectedAndNotZeroDimensioH44ECBF :=
  ⟨Corkscrew, inferInstance,
    inferInstance, inferInstance,
    totallyDisconnectedSpace_corkscrew,
    fun _ ↦ not_completelyRegularSpace inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5173
