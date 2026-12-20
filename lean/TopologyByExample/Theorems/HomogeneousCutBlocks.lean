/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomogeneousCutStabilizers

/-!
# Inheriting countable dense homogeneity through open blocks

A nonempty open set whose distinct translates are disjoint inherits CDH. We
repeat prescribed dense sets on its translates, adapting the component
argument in `cdh_component_of_open`. This recovers the component theorem of
Fitzpatrick and Lauer without any metrizability or separation assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomogeneousCut

variable {X : Type*} [TopologicalSpace X]

variable [SeparableSpace X] [CountableDenseHomogeneousSpace X]

/-- A nonempty open subset of a separable CDH space is CDH whenever
its distinct translates under homeomorphisms are pairwise disjoint. -/
theorem cdh_open_block {B : Set X} (ho : IsOpen B) (hb : B.Nonempty)
    (h : ∀ f g : X ≃ₜ X, f '' B ≠ g '' B → Disjoint (f '' B) (g '' B)) :
    CountableDenseHomogeneousSpace B := by
  classical
  let I := range fun f : X ≃ₜ X ↦ f '' B
  have hd : Pairwise (fun i j : I ↦ Disjoint i.val j.val) := by
    rintro ⟨_, f, rfl⟩ ⟨_, g, rfl⟩ hne
    exact h f g (fun he ↦ hne (Subtype.ext he))
  have : Countable I := hd.countable_of_isOpen_disjoint
    (by rintro ⟨_, f, rfl⟩; exact f.isOpenMap B ho)
    (by rintro ⟨_, f, rfl⟩; exact hb.image _)
  have he (i : I) : Nonempty (B ≃ₜ i.val) := by
    obtain ⟨f, hf⟩ := i.property
    exact ⟨f.subtype fun z ↦ by rw [← hf, f.injective.mem_set_image]⟩
  let e := fun i ↦ Classical.choice (he i)
  obtain ⟨D, hD, hdD⟩ := exists_countable_dense X
  let lift (A : Set B) := (D \ ⋃ i : I, i.val) ∪ ⋃ i : I, Subtype.val '' (e i '' A)
  have count {A : Set B} (ha : A.Countable) : (lift A).Countable :=
    (hD.mono sdiff_subset).union (countable_iUnion fun i ↦ (ha.image (e i)).image _)
  have dense {A : Set B} (ha : Dense A) : Dense (lift A) := by
    apply dense_iff_inter_open.mpr
    intro U hu hn
    obtain ⟨x, hx, hxd⟩ := hdD.inter_open_nonempty U hu hn
    by_cases hm : x ∈ ⋃ i : I, i.val
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hm
      have hdi := (e i).surjective.denseRange.dense_image (e i).continuous ha
      obtain ⟨a, ha', hU⟩ := hdi.exists_mem_open (hu.preimage continuous_subtypeVal)
        ⟨⟨x, hi⟩, hx⟩
      exact ⟨a.val, hU, Or.inr (mem_iUnion.mpr ⟨i, a, ha', rfl⟩)⟩
    exact ⟨x, hx, Or.inl ⟨hxd, hm⟩⟩
  have trace (A : Set B) (i : I) (z : i.val) : z.val ∈ lift A ↔ z ∈ e i '' A := by
    constructor
    · rintro (hz | hz)
      · exact (hz.2 (mem_iUnion.mpr ⟨i, z.property⟩)).elim
      obtain ⟨j, w, hw, hwz⟩ := mem_iUnion.mp hz
      have : j = i := by_contra fun hne ↦
        disjoint_left.mp (hd hne) w.property (hwz.symm ▸ z.property)
      subst j
      exact (Subtype.ext hwz : w = z) ▸ hw
    exact fun hz ↦ Or.inr (mem_iUnion.mpr ⟨i, z, hz, rfl⟩)
  constructor
  intro A C hA hdA hC hdC
  obtain ⟨f, hf⟩ := CountableDenseHomogeneousSpace.out (lift A) (lift C)
    (count hA) (dense hdA) (count hC) (dense hdC)
  let i : I := ⟨B, Homeomorph.refl X, by simp⟩
  let j : I := ⟨f '' B, f, rfl⟩
  let g : i.val ≃ₜ j.val := f.subtype fun z ↦ f.injective.mem_set_image.symm
  let F := ((e i).trans g).trans (e j).symm
  refine ⟨F, ?_⟩
  ext z
  obtain ⟨a, rfl⟩ := F.surjective z
  rw [F.injective.mem_set_image]
  change a ∈ A ↔ (e j).symm (g (e i a)) ∈ C
  rw [← mem_preimage, (e j).preimage_symm, ← trace, ← hf]
  change a ∈ A ↔ f (e i a).val ∈ f '' lift A
  rw [f.injective.mem_set_image, trace, (e _).injective.mem_set_image]

/-- The component theorem of Fitzpatrick and Lauer.
Every component of a separable CDH space is CDH. -/
theorem cdh_component (p : X) : CountableDenseHomogeneousSpace (connectedComponent p) := by
  by_cases ht : (connectedComponent p).Nontrivial
  · apply cdh_open_block (isClopen_component ht).isOpen ⟨p, mem_connectedComponent⟩
    have h (e : X ≃ₜ X) : e '' connectedComponent p = connectedComponent (e p) := by
      ext z
      obtain ⟨w, rfl⟩ := e.surjective z
      rw [e.injective.mem_set_image, map_component_iff]
    intro f g
    rw [h, h]
    exact connectedComponent_disjoint
  have : Subsingleton (connectedComponent p) :=
    ⟨fun x y ↦ Subtype.ext (Set.not_nontrivial_iff.mp ht x.property y.property)⟩
  constructor
  intro A C _ ha _ hc
  obtain ⟨a, ha'⟩ := ha.exists_mem_open isOpen_univ ⟨⟨p, mem_connectedComponent⟩, trivial⟩
  obtain ⟨c, hc'⟩ := hc.exists_mem_open isOpen_univ ⟨⟨p, mem_connectedComponent⟩, trivial⟩
  refine ⟨Homeomorph.refl _, ?_⟩
  ext x
  exact iff_of_true ⟨a, ha'.1, Subsingleton.elim _ _⟩ (Subsingleton.elim c x ▸ hc'.1)

