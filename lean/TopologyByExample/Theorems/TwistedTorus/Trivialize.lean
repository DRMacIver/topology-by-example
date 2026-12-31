/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedTorus.Projection

/-!
# Local triviality with a product of circles as fibre

Above one sheet, projection to the bundle and projection to a product of
the open base set with the torus are quotient maps with the same fibres.
They identify the two spaces over the chosen open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwistedTorus

open Topology Set Function

private theorem quotient_homeomorph {S X Y : Type*} [TopologicalSpace S]
    [TopologicalSpace X] [TopologicalSpace Y] {f : S → X} {g : S → Y}
    (hf : IsQuotientMap f) (hg : IsQuotientMap g)
    (he : ∀ a b, f a = f b ↔ g a = g b) : ∃ e : X ≃ₜ Y, ∀ a, e (f a) = g a := by
  choose s hs using hf.surjective
  have hc : (g ∘ s) ∘ f = g := funext fun a ↦ (he _ _).mp (hs (f a))
  have hq : IsQuotientMap (g ∘ s) := hf.of_comp_iff.mp (hc.symm ▸ hg)
  have hi : Injective (g ∘ s) := by
    intro a b h
    exact (hs a).symm.trans (((he _ _).mpr h).trans (hs b))
  have hh := isHomeomorph_iff_isQuotientMap_injective.mpr ⟨hq, hi⟩
  exact ⟨hh.homeomorph _, fun a ↦ congrFun hc a⟩

variable {Γ X U : Type*} [Group Γ] [TopologicalSpace X] [TopologicalSpace U]
  [MulAction Γ U] {p : U → X} {n : ℕ} (ρ : Γ →* Equiv.Perm (Fin (n + 1)))
  (hp : IsQuotientCoveringMap p Γ)

private theorem trivialize_sheet (e : OpenPartialHomeomorph U X) (he : p = e) :
    ∃ h : ↥(projection ρ hp ⁻¹' e.target) ≃ₜ (e.target × Torus n),
      ∀ z, (h z).1.val = projection ρ hp z.val := by
  let a : e.source × Plane (Fin (n + 1)) → U × Plane (Fin (n + 1)) :=
    Prod.map Subtype.val id
  have ha : IsOpenMap a := e.open_source.isOpenMap_subtypeVal.prodMap IsOpenMap.id
  have hc : Continuous a := continuous_subtypeVal.prodMap continuous_id
  have hm (x) : q ρ (a x) ∈ projection ρ hp ⁻¹' e.target := by
    change p x.1.val ∈ e.target
    rw [he]
    exact e.map_source x.1.property
  let f := (projection ρ hp ⁻¹' e.target).codRestrict (q ρ ∘ a) hm
  have hf : IsQuotientMap f := by
    refine (((cover ρ hp).isCoveringMap.isOpenMap.comp ha).codRestrict hm).isQuotientMap
      (((q_continuous ρ).comp hc).subtype_mk _) ?_
    rintro ⟨z, hz⟩
    obtain ⟨⟨u, v⟩, rfl⟩ := q_surjective ρ z
    have h : p u ∈ p '' e.source := by
      rw [he, e.image_source_eq_target, ← he]
      exact hz
    obtain ⟨w, hw, z, hz⟩ := sheet_onto hp ρ u v h
    exact ⟨(⟨w, hw⟩, z), Subtype.ext hz⟩
  let g := Prod.map e.toHomeomorphSourceTarget (torusMap n)
  have hg : IsQuotientMap g :=
    (e.toHomeomorphSourceTarget.isOpenQuotientMap.prodMap (torus_quotient n)).isQuotientMap
  have hfg (x y) : f x = f y ↔ g x = g y := by
    have hinj : InjOn p e.source := he.symm ▸ e.injOn
    rw [Subtype.ext_iff]
    change q ρ (x.1.val, x.2) = q ρ (y.1.val, y.2) ↔ _
    rw [sheet_eq hp ρ hinj]
    simp [g, Prod.map]
  obtain ⟨h, hh⟩ := quotient_homeomorph hf hg hfg
  refine ⟨h, fun z ↦ ?_⟩
  obtain ⟨x, rfl⟩ := hf.surjective z
  rw [hh]
  exact congrFun he.symm x.1.val

/-- The inverse image of a neighbourhood of each base point is a product
with an ordinary torus, by a homeomorphism over that neighbourhood. -/
theorem trivialize (x : X) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧
      ∃ h : ↥(projection ρ hp ⁻¹' V) ≃ₜ (V × Torus n),
        ∀ z, (h z).1.val = projection ρ hp z.val := by
  obtain ⟨u, rfl⟩ := hp.surjective x
  obtain ⟨e, hu, he⟩ := hp.isCoveringMap.isLocalHomeomorph u
  exact ⟨e.target, e.open_target, he.symm ▸ e.map_source hu, trivialize_sheet ρ hp e he⟩

end TopologyByExample.TwistedTorus
