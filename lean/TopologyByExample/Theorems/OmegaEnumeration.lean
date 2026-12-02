/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SelectionCovers

/-!
# Countable subfamilies of omega covers

In a second-countable space, finite unions of members of a fixed countable
basis give countably many finite-set neighbourhoods. Choosing one cover
member above each eligible finite union produces a countable omega subcover.
This bridges arbitrary cover families to enumerated open-cover constructions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

universe u
variable {X : Type u} [TopologicalSpace X] [SecondCountableTopology X]

/-- An open omega cover has a countable enumerated omega subcover. -/
theorem exists_omegaCover_enumeration {𝒰 : Set (Set X)} (ho : IsOpenCover 𝒰)
    (hω : IsOmegaCover 𝒰) :
    ∃ U : ℕ → Set X, (∀ n, U n ∈ 𝒰) ∧ ∀ F : Finset X, ∃ n, (↑F : Set X) ⊆ U n := by
  classical
  obtain ⟨B, hBc, _, hB⟩ := exists_countable_basis X
  let : Countable B := hBc.to_subtype
  let unionBasis : Finset B → Set X := fun F ↦ ⋃ b ∈ F, (b : Set X)
  let I := {F : Finset B // ∃ U ∈ 𝒰, unionBasis F ⊆ U}
  have he (i : I) : ∃ U ∈ 𝒰, unionBasis i.val ⊆ U := i.property
  choose U hU hiU using he
  have hfinite : ∀ F : Finset X, ∃ i : I, (↑F : Set X) ⊆ U i := by
    intro F
    obtain ⟨V, hV, hFV⟩ := hω.finite_subset F
    have hx : ∀ x : F, ∃ b ∈ B, x.val ∈ b ∧ b ⊆ V :=
      fun x ↦ hB.exists_subset_of_mem_open (hFV x.property) (ho.isOpen V hV)
    choose b hb hxb hbV using hx
    let G : Finset B := Finset.univ.image (fun x : F ↦ (⟨b x, hb x⟩ : B))
    have hG : unionBasis G ⊆ V := by
      intro y hy
      obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.mp hy
      obtain ⟨x, _, hxz⟩ := Finset.mem_image.mp hz
      subst z
      exact hbV x hyz
    let i : I := ⟨G, V, hV, hG⟩
    refine ⟨i, ?_⟩
    intro x hxF
    apply hiU i
    exact mem_iUnion₂.mpr ⟨⟨b ⟨x, hxF⟩, hb ⟨x, hxF⟩⟩,
      Finset.mem_image.mpr ⟨⟨x, hxF⟩, Finset.mem_univ _, rfl⟩, hxb ⟨x, hxF⟩⟩
  let : Nonempty I := ⟨(hfinite ∅).choose⟩
  obtain ⟨e, he⟩ := exists_surjective_nat I
  refine ⟨U ∘ e, fun n ↦ hU (e n), ?_⟩
  intro F
  obtain ⟨i, hi⟩ := hfinite F
  obtain ⟨n, hn⟩ := he i
  exact ⟨n, by simpa only [Function.comp_apply, hn] using hi⟩

end TopologyByExample.SelectionPrinciples
