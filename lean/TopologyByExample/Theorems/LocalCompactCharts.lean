/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequentialFrontShrinking
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Order-two charts around a Lindelöf subset

Choose countably many closed compact neighbourhoods with interiors covering
the set. Shrink over one at a time, preserving all memberships on interiors
already treated. The stabilised parts are open in the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.TailDimension

variable {X : Type*} [TopologicalSpace X] {Y : Set X}

/-- A countable open cover of Y with multiplicity at most two on an open region. -/
private structure LocalStage (Y : Set X) where
  U : ℕ → Set X
  O : Set X
  opened : ∀ i, IsOpen (U i)
  region : IsOpen O
  cover : ∀ x ∈ Y, ∃ i, x ∈ U i
  order : ∀ x ∈ O, ∀ i j l, x ∈ U i → x ∈ U j → x ∈ U l → i = j ∨ i = l ∨ j = l

variable [DimAtMostOneSpace X]

private theorem LocalStage.advance (s : LocalStage Y) {K : Set X} (hK : IsClosed K)
    (hk : IsCompact K) (hy : K ⊆ Y) :
    ∃ t : LocalStage Y, s.O ∪ interior K ⊆ t.O ∧
      (∀ i, t.U i ⊆ s.U i) ∧ ∀ i, s.O ∩ s.U i ⊆ t.U i := by
  obtain ⟨V, hv, hs, he, hm⟩ :=
    shrink_closed_compact hK hk s.opened fun x hx ↦ s.cover x (hy hx)
  let U (i : ℕ) := V i ∪ ((Kᶜ ∪ s.O) ∩ s.U i)
  have hu (i) : IsOpen (U i) :=
    (hv i).union ((hK.isOpen_compl.union s.region).inter (s.opened i))
  have hsub (i) : U i ⊆ s.U i := union_subset (hs i) inter_subset_right
  have hc (x) (hx : x ∈ Y) : ∃ i, x ∈ U i := by
    by_cases h : x ∈ K
    · obtain ⟨i, hi⟩ := he x h
      exact ⟨i, Or.inl hi⟩
    obtain ⟨i, hi⟩ := s.cover x hx
    exact ⟨i, Or.inr ⟨Or.inl h, hi⟩⟩
  refine ⟨⟨U, s.O ∪ interior K, hu, s.region.union isOpen_interior, hc, ?_⟩,
    Subset.rfl, hsub, fun i x hx ↦ Or.inr ⟨Or.inr hx.1, hx.2⟩⟩
  intro x hx i j l hi hj hl
  by_cases h : x ∈ s.O
  · exact s.order x h i j l (hsub _ hi) (hsub _ hj) (hsub _ hl)
  have h' : x ∈ K := interior_subset (hx.resolve_left h)
  have drop (a) (ha : x ∈ U a) : x ∈ V a :=
    ha.resolve_right fun h₁ ↦ h₁.1.elim (fun hc ↦ hc h') h
  exact hm x i j l (drop i hi) (drop j hj) (drop l hl)

private theorem local_cover {K : ℕ → Set X} (hK : ∀ n, IsClosed (K n))
    (hk : ∀ n, IsCompact (K n)) (hy : ∀ n, K n ⊆ Y)
    {W : ℕ → Set X} (ho : ∀ i, IsOpen (W i)) (hc : ∀ x ∈ Y, ∃ i, x ∈ W i) :
    ∃ V : ℕ → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ W i) ∧
      (∀ n, ∀ x ∈ interior (K n), ∃ i, x ∈ V i) ∧
      ∀ x i j l, x ∈ V i → x ∈ V j → x ∈ V l → i = j ∨ i = l ∨ j = l := by
  let s₀ : LocalStage Y := ⟨W, ∅, ho, isOpen_empty, hc, fun _ h ↦ h.elim⟩
  choose step hstep using fun n (s : LocalStage Y) ↦ s.advance (hK n) (hk n) (hy n)
  let s : ℕ → LocalStage Y := Nat.rec s₀ step
  have hs (n) : (s n).O ∪ interior (K n) ⊆ (s (n+1)).O ∧
      (∀ i, (s (n+1)).U i ⊆ (s n).U i) ∧ ∀ i, (s n).O ∩ (s n).U i ⊆ (s (n+1)).U i :=
    hstep n (s n)
  let V (i : ℕ) := ⋃ m, (s m).O ∩ (s m).U i
  have hsub (n i : ℕ) : V i ⊆ (s n).U i := by
    have ha : Antitone fun m ↦ (s m).U i :=
      antitone_nat_of_succ_le fun m ↦ (hs m).2.1 i
    have hb : Monotone fun m ↦ (s m).O ∩ (s m).U i :=
      monotone_nat_of_le_succ fun m x hx ↦
        ⟨(hs m).1 (Or.inl hx.1), (hs m).2.2 i hx⟩
    refine iUnion_subset fun m ↦ ?_
    rcases le_total n m with h | h
    · exact inter_subset_right.trans (ha h)
    exact (hb h).trans inter_subset_right
  refine ⟨V, fun i ↦ isOpen_iUnion fun m ↦ (s m).region.inter ((s m).opened i),
    hsub 0, ?_, ?_⟩
  · intro n x hx
    obtain ⟨i, hi⟩ := (s (n+1)).cover x (hy n (interior_subset hx))
    exact ⟨i, mem_iUnion.mpr ⟨n + 1, (hs n).1 (Or.inr hx), hi⟩⟩
  intro x i j l hi hj hl
  obtain ⟨n, hn, hni⟩ := mem_iUnion.mp hi
  exact (s n).order x hn i j l hni (hsub n j hj) (hsub n l hl)

