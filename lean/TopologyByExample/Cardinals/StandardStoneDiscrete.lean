/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardStoneHyper
public import TopologyByExample.Cardinals.StandardDominatingOne
public import TopologyByExample.Spaces.UltrafilterDiscreteExtension
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Discrete extensions of an ultrafilter topology

The new points are closed discrete. At each point closure is tested
by a countable open neighbourhood, and tails in the ultrafilter copy
suffice to isolate that point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter

/-- A countable neighbourhood of a point suffices for testing closure there. -/
theorem tightness_le_of_countable_neighbourhoods {X : Type} [TopologicalSpace X]
    (h : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U.Countable) :
    tightness X ≤ ℵ₀ := by
  rw [tightness_le_iff le_rfl]
  intro A x hx
  obtain ⟨V, ho, hxV, hc⟩ := h x
  refine ⟨V ∩ A, inter_subset_right, le_aleph0_iff_set_countable.mpr
    (hc.mono inter_subset_left), mem_closure_iff.mpr ?_⟩
  intro U hU hxU
  obtain ⟨y, ⟨hyU, hyV⟩, hy⟩ := mem_closure_iff.mp hx _ (hU.inter ho) ⟨hxU, hxV⟩
  exact ⟨y, hyU, hyV, hy⟩

/-- A countable neighbourhood at each point gives countable pseudocharacter
in a T₁ space. -/
theorem pseudocharacter_le_of_countable_neighbourhoods {X : Type} [TopologicalSpace X]
    [T1Space X] (h : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U.Countable) :
    pseudocharacter X ≤ ℵ₀ := by
  rw [pseudocharacter_le_iff le_rfl]
  intro x
  obtain ⟨V, ho, hx, hc⟩ := h x
  let W := fun y : X ↦ ({y}ᶜ : Set X)
  refine ⟨insert V (W '' (V \ {x})), ?_, ?_, le_aleph0_iff_set_countable.mpr
    (((hc.mono sdiff_subset).image W).insert _)⟩
  · rintro _ (rfl | ⟨y, -, rfl⟩)
    · exact ho
    exact isClosed_singleton.isOpen_compl
  refine Subset.antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr (mem_sInter.mpr ?_))
  · by_contra hn
    have h : y ∈ V \ {x} := ⟨mem_sInter.mp hy _ (mem_insert _ _), hn⟩
    exact mem_sInter.mp hy (W y) (mem_insert_of_mem _ (mem_image_of_mem _ h)) rfl
  rintro _ (rfl | ⟨y, hy, rfl⟩)
  · exact hx
  exact fun he ↦ hy.2 (mem_singleton_iff.mp he).symm

open UltrafilterDiscreteExtension

private theorem hi : Function.Injective nat := fun _ _ h ↦ nat.inj h

private theorem ho (x : UltrafilterDiscreteExtension) (A : Set ℕ) (hA : A ∈ hyperfilter ℕ) :
    IsOpen (insert x (nat '' A)) :=
  Or.inr (mem_of_superset hA fun _ hn ↦ mem_insert_of_mem _ (mem_image_of_mem _ hn))

private theorem neighbourhoods (x : UltrafilterDiscreteExtension) :
    ∃ U : Set UltrafilterDiscreteExtension, IsOpen U ∧ x ∈ U ∧ U.Countable :=
  ⟨_, ho x Set.univ univ_mem, mem_insert _ _, ((countable_univ.image nat).insert x)⟩

theorem ultraDiscrete_size : #UltrafilterDiscreteExtension = ℵ₁ := by
  have hi : Function.Injective UltrafilterDiscreteExtension.ord :=
    fun _ _ h ↦ UltrafilterDiscreteExtension.ord.inj h
  refine le_antisymm ?_ (mk_omegaOne.ge.trans (mk_le_of_injective hi))
  have hu : Set.univ ⊆ range nat ∪ range UltrafilterDiscreteExtension.ord := by
    rintro (n | a) _
    exacts [Or.inl (mem_range_self n), Or.inr (mem_range_self a)]
  rw [← mk_univ]
  exact (mk_le_mk_of_subset hu).trans ((mk_union_le _ _).trans
    ((add_le_add (mk_range_le.trans (mk_nat.trans_le aleph0_lt_aleph_one.le))
      (mk_range_le.trans_eq mk_omegaOne)).trans_eq (add_eq_self aleph0_lt_aleph_one.le)))

theorem ultraDiscrete_extent : ℵ₁ ≤ extent UltrafilterDiscreteExtension := by
  let g := UltrafilterDiscreteExtension.ord
  have hg : Function.Injective g := fun _ _ h ↦ UltrafilterDiscreteExtension.ord.inj h
  rw [← mk_omegaOne, ← mk_range_eq _ hg]
  apply mk_le_extent
  · apply isOpen_compl_iff.mp
    exact Or.inr (mem_of_superset univ_mem fun n _ ↦ by simp [g])
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨_, ho x Set.univ univ_mem, Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨mem_insert _ _, hx⟩)⟩
  rintro _ ⟨h, a, rfl⟩
  exact h.resolve_right (by simp [g])

theorem ultraDiscrete_piCharacter : hyperCharacter ≤ piCharacter UltrafilterDiscreteExtension := by
  apply ultraCharacter_le_piCharacter_of_trace hyperfilter_le_cofinite hi
  · exact fun _ ha ↦ Or.inr (mem_of_superset ha (subset_preimage_image _ _))
  exact fun _ ho hn _ ↦ (isOpen_iff.mp ho).resolve_left hn.ne_empty

theorem ultraDiscrete_character : character UltrafilterDiscreteExtension ≤ hyperCharacter := by
  rw [character_le_iff aleph0_le_hyperCharacter]
  exact fun x ↦ local_base_of_trace (p := hyperfilter ℕ) le_rfl
    (fun _ h hx ↦ (isOpen_iff.mp h).resolve_left (nonempty_of_mem hx).ne_empty) (ho x)

theorem ultraDiscrete_weight : weight UltrafilterDiscreteExtension ≤ 𝔠 :=
  (weight_le_max_card_character _).trans (max_le
    ((card_le_iff aleph0_le_continuum).mpr (ultraDiscrete_size.trans_le aleph_one_le_continuum))
    (ultraDiscrete_character.trans hyperCharacter_le_continuum))

theorem ultraDiscrete_pseudocharacter : pseudocharacter UltrafilterDiscreteExtension ≤ ℵ₀ :=
  pseudocharacter_le_of_countable_neighbourhoods neighbourhoods

theorem ultraDiscrete_tightness : tightness UltrafilterDiscreteExtension ≤ ℵ₀ :=
  tightness_le_of_countable_neighbourhoods neighbourhoods

assert_standard_axioms ultraDiscrete_piCharacter
assert_standard_axioms ultraDiscrete_extent

end TopologyByExample.Cardinals.Standard
