/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactOuterCharacter
public import TopologyByExample.Theorems.CountableCompactSubsets

/-!
# Countable type from countability of compact sets

Along a countable compact set in a first countable space there are countably
many local basis members. Their finite unions give an outer base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [FirstCountableTopology X]

/-- A compact set covered by every open neighbourhood of a countable set
has countably many open supersets refining all those neighbourhoods. -/
theorem CountableTypeSpace.countable_open_refinements {K A : Set X}
    (hk : IsCompact K) (ha : A.Countable)
    (h : ∀ U : Set X, IsOpen U → A ⊆ U → K ⊆ U) :
    ∃ B : Set (Set X), B.Countable ∧ (∀ U ∈ B, IsOpen U ∧ K ⊆ U) ∧
      ∀ U : Set X, IsOpen U → A ⊆ U → ∃ W ∈ B, W ⊆ U := by
  classical
  have : Countable A := ha.to_subtype
  choose B ho hb using fun x : A ↦ (nhds_basis_opens x.val).exists_antitone_subbasis
  let V (s : Finset (A × ℕ)) := ⋃ i ∈ s, B i.1 i.2
  have hv (s) : IsOpen (V s) := isOpen_biUnion fun i _ ↦ (ho i.1 i.2).2
  refine ⟨{W ∈ range V | K ⊆ W}, (countable_range V).mono fun _ h ↦ h.1, ?_, ?_⟩
  · rintro _ ⟨⟨s, rfl⟩, hs⟩
    exact ⟨hv s, hs⟩
  intro U hu hau
  choose n hn using fun x : A ↦ (hb x).mem_iff.mp (hu.mem_nhds (hau x.property))
  have hc : K ⊆ ⋃ x : A, B x (n x) :=
    h _ (isOpen_iUnion fun x ↦ (ho x _).2) fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, (ho _ _).1⟩
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover (fun x : A ↦ B x (n x))
    (fun x ↦ (ho x _).2) hc
  refine ⟨_, ⟨⟨s.image fun x ↦ (x, n x), rfl⟩, hs.trans ?_⟩, ?_⟩
  · intro y hy
    obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.mp hy
    exact mem_iUnion₂.mpr ⟨(x, n x), Finset.mem_image_of_mem _ hx, hxy⟩
  refine iUnion₂_subset fun i hi ↦ ?_
  obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp hi
  exact hn x

/-- For a countable subset of the compact set, this gives countable character. -/
theorem CountableTypeSpace.countable_character_of_cover {K A : Set X}
    (hk : IsCompact K) (ha : A.Countable) (hs : A ⊆ K)
    (h : ∀ U : Set X, IsOpen U → A ⊆ U → K ⊆ U) :
    (𝓝ˢ K).IsCountablyGenerated := by
  obtain ⟨B, hb, ho, hf⟩ := countable_open_refinements hk ha h
  have : Countable B := hb.to_subtype
  suffices (𝓝ˢ K).HasBasis (fun _ : B ↦ True) (fun U ↦ U.val) from this.isCountablyGenerated
  refine (hasBasis_nhdsSet K).to_hasBasis' ?_ fun W _ ↦
    (ho W W.property).1.mem_nhdsSet.mpr (ho W W.property).2
  rintro U ⟨hu, hku⟩
  obtain ⟨W, hw, hsub⟩ := hf U hu (hs.trans hku)
  exact ⟨⟨W, hw⟩, trivial, hsub⟩

/-- Every countable compact subset of a first countable space has countable character. -/
theorem CountableTypeSpace.countable_character_of_countable {K : Set X}
    (hk : IsCompact K) (hc : K.Countable) : (𝓝ˢ K).IsCountablyGenerated :=
  countable_character_of_cover hk hc Subset.rfl fun _ _ h ↦ h

/-- If all compact subsets are countable, first countability gives countable type. -/
theorem CompactSetsCountable.countableType (h : CompactSetsCountable X) :
    CountableTypeSpace X :=
  fun K hk ↦ ⟨K, Subset.rfl, hk, CountableTypeSpace.countable_character_of_countable hk (h K hk)⟩

end TopologyByExample
