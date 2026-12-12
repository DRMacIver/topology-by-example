/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Compactness.LocallyCompact

/-!
# A compact coherent first-countable T₁ space which is not locally compact

Every neighbourhood of any point contains all sufficiently late rows of a countable
grid. An extra point has cofinite neighbourhoods. A subset is compact if and only if
it contains this extra point or meets each row in a finite set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The countable grid with row tails at every grid point and one extra cofinite limit. -/
inductive CoherentFan
  /-- The point with cofinite neighbourhoods. -/
  | q
  /-- A grid point. -/
  | pt (i j : ℕ)

namespace CoherentFan

/-- Basic neighbourhoods contain the point and a tail of rows. At the extra point
the additional bound on the sum of the two indices gives cofinite neighbourhoods. -/
def basic (x : CoherentFan) (n : ℕ) : Set CoherentFan :=
  insert x {y | ∃ i j, y = pt i j ∧ (n ≤ i ∨ (x = q ∧ n ≤ i + j))}

private theorem basic_mono {x : CoherentFan} {m n : ℕ} (h : m ≤ n) :
    basic x n ⊆ basic x m := by
  rintro y (hy | ⟨i, j, rfl, h'⟩)
  · exact Or.inl hy
  exact Or.inr ⟨i, j, rfl, h'.imp (h.trans ·) (And.imp_right (h.trans ·))⟩

instance : TopologicalSpace CoherentFan where
  IsOpen s := ∀ x ∈ s, ∃ n, basic x n ⊆ s
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ hu hv x hx := by
    obtain ⟨m, hm⟩ := hu x hx.1
    obtain ⟨n, hn⟩ := hv x hx.2
    exact ⟨max m n, subset_inter ((basic_mono (le_max_left _ _)).trans hm)
      ((basic_mono (le_max_right _ _)).trans hn)⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨s, hs, hxs⟩ := mem_sUnion.mp hx
    obtain ⟨n, hn⟩ := h s hs x hxs
    exact ⟨n, hn.trans (subset_sUnion_of_mem hs)⟩

private theorem open_basic (x : CoherentFan) (n : ℕ) : IsOpen (basic x n) := by
  rintro y (rfl | ⟨i, j, rfl, h⟩)
  · exact ⟨n, subset_rfl⟩
  refine ⟨n, ?_⟩
  rintro _ (rfl | ⟨a, b, rfl, ha⟩)
  · exact Or.inr ⟨i, j, rfl, h⟩
  exact Or.inr ⟨a, b, rfl, Or.inl (ha.resolve_right (by simp))⟩

/-- The indicated sets are neighbourhood bases. -/
theorem hasBasis_nhds (x : CoherentFan) : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (basic x) := by
  refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨n, _, h⟩ ↦
    mem_of_superset ((open_basic x n).mem_nhds (mem_insert _ _)) h⟩⟩
  obtain ⟨t, hts, ht, hx⟩ := mem_nhds_iff.mp hs
  obtain ⟨n, hn⟩ := ht x hx
  exact ⟨n, trivial, hn.trans hts⟩

instance instFirstCountableTopology : FirstCountableTopology CoherentFan :=
  ⟨fun x ↦ (hasBasis_nhds x).isCountablyGenerated⟩

instance instT1Space : T1Space CoherentFan where
  t1 x := by
    apply isOpen_compl_iff.mp
    intro y hy
    have hne : x ≠ y := Ne.symm hy
    cases x with
    | q => exact ⟨0, by simp [subset_compl_singleton_iff, basic, hne]⟩
    | pt i j =>
      refine ⟨i + j + 1, ?_⟩
      simp [subset_compl_singleton_iff, basic, hne]

private theorem compact_of_cofinite {s : Set CoherentFan} {x : CoherentFan} (hx : x ∈ s)
    (h : ∀ n, (s \ basic x n).Finite) : IsCompact s := by
  have ht : Tendsto (Subtype.val : s → CoherentFan) cofinite (𝓝 x) := by
    refine (hasBasis_nhds x).tendsto_right_iff.mpr fun n _ ↦ ?_
    apply ((h n).preimage (Subtype.val_injective (p := (· ∈ s))).injOn).subset
    exact fun y hy ↦ ⟨y.property, hy⟩
  simpa [Subtype.range_val, hx] using ht.isCompact_insert_range_of_cofinite

private theorem closed_row_with_q (n : ℕ) : IsClosed (insert q (range (pt n))) := by
  apply isOpen_compl_iff.mp
  intro x hx
  refine ⟨n + 1, ?_⟩
  rintro _ (rfl | ⟨i, j, rfl, hi⟩)
  · exact hx
  rcases hi with h | ⟨rfl, _⟩
  · simp [show n ≠ i by omega]
  · simp at hx

/-- Compact sets contain the extra point or meet each row in only finitely many points. -/
theorem isCompact_iff {s : Set CoherentFan} :
    IsCompact s ↔ q ∈ s ∨ ∀ i, (s ∩ range (pt i)).Finite := by
  constructor
  · intro hs
    by_cases hq : q ∈ s
    · exact Or.inl hq
    right
    intro i
    have he : s ∩ insert q (range (pt i)) = s ∩ range (pt i) := by
      ext y
      simp only [mem_inter_iff, mem_insert_iff]
      grind
    have hc := hs.inter_right (closed_row_with_q i)
    rw [he] at hc
    apply hc.finite
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨h, j, rfl⟩
    refine ⟨_, open_basic (pt i j) (i + 1), ?_⟩
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨mem_insert _ _, h, mem_range_self j⟩)
    rintro _ ⟨hx, _, k, rfl⟩
    simpa [basic] using hx
  · rintro (hq | h)
    · apply compact_of_cofinite hq
      intro n
      refine (((finite_Iio n).prod (finite_Iio n)).image
        (fun a : ℕ × ℕ ↦ pt a.1 a.2)).subset ?_
      rintro (_ | ⟨i, j⟩) ⟨_, hx⟩
      · exact (hx (mem_insert _ _)).elim
      have hl : i + j < n :=
        lt_of_not_ge fun h' ↦ hx (Or.inr ⟨i, j, rfl, Or.inr ⟨rfl, h'⟩⟩)
      exact ⟨(i, j), ⟨show i < n by omega, show j < n by omega⟩, rfl⟩
    rcases s.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · exact isCompact_empty
    apply compact_of_cofinite hx
    intro n
    refine (((finite_Iio n).biUnion (fun i _ ↦ h i)).insert q).subset ?_
    rintro (_ | ⟨i, j⟩) ⟨hy, hn⟩
    · exact mem_insert _ _
    have hi : i < n := lt_of_not_ge fun h' ↦ hn (Or.inr ⟨i, j, rfl, Or.inl h'⟩)
    exact Or.inr (mem_biUnion hi ⟨hy, mem_range_self j⟩)

