/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThetaSpace
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SmallClasses

/-!
# A fan whose apex neighbourhoods contain almost all rows of isolated points

The trace on the row limits can be a strictly finer filter. Continuous
real functions are still bounded since their values at the limits are
determined by the rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- A countable family of convergent sequences with an additional apex. -/
inductive ThickFan (F : Filter ℕ)
  /-- The apex of the fan. -/
  | apex
  /-- The limit of a single row. -/
  | limit (n : ℕ)
  /-- An isolated point in a row. -/
  | dot (n m : ℕ)

namespace ThickFan

variable {F : Filter ℕ}

instance : Countable (ThickFan F) := by
  let f : ThickFan F → Option (ℕ ⊕ ℕ × ℕ)
    | apex => none
    | limit n => some (.inl n)
    | dot n m => some (.inr (n,m))
  apply Function.Injective.countable (f := f)
  rintro (_ | _ | _) (_ | _ | _) h <;> simp_all [f]

instance : Nontrivial (ThickFan F) := ⟨apex, limit 0, by simp⟩

instance : TopologicalSpace (ThickFan F) where
  IsOpen U := (∀ n, limit n ∈ U → ∀ᶠ m in atTop, dot n m ∈ U) ∧
    (apex ∈ U → (∀ᶠ n in atTop, ∀ m, dot n m ∈ U) ∧ limit ⁻¹' U ∈ F)
  isOpen_univ := ⟨fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial, fun _ ↦
    ⟨Eventually.of_forall fun _ _ ↦ trivial, univ_mem⟩⟩
  isOpen_inter _ _ hu hv := by
    refine ⟨fun n h ↦ (hu.1 n h.1).and (hv.1 n h.2), fun h ↦ ?_⟩
    exact ⟨((hu.2 h.1).1.and (hv.2 h.2).1).mono fun _ hn m ↦ ⟨hn.1 m, hn.2 m⟩,
      inter_mem (hu.2 h.1).2 (hv.2 h.2).2⟩
  isOpen_sUnion S hu := by
    constructor
    · rintro n ⟨V, hv, hx⟩
      exact ((hu _ hv).1 n hx).mono fun _ hn ↦ subset_sUnion_of_mem hv hn
    rintro ⟨V, hv, hx⟩
    obtain ⟨hd, hl⟩ := (hu _ hv).2 hx
    exact ⟨hd.mono fun _ hn m ↦ subset_sUnion_of_mem hv (hn m),
      mem_of_superset hl (preimage_mono (subset_sUnion_of_mem hv))⟩

/-- All dots of a row and its limit. -/
def row (n : ℕ) : Set (ThickFan F) := insert (limit n) (range (dot n))

/-- Each row converges to its limit. -/
theorem tendsto_dot (n : ℕ) : Tendsto (dot (F := F) n) atTop (𝓝 (limit n)) :=
  tendsto_nhds.mpr fun _ h hx ↦ h.1 n hx

/-- Each isolated point has a clopen singleton. -/
theorem clopen_dot (n m : ℕ) : IsClopen ({dot n m} : Set (ThickFan F)) := by
  refine ⟨isOpen_compl_iff.mp ⟨fun _ _ ↦ ?_, fun _ ↦ ⟨?_, ?_⟩⟩,
    ⟨fun _ h ↦ (by cases h), fun h ↦ by cases h⟩⟩
  · exact (eventually_gt_atTop m).mono fun _ h e ↦ h.ne' (dot.inj e).2
  · exact (eventually_gt_atTop n).mono fun _ h _ e ↦ h.ne' (dot.inj e).1
  exact mem_of_superset univ_mem fun _ _ h ↦ by cases h

/-- Each row is open. -/
theorem open_row (n : ℕ) : IsOpen (row (F := F) n) := by
  refine ⟨fun i h ↦ ?_, by simp [row]⟩
  obtain rfl : i = n := by simpa [row] using h
  exact Eventually.of_forall fun m ↦ mem_insert_of_mem _ (mem_range_self m)

/-- The rows are closed when the filter contains the cofinite filter's sets. -/
theorem clopen_row (h : F ≤ cofinite) (n : ℕ) : IsClopen (row (F := F) n) := by
  refine ⟨isOpen_compl_iff.mp ⟨fun i hi ↦ ?_, fun _ ↦ ⟨?_, ?_⟩⟩, open_row n⟩
  · have he : i ≠ n := by simpa [row] using hi
    exact Eventually.of_forall fun m ↦ by simp [row, Ne.symm he]
  · exact (eventually_gt_atTop n).mono fun i hi m ↦ by simp [row, hi.ne]
  apply h
  exact (eventually_cofinite_ne n).mono fun i hi ↦ by simpa [row] using hi

/-- The clopen rows and isolated singletons distinguish all points. -/
theorem totallySeparated (h : F ≤ cofinite) : TotallySeparatedSpace (ThickFan F) := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 ?_
  rintro (_ | n | ⟨n,m⟩) (_ | i | ⟨i,j⟩) he
  · exact (he rfl).elim
  · exact ⟨_, (clopen_row h i).compl, by simp [row], by simp [row]⟩
  · exact ⟨_, (clopen_dot i j).compl, he, by simp⟩
  · exact ⟨_, clopen_row h n, by simp [row], by simp [row]⟩
  · exact ⟨_, clopen_row h n, by simp [row], by simpa [row, ne_comm] using he⟩
  · exact ⟨_, (clopen_dot i j).compl, he, by simp⟩
  all_goals exact ⟨_, clopen_dot n m, rfl, he.symm⟩

instance : ScatteredSpace (ThickFan F) := by
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  by_cases hd : ∃ n m, dot n m ∈ S
  · obtain ⟨n, m, hn⟩ := hd
    exact ⟨_, hn, _, (clopen_dot n m).isOpen.mem_nhds rfl, inter_subset_left⟩
  by_cases hl : ∃ n, limit n ∈ S
  · obtain ⟨n, hn⟩ := hl
    refine ⟨_, hn, _, (open_row n).mem_nhds (mem_insert _ _), ?_⟩
    rintro _ ⟨h | ⟨m, rfl⟩, hx⟩
    · exact h
    exact (hd ⟨n, m, hx⟩).elim
  obtain ⟨_ | n | ⟨n, m⟩, hx⟩ := hs
  · refine ⟨_, hx, univ, univ_mem, ?_⟩
    rintro (_ | n | ⟨n, m⟩) ⟨_, h⟩
    · rfl
    · exact (hl ⟨n, h⟩).elim
    exact (hd ⟨n, m, h⟩).elim
  · exact (hl ⟨n, hx⟩).elim
  exact (hd ⟨n, m, hx⟩).elim

/-- The sequence in row zero is nontrivial. -/
theorem not_sequentiallyDiscrete : ¬ SequentiallyDiscreteSpace (ThickFan F) := by
  intro h
  obtain ⟨_, he⟩ := (h.eventually_eq_of_tendsto _ _ (tendsto_dot 0)).exists
  cases he

instance : PseudocompactSpace (ThickFan F) := by
  constructor
  intro f
  let a := f apex - 1
  let b := f apex + 1
  have hx : f apex ∈ Ioo a b := ⟨sub_one_lt _, lt_add_one _⟩
  have hu : IsOpen (f ⁻¹' Ioo a b) := isOpen_Ioo.preimage f.continuous
  obtain ⟨N, hn⟩ := eventually_atTop.mp (hu.2 hx).1
  have hb (n : ℕ) (h : N ≤ n) : f (limit n) ∈ Icc a b := by
    refine isClosed_Icc.mem_of_tendsto ((f.continuous.tendsto _).comp (tendsto_dot n))
      (Eventually.of_forall fun m ↦ ?_)
    exact Ioo_subset_Icc_self (hn n h m)
  have hc : IsCompact (Icc a b ∪ ⋃ i ∈ Iio N, f '' row i) :=
    isCompact_Icc.union ((finite_Iio N).isCompact_biUnion fun i _ ↦
      (tendsto_dot i).isCompact_insert_range.image f.continuous)
  have hsub : range f ⊆ Icc a b ∪ ⋃ i ∈ Iio N, f '' row i := by
    rintro _ ⟨(_ | n | ⟨n,m⟩), rfl⟩
    · exact .inl (Ioo_subset_Icc_self hx)
    · rcases lt_or_ge n N with h | h
      · exact .inr (mem_iUnion₂.mpr ⟨n, h, mem_image_of_mem f (mem_insert _ _)⟩)
      exact .inl (hb n h)
    rcases lt_or_ge n N with h | h
    · exact .inr (mem_iUnion₂.mpr ⟨n, h, mem_image_of_mem f
        (mem_insert_of_mem _ (mem_range_self _))⟩)
    exact .inl (Ioo_subset_Icc_self (hn n h m))
  exact ⟨hc.bddAbove.mono hsub, hc.bddBelow.mono hsub⟩

/-- Every regular open neighbourhood of the apex contains almost all row limits. -/
theorem atTop_le_of_semiregular [SemiregularSpace (ThickFan F)] : atTop ≤ F := by
  intro A ha
  let U : Set (ThickFan F) := {x | match x with
    | apex | dot _ _ => True
    | limit n => n ∈ A}
  have hu : IsOpen U := ⟨fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial,
    fun _ ↦ ⟨Eventually.of_forall fun _ _ ↦ trivial, ha⟩⟩
  obtain ⟨V, hv, hx, hs⟩ := SemiregularSpace.isTopologicalBasis.exists_subset_of_mem_open
    (show apex ∈ U from trivial) hu
  have ho := (show IsRegularOpen V from hv).isOpen
  refine ((ho.2 hx).1).mono fun n hn ↦ ?_
  have hc : row n ⊆ closure V := by
    rintro _ (h | ⟨m, rfl⟩)
    · rw [mem_singleton_iff.mp h]
      exact isClosed_closure.mem_of_tendsto (tendsto_dot n)
        (Eventually.of_forall fun m ↦ subset_closure (hn m))
    exact subset_closure (hn m)
  have hm := interior_maximal hc (open_row n) (mem_insert _ _)
  rw [show interior (closure V) = V from hv] at hm
  exact hs hm

/-- A free ultrafilter makes the apex fail semiregularity. -/
theorem not_semiregular : ¬ SemiregularSpace (ThickFan (hyperfilter ℕ)) := by
  intro _
  exact ThetaSpace.not_tendsto_hyperfilter id
    (tendsto_id.mono_right (atTop_le_of_semiregular (F := hyperfilter ℕ)))

end ThickFan
end TopologyByExample
