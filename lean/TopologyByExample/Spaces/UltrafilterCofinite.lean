/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ConsolidatedPart05
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Spaces.SingleUltrafilter

/-!
# Isolated points accumulating along an ultrafilter on a cofinite copy of the naturals

The compact subsets meet the isolated copy in only finitely many points.
This gives coherence both before and after adjoining a cofinite point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- Two copies of the naturals, one cofinite and one isolated. -/
inductive UltrafilterCofinite
  | core (n : ℕ)
  | isolated (n : ℕ)

namespace UltrafilterCofinite

instance : Nonempty UltrafilterCofinite := ⟨core 0⟩
instance : Nontrivial UltrafilterCofinite := ⟨core 0, isolated 0, by simp⟩

private def code : UltrafilterCofinite → ℕ ⊕ ℕ
  | core n => .inl n
  | isolated n => .inr n

instance : Countable UltrafilterCofinite :=
  (show Function.Injective code by rintro (_ | _) (_ | _) <;> simp [code]).countable

instance : TopologicalSpace UltrafilterCofinite where
  IsOpen U := ∀ n, core n ∈ U → core ⁻¹' U ∈ cofinite ∧ isolated ⁻¹' U ∈ hyperfilter ℕ
  isOpen_univ := by simp [← Ultrafilter.mem_coe]
  isOpen_inter U V hu hv n hn :=
    ⟨inter_mem (hu n hn.1).1 (hv n hn.2).1, inter_mem (hu n hn.1).2 (hv n hn.2).2⟩
  isOpen_sUnion S hs n hn := by
    obtain ⟨U, hu, hn⟩ := hn
    have h := subset_sUnion_of_mem hu
    exact ⟨mem_of_superset (hs U hu n hn).1 (preimage_mono h),
      mem_of_superset (hs U hu n hn).2 (preimage_mono h)⟩

instance : T1Space UltrafilterCofinite where
  t1 x := by
    apply isOpen_compl_iff.mp
    intro n _
    constructor
    · cases x <;> simp [preimage]
    · apply hyperfilter_le_cofinite
      cases x <;> simp [preimage]

private theorem open_isolated (n : ℕ) : IsOpen {isolated n} :=
  fun _ h ↦ by simp at h

