/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CollarExtension
public import TopologyByExample.Theorems.CellLike.CollapseProbe

/-!
# Recovering the original boundary in the skeleton

If the collapsed map on the boundary extends in the skeleton,
so does the original map. The collar interpolates using the
edge deformation, hence never leaves the prescribed carrier.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

namespace Weights

open Geo

variable {P : Type} [Fintype P] {s : Finset P} {o : P} {n : ℕ} [NeZero n]

omit [NeZero n] in
theorem boundary_lift (ho : o ∈ s) {f : Geo n → Weights P}
    (hf : ContinuousOn f {x | Boundary x}) (hm : ∀ x, Boundary x → f x ∈ Skel 3 s) :
    ∃ b : Geo n → Skel 3 s, ContinuousOn b {x | Boundary x} ∧
      ∀ x, Boundary x → (b x).val = f x := by
  classical
  let b : Geo n → Skel 3 s := fun x ↦ if h : Boundary x then ⟨f x, hm x h⟩ else apex ho
  have eb (x : Geo n) (h : Boundary x) : (b x).val = f x := by
    unfold b
    rw [dite_eq_left h]
  refine ⟨b, ?_, eb⟩
  rw [continuousOn_iff_continuous_domRestrict] at hf ⊢
  have e : Continuous (fun z : {x : Geo n // Boundary x} ↦ (b z.val).val) :=
    hf.congr fun z ↦ (eb z.val z.property).symm
  exact Continuous.subtype_mk e fun z ↦ (b z.val).property

private theorem restore {X : Type} [TopologicalSpace X] {b : Geo n → X}
    (hb : ContinuousOn b {x | Boundary x}) (k : I → X → X)
    (hk : Continuous (fun z : I × X ↦ k z.1 z.2)) (hk₀ : ∀ x, k 0 x = x)
    {g : Geo n → X} (hg : Continuous g) (he : ∀ x, Boundary x → k 1 (b x) = g x) :
    ∃ u : Geo n → X, Continuous u ∧ ∀ x, Boundary x → u x = b x := by
  let H := fun z : I × Geo n ↦ k z.1 (b z.2)
  have ht : ContinuousOn (fun z : I × Geo n ↦ (z.1, b z.2)) {z | Boundary z.2} :=
    continuous_fst.continuousOn.prodMk (hb.comp continuous_snd.continuousOn fun _ h ↦ h)
  have hH : ContinuousOn H {z | Boundary z.2} := hk.comp_continuousOn ht
  obtain ⟨u, hu, eu⟩ := extend_boundary (H := H) hH hg he
  exact ⟨u, hu, fun x hx ↦ (eu x hx).trans (hk₀ _)⟩

theorem uncollapse (ho : o ∈ s) {f : Geo n → Weights P}
    (hf : ContinuousOn f {x | Boundary x}) (hm : ∀ x, Boundary x → f x ∈ Skel 3 s)
    {g : Geo n → Skel 3 s} (hg : Continuous g)
    (he : ∀ x, Boundary x → collapse ho (f x) = g x) :
    ∃ u : Geo n → Weights P, Continuous u ∧ (∀ x, u x ∈ Skel 3 s) ∧
      ∀ x, Boundary x → u x = f x := by
  obtain ⟨b, hb, eb⟩ := boundary_lift ho hf hm
  have he' (x : Geo n) (h : Boundary x) : deform ho 1 (b x) = g x :=
    (collapse_eq ho (b x)).symm.trans ((congrArg (collapse ho) (eb x h)).trans (he x h))
  obtain ⟨u, hu, eu⟩ := restore hb (deform ho) (continuous_deform ho) (deform_zero ho) hg he'
  exact ⟨fun x ↦ (u x).val, continuous_subtypeVal.comp hu, fun x ↦ (u x).property,
    fun x hx ↦ (congrArg Subtype.val (eu x hx)).trans (eb x hx)⟩

end Weights

end TopologyByExample.CellLike
