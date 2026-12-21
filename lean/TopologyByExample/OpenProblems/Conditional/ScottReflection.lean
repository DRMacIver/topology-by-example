/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.SetTheory.Cardinal.Cofinality.Club

/-!
# Countable compact approximations in first-countable spaces

Suppose a set is the union of a continuous increasing chain of countable sets, indexed
by an uncountable regular cardinal. If stationarily many members of the chain are compact
in a first-countable space, then the whole set lies above one of them. The proof presses
down finite covers by basic neighbourhoods.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace Order Cardinal

namespace TopologyByExample.ScottPieces

variable {X : Type*} [TopologicalSpace X]
  {ι : Type*} [LinearOrder ι] [WellFoundedLT ι] [IsRegularCardinalOrder ι]

omit [TopologicalSpace X] [WellFoundedLT ι] [IsRegularCardinalOrder ι] in
private theorem bounded_finset {A : ι → Set X} (hm : Monotone A) {d b : ι} (hb : b < d)
    (hc : A d ⊆ ⋃ i ∈ Iio d, A i) (G : Finset (X × ℕ)) (hG : ∀ p ∈ G, p.1 ∈ A d) :
    ∃ i < d, ∀ p ∈ G, p.1 ∈ A i := by
  classical
  induction G using Finset.induction_on with
  | empty => exact ⟨b, hb, by simp⟩
  | insert p G _ ih =>
    obtain ⟨i, hi, h⟩ := ih fun q hq ↦ hG q (Finset.mem_insert_of_mem hq)
    obtain ⟨j, hj, hp⟩ := mem_iUnion₂.mp (hc (hG p (Finset.mem_insert_self _ _)))
    refine ⟨max i j, max_lt hi hj, fun q hq ↦ ?_⟩
    rcases Finset.mem_insert.mp hq with rfl | hq
    · exact hm (le_max_right _ _) hp
    · exact hm (le_max_left _ _) (h q hq)

/-- If stationarily many stages of a continuous chain of countable sets are compact,
some stage generates the whole union as an upper set. -/
theorem subset_saturation_of_stationary [FirstCountableTopology X]
    (hi : cof ι ≠ ℵ₀) {A : ι → Set X} (hm : Monotone A) (hA : ∀ i, (A i).Countable)
    {S : Set ι} (hS : IsStationary S) (hb : ∀ d ∈ S, ∃ b, b < d)
    (hc : ∀ d ∈ S, A d ⊆ ⋃ i ∈ Iio d, A i) (hk : ∀ d ∈ S, IsCompact (A d)) :
    ∃ d ∈ S, (⋃ i, A i) ⊆ saturation (A d) := by
  classical
  by_contra! hno
  choose B hB using fun x : X ↦ (𝓝 x).exists_antitone_basis
  have pick (d : ι) (hd : d ∈ S) : ∃ (c : X) (G : Finset (X × ℕ)), c ∈ (⋃ i, A i) ∧
      (∀ p ∈ G, p.1 ∈ A d) ∧ (A d ⊆ ⋃ p ∈ G, B p.1 p.2) ∧ ∀ p ∈ G, c ∉ B p.1 p.2 := by
    obtain ⟨c, hcu, hcs⟩ := not_subset.mp (hno d hd)
    have sep (y : X) (hy : y ∈ A d) : ∃ n, c ∉ B y n := by
      have h : ¬SpecLE y c := fun h ↦ hcs (mem_saturation_iff.mpr ⟨y, hy, h⟩)
      rw [specLE_iff_forall_isOpen] at h
      push Not at h
      obtain ⟨V, hv, hyV, hcV⟩ := h
      obtain ⟨n, -, hn⟩ := (hB y).toHasBasis.mem_iff.mp (hv.mem_nhds hyV)
      exact ⟨n, fun h ↦ hcV (hn h)⟩
    choose! n hn using sep
    obtain ⟨t, ht, hcov⟩ := (hk d hd).elim_nhds_subcover (fun y ↦ B y (n y))
      fun y _ ↦ (hB y).toHasBasis.mem_of_mem trivial
    refine ⟨c, t.image fun y ↦ (y, n y), hcu, ?_, ?_, ?_⟩
    · intro p hp
      obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp hp
      exact ht y hy
    · intro x hx
      obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hcov hx)
      exact mem_iUnion₂.mpr ⟨(y, n y), Finset.mem_image_of_mem _ hy, hxy⟩
    · intro p hp
      obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp hp
      exact hn y (ht y hy)
  choose! c G hcu hGA hcov hcG using pick
  have reg (d : ι) (hd : d ∈ S) : ∃ i < d, ∀ p ∈ G d, p.1 ∈ A i := by
    obtain ⟨b, hbd⟩ := hb d hd
    exact bounded_finset hm hbd (hc d hd) _ (hGA d hd)
  choose! f hf hfG using reg
  obtain ⟨i, hSi⟩ := exists_isStationary_preimage_singleton hi hS hf
  let T : Set (Finset (X × ℕ)) := {g | (g : Set (X × ℕ)) ⊆ A i ×ˢ Set.univ}
  have hT : T.Countable :=
    ((countable_ofPred_finite_subset ((hA i).prod Set.countable_univ)).preimage_of_injOn
      (f := fun g : Finset (X × ℕ) ↦ (g : Set (X × ℕ)))
      Finset.coe_injective.injOn).mono fun g (hg : (g : Set (X × ℕ)) ⊆ _) ↦
        show (g : Set (X × ℕ)).Finite ∧ _ from ⟨g.finite_toSet, hg⟩
  have : Countable T := hT.to_subtype
  have hU : S ∩ f ⁻¹' {i} = ⋃ g : T, (S ∩ f ⁻¹' {i}) ∩ {d | G d = g} := by
    ext d
    simp only [mem_iUnion, mem_inter_iff, mem_ofPred_eq]
    refine ⟨fun h ↦ ⟨⟨G d, fun p hp ↦ ⟨?_, trivial⟩⟩, h, rfl⟩, fun ⟨_, h, _⟩ ↦ h⟩
    have := hfG d h.1 p hp
    rwa [show f d = i from h.2] at this
  rw [hU] at hSi
  obtain ⟨g, hg⟩ := (isStationary_iUnion_iff_of_countable hi).mp hSi
  obtain ⟨d, ⟨hd, -⟩, hdg⟩ := hg.nonempty
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hcu d hd)
  obtain ⟨e, ⟨⟨he, -⟩, heg⟩, hje⟩ := hg.isCofinal j
  obtain ⟨p, hp, hpc⟩ := mem_iUnion₂.mp (hcov e he (hm hje hj))
  refine hcG d hd p ?_ hpc
  rw [show G d = g from hdg]
  rwa [show G e = g from heg] at hp

end TopologyByExample.ScottPieces
