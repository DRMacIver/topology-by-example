/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferRays

/-!
# Cardinality and discrete subsets of Prüfer surfaces

The zero section witnesses the size of the boundary family. Counting
points chart by chart gives the matching bound for discrete sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Pruefer

open Cardinal Set Topology TopologicalSpace Filter
open OpenProblems.Solutions.Sweep30E1

variable {A : Set ℝ}

private def code : PruferHalf → (ℝ × ℝ) ⊕ (ℝ × ℝ)
  | .upper x y _ => .inl (x, y)
  | .bdy a s => .inr (a, s)

private theorem code_injective : Function.Injective code := by
  rintro (⟨x, y, hx⟩ | ⟨a, s⟩) (⟨u, v, hu⟩ | ⟨b, t⟩) h <;> simp_all [code]

/-- The interior already has the cardinality of the continuum. -/
theorem cardinality (A : Set ℝ) : #(Space A) = 𝔠 := by
  apply le_antisymm
  · have h : #((ℝ × ℝ) ⊕ (ℝ × ℝ)) = 𝔠 := by
      simp only [mk_sum, mk_prod, mk_real, lift_id, mul_eq_self aleph0_le_continuum,
        add_eq_self aleph0_le_continuum]
    exact (mk_le_of_injective
      (code_injective.comp (Subtype.val_injective (p := fun p ↦ p ∈ part A)))).trans_eq h
  let f (x : ℝ) := sky A (x, ⟨1, zero_lt_one⟩)
  have hi : Function.Injective f :=
    fun x y h ↦ congrArg Prod.fst ((isOpenEmbedding_sky A).injective h)
  exact mk_real.symm.trans_le (mk_le_of_injective hi)

/-- The zero directions give a closed discrete set with one point per line. -/
theorem zero_section (A : Set ℝ) :
    IsClosed (portion (univ : Set A) {0}) ∧ IsDiscrete (portion (univ : Set A) {0}) ∧
      #(portion (univ : Set A) {0}) = #A := by
  refine ⟨isClosed_portion _ isClosed_singleton, ?_, ?_⟩
  · apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro p ⟨a, _, _, rfl, rfl⟩
    refine ⟨region {a}, isOpen_region _, ?_⟩
    ext p
    constructor
    · rintro ⟨hp, b, _, _, rfl, rfl⟩
      obtain rfl : b = a := edge_mem_region.mp hp
      rfl
    rintro rfl
    exact ⟨edge_mem_region.mpr rfl, edge_mem_portion.mpr ⟨mem_univ _, rfl⟩⟩
  let f (a : A) := edge a 0
  have hi : Function.Injective f := fun a b h ↦ (patch_eq_edge ((patch_zero a 0).trans h)).1
  have he : portion (univ : Set A) {0} = range f := by
    ext p
    constructor
    · rintro ⟨a, _, _, rfl, rfl⟩
      exact mem_range_self a
    rintro ⟨a, rfl⟩
    exact edge_mem_portion.mpr ⟨mem_univ _, rfl⟩
  rw [he]
  exact mk_range_eq _ hi

private theorem chart_size {Y : Type} [TopologicalSpace Y] [SecondCountableTopology Y]
    {f : Y → Space A} (hf : IsOpenEmbedding f) {E : Set (Space A)} (hd : IsDiscrete E) :
    #(f '' (f ⁻¹' E)) ≤ ℵ₀ := by
  have hc : (f ⁻¹' E).Countable :=
    IsLindelof.of_coe.countable_of_isDiscrete (hd.preimage hf.continuous.continuousOn hf.injective)
  exact mk_image_le.trans (le_aleph0_iff_set_countable.mpr hc)

/-- Every discrete subspace meets each chart in at most countably many points. -/
theorem discrete_size {E : Set (Space A)} (hd : IsDiscrete E) :
    #E ≤ max ℵ₀ #A := by
  let F (a : A) := patch a '' (patch a ⁻¹' E)
  let K := sky A '' (sky A ⁻¹' E)
  have hsub : E ⊆ K ∪ ⋃ a, F a := by
    intro p hp
    rcases cases_space p with ⟨x, rfl⟩ | ⟨a, s, rfl⟩
    · exact .inl (mem_image_of_mem _ hp)
    rw [← patch_zero] at hp ⊢
    exact .inr (mem_iUnion.mpr ⟨a, mem_image_of_mem _ hp⟩)
  have hω : ℵ₀ ≤ max ℵ₀ #A := le_max_left _ _
  have hi : (⨆ a, #(F a)) ≤ ℵ₀ :=
    ciSup_le' fun a ↦ chart_size (isOpenEmbedding_patch a) hd
  refine (mk_le_mk_of_subset hsub).trans ((mk_union_le _ _).trans ?_)
  have hF : #(⋃ a, F a) ≤ max ℵ₀ #A :=
    (mk_iUnion_le F).trans ((mul_le_mul' (le_max_right _ _) (hi.trans hω)).trans_eq
      (mul_eq_self hω))
  exact (add_le_add ((chart_size (isOpenEmbedding_sky A) hd).trans hω) hF).trans_eq
    (add_eq_self hω)

/-- A closed discrete set of size continuum exists exactly at continuum
many boundary lines. -/
theorem continuum_section_iff :
    (∃ E : Set (Space A), IsClosed E ∧ IsDiscrete E ∧ 𝔠 ≤ #E) ↔ #A = 𝔠 := by
  constructor
  · rintro ⟨E, _, hd, he⟩
    exact le_antisymm ((mk_set_le A).trans_eq mk_real)
      ((le_max_iff.mp (he.trans (discrete_size hd))).resolve_left aleph0_lt_continuum.not_ge)
  intro h
  obtain ⟨hc, hd, he⟩ := zero_section A
  exact ⟨_, hc, hd, (he.trans h).ge⟩

/-- Uncountably many lines rule out countable extent. -/
theorem not_countableExtent (h : ¬A.Countable) :
    ¬∀ S : Set (Space A), ¬S.Countable → ∃ x, AccPt x (𝓟 S) := by
  obtain ⟨hc, hd, he⟩ := zero_section A
  intro hs
  obtain ⟨x, hx⟩ := hs _ (fun hn ↦ h (le_aleph0_iff_set_countable.mp
    (he.symm.trans_le (le_aleph0_iff_set_countable.mpr hn))))
  exact isClosed_and_isDiscrete_iff_forall_not_accPt.mp ⟨hc, hd⟩ x hx

end TopologyByExample.Pruefer
