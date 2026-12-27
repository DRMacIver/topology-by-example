/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Transport
public import Mathlib.Topology.Maps.Proper.Basic

/-!
# Topological group structure on a compact connected cover

Lift translations to the connected total space with a prescribed image
of the basepoint. Uniqueness yields the group axioms and makes the
kernel central. Inversion is continuous by the closed graph criterion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact

namespace RegularCover

variable {W G : Type} [TopologicalSpace W] [CompactSpace W] [T2Space W]
  [ConnectedSpace W] [TopologicalSpace G] [Group G] [IsTopologicalGroup G]
  [T2Space G] {q : W → G} (h : RegularCover q)

omit [ConnectedSpace W] in
private theorem topological [Group W] (hc : Continuous (uncurry (· * ·) : W × W → W)) :
    IsTopologicalGroup W := by
  refine { continuous_mul := hc, continuous_inv := continuous_of_isClosed_graph ?_ }
  have eq : (Inv.inv : W → W).graph = {p : W × W | p.1 * p.2 = 1} := by
    ext p
    exact inv_eq_iff_mul_eq_one
  rw [eq]
  exact isClosed_eq hc continuous_const

include h

omit [ConnectedSpace W] [T2Space W] [Group G] [IsTopologicalGroup G] in
/-- A connected subset meeting an entire fibre forces the total space connected. -/
theorem connected [ConnectedSpace G] {P : Type} [TopologicalSpace P] [ConnectedSpace P]
    {p : P → W} (hp : Continuous p) (b : G)
    (hb : ∀ x, q x = b → x ∈ range p) : ConnectedSpace W := by
  let a : W := p (Classical.arbitrary P)
  have cl (U : Set W) (hu : IsClopen U) (hne : U.Nonempty) :
      (p ⁻¹' U : Set P) = univ := by
    have he : (q '' U : Set G) = univ := IsClopen.eq_univ
      ⟨(hu.1.isCompact.image h.cont).isClosed, h.openMap _ hu.2⟩ (hne.image q)
    obtain ⟨x, hx, e⟩ : b ∈ q '' U := he ▸ mem_univ _
    obtain ⟨y, rfl⟩ := hb x e
    exact (hu.preimage hp).eq_univ ⟨y, hx⟩
  refine connectedSpace_iff_clopen.mpr ⟨⟨a⟩, fun U hu ↦ ?_⟩
  by_cases hne : U.Nonempty
  · right
    by_contra hne'
    have he := cl _ hu.compl (by simpa [← Set.ne_empty_iff_nonempty] using hne')
    have h₁ : a ∈ U := show Classical.arbitrary P ∈ p ⁻¹' U from cl _ hu hne ▸ mem_univ _
    have h₂ : a ∈ Uᶜ := show Classical.arbitrary P ∈ p ⁻¹' Uᶜ from he ▸ mem_univ _
    exact h₂ h₁
  · exact Or.inl (not_nonempty_iff_eq_empty.mp hne)

/-- Every connected compact regular cover of a Hausdorff topological group
is a topological group cover, once we specify the identity in the fibre of 1. -/
theorem group {o : W} (ho : q o = 1) :
    ∃ _ : Group W, IsTopologicalGroup W ∧ (1 : W) = o ∧
      (∀ x y, q (x * y) = q x * q y) ∧ (∀ z, q z = 1 → ∀ w, z * w = w * z) ∧
      ∀ f : W → W, Continuous f → (∀ w, q (f w) = q w) → ∀ w, f w = f o * w := by
  have : ConnectedSpace G := h.surj.connectedSpace h.cont
  choose M hc hu he using fun x ↦ h.lift o x (q x) (by rw [ho, mul_one])
  have hu' : M o = id := h.unique (hc o) continuous_id
    (fun x ↦ by rw [he, ho, one_mul, id_eq]) (hu o)
  have assoc (x y z : W) : M (M x y) z = M x (M y z) := by
    have eq : M (M x y) = M x ∘ M y := h.unique (hc _) ((hc x).comp (hc y))
      (fun a ↦ by rw [comp_apply, he, he, he, he, mul_assoc]) (a := o)
      (by rw [comp_apply, hu, hu])
    exact congrFun eq z
  have inv (x : W) : ∃ y, M y x = o := by
    obtain ⟨f, hf, hf₀, eq⟩ := h.lift x o (q x)⁻¹ (by rw [ho, inv_mul_cancel])
    have e : M (f o) = f := h.unique (hc _) hf (fun y ↦ by
      rw [he, eq, eq, ho, mul_one]) (hu _)
    exact ⟨f o, by rw [e, hf₀]⟩
  choose i hi using inv
  let : Group W := {
    mul := M
    mul_assoc := assoc
    one := o
    one_mul := fun x ↦ congrFun hu' x
    mul_one := hu
    inv := i
    inv_mul_cancel := hi }
  have tg := topological (W := W) (h.joint ho hc hu he)
  refine ⟨inferInstance, tg, rfl, he, fun z hz w ↦ ?_, fun f hf eq w ↦ ?_⟩
  · have e : (fun a ↦ z * a) = (fun a ↦ a * z) :=
      h.unique (continuous_const.mul continuous_id) (continuous_id.mul continuous_const)
        (fun x ↦ by
          change q (M z x) = q (M x z)
          rw [he, he, hz, one_mul, mul_one]) (a := 1)
        (by rw [one_mul, mul_one])
    exact congrFun e w
  · have e : f = M (f o) := h.unique hf (hc _) (fun x ↦ by
      rw [he, eq, eq, ho, one_mul]) (hu _).symm
    exact congrFun e w

end RegularCover

end TopologyByExample.MaltsevCompact