/-- A countable open refinement covering a nonempty Lindelöf subset, with no
triple anywhere. The input is an open neighbourhood assignment on X. -/
theorem local_compact_charts [LocallyRelativelyCompactSpace X]
    (hl : IsLindelof Y) (hne : Y.Nonempty)
    (W : X → Set X) (ho : ∀ x, IsOpen (W x)) (hw : ∀ x, x ∈ W x) :
    ∃ (U : ℕ → Set X) (r : ℕ → X), (∀ i, IsOpen (U i)) ∧ (∀ i, U i ⊆ W (r i)) ∧
      (∀ x ∈ Y, ∃ i, x ∈ U i) ∧
      ∀ x i j l, x ∈ U i → x ∈ U j → x ∈ U l → i = j ∨ i = l ∨ j = l := by
  choose K hn hK hk using locallyRelativelyCompactSpace_iff_closed.mp
    (inferInstance : LocallyRelativelyCompactSpace X)
  obtain ⟨S, hs, hc⟩ := hl.elim_countable_subcover (fun x ↦ interior (K x))
    (fun _ ↦ isOpen_interior) fun x _ ↦
      mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hn x)⟩
  obtain ⟨x, hx⟩ := hne
  obtain ⟨a, ha, -⟩ := mem_iUnion₂.mp (hc hx)
  obtain ⟨e, rfl⟩ := hs.exists_eq_range ⟨a, ha⟩
  let Z := ⋃ i, K (e i)
  have hz : IsLindelof Z := isLindelof_iUnion fun i ↦ (hk (e i)).isLindelof
  have hsub (x) (hx : x ∈ Y) : ∃ i, x ∈ interior (K (e i)) := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := mem_iUnion₂.mp (hc hx)
    exact ⟨i, hi⟩
  obtain ⟨T, ht, hcov⟩ := hz.elim_countable_subcover W ho fun y _ ↦
    mem_iUnion.mpr ⟨y, hw y⟩
  obtain ⟨i, hi⟩ := hsub x hx
  have hxz : x ∈ Z := mem_iUnion.mpr ⟨i, interior_subset hi⟩
  obtain ⟨b, hb, -⟩ := mem_iUnion₂.mp (hcov hxz)
  obtain ⟨r, rfl⟩ := ht.exists_eq_range ⟨b, hb⟩
  have hw' (y) (hy : y ∈ Z) : ∃ i, y ∈ W (r i) := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := mem_iUnion₂.mp (hcov hy)
    exact ⟨i, hi⟩
  obtain ⟨U, hu, hr, he, hm⟩ := local_cover (fun i ↦ hK (e i)) (fun i ↦ hk (e i))
    (fun i ↦ subset_iUnion (fun j ↦ K (e j)) i) (fun i ↦ ho (r i)) hw'
  refine ⟨U, r, hu, hr, fun y hy ↦ ?_, hm⟩
  obtain ⟨j, hj⟩ := hsub y hy
  exact he j y hj

end TopologyByExample.TailDimension
