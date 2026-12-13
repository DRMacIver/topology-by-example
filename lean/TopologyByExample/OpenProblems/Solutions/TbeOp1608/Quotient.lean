/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import Mathlib.Analysis.Convex.Segment

/-!
# Plane decompositions with a segment in each fiber

An equivalence relation with compact classes and both open and closed saturations
gives a continuous decomposition. A nontrivial line segment in a class is already
a decomposable subcontinuum, as witnessed by its two halves.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1608

open Set Topology Opit1GeneralContinuaAlgCp

private theorem decomposable_of_interval {X : Type} [TopologicalSpace X]
    (g : unitInterval → X) (hg : Continuous g) (hi : Function.Injective g) :
    ¬ IsHereditarilyIndecomposable X := by
  intro h
  have hn : (range g).Nontrivial :=
    ⟨g 0, mem_range_self _, g 1, mem_range_self _, hi.ne zero_ne_one⟩
  have hs := (h.2 _ (isCompact_range hg) (isConnected_range hg) hn)
  let f := rangeFactorization g
  have hf : Continuous f := hg.subtype_mk _
  have hin : Function.Injective f := fun _ _ he ↦ hi (congrArg Subtype.val he)
  let t : unitInterval := ⟨1/2, by constructor <;> norm_num⟩
  have ht : 0 < t := show (0 : ℝ) < 1/2 by norm_num
  have ht' : t < 1 := show (1 : ℝ)/2 < 1 by norm_num
  refine hs.2 ⟨hs.1, f '' Iic t, f '' Ici t, isClosed_Iic.isCompact.image hf,
    isConnected_Iic.image _ hf.continuousOn, ?_, isClosed_Ici.isCompact.image hf,
    isConnected_Ici.image _ hf.continuousOn, ?_, ?_⟩
  · intro he
    have hh := (hin.mem_set_image (s := Iic t) (a := 1)).mp (he ▸ mem_univ _)
    exact ht'.not_ge hh
  · intro he
    have hh := (hin.mem_set_image (s := Ici t) (a := 0)).mp (he ▸ mem_univ _)
    exact ht.not_ge hh
  · rw [← image_union, Iic_union_Ici, image_univ]
    exact eq_univ_of_forall fun ⟨_, x, hx⟩ ↦ ⟨x, Subtype.ext hx⟩

private theorem not_hi {C : Set (ℝ × ℝ)} {a b : ℝ × ℝ} (h : a ≠ b)
    (hs : segment ℝ a b ⊆ C) : ¬ IsHereditarilyIndecomposable C := by
  rw [segment_eq_image_lineMap] at hs
  let g (t : unitInterval) : C :=
    ⟨AffineMap.lineMap a b t.val, hs (mem_image_of_mem _ t.property)⟩
  refine decomposable_of_interval g ?_ ?_
  · exact (continuous_const.lineMap continuous_const continuous_subtypeVal).subtype_mk _
  · exact fun _ _ he ↦ Subtype.ext
      (AffineMap.lineMap_injective ℝ h (congrArg Subtype.val he))