instance : BaireSpace UltrafilterCofinite where
  baire_property f _ hd := by
    apply dense_iff_inter_open.mpr
    intro U hu hn
    have hex : (isolated ⁻¹' U).Nonempty := by
      obtain ⟨(_ | n), hx⟩ := hn
      · exact Ultrafilter.nonempty_of_mem (hu _ hx).2
      · exact ⟨n, hx⟩
    obtain ⟨n, hn⟩ := hex
    refine ⟨isolated n, hn, mem_iInter.mpr fun i ↦ ?_⟩
    obtain ⟨x, hx, h⟩ := dense_iff_inter_open.mp (hd i) _ (open_isolated n) (singleton_nonempty _)
    exact (show x = isolated n from hx) ▸ h

private theorem compact_core (S : Set ℕ) : IsCompact (core '' S) := by
  rcases S.eq_empty_or_nonempty with rfl | ⟨n, hn⟩
  · simp
  have ht : Tendsto core cofinite (𝓝 (core n)) := by
    intro U hu
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    exact mem_of_superset (ho n hx).1 (preimage_mono hv)
  have hc := (ht.comp (Subtype.val_injective (p := (· ∈ S))).tendsto_cofinite
    ).isCompact_insert_range_of_cofinite
  simpa [range_comp, insert_eq_of_mem (mem_image_of_mem core hn)] using hc

/-- Compactness is exactly finiteness on the isolated copy. -/
theorem isCompact_iff {K : Set UltrafilterCofinite} :
    IsCompact K ↔ (isolated ⁻¹' K).Finite := by
  constructor
  · intro hk
    by_contra h
    obtain ⟨B, hb, hi, hnot⟩ := exists_infinite_subset_notMem h (hyperfilter ℕ)
    have hi' : Function.Injective isolated := fun _ _ ↦ isolated.inj
    have hc : IsClosed (isolated '' B) := by
      apply isOpen_compl_iff.mp
      intro n _
      constructor
      · simp [preimage]
      · rwa [preimage_compl, preimage_image_eq _ hi', Ultrafilter.compl_mem_iff_notMem]
    have hd : IsDiscrete (isolated '' B) := by
      apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
      rintro _ ⟨n, hn, rfl⟩
      exact ⟨{isolated n}, open_isolated _, inter_eq_left.mpr
        (singleton_subset_iff.mpr (mem_image_of_mem _ hn))⟩
    exact (hi.image hi'.injOn) ((hk.of_isClosed_subset hc (image_subset_iff.mpr hb)).finite hd)
  intro hf
  have he : core '' (core ⁻¹' K) ∪ isolated '' (isolated ⁻¹' K) = K := by
    ext x
    cases x <;> simp
  exact he ▸ (compact_core _).union (hf.image isolated).isCompact

/-- The space has no compact neighbourhood at any point in the cofinite copy. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace UltrafilterCofinite := by
  intro h
  obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds (core 0)
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hn
  exact notMem_hyperfilter_of_finite (isCompact_iff.mp hk)
    (mem_of_superset (ho 0 hx).2 (preimage_mono hu))

instance : CoherentSpace UltrafilterCofinite where
  isCompact_inter _ _ hk _ _ _ :=
    isCompact_iff.mpr ((isCompact_iff.mp hk).subset (preimage_mono inter_subset_left))

private theorem not_wf {X : Type*} [TopologicalSpace X] [T1Space X]
    (f : ℕ → X) (hf : Function.Injective f) (hc : ∀ S, IsCompact (f '' S)) :
    ¬WellFilteredSpace X := by
  intro h
  let F := (fun S ↦ f '' S) '' {S | S ∈ (cofinite : Filter ℕ)}
  have hne : F.Nonempty := ⟨_, univ, univ_mem, rfl⟩
  have hd : DirectedOn (· ⊇ ·) F := by
    rintro _ ⟨S, hs, rfl⟩ _ ⟨T, ht, rfl⟩
    exact ⟨_, ⟨S ∩ T, inter_mem hs ht, rfl⟩, image_mono inter_subset_left,
      image_mono inter_subset_right⟩
  have hprop : ∀ K ∈ F, IsCompact K ∧ IsSaturated K := by
    rintro _ ⟨S, _, rfl⟩
    exact ⟨hc _, SmythPowerdomain.isSaturated_of_t1Space _⟩
  have hem : ⋂₀ F ⊆ (∅ : Set X) := by
    intro x hx
    obtain ⟨n, _, rfl⟩ := hx _ ⟨univ, univ_mem, rfl⟩
    exact hf.mem_set_image.mp (hx _ ⟨{n}ᶜ, (finite_singleton _).compl_mem_cofinite, rfl⟩) rfl
  obtain ⟨_, ⟨S, hs, rfl⟩, hempty⟩ :=
    h.exists_subset_of_sInter_subset F hne hd hprop ∅ isOpen_empty hem
  obtain ⟨n, hn⟩ := Filter.nonempty_of_mem (show S ∈ cofinite from hs)
  exact hempty (mem_image_of_mem f hn)

/-- The cofinite copy gives a filtered family of compact saturated sets with empty meet. -/
theorem not_wellFilteredSpace : ¬WellFilteredSpace UltrafilterCofinite :=
  not_wf core (fun _ _ ↦ core.inj) compact_core

open CofinitePoint

/-- The same family witnesses failure of well-filteredness after adjoining a point. -/
theorem extension_not_wellFilteredSpace :
    ¬WellFilteredSpace (CofinitePoint UltrafilterCofinite) := by
  have : T1Space (CofinitePoint UltrafilterCofinite) := CofinitePoint.t1Space_iff.mpr inferInstance
  apply not_wf (base ∘ core) (openEmbedding.injective.comp (fun _ _ ↦ core.inj))
  intro S
  rw [image_comp]
  exact (compact_core _).image openEmbedding.continuous

private theorem compact_subset {K L : Set (CofinitePoint UltrafilterCofinite)}
    (hk : IsCompact K) (hp : point ∉ K) (hl : L ⊆ K) : IsCompact L := by
  have he (A : Set (CofinitePoint UltrafilterCofinite)) (ha : A ⊆ K) :
      base '' (base ⁻¹' A) = A := by
    rw [image_preimage_eq_inter_range, inter_eq_left]
    rintro (_ | x) hx
    · exact (hp (ha hx)).elim
    · exact ⟨x, rfl⟩
  have hc : IsCompact (base ⁻¹' K) := openEmbedding.isEmbedding.isCompact_iff.mpr
    (by rwa [he K Subset.rfl])
  have hd := isCompact_iff.mpr ((isCompact_iff.mp hc).subset (preimage_mono (preimage_mono hl)))
  simpa only [he L hl] using hd.image openEmbedding.continuous

/-- In the extension, intersecting two compact sets again gives a compact set. -/
theorem extension_coherentSpace : CoherentSpace (CofinitePoint UltrafilterCofinite) where
  isCompact_inter K L hk _ hl _ := by
    by_cases h : point ∈ K
    · by_cases h' : point ∈ L
      · exact compact_of_mem ⟨h, h'⟩
      exact compact_subset hl h' inter_subset_right
    exact compact_subset hk h inter_subset_left

end UltrafilterCofinite

end TopologyByExample
