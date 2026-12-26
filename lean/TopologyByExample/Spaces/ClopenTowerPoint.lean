/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClopenAvoidance
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Separation

/-!
# A point of uncountable tightness added to countably many compacta

Take countably many copies of a space with a tower avoiding countable sets.
Adjoin a point with basic neighbourhoods formed from tails of the sequences
in the tower. The added point lies in the closure of the union of the copies,
yet each countable subset of that union misses some basic neighbourhood.

For a zero-dimensional hereditarily Lindelöf compactum the resulting space
is σ-compact, zero-dimensional and hereditarily Lindelöf, hence perfectly
normal.

One-point extensions of this kind, with a different choice of neighbourhoods,
are due to I. Juhász and J. van Mill, *Countable tightness is not discretely
reflexive in σ-compact spaces*, arXiv:2411.04523, Theorem 2.3.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.CountableAvoidance.Tower

variable {X : Type} [TopologicalSpace X]

/-- Countably many copies of X together with the point specified by the tower. -/
public inductive Space (T : Tower X)
  /-- The point added to the union. -/
  | tip
  /-- A point in the n-th copy. -/
  | level (n : ℕ) (x : X)

open Space

variable {T : Tower X}

/-- A neighbourhood of the added point must contain a tail of a sequence
of the tower. On each level we use the original topology. -/
public instance : TopologicalSpace (Space T) where
  IsOpen U := (∀ n, IsOpen (level n ⁻¹' U)) ∧
    (tip ∈ U → ∃ a, ∀ᶠ n in atTop, T.col a n ⊆ level n ⁻¹' U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ ↦
    ⟨⊥, Eventually.of_forall fun _ ↦ subset_univ _⟩⟩
  isOpen_inter _ _ hu hv := by
    refine ⟨fun n ↦ (hu.1 n).inter (hv.1 n), fun h ↦ ?_⟩
    obtain ⟨a, ha⟩ := hu.2 h.1
    obtain ⟨b, hb⟩ := hv.2 h.2
    refine ⟨max a b, ?_⟩
    filter_upwards [ha, hb, T.anti _ _ (le_max_left a b), T.anti _ _ (le_max_right a b)]
      with n hna hnb h1 h2 using subset_inter (h1.trans hna) (h2.trans hnb)
  isOpen_sUnion S h := by
    constructor
    · intro n
      rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1 n
    · rintro ⟨U, hu, ht⟩
      obtain ⟨a, ha⟩ := (h U hu).2 ht
      exact ⟨a, ha.mono fun _ hn ↦ hn.trans (preimage_mono (subset_sUnion_of_mem hu))⟩

private theorem continuous_level (n : ℕ) : Continuous (level n : X → Space T) :=
  continuous_def.mpr fun _ h ↦ h.1 n

private def tailSet (T : Tower X) (a : OmegaOne) (k : ℕ) : Set (Space T) := ofPred fun
  | tip => True
  | level n x => k ≤ n ∧ x ∈ T.col a n

private theorem clopen_tail (T : Tower X) (a : OmegaOne) (k : ℕ) :
    IsClopen (tailSet T a k) := by
  have hc (n) : IsClopen (level n ⁻¹' tailSet T a k) := by
    change IsClopen {x | k ≤ n ∧ x ∈ T.col a n}
    by_cases h : k ≤ n
    · simpa only [h, true_and, ofPred_mem_eq] using T.clopen a n
    · simpa [h] using (isClopen_empty : IsClopen (∅ : Set X))
  refine ⟨isOpen_compl_iff.mp ⟨fun n ↦ (hc n).isClosed.isOpen_compl,
      fun h ↦ (h trivial).elim⟩, fun n ↦ (hc n).isOpen, fun _ ↦ ⟨a, ?_⟩⟩
  filter_upwards [eventually_ge_atTop k] with n hn using fun _ h ↦ ⟨hn, h⟩

private theorem clopen_level (n : ℕ) {V : Set X} (hv : IsClopen V) :
    IsClopen ((level n : X → Space T) '' V) := by
  have hc (m) : IsClopen (level m ⁻¹' ((level n : X → Space T) '' V)) := by
    rcases eq_or_ne n m with rfl | h
    · rwa [preimage_image_eq _ (fun _ _ e ↦ (level.inj e).2)]
    · have he : level m ⁻¹' ((level n : X → Space T) '' V) = ∅ := by
        ext
        simp [h]
      rw [he]
      exact isClopen_empty
  refine ⟨isOpen_compl_iff.mp ⟨fun m ↦ (hc m).isClosed.isOpen_compl,
    fun _ ↦ ⟨⊥, ?_⟩⟩, fun m ↦ (hc m).isOpen, ?_⟩
  · filter_upwards [eventually_gt_atTop n] with m hm
    intro x _ h
    obtain ⟨y, _, e⟩ := h
    exact hm.ne (level.inj e).1
  · rintro ⟨x, _, he⟩
    cases he

/-- The basic neighbourhoods at the added point and all clopen subsets of
each copy are clopen in the enlarged space. -/
public instance [ZeroDimensionalSpace X] : ZeroDimensionalSpace (Space T) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h) ?_
  rintro (_ | ⟨n, x⟩) U hx ho
  · obtain ⟨a, ha⟩ := ho.2 hx
    obtain ⟨k, hk⟩ := eventually_atTop.mp ha
    refine ⟨tailSet T a k, clopen_tail T a k, trivial, ?_⟩
    rintro (_ | ⟨m, y⟩) hy
    · exact hx
    · exact hk m hy.1 hy.2
  · obtain ⟨V, hc, he, hs⟩ := exists_isClopen_mem_of_isOpen (ho.1 n) hx
    exact ⟨_, clopen_level n hc, mem_image_of_mem _ he, image_subset_iff.mpr hs⟩

/-- Countably many compact copies and one point form a σ-compact space. -/
public instance [CompactSpace X] : SigmaCompactSpace (Space T) := by
  let C : Option ℕ → Set (Space T)
    | none => {tip}
    | some n => range (level n)
  have he : univ = ⋃ i, C i := by
    symm
    apply eq_univ_of_forall
    rintro (_ | ⟨n, x⟩)
    · exact mem_iUnion.mpr ⟨none, rfl⟩
    · exact mem_iUnion.mpr ⟨some n, mem_range_self x⟩
  rw [← isSigmaCompact_univ_iff, he]
  exact isSigmaCompact_iUnion_of_isCompact C fun
    | none => isCompact_singleton
    | some n => isCompact_range (continuous_level n)

/-- Every subset is a union of countably many Lindelöf subspaces. -/
public instance [HereditarilyLindelofSpace X] : HereditarilyLindelofSpace (Space T) := by
  refine ⟨fun S _ ↦ ?_⟩
  have he : S = (S ∩ {tip}) ∪ ⋃ n, level n '' (level n ⁻¹' S) := by
    apply Subset.antisymm
    · rintro (_ | ⟨n, x⟩) hx
      · exact Or.inl ⟨hx, rfl⟩
      · exact Or.inr (mem_iUnion.mpr ⟨n, x, hx, rfl⟩)
    exact union_subset inter_subset_left (iUnion_subset fun _ ↦ image_preimage_subset _ _)
  rw [he]
  exact ((finite_singleton _).subset inter_subset_right).isLindelof.union
    (isLindelof_iUnion fun n ↦
      (HereditarilyLindelofSpace.isLindelof _).image (continuous_level n))

/-- The tower witnesses uncountable tightness at the added point. -/
public theorem not_countablyTight (T : Tower X) : ¬ CountablyTightSpace (Space T) := by
  intro h
  have hmem : (tip : Space T) ∈ closure {tip}ᶜ := by
    refine mem_closure_iff.mpr fun U hu hx ↦ ?_
    obtain ⟨a, ha⟩ := hu.2 hx
    obtain ⟨n, hn⟩ := ha.exists
    obtain ⟨x, hxn⟩ := T.nonempty a n
    exact ⟨level n x, hn hxn, by simp⟩
  obtain ⟨S, hs, hc, hh⟩ := h.out _ _ hmem
  have hi (n) : Function.Injective (level n : X → Space T) :=
    fun _ _ e ↦ (level.inj e).2
  obtain ⟨a, ha⟩ := T.avoid (⋃ n, level n ⁻¹' S)
    (countable_iUnion fun n ↦ hc.preimage (hi n))
  obtain ⟨y, hy, hys⟩ := mem_closure_iff.mp hh _ (clopen_tail T a 0).isOpen trivial
  cases y with
  | tip => exact hs hys rfl
  | level n x => exact disjoint_left.mp (ha n) hy.2 (mem_iUnion.mpr ⟨n, hys⟩)

end TopologyByExample.CountableAvoidance.Tower