private theorem hausdorff_of_closed_map {Y : Type} [TopologicalSpace Y]
    (p : ℝ × ℝ → Y) (hc : IsClosedMap p) (hs : Function.Surjective p)
    (hk : ∀ y, IsCompact (p ⁻¹' {y})) : T2Space Y := by
  constructor
  intro y z h
  have hd : Disjoint (p ⁻¹' {y}) (p ⁻¹' {z}) :=
    disjoint_left.mpr fun x hxy hxz ↦ h ((show p x = y from hxy).symm.trans hxz)
  obtain ⟨U, V, hu, hv, hU, hV, hd'⟩ :=
    normal_separation (hk y).isClosed (hk z).isClosed hd
  refine ⟨(p '' Uᶜ)ᶜ, (p '' Vᶜ)ᶜ, (hc _ hu.isClosed_compl).isOpen_compl,
    (hc _ hv.isClosed_compl).isOpen_compl, ?_, ?_, ?_⟩
  · rintro ⟨x, hx, he⟩
    exact hx (hU he)
  · rintro ⟨x, hx, he⟩
    exact hx (hV he)
  · refine disjoint_left.mpr fun t ht ht' ↦ ?_
    obtain ⟨x, rfl⟩ := hs t
    exact disjoint_left.mp hd' (show x ∈ U by by_contra hn; exact ht ⟨x, hn, rfl⟩)
      (show x ∈ V by by_contra hn; exact ht' ⟨x, hn, rfl⟩)

/-- A continuous partition of the plane into nonseparating continua containing
line segments refutes Rogers's assertion. -/
public theorem disprove_of_classes (R : (ℝ × ℝ) → (ℝ × ℝ) → Prop) (he : Equivalence R)
    (ho : ∀ U : Set (ℝ × ℝ), IsOpen U → IsOpen {x | ∃ y ∈ U, R x y})
    (hc : ∀ F : Set (ℝ × ℝ), IsClosed F → IsClosed {x | ∃ y ∈ F, R x y})
    (hk : ∀ x, IsCompact {y | R x y}) (hn : ∀ x, IsConnected {y | R x y})
    (hco : ∀ x, IsConnected ({y | R x y}ᶜ))
    (hs : ∀ x, ∃ a b : ℝ × ℝ, a ≠ b ∧ segment ℝ a b ⊆ {y | R x y}) :
    ¬ RogersContinuousPlaneDecompositionHereditarilyIndecomposable := by
  let S : Setoid (ℝ × ℝ) := ⟨R, he⟩
  let p := Quotient.mk S
  have hq : IsQuotientMap p := isQuotientMap_quotient_mk'
  have eq (x y) : p x = p y ↔ R x y := Quotient.eq
  have sat (U : Set (ℝ × ℝ)) : p ⁻¹' (p '' U) = {x | ∃ y ∈ U, R x y} := by
    ext x
    exact ⟨fun ⟨y, hy, h⟩ ↦ ⟨y, hy, (eq x y).mp h.symm⟩,
      fun ⟨y, hy, h⟩ ↦ ⟨y, hy, ((eq x y).mpr h).symm⟩⟩
  have hpo : IsOpenMap p := fun U h ↦ hq.isOpen_preimage.mp (by rw [sat]; exact ho U h)
  have hpc : IsClosedMap p := fun U h ↦ hq.isClosed_preimage.mp (by rw [sat]; exact hc U h)
  have fiber (x) : p ⁻¹' {p x} = {y | R x y} :=
    Set.ext fun y ↦ (eq_comm (a := p y) (b := p x)).trans (eq x y)
  have compact (y) : IsCompact (p ⁻¹' {y}) := by
    obtain ⟨x, rfl⟩ := hq.surjective y
    rw [fiber]
    exact hk x
  have dec : IsContinuousDecomposition p := ⟨hausdorff_of_closed_map p hpc hq.surjective compact,
    hq.continuous, hpo, hpc, hq.surjective, compact⟩
  intro h
  have hf (y) : IsNonseparatingPlaneContinuum (p ⁻¹' {y}) ∧ (p ⁻¹' {y}).Nontrivial := by
    obtain ⟨x, rfl⟩ := hq.surjective y
    obtain ⟨a, b, hab, hsub⟩ := hs x
    rw [fiber]
    exact ⟨⟨hk x, hn x, hco x⟩, a, hsub (left_mem_segment ℝ a b),
      b, hsub (right_mem_segment ℝ a b), hab⟩
  obtain ⟨y, hy⟩ := h _ p dec hf
  obtain ⟨x, rfl⟩ := hq.surjective y
  rw [fiber] at hy
  obtain ⟨a, b, hab, hsub⟩ := hs x
  exact not_hi hab hsub hy

end TopologyByExample.OpenProblems.Solutions.TbeOp1608