instance instCompactSpace : CompactSpace CoherentFan :=
  ⟨isCompact_iff.mpr (Or.inl (mem_univ _))⟩

instance instCoherentSpace : CoherentSpace CoherentFan where
  isCompact_inter s t hs _ ht _ := by
    apply isCompact_iff.mpr
    rcases isCompact_iff.mp hs with hq | h
    · rcases isCompact_iff.mp ht with hq' | h'
      · exact Or.inl ⟨hq, hq'⟩
      exact Or.inr fun i ↦ (h' i).subset fun _ hx ↦ ⟨hx.1.2, hx.2⟩
    exact Or.inr fun i ↦ (h i).subset fun _ hx ↦ ⟨hx.1.1, hx.2⟩

/-- No compact neighbourhood of a grid point avoids the extra point. -/
theorem not_locallyCompactSpace : ¬ LocallyCompactSpace CoherentFan := by
  intro h
  obtain ⟨K, hK, hp, hsub⟩ := exists_compact_subset
    (isClosed_singleton (x := q)).isOpen_compl (show pt 0 0 ∈ ({q} : Set CoherentFan)ᶜ by simp)
  obtain ⟨n, _, hn⟩ := (hasBasis_nhds _).mem_iff.mp (mem_interior_iff_mem_nhds.mp hp)
  have hf := (isCompact_iff.mp hK).resolve_left (fun hq ↦ hsub hq rfl) n
  apply infinite_range_of_injective (f := pt n) (fun _ _ he ↦ (pt.inj he).2) (hf.subset ?_)
  rintro _ ⟨j, rfl⟩
  exact ⟨hn (Or.inr ⟨n, j, rfl, Or.inl le_rfl⟩), mem_range_self j⟩

/-- The first column converges to every point. -/
theorem not_uniqueSequentialLimitsSpace : ¬ UniqueSequentialLimitsSpace CoherentFan := by
  intro h
  have ht (x : CoherentFan) : Tendsto (fun i ↦ pt i 0) atTop (𝓝 x) := by
    refine (hasBasis_nhds x).tendsto_right_iff.mpr fun n _ ↦ ?_
    exact (eventually_ge_atTop n).mono fun i hi ↦ Or.inr ⟨i, 0, rfl, Or.inl hi⟩
  exact (show q ≠ pt 0 0 by simp) (h.eq_of_tendsto (ht q) (ht (pt 0 0)))

end CoherentFan
end TopologyByExample
