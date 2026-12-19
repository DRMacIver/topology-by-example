/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrderedSupports

/-!
# Compact levels of ordered supports

Each centre sees the supports containing its index at all sufficiently high
levels. Its basic neighbourhoods are clopen and compact. The levels are
compact too, so open covers admit point-countable refinements and sequences
of refinements attaining finite order at every point. A single point-finite
refinement need not exist.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OrderedSupports

/-- One centre per real and a compact family of supports at each level. -/
inductive Space
  /-- A centre. -/
  | centre (i : ℝ)
  /-- A support with a specified level. -/
  | dot (n : ℕ) (v : Level n)

open Space

instance : Nontrivial Space := ⟨centre 0, centre 1, fun h ↦ zero_ne_one (centre.inj h)⟩

/-- A basic neighbourhood of a centre. -/
def star (i : ℝ) (k : ℕ) : Set Space :=
  {x | match x with
    | centre j => j = i
    | dot n v => k ≤ n ∧ v.val i = true}

private theorem smaller {i : ℝ} {k m : ℕ} (h : k ≤ m) : star i m ⊆ star i k := by
  rintro (j | ⟨n, v⟩) hx
  · exact hx
  exact ⟨h.trans hx.1, hx.2⟩

instance : TopologicalSpace Space where
  IsOpen U := (∀ n, IsOpen (dot n ⁻¹' U)) ∧ ∀ i, centre i ∈ U → ∃ k, star i k ⊆ U
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun n ↦ (hu.1 n).inter (hv.1 n), fun i h ↦ ?_⟩
    obtain ⟨k, hk⟩ := hu.2 i h.1
    obtain ⟨m, hm⟩ := hv.2 i h.2
    exact ⟨max k m, subset_inter ((smaller (le_max_left _ _)).trans hk)
      ((smaller (le_max_right _ _)).trans hm)⟩
  isOpen_sUnion S hs := by
    constructor
    · intro n
      rw [preimage_sUnion]
      exact isOpen_biUnion fun U h ↦ (hs U h).1 n
    rintro i ⟨U, hU, hi⟩
    obtain ⟨k, hk⟩ := (hs U hU).2 i hi
    exact ⟨k, hk.trans (subset_sUnion_of_mem hU)⟩

private theorem continuous_dot (n : ℕ) : Continuous (dot n) :=
  continuous_def.mpr fun _ h ↦ h.1 n

private theorem clopen_level (n : ℕ) : IsClopen (range (dot n)) := by
  have slice (m) : IsClopen (dot m ⁻¹' range (dot n)) := by
    by_cases h : n = m
    · subst m
      rw [preimage_range]
      exact isClopen_univ
    have he : dot m ⁻¹' range (dot n) = ∅ := by
      apply eq_empty_of_forall_notMem
      rintro v ⟨w, hw⟩
      exact h (dot.inj hw).1
    rw [he]
    exact isClopen_empty
  refine ⟨isOpen_compl_iff.mp ⟨fun m ↦ (slice m).isClosed.isOpen_compl, ?_⟩,
    fun m ↦ (slice m).isOpen, ?_⟩
  · intro i _
    refine ⟨n + 1, ?_⟩
    rintro _ hx ⟨v, rfl⟩
    exact (Nat.not_succ_le_self n) hx.1
  rintro i ⟨v, h⟩
  cases h

private theorem clopen_star (i : ℝ) (k : ℕ) : IsClopen (star i k) := by
  have slice (m) : IsClopen (dot m ⁻¹' star i k) := by
    change IsClopen {v : Level m | k ≤ m ∧ v.val i = true}
    by_cases h : k ≤ m
    · simp only [h, true_and]
      exact clopen_coord i
    simp only [h, false_and, ofPred_false]
    exact isClopen_empty
  refine ⟨isOpen_compl_iff.mp ⟨fun m ↦ (slice m).isClosed.isOpen_compl, ?_⟩,
    fun m ↦ (slice m).isOpen, ?_⟩
  · intro j hj
    obtain ⟨m, hm⟩ := separate (show j ≠ i from hj)
    refine ⟨m, ?_⟩
    rintro (a | ⟨n, v⟩) h h'
    · exact hj ((show a = j from h).symm.trans h')
    exact hm n h.1 (v.property j h.2 i h'.2).2
  intro j h
  exact ⟨k, (show j = i from h) ▸ Subset.rfl⟩

private theorem compact_level (n : ℕ) : IsCompact (range (dot n)) :=
  isCompact_range (continuous_dot n)

/-- Each centre has a compact clopen neighbourhood. -/
theorem compact_star (i : ℝ) : IsCompact (star i 0) := by
  refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hc (show centre i ∈ star i 0 from rfl))
  obtain ⟨k, hk⟩ := (ho j).2 i hj
  let T := (⋃ n ∈ Finset.range k, range (dot n)) ∩ star i 0
  have ht : IsCompact T := ((Finset.range k).finite_toSet.isCompact_biUnion
    (fun n _ ↦ compact_level n)).inter_right (clopen_star i 0).isClosed
  obtain ⟨F, hF⟩ := ht.elim_finite_subcover U ho (inter_subset_right.trans hc)
  classical
  refine ⟨insert j F, fun x hx ↦ ?_⟩
  by_cases h : x ∈ star i k
  · exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_self _ _, hk h⟩
  have hT : x ∈ T := by
    refine ⟨?_, hx⟩
    cases x with
    | centre => exact (h hx).elim
    | dot n v =>
      exact mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr
        (lt_of_not_ge fun hn ↦ h ⟨hn, hx.2⟩), mem_range_self _⟩
  obtain ⟨a, ha, hu⟩ := mem_iUnion₂.mp (hF hT)
  exact mem_iUnion₂.mpr ⟨a, Finset.mem_insert_of_mem ha, hu⟩

instance : LocallyRelativelyCompactSpace Space where
  exists_isOpen_isCompact_closure
    | centre i => ⟨_, (clopen_star i 0).isOpen, rfl, by
        rw [(clopen_star i 0).isClosed.closure_eq]
        exact compact_star i⟩
    | dot n v => ⟨_, (clopen_level n).isOpen, mem_range_self v, by
        rw [(clopen_level n).isClosed.closure_eq]
        exact compact_level n⟩

private theorem level_cover {U : Set (Set Space)}
    (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) (n : ℕ) :
    ∃ B : Set (Set Space), B.Finite ∧ range (dot n) ⊆ ⋃₀ B ∧
    ∀ b ∈ B, IsOpen b ∧ b ⊆ range (dot n) ∧ ∃ u ∈ U, b ⊆ u := by
  obtain ⟨F, hs, hf, hF⟩ := (compact_level n).elim_finite_subcover_image (c := id) ho
    (by simpa only [id, ← sUnion_eq_biUnion, hc] using (subset_univ (range (dot n))))
  refine ⟨(fun u ↦ u ∩ range (dot n)) '' F, hf.image _, fun x hx ↦ ?_, ?_⟩
  · obtain ⟨u, hu, hv⟩ := mem_iUnion₂.mp (hF hx)
    exact mem_sUnion_of_mem (show x ∈ u ∩ range (dot n) from ⟨hv, hx⟩)
      (mem_image_of_mem _ hu)
  rintro _ ⟨u, hu, rfl⟩
  exact ⟨(ho u (hs hu)).inter (clopen_level n).isOpen, inter_subset_right,
    u, hs hu, inter_subset_left⟩

private theorem refinements {U : Set (Set Space)}
    (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) :
    ∃ V : ℕ → Set (Set Space), (∀ m, OpenRefinement U (V m)) ∧
      (∀ x, {v ∈ V 0 | x ∈ v}.Countable) ∧
      ∀ x, ∃ m, {v ∈ V m | x ∈ v}.Finite := by
  choose B hf hb he using level_cover ho hc
  choose W hw hm using fun i ↦ Refinements.member hc (centre i)
  choose k hk using fun i ↦ (ho (W i) (hw i)).2 i (hm i)
  let A (m : ℕ) (i : ℝ) := star i (max m (k i))
  let V (m : ℕ) := range (A m) ∪ ⋃ n, B n
  have sub (m i) : A m i ⊆ W i := (smaller (le_max_right _ _)).trans (hk i)
  have hv (m) : OpenRefinement U (V m) := by
    refine ⟨?_, eq_univ_of_forall ?_, ?_⟩
    · rintro _ (⟨i, rfl⟩ | h)
      · exact (clopen_star _ _).isOpen
      obtain ⟨n, hn⟩ := mem_iUnion.mp h
      exact (he n _ hn).1
    · rintro (i | ⟨n, v⟩)
      · exact mem_sUnion_of_mem (show centre i ∈ A m i from rfl) (Or.inl (mem_range_self _))
      obtain ⟨b, h, h'⟩ := mem_sUnion.mp (hb n (mem_range_self v))
      exact mem_sUnion_of_mem h' (Or.inr (mem_iUnion.mpr ⟨n, h⟩))
    rintro _ (⟨i, rfl⟩ | h)
    · exact ⟨_, hw i, sub m i⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    exact (he n _ hn).2.2
  have one (i : ℝ) : {b ∈ V 0 | centre i ∈ b}.Finite := by
    apply (finite_singleton (A 0 i)).subset
    rintro _ ⟨⟨j, rfl⟩ | h, h'⟩
    · exact congrArg (A 0) (show i = j from h').symm
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    obtain ⟨v, heq⟩ := (he n _ hn).2.1 h'
    cases heq
  have only {b n} {v : Level n} (h : b ∈ ⋃ n, B n) (h' : dot n v ∈ b) : b ∈ B n := by
    obtain ⟨m, hm⟩ := mem_iUnion.mp h
    obtain ⟨w, hw'⟩ := (he m _ hm).2.1 h'
    exact (dot.inj hw').1 ▸ hm
  refine ⟨V, hv, ?_, ?_⟩
  · rintro (i | ⟨n, v⟩)
    · exact (one i).countable
    apply (((small v).image (A 0)).union (hf n).countable).mono
    rintro _ ⟨⟨j, rfl⟩ | h, h'⟩
    · exact Or.inl ⟨j, h'.2, rfl⟩
    exact Or.inr (only h h')
  rintro (i | ⟨n, v⟩)
  · exact ⟨0, one i⟩
  refine ⟨n + 1, (hf n).subset ?_⟩
  rintro _ ⟨⟨j, rfl⟩ | h, h'⟩
  · exact (Nat.not_succ_le_self _ ((le_max_left _ _).trans h'.1)).elim
  exact only h h'

/-- Each support belongs to only countably many chosen stars. -/
theorem metaLindelof : MetaLindelofSpace Space := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, h, _⟩ := refinements ho hc
  exact ⟨V, hv, h⟩

/-- Increasing the thresholds makes each level eventually miss every star. -/
theorem submeta : SubmetacompactSpace Space := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, _, h⟩ := refinements ho hc
  exact ⟨V, hv, h⟩

private theorem common (k : ℝ → ℕ) :
    ∃ n, ∃ v : Level n, {i | v.val i = true}.Infinite ∧ ∀ i, v.val i = true → k i = n := by
  let S (n : ℕ) (p : Fin n → Prop) := {i | k i = n ∧ initial n i = p}
  obtain ⟨n, p, h⟩ : ∃ n p, ¬(S n p).Countable := by
    by_contra! he
    apply not_countable_univ (α := ℝ)
    apply (countable_iUnion fun n ↦ countable_iUnion (he n)).mono
    exact fun i _ ↦ mem_iUnion₂.mpr ⟨k i, initial (k i) i, rfl, rfl⟩
  obtain ⟨v, hv, hs⟩ := large h n (fun _ hi _ hj ↦ hi.2.trans hj.2.symm)
  exact ⟨n, v, hv, fun _ hi ↦ (hs hi).1⟩

/-- A refinement separating centres must have infinite order somewhere. -/
theorem not_meta : ¬MetacompactSpace Space := by
  intro _
  let U := {u : Set Space | IsOpen u ∧ ∀ i j, centre i ∈ u → centre j ∈ u → i = j}
  have hc : ⋃₀ U = univ := by
    apply eq_univ_of_forall
    rintro (i | ⟨n, v⟩)
    · exact mem_sUnion_of_mem (show centre i ∈ star i 0 from rfl)
        ⟨(clopen_star i 0).isOpen, fun _ _ h h' ↦ (show _ = i from h).trans h'.symm⟩
    exact mem_sUnion_of_mem (mem_range_self v)
      ⟨(clopen_level n).isOpen, by rintro a b ⟨w, hw⟩; cases hw⟩
  obtain ⟨V, hv, hf⟩ := finite_refinement (U := U) (fun _ hu ↦ hu.1) hc
  choose W hw hm using fun i ↦ Refinements.member hv.cover (centre i)
  choose k hk using fun i ↦ (hv.isOpen _ (hw i)).2 i (hm i)
  have inj : Function.Injective W := by
    intro i j he
    obtain ⟨u, hu, hs⟩ := hv.refines _ (hw i)
    exact hu.2 i j (hs (hm i)) (hs (he.symm ▸ hm j))
  obtain ⟨n, v, hinf, hn⟩ := common k
  exact hinf (((hf (dot n v)).preimage inj.injOn).subset
    fun i hi ↦ ⟨hw i, hk i ⟨(hn i hi).le, hi⟩⟩)

end TopologyByExample.OrderedSupports