/-- An open block in a separable CDH space is automatically clopen. -/
theorem isClopen_open_block {B : Set X} (ho : IsOpen B)
    (h : ∀ f g : X ≃ₜ X, f '' B ≠ g '' B → Disjoint (f '' B) (g '' B)) :
    IsClopen B := by
  let A := ⋃ f : X ≃ₜ X, f '' B
  have hs : B ⊆ A := fun x hx ↦ mem_iUnion.mpr ⟨Homeomorph.refl X, x, hx, rfl⟩
  have hi : IsOpen Aᶜ := by
    have hh : ∀ g : X ≃ₜ X, (∀ z ∈ (∅ : Finset X), g z = z) → ∀ z, g z ∈ Aᶜ ↔ z ∈ Aᶜ := by
      intro g _ z
      apply not_congr
      constructor
      · intro hg
        obtain ⟨f, x, hx, he⟩ := mem_iUnion.mp hg
        exact mem_iUnion.mpr ⟨f.trans g.symm, x, hx, by
          rw [Homeomorph.trans_apply, he, g.symm_apply_apply]⟩
      intro hz
      obtain ⟨f, x, hx, rfl⟩ := mem_iUnion.mp hz
      exact mem_iUnion.mpr ⟨f.trans g, x, hx, rfl⟩
    simpa using isOpen_off ∅ hh
  refine ⟨isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr ?_), ho⟩
  intro x hx
  by_cases ha : x ∈ A
  · obtain ⟨f, hf⟩ := mem_iUnion.mp ha
    have hd : Disjoint (f '' B) B := by
      have he : Homeomorph.refl X '' B = B := by simp
      have hn : f '' B ≠ Homeomorph.refl X '' B := fun heq ↦ hx ((heq.trans he) ▸ hf)
      simpa only [he] using h _ _ hn
    exact ⟨_, fun _ hz ↦ disjoint_left.mp hd hz, f.isOpenMap _ ho, hf⟩
  exact ⟨Aᶜ, compl_subset_compl.mpr hs, hi, ha⟩

end TopologyByExample.HomogeneousCut
