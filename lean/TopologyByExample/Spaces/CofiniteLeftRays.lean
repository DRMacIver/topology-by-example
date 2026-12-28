/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCoversCompactSets
public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.NoInfiniteDiscreteSubspace
public import TopologyByExample.Theorems.Door

/-!
# Countably many closed copies of the left ray

A nonempty open set includes all sufficiently late copies. Each
neighbourhood therefore contains a closed non-Lindelöf subspace,
while discrete subsets are finite and compact subsets countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CofiniteLeftRays

/-- Countably many rows, each a left ray. -/
structure Space where
  /-- The row index. -/
  row : ℕ
  /-- The ordinal in this row. -/
  pos : LeftRay

instance : Nontrivial Space :=
  ⟨⟨0, ⊥⟩, ⟨1, ⊥⟩, fun h ↦ Nat.zero_ne_one (congrArg Space.row h)⟩

instance : TopologicalSpace Space where
  IsOpen U := (∀ n, IsOpen (Space.mk n ⁻¹' U)) ∧
    (U.Nonempty → ∃ N, ∀ n ≥ N, ∀ a, Space.mk n a ∈ U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ ↦ ⟨0, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter _ _ hu hv := by
    refine ⟨fun n ↦ (hu.1 n).inter (hv.1 n), fun h ↦ ?_⟩
    obtain ⟨k, hk⟩ := hu.2 h.left
    obtain ⟨m, hm⟩ := hv.2 h.right
    exact ⟨max k m, fun n hn a ↦ ⟨hk n (le_max_left .. |>.trans hn) a,
      hm n (le_max_right .. |>.trans hn) a⟩⟩
  isOpen_sUnion S hs := by
    refine ⟨fun n ↦ ?_, fun h ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1 n
    obtain ⟨x, U, hu, hx⟩ := h
    obtain ⟨k, hk⟩ := (hs U hu).2 ⟨x, hx⟩
    exact ⟨k, fun n hn a ↦ mem_sUnion.mpr ⟨U, hu, hk n hn a⟩⟩

private theorem row_closed (n : ℕ) : IsClosedEmbedding (Space.mk n) := by
  refine IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
    ⟨?_, fun _ _ h ↦ congrArg Space.pos h, fun A ha ↦ isOpen_compl_iff.mp ?_⟩
  · exact continuous_def.mpr fun _ hu ↦ hu.1 n
  refine ⟨fun m ↦ ?_, fun _ ↦ ⟨n + 1, fun m hm a h ↦ ?_⟩⟩
  · rcases eq_or_ne m n with rfl | h
    · have he : Function.Injective (Space.mk m) := fun _ _ e ↦ congrArg Space.pos e
      rw [preimage_compl, preimage_image_eq _ he]
      exact ha.isOpen_compl
    have he : Space.mk m ⁻¹' (Space.mk n '' A) = ∅ := by
      apply eq_empty_of_forall_notMem
      rintro _ ⟨_, _, e⟩
      exact h (congrArg Space.row e.symm)
    rw [preimage_compl, he, compl_empty]
    exact isOpen_univ
  obtain ⟨_, _, e⟩ := h
  exact Nat.ne_of_lt hm (congrArg Space.row e)

theorem compactSetsCountable : CompactSetsCountable Space := by
  have := LeftRay.locallyCountable
  intro K hk
  have hc (n : ℕ) := CompactSetsCountable.of_locallyCountable _
    ((row_closed n).isCompact_preimage hk)
  refine (countable_iUnion fun n ↦ (hc n).image (Space.mk n)).mono ?_
  rintro ⟨n, a⟩ ha
  exact mem_iUnion.mpr ⟨n, a, ha, rfl⟩

theorem noInfiniteDiscrete : NoInfiniteDiscreteSubspace Space := by
  have := LeftRay.artinian
  have hd : NoInfiniteDiscreteSubspace LeftRay := .of_artinian
  constructor
  intro D h
  rcases D.eq_empty_or_nonempty with he | ⟨x, hx⟩
  · rw [he]
    exact finite_empty
  obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp h x hx
  obtain ⟨N, hn⟩ := hu.2 ⟨x, (he.symm.subset rfl).1⟩
  let V (n : ℕ) := Space.mk n '' (Space.mk n ⁻¹' D)
  have hf (n : ℕ) : (V n).Finite :=
    (hd.out _ (h.preimage (row_closed n).continuous.continuousOn
      (row_closed n).injective)).image _
  refine (((finite_Iio N).biUnion fun n _ ↦ hf n).insert x).subset ?_
  rintro ⟨m, a⟩ ha
  rcases lt_or_ge m N with hl | hl
  · exact .inr (mem_iUnion₂.mpr ⟨m, hl, a, ha, rfl⟩)
  exact .inl (he.subset ⟨hn m hl a, ha⟩)

theorem not_locallyLindelof : ¬LocallyLindelofSpace Space := by
  intro h
  obtain ⟨U, hu, hl⟩ := h.out ⟨0, ⊥⟩
  obtain ⟨V, hs, hv, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨N, hn⟩ := hv.2 ⟨_, hx⟩
  have he : Space.mk N ⁻¹' U = univ := eq_univ_of_forall fun a ↦ hs (hn N le_rfl a)
  have hi := (row_closed N).isLindelof_preimage hl
  rw [he] at hi
  exact LeftRay.not_lindelofSpace (isLindelof_univ_iff.mp hi)

end TopologyByExample.CofiniteLeftRays
