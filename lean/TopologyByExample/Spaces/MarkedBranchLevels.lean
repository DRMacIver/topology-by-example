/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchTails
public import TopologyByExample.Theorems.PointwiseCountableType

/-!
# Marked levels of branch tails

Take countably many copies of the branch tails space. Nonempty open sets
contain all sufficiently late levels. A marker forces the inclusion of every
level up to its index, giving a compact set of countable character at each
point without introducing an infinite discrete subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MarkedBranchLevels

/-- Markers and countably many levels. -/
inductive Point
  /-- The marker forcing all levels up to its own. -/
  | marker (n : ℕ)
  /-- A point of one copy of the branch tails space. -/
  | level (n : ℕ) (y : BranchTails.Space)

open Point

instance : Nontrivial Point := ⟨marker 0, marker 1, by simp⟩

instance : TopologicalSpace Point where
  IsOpen U := (∀ n, IsOpen (level n ⁻¹' U)) ∧
    (∀ n, marker n ∈ U → ∀ m ≤ n, marker m ∈ U ∧ ∀ y, level m y ∈ U) ∧
    (∀ x ∈ U, ∃ k, ∀ n ≥ k, ∀ y, level n y ∈ U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ _ _ ↦ ⟨trivial, fun _ ↦ trivial⟩,
    fun _ _ ↦ ⟨0, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun n ↦ (hu.1 n).inter (hv.1 n), fun n h m hm ↦ ?_, fun x hx ↦ ?_⟩
    · obtain ⟨ha, hb⟩ := hu.2.1 n h.1 m hm
      obtain ⟨hc, hd⟩ := hv.2.1 n h.2 m hm
      exact ⟨⟨ha, hc⟩, fun y ↦ ⟨hb y, hd y⟩⟩
    obtain ⟨a, ha⟩ := hu.2.2 x hx.1
    obtain ⟨b, hb⟩ := hv.2.2 x hx.2
    exact ⟨max a b, fun n hn y ↦ ⟨ha n (le_max_left _ _ |>.trans hn) y,
      hb n (le_max_right _ _ |>.trans hn) y⟩⟩
  isOpen_sUnion S hs := by
    refine ⟨fun n ↦ ?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1 n
    · rintro n ⟨U, hu, hx⟩ m hm
      obtain ⟨h, h'⟩ := (hs U hu).2.1 n hx m hm
      exact ⟨⟨U, hu, h⟩, fun y ↦ ⟨U, hu, h' y⟩⟩
    rintro x ⟨U, hu, hx⟩
    obtain ⟨k, hk⟩ := (hs U hu).2.2 x hx
    exact ⟨k, fun n hn y ↦ ⟨U, hu, hk n hn y⟩⟩

/-- Each level is continuously included. -/
theorem continuous_level (n : ℕ) : Continuous (level n) :=
  continuous_def.mpr fun _ h ↦ h.1 n

private def basic (n k : ℕ) : Set Point := {x | match x with
  | marker m => m ≤ n
  | level m _ => m ≤ n ∨ k ≤ m}

private theorem open_basic (n k : ℕ) : IsOpen (basic n k) := by
  refine ⟨fun m ↦ ?_, fun _ h _ hm ↦ ⟨hm.trans h, fun _ ↦ .inl (hm.trans h)⟩,
    fun _ _ ↦ ⟨k, fun _ h _ ↦ .inr h⟩⟩
  by_cases h : m ≤ n ∨ k ≤ m
  · exact (eq_univ_of_forall fun _ ↦ h : level m ⁻¹' basic n k = univ).symm ▸ isOpen_univ
  have he : level m ⁻¹' basic n k = ∅ := eq_empty_iff_forall_notMem.mpr fun _ ↦ h
  rw [he]
  exact isOpen_empty

/-- Every point is forced by a marker, and the pair has countable
outer character. -/
theorem pointwise : PointwiseCountableType Point := by
  intro x
  have he : ∃ n, ∀ k, x ∈ basic n k := by
    cases x with
    | marker m => exact ⟨m, fun _ ↦ le_refl m⟩
    | level m _ => exact ⟨m, fun _ ↦ .inl le_rfl⟩
  obtain ⟨n, hn⟩ := he
  refine ⟨{x, marker n}, mem_insert _ _, (finite_singleton _ |>.insert _).isCompact, ?_⟩
  suffices (𝓝ˢ ({x, marker n} : Set Point)).HasBasis (fun _ ↦ True) (basic n) from
    this.isCountablyGenerated
  refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
  · obtain ⟨V, hv, hs, hs'⟩ := mem_nhdsSet_iff_exists.mp hu
    have hm : marker n ∈ V := hs (Or.inr rfl)
    obtain ⟨k, hk⟩ := hv.2.2 _ hm
    refine ⟨k, trivial, fun y hy ↦ hs' ?_⟩
    cases y with
    | marker m => exact (hv.2.1 _ hm m hy).1
    | level m y =>
      exact (show m ≤ n ∨ k ≤ m from hy).elim
        (fun h ↦ (hv.2.1 _ hm m h).2 y) (fun h ↦ hk m h y)
  rintro ⟨k, _, h⟩
  refine mem_of_superset ((open_basic n k).mem_nhdsSet.mpr ?_) h
  rintro _ (rfl | rfl)
  · exact hn k
  exact le_refl n

/-- A discrete subspace has at most one marker and a finite trace on
each level. -/
theorem noInfiniteDiscrete : NoInfiniteDiscreteSubspace Point := by
  constructor
  intro D hd
  have ho (x) (hx : x ∈ D) := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
  have hd' : (D ∩ range marker).Subsingleton := by
    have he (n m) (hn : marker n ∈ D) (hm : marker m ∈ D) (h : m ≤ n) : marker m = marker n := by
      obtain ⟨U, hu, he⟩ := ho _ hn
      exact he.le ⟨(hu.2.1 n (he.ge (mem_singleton _)).1 m h).1, hm⟩
    rintro _ ⟨hx, i, rfl⟩ _ ⟨hy, j, rfl⟩
    exact (le_total i j).elim (he j i hy hx) fun h ↦ (he i j hx hy h).symm
  have hf (n : ℕ) : (D ∩ range (level n)).Finite := by
    have hi : Function.Injective (level n) := fun _ _ h ↦ (level.inj h).2
    have ht := BranchTails.noInfiniteDiscrete.out _ (hd.preimage
      (continuous_level n).continuousOn hi)
    exact (ht.image (level n)).subset (by rintro _ ⟨h, y, rfl⟩; exact ⟨y, h, rfl⟩)
  rcases D.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact finite_empty
  obtain ⟨U, hu, he⟩ := ho x hx
  obtain ⟨k, hk⟩ := hu.2.2 x (he.ge (mem_singleton _)).1
  refine ((hd'.finite.union ((finite_Iio k).biUnion fun n _ ↦ hf n)).insert x).subset ?_
  rintro (n | ⟨n, y⟩) h
  · exact .inr (.inl ⟨h, mem_range_self _⟩)
  rcases lt_or_ge n k with hn | hn
  · exact .inr (.inr (mem_iUnion₂.mpr ⟨n, hn, h, mem_range_self _⟩))
  exact .inl (he.le ⟨hk n hn y, h⟩)

end TopologyByExample.MarkedBranchLevels
