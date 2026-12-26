/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RowColourSequences
public import TopologyByExample.Spaces.RowIncidenceColours

/-!
# Tests with matching or finitely many values in each column

One family requires monotone labels and exact agreement on each column.
The other allows arbitrary countable sets of labels with finitely many
values in each column. Both are too large for any sequence of refinements
to attain finite order everywhere.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologyByExample.RowIncidence

namespace TopologyByExample.RowColour

open ScottClique

theorem sorted_row (i : Branch) : Sorted (Prod.fst '' row Colour i) := by
  left
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ h
  have he : x.1 = y.1 := (show x.1 = i from hx).trans (show y.1 = i from hy).symm
  exact (irrefl _ (he ▸ h : WellOrderingRel y.1 y.1)).elim

theorem single_row (i : Branch) (c : Colour) : (values (row Colour i) c).Subsingleton := by
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
  exact congrArg c ((show x = i from hx).trans (show y = i from hy).symm)

theorem values_mono {s t : Set (Branch × Colour)} (h : s ⊆ t) (c : Colour) :
    values s c ⊆ values t c :=
  image_mono fun _ hi ↦ h hi

/-- Require monotone labels and at most one value in each column. -/
def matching : Family Branch Colour where
  valid t := Sorted (Prod.fst '' t) ∧ ∀ c, (values t c).Subsingleton
  mono h ht := ⟨ht.1.mono (image_mono h), fun c _ hi _ hj ↦
    ht.2 c (values_mono h c hi) (values_mono h c hj)⟩
  empty := by
    have h := empty_subset (row Colour (fun _ : ℕ ↦ false))
    exact ⟨(sorted_row _).mono (image_mono h), fun c _ hi _ hj ↦
      single_row _ c (values_mono h c hi) (values_mono h c hj)⟩
  row_valid i := ⟨sorted_row i, single_row i⟩

/-- Allow countably many labels and finitely many values in each column. -/
def bounded : Family Branch Colour where
  valid t := (Prod.fst '' t).Countable ∧ ∀ c, (values t c).Finite
  mono h ht := ⟨ht.1.mono (image_mono h), fun c ↦ (ht.2 c).subset (values_mono h c)⟩
  empty := ⟨matching.empty.1.countable, fun c ↦ (matching.empty.2 c).finite⟩
  row_valid i := ⟨(sorted_row i).countable, fun c ↦ (single_row i c).finite⟩

/-- Every matching test has countably many labels and finite column values. -/
theorem matching_bounded {t : Set (Branch × Colour)} (h : matching.valid t) :
    bounded.valid t :=
  ⟨h.1.countable, fun c ↦ (h.2 c).finite⟩

/-- Matching can be checked on finite subsets. -/
theorem matching_finite (s : Set (Branch × Colour))
    (h : ∀ t ⊆ s, t.Finite → matching.valid t) : matching.valid s := by
  constructor
  · apply sorted_of_finite
    intro u hu hf
    obtain ⟨t, ht, hft, rfl⟩ := hf.exists_subset_finite_image_eq hu
    exact (h t ht hft).1
  · rintro c _ ⟨i, hi, rfl⟩ _ ⟨j, hj, rfl⟩
    have hs : {(i, c), (j, c)} ⊆ s := insert_subset hi (singleton_subset_iff.mpr hj)
    exact (h _ hs (toFinite _)).2 c ⟨i, Or.inl rfl, rfl⟩ ⟨j, Or.inr rfl, rfl⟩

/-- Bounded tests are closed under binary unions. -/
theorem bounded_union (s t : Set (Branch × Colour)) (hs : bounded.valid s)
    (ht : bounded.valid t) : bounded.valid (s ∪ t) := by
  constructor
  · rw [image_union]
    exact hs.1.union ht.1
  · intro c
    apply ((hs.2 c).union (ht.2 c)).subset
    rintro _ ⟨i, hi | hi, rfl⟩
    · exact Or.inl ⟨i, hi, rfl⟩
    · exact Or.inr ⟨i, hi, rfl⟩

/-- Every sequence of finite requirements has one matching test witnessing
infinite overlap at every stage. -/
theorem matching_obstruction (f : ℕ → Branch → Set Colour)
    (hf : ∀ n i, (f n i).Finite) :
    ∃ t, matching.valid t ∧ ∀ n, (support (f n) t).Infinite := by
  let F n i := ⋃ k ∈ Iic n, f k i
  have hF (n i) : (F n i).Finite := (finite_Iic n).biUnion fun k _ ↦ hf k i
  obtain ⟨b, g, hb, hs, hc⟩ := select F hF
  let t := ⋃ m, segment (b m) (F (g m) (b m))
  have ht {i c} (h : (i, c) ∈ t) : ∃ m, i = b m ∧ c ∈ F (g m) (b m) := by
    obtain ⟨m, d, hd, he⟩ := mem_iUnion.mp h
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
    exact ⟨m, rfl, hd⟩
  refine ⟨t, ⟨hs.mono ?_, ?_⟩, fun n ↦ ?_⟩
  · rintro _ ⟨⟨i, c⟩, hi, rfl⟩
    obtain ⟨m, rfl, _⟩ := ht hi
    exact mem_range_self m
  · rintro c _ ⟨i, hi, rfl⟩ _ ⟨j, hj, rfl⟩
    obtain ⟨m, rfl, hm⟩ := ht hi
    obtain ⟨n, rfl, hn⟩ := ht hj
    exact hc m n c hm hn
  · have hinj : Function.Injective fun k : ℕ ↦ b (n + k) :=
      fun _ _ he ↦ Nat.add_left_cancel (hb he)
    apply (infinite_range_of_injective hinj).mono
    rintro _ ⟨k, rfl⟩ x ⟨c, hc, rfl⟩
    have hle : n ≤ g (n + k) := (Nat.le_add_right n k).trans (g.strictMono.id_le _)
    exact mem_iUnion.mpr ⟨n + k, c, mem_iUnion₂.mpr ⟨n, hle, hc⟩, rfl⟩

/-- Every family between matching and bounded tests gives a countably
metacompact meta-Lindelöf space failing submetacompactness. -/
theorem coverings (P : Family Branch Colour)
    (hm : ∀ t, matching.valid t → P.valid t)
    (hb : ∀ t, P.valid t → bounded.valid t) :
    CountablyMetacompactSpace (Point P) ∧ MetaLindelofSpace (Point P) ∧
      ¬SubmetacompactSpace (Point P) := by
  refine ⟨P.countablyMetacompact fun t ht ↦ (hb t ht).2, ?_, ?_⟩
  · let c : Colour := fun _ ↦ 0
    apply P.metaLindelof_iff.mpr
    refine ⟨fun _ ↦ {c}, fun _ ↦ finite_singleton _, fun t ht ↦ ?_⟩
    apply (hb t ht).1.mono
    exact fun i hi ↦ ⟨(i, c), hi ⟨c, rfl, rfl⟩, rfl⟩
  · intro h
    obtain ⟨f, hf, hfin⟩ := P.submetacompact_iff.mp h
    obtain ⟨t, ht, hi⟩ := matching_obstruction f hf
    obtain ⟨n, hn⟩ := hfin t (hm t ht)
    exact hi n hn

end TopologyByExample.RowColour
