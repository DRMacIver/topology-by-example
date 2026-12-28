/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IdealPointInterpolate
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Supported homeomorphisms on cylinders

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.IdealPoint

namespace Chart

variable {X B : Type} [TopologicalSpace X] [TopologicalSpace B]
    [AddGroup X] [IsTopologicalAddGroup X] [AddGroup B] [IsTopologicalAddGroup B]

/-- A continuous right inverse, whether additive or not, splits off the
kernel as a topological factor. -/
def split (p : X →+ B) (hp : Continuous p) (s : B → X) (hs : Continuous s)
    (h : RightInverse s p) : X ≃ₜ B × p.ker where
  toFun x := (p x, ⟨x - s (p x), by rw [AddMonoidHom.mem_ker, map_sub, h _, sub_self]⟩)
  invFun q := q.2.val + s q.1
  left_inv x := sub_add_cancel _ _
  right_inv q := by
    have ht : p (q.2.val + s q.1) = q.1 := by
      rw [map_add, show p q.2.val = 0 from q.2.property, h _, zero_add]
    refine Prod.ext ht (Subtype.ext ?_)
    change q.2.val + s q.1 - s (p (q.2.val + s q.1)) = q.2.val
    rw [ht, add_sub_cancel_right]
  continuous_toFun := by
    refine hp.prodMk ?_
    exact Continuous.subtype_mk (continuous_id.sub (hs.comp hp)) _
  continuous_invFun := by
    exact (continuous_subtypeVal.comp continuous_snd).add (hs.comp continuous_fst)

open GroupProduct

omit [AddGroup B] [IsTopologicalAddGroup B] in
/-- Transitivity on the base and a path of translations in the fibre
give transitivity with support in the cylinder. -/
theorem cylinder [CompletelyRegularSpace B] [PathConnectedSpace X] {U : Set B}
    (ho : IsOpen U) (ht : ∀ a ∈ U, ∀ b ∈ U, ∃ e : B ≃ₜ B, e a = b ∧ ∀ z, z ∉ U → e z = z)
    (a b : B × X) (ha : a.1 ∈ U) (hb : b.1 ∈ U) :
    ∃ e : B × X ≃ₜ B × X, e a = b ∧ ∀ z, z.1 ∉ U → e z = z := by
  obtain ⟨e, he, hf⟩ := ht _ ha _ hb
  obtain ⟨f, hfb, hfo⟩ :=
    by_path (PathConnectedSpace.joined (-a.2 + b.2) (0 : X)) b.1 Uᶜ ho.isClosed_compl
      (not_not.mpr hb)
  refine ⟨(e.prodCongr (Homeomorph.refl X)).trans (shear f), ?_, fun z hz ↦ ?_⟩
  · change (e a.1, a.2 + f (e a.1)) = b
    rw [he, hfb, ← add_assoc, add_neg_cancel, zero_add]
  change (e z.1, z.2 + f (e z.1)) = z
  rw [hf _ hz, hfo hz, add_zero]

omit [IsTopologicalAddGroup B] in
/-- A finite projection with a section allows supported moves upstairs. -/
theorem refine_cylinder [PathConnectedSpace X] [CompletelyRegularSpace B]
    [StronglyLocallyHomogeneousSpace B] (p : X →+ B) (hp : Continuous p)
    (s : B → X) (hs : Continuous s) (h : RightInverse s p)
    {x : X} {W : Set B} (ho : IsOpen W) (hx : p x ∈ W) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U ⊆ p ⁻¹' W ∧
      ∀ a ∈ U, ∀ b ∈ U, ∃ e : X ≃ₜ X, e a = b ∧ ∀ z, z ∉ U → e z = z := by
  let e := split p hp s hs h
  have : PathConnectedSpace (B × p.ker) := e.pathConnectedSpace
  have : PathConnectedSpace p.ker :=
    (show Surjective (Prod.snd : B × p.ker → p.ker) from fun z ↦ ⟨(0, z), rfl⟩).pathConnectedSpace
      continuous_snd
  obtain ⟨V, hv, hxv, hsub, ht⟩ := StronglyLocallyHomogeneousSpace.out _ W ho hx
  refine ⟨p ⁻¹' V, hv.preimage hp, hxv, preimage_mono hsub, fun a ha b hb ↦ ?_⟩
  obtain ⟨f, hf, hg⟩ := cylinder hv ht (e a) (e b) ha hb
  refine ⟨(e.trans f).trans e.symm, e.symm_apply_eq.mpr hf, fun z hz ↦ ?_⟩
  exact e.symm_apply_eq.mpr (hg (e z) hz)

end Chart

end TopologyByExample.IdealPoint
