/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# The two-limit Psi-type space `Ψ₂`

The space consists of isolated points `a_{m,k}` (private to column `m`), `b_{n,k}` (private to
row `n`), and `d_{m,n}` (shared by column `m` and row `n`), together with column limits `p_m`,
row limits `q_n`, and two top limits `c` (of the columns) and `r` (of the rows).

Every point has a neighbourhood base of compact open sets, so the space is locally compact (and
hence core-compact). The private points make the basic column/row sets and tails regular open,
giving semi-Hausdorff separation. However, `d_{n,n}` converges to both `c` and `r`, so the space
fails unique sequential limits, weak Hausdorffness (and hence CGWH), and closed retracts.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SatW2PsiTwoLimit

/-- Points of the two-limit Psi-type space `Ψ₂`. -/
inductive Space where
  /-- Isolated point private to column `m`. -/
  | colPriv : ℕ → ℕ → Space
  /-- Isolated point private to row `n`. -/
  | rowPriv : ℕ → ℕ → Space
  /-- Isolated point shared by column `m` and row `n`. -/
  | diag : ℕ → ℕ → Space
  /-- Limit point of column `m`. -/
  | colLim : ℕ → Space
  /-- Limit point of row `n`. -/
  | rowLim : ℕ → Space
  /-- Limit point of the columns. -/
  | topCol : Space
  /-- Limit point of the rows. -/
  | topRow : Space
deriving DecidableEq

instance : Nonempty Space := ⟨.topCol⟩

instance : Nontrivial Space := ⟨⟨.topCol, .topRow, by decide⟩⟩

/-- The full `m`-th column `{p_m} ∪ {a_{m,k}} ∪ {d_{m,n}}`. -/
def colSet (m : ℕ) : Set Space :=
  {x | x = .colLim m ∨ (∃ k, x = .colPriv m k) ∨ (∃ n, x = .diag m n)}

/-- The full `n`-th row `{q_n} ∪ {b_{n,k}} ∪ {d_{m,n}}`. -/
def rowSet (n : ℕ) : Set Space :=
  {x | x = .rowLim n ∨ (∃ k, x = .rowPriv n k) ∨ (∃ m, x = .diag m n)}

/-- Basic neighbourhood `{c} ∪ ⋃_{m ≥ N} colSet m` of `c`. -/
def colTail (N : ℕ) : Set Space :=
  {x | x = .topCol ∨ ∃ m ≥ N, x ∈ colSet m}

/-- Basic neighbourhood `{r} ∪ ⋃_{n ≥ N} rowSet n` of `r`. -/
def rowTail (N : ℕ) : Set Space :=
  {x | x = .topRow ∨ ∃ n ≥ N, x ∈ rowSet n}

instance : TopologicalSpace Space where
  IsOpen U :=
    (∀ m, Space.colLim m ∈ U →
      {k | Space.colPriv m k ∉ U}.Finite ∧ {n | Space.diag m n ∉ U}.Finite) ∧
    (∀ n, Space.rowLim n ∈ U →
      {k | Space.rowPriv n k ∉ U}.Finite ∧ {m | Space.diag m n ∉ U}.Finite) ∧
    (Space.topCol ∈ U → ∃ N, colTail N ⊆ U) ∧
    (Space.topRow ∈ U → ∃ N, rowTail N ⊆ U)
  isOpen_univ :=
    ⟨fun _ _ ↦ ⟨by simp, by simp⟩, fun _ _ ↦ ⟨by simp, by simp⟩,
     fun _ ↦ ⟨0, subset_univ _⟩, fun _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun m ⟨hmU, hmV⟩ ↦ ?_, fun n ⟨hnU, hnV⟩ ↦ ?_,
            fun ⟨hU', hV'⟩ ↦ ?_, fun ⟨hU', hV'⟩ ↦ ?_⟩
    · have ⟨h1, h2⟩ := hU.1 m hmU
      have ⟨h3, h4⟩ := hV.1 m hmV
      refine ⟨(h1.union h3).subset fun k hk ↦ ?_, (h2.union h4).subset fun n hn ↦ ?_⟩
      · simp only [mem_inter_iff, not_and_or] at hk
        exact hk
      · simp only [mem_inter_iff, not_and_or] at hn
        exact hn
    · have ⟨h1, h2⟩ := hU.2.1 n hnU
      have ⟨h3, h4⟩ := hV.2.1 n hnV
      refine ⟨(h1.union h3).subset fun k hk ↦ ?_, (h2.union h4).subset fun m hm ↦ ?_⟩
      · simp only [mem_inter_iff, not_and_or] at hk
        exact hk
      · simp only [mem_inter_iff, not_and_or] at hm
        exact hm
    · obtain ⟨N₁, hN₁⟩ := hU.2.2.1 hU'
      obtain ⟨N₂, hN₂⟩ := hV.2.2.1 hV'
      refine ⟨max N₁ N₂, fun x hx ↦ ⟨hN₁ ?_, hN₂ ?_⟩⟩
      · rcases hx with rfl | ⟨m, hm, hxm⟩
        · exact Or.inl rfl
        · exact Or.inr ⟨m, (le_max_left _ _).trans hm, hxm⟩
      · rcases hx with rfl | ⟨m, hm, hxm⟩
        · exact Or.inl rfl
        · exact Or.inr ⟨m, (le_max_right _ _).trans hm, hxm⟩
    · obtain ⟨N₁, hN₁⟩ := hU.2.2.2 hU'
      obtain ⟨N₂, hN₂⟩ := hV.2.2.2 hV'
      refine ⟨max N₁ N₂, fun x hx ↦ ⟨hN₁ ?_, hN₂ ?_⟩⟩
      · rcases hx with rfl | ⟨n, hn, hxn⟩
        · exact Or.inl rfl
        · exact Or.inr ⟨n, (le_max_left _ _).trans hn, hxn⟩
      · rcases hx with rfl | ⟨n, hn, hxn⟩
        · exact Or.inl rfl
        · exact Or.inr ⟨n, (le_max_right _ _).trans hn, hxn⟩
  isOpen_sUnion S hS := by
    refine ⟨fun m ⟨U, hUS, hmU⟩ ↦ ?_, fun n ⟨U, hUS, hnU⟩ ↦ ?_,
            fun ⟨U, hUS, hU'⟩ ↦ ?_, fun ⟨U, hUS, hU'⟩ ↦ ?_⟩
    · have ⟨h1, h2⟩ := (hS U hUS).1 m hmU
      exact ⟨h1.subset fun k hk hU ↦ hk ⟨U, hUS, hU⟩, h2.subset fun n hn hU ↦ hn ⟨U, hUS, hU⟩⟩
    · have ⟨h1, h2⟩ := (hS U hUS).2.1 n hnU
      exact ⟨h1.subset fun k hk hU ↦ hk ⟨U, hUS, hU⟩, h2.subset fun m hm hU ↦ hm ⟨U, hUS, hU⟩⟩
    · obtain ⟨N, hN⟩ := (hS U hUS).2.2.1 hU'
      exact ⟨N, hN.trans (subset_sUnion_of_mem hUS)⟩
    · obtain ⟨N, hN⟩ := (hS U hUS).2.2.2 hU'
      exact ⟨N, hN.trans (subset_sUnion_of_mem hUS)⟩

/-- Predicate identifying the isolated points of `Space`. -/
def isIsolatedPt : Space → Prop
  | .colPriv _ _ => True
  | .rowPriv _ _ => True
  | .diag _ _ => True
  | _ => False

theorem isOpen_singleton_of_isIsolatedPt {x : Space} (hx : isIsolatedPt x) :
    IsOpen ({x} : Set Space) := by
  cases x <;> try exact hx.elim
  all_goals
    exact ⟨fun m hm ↦ (by cases hm), fun n hn ↦ (by cases hn),
           fun h ↦ (by cases h), fun h ↦ (by cases h)⟩

theorem mem_of_mem_closure_of_isIsolatedPt {x : Space} {S : Set Space}
    (hcl : x ∈ closure S) (hx : isIsolatedPt x) : x ∈ S := by
  obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.mp hcl _ (isOpen_singleton_of_isIsolatedPt hx) rfl
  rw [mem_singleton_iff] at hz1
  exact hz1 ▸ hz2

theorem isClosed_singleton_of_isIsolatedPt {x : Space} (hx : isIsolatedPt x) :
    IsClosed ({x} : Set Space) := by
  rw [← isOpen_compl_iff]
  cases x with
  | colPriv m k =>
    refine ⟨fun m' _ ↦ ⟨?_, by simp⟩, fun n _ ↦ ⟨by simp, by simp⟩, ?_, ?_⟩
    · exact (finite_singleton k).subset fun j hj ↦ by
        simp only [mem_compl_iff, mem_singleton_iff, not_not] at hj
        exact (Space.colPriv.inj hj).2
    · refine fun _ ↦ ⟨m + 1, fun z hz hzx ↦ ?_⟩
      subst hzx
      rcases hz with h | ⟨m', hm', h1 | ⟨k', hk'⟩ | ⟨n', hn'⟩⟩
      · cases h
      · cases h1
      · have := (Space.colPriv.inj hk').1; omega
      · cases hn'
    · refine fun _ ↦ ⟨0, fun z hz hzx ↦ ?_⟩
      subst hzx
      rcases hz with h | ⟨n', -, h1 | ⟨k', hk'⟩ | ⟨m', hm'⟩⟩ <;> cases ‹_›
  | rowPriv n k =>
    refine ⟨fun m _ ↦ ⟨by simp, by simp⟩, fun n' _ ↦ ⟨?_, by simp⟩, ?_, ?_⟩
    · exact (finite_singleton k).subset fun j hj ↦ by
        simp only [mem_compl_iff, mem_singleton_iff, not_not] at hj
        exact (Space.rowPriv.inj hj).2
    · refine fun _ ↦ ⟨0, fun z hz hzx ↦ ?_⟩
      subst hzx
      rcases hz with h | ⟨m', -, h1 | ⟨k', hk'⟩ | ⟨n', hn'⟩⟩ <;> cases ‹_›
    · refine fun _ ↦ ⟨n + 1, fun z hz hzx ↦ ?_⟩
      subst hzx
      rcases hz with h | ⟨n', hn', h1 | ⟨k', hk'⟩ | ⟨m', hm'⟩⟩
      · cases h
      · cases h1
      · have := (Space.rowPriv.inj hk').1; omega
      · cases hm'
  | diag m n =>
    refine ⟨fun m' _ ↦ ⟨by simp, ?_⟩, fun n' _ ↦ ⟨by simp, ?_⟩, ?_, ?_⟩
    · exact (finite_singleton n).subset fun j hj ↦ by
        simp only [mem_compl_iff, mem_singleton_iff, not_not] at hj
        exact (Space.diag.inj hj).2
    · exact (finite_singleton m).subset fun i hi ↦ by
        simp only [mem_compl_iff, mem_singleton_iff, not_not] at hi
        exact (Space.diag.inj hi).1
    · refine fun _ ↦ ⟨m + 1, fun z hz hzx ↦ ?_⟩
      subst hzx
      rcases hz with h | ⟨m', hm', h1 | ⟨k', hk'⟩ | ⟨n', hn'⟩⟩
      · cases h
      · cases h1
      · cases hk'
      · have := (Space.diag.inj hn').1; omega
    · refine fun _ ↦ ⟨n + 1, fun z hz hzx ↦ ?_⟩
      subst hzx
      rcases hz with h | ⟨n', hn', h1 | ⟨k', hk'⟩ | ⟨m', hm'⟩⟩
      · cases h
      · cases h1
      · cases hk'
      · have := (Space.diag.inj hm').2; omega
  | _ => exact hx.elim

theorem isOpen_colSet (m : ℕ) : IsOpen (colSet m) := by
  refine ⟨fun m' hm' ↦ ?_, fun n hn ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
  · rcases hm' with h | ⟨k, hk⟩ | ⟨n, hn⟩
    · cases h
      exact ⟨by simp [colSet], by simp [colSet]⟩
    · cases hk
    · cases hn
  · rcases hn with h | ⟨k, hk⟩ | ⟨n', hn'⟩ <;> cases ‹_›
  · rcases h with h | ⟨k, hk⟩ | ⟨n', hn'⟩ <;> cases ‹_›
  · rcases h with h | ⟨k, hk⟩ | ⟨n', hn'⟩ <;> cases ‹_›

theorem isOpen_rowSet (n : ℕ) : IsOpen (rowSet n) := by
  refine ⟨fun m hm ↦ ?_, fun n' hn' ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
  · rcases hm with h | ⟨k, hk⟩ | ⟨m', hm'⟩ <;> cases ‹_›
  · rcases hn' with h | ⟨k, hk⟩ | ⟨m, hm⟩
    · cases h
      exact ⟨by simp [rowSet], by simp [rowSet]⟩
    · cases hk
    · cases hm
  · rcases h with h | ⟨k, hk⟩ | ⟨m', hm'⟩ <;> cases ‹_›
  · rcases h with h | ⟨k, hk⟩ | ⟨m', hm'⟩ <;> cases ‹_›

theorem isOpen_colTail (N : ℕ) : IsOpen (colTail N) := by
  refine ⟨fun m hm ↦ ?_, fun n hn ↦ ?_, fun _ ↦ ⟨N, subset_rfl⟩, fun h ↦ ?_⟩
  · rcases hm with h | ⟨m', hm', h1 | ⟨k, hk⟩ | ⟨n, hn⟩⟩
    · cases h
    · cases h1
      refine ⟨?_, ?_⟩
      · have : {k | Space.colPriv m k ∉ colTail N} = ∅ := by
          ext k; simp [colTail, colSet, hm']
        simp [this]
      · have : {n | Space.diag m n ∉ colTail N} = ∅ := by
          ext n; simp [colTail, colSet, hm']
        simp [this]
    · cases hk
    · cases hn
  · rcases hn with h | ⟨m', -, h1 | ⟨k, hk⟩ | ⟨n', hn'⟩⟩ <;> cases ‹_›
  · rcases h with h | ⟨m', -, h1 | ⟨k, hk⟩ | ⟨n', hn'⟩⟩ <;> cases ‹_›

theorem isOpen_rowTail (N : ℕ) : IsOpen (rowTail N) := by
  refine ⟨fun m hm ↦ ?_, fun n hn ↦ ?_, fun h ↦ ?_, fun _ ↦ ⟨N, subset_rfl⟩⟩
  · rcases hm with h | ⟨n', -, h1 | ⟨k, hk⟩ | ⟨m', hm'⟩⟩ <;> cases ‹_›
  · rcases hn with h | ⟨n', hn', h1 | ⟨k, hk⟩ | ⟨m, hm⟩⟩
    · cases h
    · cases h1
      refine ⟨?_, ?_⟩
      · have : {k | Space.rowPriv n k ∉ rowTail N} = ∅ := by
          ext k; simp [rowTail, rowSet, hn']
        simp [this]
      · have : {m | Space.diag m n ∉ rowTail N} = ∅ := by
          ext m; simp [rowTail, rowSet, hn']
        simp [this]
    · cases hk
    · cases hm
  · rcases h with h | ⟨n', -, h1 | ⟨k, hk⟩ | ⟨m', hm'⟩⟩ <;> cases ‹_›

/-- Every subset of `colSet m` containing `colLim m` is compact. -/
theorem isCompact_colSub {m : ℕ} {S : Set Space} (hS : S ⊆ colSet m) (hlim : Space.colLim m ∈ S) :
    IsCompact S := by
  classical
  rw [isCompact_iff_finite_subcover]
  intro ι U hU hcov
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov hlim)
  have ⟨hf1, hf2⟩ := (hU i₀).1 m hi₀
  have hdiff : (S \ U i₀).Finite := by
    refine ((hf1.image (Space.colPriv m)).union (hf2.image (Space.diag m))).subset ?_
    rintro x ⟨hxS, hxU⟩
    rcases hS hxS with rfl | ⟨k, rfl⟩ | ⟨n, rfl⟩
    · exact (hxU hi₀).elim
    · exact Or.inl ⟨k, hxU, rfl⟩
    · exact Or.inr ⟨n, hxU, rfl⟩
  have hc : IsCompact (S \ U i₀) := hdiff.isCompact
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover U hU fun x hx ↦ hcov hx.1
  refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
  by_cases hx0 : x ∈ U i₀
  · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hx0⟩
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht ⟨hx, hx0⟩)
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hi, hxi⟩

/-- Every subset of `rowSet n` containing `rowLim n` is compact. -/
theorem isCompact_rowSub {n : ℕ} {S : Set Space} (hS : S ⊆ rowSet n) (hlim : Space.rowLim n ∈ S) :
    IsCompact S := by
  classical
  rw [isCompact_iff_finite_subcover]
  intro ι U hU hcov
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov hlim)
  have ⟨hf1, hf2⟩ := (hU i₀).2.1 n hi₀
  have hdiff : (S \ U i₀).Finite := by
    refine ((hf1.image (Space.rowPriv n)).union (hf2.image (fun m ↦ Space.diag m n))).subset ?_
    rintro x ⟨hxS, hxU⟩
    rcases hS hxS with rfl | ⟨k, rfl⟩ | ⟨m, rfl⟩
    · exact (hxU hi₀).elim
    · exact Or.inl ⟨k, hxU, rfl⟩
    · exact Or.inr ⟨m, hxU, rfl⟩
  have hc : IsCompact (S \ U i₀) := hdiff.isCompact
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover U hU fun x hx ↦ hcov hx.1
  refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
  by_cases hx0 : x ∈ U i₀
  · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hx0⟩
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht ⟨hx, hx0⟩)
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hi, hxi⟩

/-- Every basic neighbourhood `colTail N` of `c` is compact. -/
theorem isCompact_colTail (N : ℕ) : IsCompact (colTail N) := by
  classical
  rw [isCompact_iff_finite_subcover]
  intro ι U hU hcov
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (Or.inl rfl : Space.topCol ∈ colTail N))
  obtain ⟨M, hM⟩ := (hU i₀).2.2.1 hi₀
  have hrem : IsCompact (⋃ m ∈ Finset.Ico N M, colSet m) :=
    (Finset.Ico N M).isCompact_biUnion fun m _ ↦ isCompact_colSub subset_rfl (Or.inl rfl)
  have hsub : colTail N \ U i₀ ⊆ ⋃ m ∈ Finset.Ico N M, colSet m := by
    rintro x ⟨hxN, hxU⟩
    rcases hxN with rfl | ⟨m, hmN, hxm⟩
    · exact (hxU hi₀).elim
    · by_cases hmM : m < M
      · exact mem_iUnion₂.mpr ⟨m, Finset.mem_Ico.mpr ⟨hmN, hmM⟩, hxm⟩
      · exact (hxU (hM (Or.inr ⟨m, not_lt.mp hmM, hxm⟩))).elim
  obtain ⟨t, ht⟩ := hrem.elim_finite_subcover U hU fun x hx ↦ by
    obtain ⟨m, hm, hxm⟩ := mem_iUnion₂.mp hx
    exact hcov (Or.inr ⟨m, (Finset.mem_Ico.mp hm).1, hxm⟩)
  refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
  by_cases hx0 : x ∈ U i₀
  · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hx0⟩
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht (hsub ⟨hx, hx0⟩))
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hi, hxi⟩

/-- Every basic neighbourhood `rowTail N` of `r` is compact. -/
theorem isCompact_rowTail (N : ℕ) : IsCompact (rowTail N) := by
  classical
  rw [isCompact_iff_finite_subcover]
  intro ι U hU hcov
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (Or.inl rfl : Space.topRow ∈ rowTail N))
  obtain ⟨M, hM⟩ := (hU i₀).2.2.2 hi₀
  have hrem : IsCompact (⋃ n ∈ Finset.Ico N M, rowSet n) :=
    (Finset.Ico N M).isCompact_biUnion fun n _ ↦ isCompact_rowSub subset_rfl (Or.inl rfl)
  have hsub : rowTail N \ U i₀ ⊆ ⋃ n ∈ Finset.Ico N M, rowSet n := by
    rintro x ⟨hxN, hxU⟩
    rcases hxN with rfl | ⟨n, hnN, hxn⟩
    · exact (hxU hi₀).elim
    · by_cases hnM : n < M
      · exact mem_iUnion₂.mpr ⟨n, Finset.mem_Ico.mpr ⟨hnN, hnM⟩, hxn⟩
      · exact (hxU (hM (Or.inr ⟨n, not_lt.mp hnM, hxn⟩))).elim
  obtain ⟨t, ht⟩ := hrem.elim_finite_subcover U hU fun x hx ↦ by
    obtain ⟨n, hn, hxn⟩ := mem_iUnion₂.mp hx
    exact hcov (Or.inr ⟨n, (Finset.mem_Ico.mp hn).1, hxn⟩)
  refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
  by_cases hx0 : x ∈ U i₀
  · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hx0⟩
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht (hsub ⟨hx, hx0⟩))
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hi, hxi⟩

/-- Every point has a base of compact open neighbourhoods, so `Space` is locally compact. -/
instance locallyCompactSpace : LocallyCompactSpace Space := by
  refine ⟨fun x U hU ↦ ?_⟩
  obtain ⟨V, hVU, hVopen, hxV⟩ := mem_nhds_iff.mp hU
  cases x with
  | colPriv m k =>
    refine ⟨{Space.colPriv m k}, ?_, by simpa using hVU hxV, isCompact_singleton⟩
    exact (isOpen_singleton_of_isIsolatedPt (x := Space.colPriv m k) trivial).mem_nhds rfl
  | rowPriv n k =>
    refine ⟨{Space.rowPriv n k}, ?_, by simpa using hVU hxV, isCompact_singleton⟩
    exact (isOpen_singleton_of_isIsolatedPt (x := Space.rowPriv n k) trivial).mem_nhds rfl
  | diag m n =>
    refine ⟨{Space.diag m n}, ?_, by simpa using hVU hxV, isCompact_singleton⟩
    exact (isOpen_singleton_of_isIsolatedPt (x := Space.diag m n) trivial).mem_nhds rfl
  | colLim m =>
    refine ⟨colSet m ∩ V, ((isOpen_colSet m).inter hVopen).mem_nhds ⟨Or.inl rfl, hxV⟩,
      inter_subset_right.trans hVU, isCompact_colSub inter_subset_left ⟨Or.inl rfl, hxV⟩⟩
  | rowLim n =>
    refine ⟨rowSet n ∩ V, ((isOpen_rowSet n).inter hVopen).mem_nhds ⟨Or.inl rfl, hxV⟩,
      inter_subset_right.trans hVU, isCompact_rowSub inter_subset_left ⟨Or.inl rfl, hxV⟩⟩
  | topCol =>
    obtain ⟨N, hN⟩ := hVopen.2.2.1 hxV
    exact ⟨colTail N, (isOpen_colTail N).mem_nhds (Or.inl rfl), hN.trans hVU, isCompact_colTail N⟩
  | topRow =>
    obtain ⟨N, hN⟩ := hVopen.2.2.2 hxV
    exact ⟨rowTail N, (isOpen_rowTail N).mem_nhds (Or.inl rfl), hN.trans hVU, isCompact_rowTail N⟩

/-- `colSet m` is regular open. -/
theorem isRegularOpen_colSet (m : ℕ) : IsRegularOpen (colSet m) := by
  rw [isRegularOpen_iff]
  apply subset_antisymm _ (interior_maximal subset_closure (isOpen_colSet m))
  intro x hx
  have hcl : x ∈ closure (colSet m) := interior_subset hx
  cases x with
  | colPriv m' k => exact mem_of_mem_closure_of_isIsolatedPt hcl trivial
  | rowPriv n k => exact mem_of_mem_closure_of_isIsolatedPt hcl trivial
  | diag m' n => exact mem_of_mem_closure_of_isIsolatedPt hcl trivial
  | colLim m' =>
    obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.mp hcl _ (isOpen_colSet m') (Or.inl rfl)
    have hm : m' = m := by
      rcases hz1 with rfl | ⟨k, rfl⟩ | ⟨n, rfl⟩ <;> rcases hz2 with h | ⟨k', h⟩ | ⟨n', h⟩ <;>
        simp_all
    exact Or.inl (congrArg Space.colLim hm)
  | rowLim n =>
    have hopen : IsOpen (interior (closure (colSet m))) := isOpen_interior
    obtain ⟨hf1, -⟩ := hopen.2.1 n hx
    obtain ⟨k, hk⟩ := Set.Infinite.nonempty (Set.infinite_univ.sdiff hf1)
    have hpriv : Space.rowPriv n k ∈ closure (colSet m) := by
      have : Space.rowPriv n k ∈ interior (closure (colSet m)) := by
        by_contra hnot
        exact hk.2 hnot
      exact interior_subset this
    have hmem := mem_of_mem_closure_of_isIsolatedPt hpriv trivial
    rcases hmem with h1 | ⟨k', h2⟩ | ⟨n', h3⟩ <;> cases ‹_›
  | topCol =>
    obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.mp hcl _ (isOpen_colTail (m + 1)) (Or.inl rfl)
    rcases hz1 with rfl | ⟨m', hm', h1 | ⟨k, rfl⟩ | ⟨n, rfl⟩⟩
    · rcases hz2 with h | ⟨k, h⟩ | ⟨n, h⟩ <;> cases h
    · subst h1
      rcases hz2 with h | ⟨k, h⟩ | ⟨n, h⟩
      · have := Space.colLim.inj h; omega
      · cases h
      · cases h
    · rcases hz2 with h | ⟨k', h⟩ | ⟨n', h⟩
      · cases h
      · have := (Space.colPriv.inj h).1; omega
      · cases h
    · rcases hz2 with h | ⟨k', h⟩ | ⟨n', h⟩
      · cases h
      · cases h
      · have := (Space.diag.inj h).1; omega
  | topRow =>
    obtain ⟨N, hN⟩ := (isOpen_interior : IsOpen (interior (closure (colSet m)))).2.2.2 hx
    have hpriv : Space.rowPriv N 0 ∈ closure (colSet m) :=
      interior_subset (hN (Or.inr ⟨N, le_rfl, Or.inr (Or.inl ⟨0, rfl⟩)⟩))
    have hmem := mem_of_mem_closure_of_isIsolatedPt hpriv trivial
    rcases hmem with h1 | ⟨k', h2⟩ | ⟨n', h3⟩ <;> cases ‹_›

/-- `rowSet n` is regular open. -/
theorem isRegularOpen_rowSet (n : ℕ) : IsRegularOpen (rowSet n) := by
  rw [isRegularOpen_iff]
  apply subset_antisymm _ (interior_maximal subset_closure (isOpen_rowSet n))
  intro x hx
  have hcl : x ∈ closure (rowSet n) := interior_subset hx
  cases x with
  | colPriv m k => exact mem_of_mem_closure_of_isIsolatedPt hcl trivial
  | rowPriv n' k => exact mem_of_mem_closure_of_isIsolatedPt hcl trivial
  | diag m n' => exact mem_of_mem_closure_of_isIsolatedPt hcl trivial
  | rowLim n' =>
    obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.mp hcl _ (isOpen_rowSet n') (Or.inl rfl)
    have hn : n' = n := by
      rcases hz1 with rfl | ⟨k, rfl⟩ | ⟨m, rfl⟩ <;> rcases hz2 with h | ⟨k', h⟩ | ⟨m', h⟩ <;>
        simp_all
    exact Or.inl (congrArg Space.rowLim hn)
  | colLim m =>
    have hopen : IsOpen (interior (closure (rowSet n))) := isOpen_interior
    obtain ⟨hf1, -⟩ := hopen.1 m hx
    obtain ⟨k, hk⟩ := Set.Infinite.nonempty (Set.infinite_univ.sdiff hf1)
    have hpriv : Space.colPriv m k ∈ closure (rowSet n) := by
      have : Space.colPriv m k ∈ interior (closure (rowSet n)) := by
        by_contra hnot
        exact hk.2 hnot
      exact interior_subset this
    have hmem := mem_of_mem_closure_of_isIsolatedPt hpriv trivial
    rcases hmem with h1 | ⟨k', h2⟩ | ⟨m', h3⟩ <;> cases ‹_›
  | topRow =>
    obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.mp hcl _ (isOpen_rowTail (n + 1)) (Or.inl rfl)
    rcases hz1 with rfl | ⟨n', hn', h1 | ⟨k, rfl⟩ | ⟨m, rfl⟩⟩
    · rcases hz2 with h | ⟨k, h⟩ | ⟨m, h⟩ <;> cases h
    · subst h1
      rcases hz2 with h | ⟨k, h⟩ | ⟨m, h⟩
      · have := Space.rowLim.inj h; omega
      · cases h
      · cases h
    · rcases hz2 with h | ⟨k', h⟩ | ⟨m', h⟩
      · cases h
      · have := (Space.rowPriv.inj h).1; omega
      · cases h
    · rcases hz2 with h | ⟨k', h⟩ | ⟨m', h⟩
      · cases h
      · cases h
      · have := (Space.diag.inj h).2; omega
  | topCol =>
    obtain ⟨N, hN⟩ := (isOpen_interior : IsOpen (interior (closure (rowSet n)))).2.2.1 hx
    have hpriv : Space.colPriv N 0 ∈ closure (rowSet n) :=
      interior_subset (hN (Or.inr ⟨N, le_rfl, Or.inr (Or.inl ⟨0, rfl⟩)⟩))
    have hmem := mem_of_mem_closure_of_isIsolatedPt hpriv trivial
    rcases hmem with h1 | ⟨k', h2⟩ | ⟨m', h3⟩ <;> cases ‹_›

/-- `colTail N` is regular open. -/
theorem isRegularOpen_colTail (N : ℕ) : IsRegularOpen (colTail N) := by
  rw [isRegularOpen_iff]
  apply subset_antisymm _ (interior_maximal subset_closure (isOpen_colTail N))
  intro x hx
  have hcl : x ∈ closure (colTail N) := interior_subset hx
  cases x with
  | colPriv m k => exact mem_of_mem_closure_of_isIsolatedPt hcl trivial
  | rowPriv n k => exact mem_of_mem_closure_of_isIsolatedPt hcl trivial
  | diag m n => exact mem_of_mem_closure_of_isIsolatedPt hcl trivial
  | colLim m =>
    obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.mp hcl _ (isOpen_colSet m) (Or.inl rfl)
    rcases hz2 with rfl | ⟨m', hm', h2⟩
    · rcases hz1 with h | ⟨k, h⟩ | ⟨n, h⟩ <;> cases h
    · have hm : m = m' := by
        rcases hz1 with rfl | ⟨k, rfl⟩ | ⟨n, rfl⟩ <;> rcases h2 with h | ⟨k', h⟩ | ⟨n', h⟩ <;>
          simp_all
      exact Or.inr ⟨m, hm ▸ hm', Or.inl rfl⟩
  | rowLim n =>
    have hopen : IsOpen (interior (closure (colTail N))) := isOpen_interior
    obtain ⟨hf1, -⟩ := hopen.2.1 n hx
    obtain ⟨k, hk⟩ := Set.Infinite.nonempty (Set.infinite_univ.sdiff hf1)
    have hpriv : Space.rowPriv n k ∈ closure (colTail N) := by
      have : Space.rowPriv n k ∈ interior (closure (colTail N)) := by
        by_contra hnot
        exact hk.2 hnot
      exact interior_subset this
    have hmem := mem_of_mem_closure_of_isIsolatedPt hpriv trivial
    rcases hmem with h | ⟨m', -, h1 | ⟨k', h2⟩ | ⟨n', h3⟩⟩ <;> cases ‹_›
  | topCol => exact Or.inl rfl
  | topRow =>
    obtain ⟨M, hM⟩ := (isOpen_interior : IsOpen (interior (closure (colTail N)))).2.2.2 hx
    have hpriv : Space.rowPriv M 0 ∈ closure (colTail N) :=
      interior_subset (hM (Or.inr ⟨M, le_rfl, Or.inr (Or.inl ⟨0, rfl⟩)⟩))
    have hmem := mem_of_mem_closure_of_isIsolatedPt hpriv trivial
    rcases hmem with h | ⟨m', -, h1 | ⟨k', h2⟩ | ⟨n', h3⟩⟩ <;> cases ‹_›

/-- `rowTail N` is regular open. -/
theorem isRegularOpen_rowTail (N : ℕ) : IsRegularOpen (rowTail N) := by
  rw [isRegularOpen_iff]
  apply subset_antisymm _ (interior_maximal subset_closure (isOpen_rowTail N))
  intro x hx
  have hcl : x ∈ closure (rowTail N) := interior_subset hx
  cases x with
  | colPriv m k => exact mem_of_mem_closure_of_isIsolatedPt hcl trivial
  | rowPriv n k => exact mem_of_mem_closure_of_isIsolatedPt hcl trivial
  | diag m n => exact mem_of_mem_closure_of_isIsolatedPt hcl trivial
  | rowLim n =>
    obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.mp hcl _ (isOpen_rowSet n) (Or.inl rfl)
    rcases hz2 with rfl | ⟨n', hn', h2⟩
    · rcases hz1 with h | ⟨k, h⟩ | ⟨m, h⟩ <;> cases h
    · have hn : n = n' := by
        rcases hz1 with rfl | ⟨k, rfl⟩ | ⟨m, rfl⟩ <;> rcases h2 with h | ⟨k', h⟩ | ⟨m', h⟩ <;>
          simp_all
      exact Or.inr ⟨n, hn ▸ hn', Or.inl rfl⟩
  | colLim m =>
    have hopen : IsOpen (interior (closure (rowTail N))) := isOpen_interior
    obtain ⟨hf1, -⟩ := hopen.1 m hx
    obtain ⟨k, hk⟩ := Set.Infinite.nonempty (Set.infinite_univ.sdiff hf1)
    have hpriv : Space.colPriv m k ∈ closure (rowTail N) := by
      have : Space.colPriv m k ∈ interior (closure (rowTail N)) := by
        by_contra hnot
        exact hk.2 hnot
      exact interior_subset this
    have hmem := mem_of_mem_closure_of_isIsolatedPt hpriv trivial
    rcases hmem with h | ⟨n', -, h1 | ⟨k', h2⟩ | ⟨m', h3⟩⟩ <;> cases ‹_›
  | topRow => exact Or.inl rfl
  | topCol =>
    obtain ⟨M, hM⟩ := (isOpen_interior : IsOpen (interior (closure (rowTail N)))).2.2.1 hx
    have hpriv : Space.colPriv M 0 ∈ closure (rowTail N) :=
      interior_subset (hM (Or.inr ⟨M, le_rfl, Or.inr (Or.inl ⟨0, rfl⟩)⟩))
    have hmem := mem_of_mem_closure_of_isIsolatedPt hpriv trivial
    rcases hmem with h | ⟨n', -, h1 | ⟨k', h2⟩ | ⟨m', h3⟩⟩ <;> cases ‹_›

/-- `Space` is semi-Hausdorff. -/
instance semiHausdorffSpace : SemiHausdorffSpace Space := by
  constructor
  intro x y hxy
  by_cases hx : isIsolatedPt x
  · refine ⟨{x}, ?_, rfl, fun hy ↦ hxy hy.symm⟩
    rw [isRegularOpen_iff, (isClosed_singleton_of_isIsolatedPt hx).closure_eq,
      (isOpen_singleton_of_isIsolatedPt hx).interior_eq]
  · by_cases hy : isIsolatedPt y
    · refine ⟨({y} : Set Space)ᶜ, ?_, fun h ↦ hxy h, fun h ↦ h rfl⟩
      have hopen : IsOpen ({y} : Set Space)ᶜ :=
        (isClosed_singleton_of_isIsolatedPt hy).isOpen_compl
      have hclosed : IsClosed ({y} : Set Space)ᶜ :=
        (isOpen_singleton_of_isIsolatedPt hy).isClosed_compl
      rw [isRegularOpen_iff, hclosed.closure_eq, hopen.interior_eq]
    · cases x with
      | colPriv _ _ => exact hx.elim trivial
      | rowPriv _ _ => exact hx.elim trivial
      | diag _ _ => exact hx.elim trivial
      | colLim m =>
        refine ⟨colSet m, isRegularOpen_colSet m, Or.inl rfl, fun hy' ↦ ?_⟩
        rcases hy' with rfl | ⟨k, rfl⟩ | ⟨n, rfl⟩
        · exact hxy rfl
        · exact hy trivial
        · exact hy trivial
      | rowLim n =>
        refine ⟨rowSet n, isRegularOpen_rowSet n, Or.inl rfl, fun hy' ↦ ?_⟩
        rcases hy' with rfl | ⟨k, rfl⟩ | ⟨m, rfl⟩
        · exact hxy rfl
        · exact hy trivial
        · exact hy trivial
      | topCol =>
        cases y with
        | colPriv _ _ => exact hy.elim trivial
        | rowPriv _ _ => exact hy.elim trivial
        | diag _ _ => exact hy.elim trivial
        | colLim m =>
          refine ⟨colTail (m + 1), isRegularOpen_colTail (m + 1), Or.inl rfl, ?_⟩
          rintro (h | ⟨m', hm', h1 | ⟨k, h⟩ | ⟨n, h⟩⟩)
          · cases h
          · have := Space.colLim.inj h1; omega
          · cases h
          · cases h
        | rowLim n =>
          refine ⟨colTail 0, isRegularOpen_colTail 0, Or.inl rfl, ?_⟩
          rintro (h | ⟨m', -, h1 | ⟨k, h⟩ | ⟨n', h⟩⟩) <;> cases ‹_›
        | topCol => exact (hxy rfl).elim
        | topRow =>
          refine ⟨colTail 0, isRegularOpen_colTail 0, Or.inl rfl, ?_⟩
          rintro (h | ⟨m', -, h1 | ⟨k, h⟩ | ⟨n', h⟩⟩) <;> cases ‹_›
      | topRow =>
        cases y with
        | colPriv _ _ => exact hy.elim trivial
        | rowPriv _ _ => exact hy.elim trivial
        | diag _ _ => exact hy.elim trivial
        | rowLim n =>
          refine ⟨rowTail (n + 1), isRegularOpen_rowTail (n + 1), Or.inl rfl, ?_⟩
          rintro (h | ⟨n', hn', h1 | ⟨k, h⟩ | ⟨m, h⟩⟩)
          · cases h
          · have := Space.rowLim.inj h1; omega
          · cases h
          · cases h
        | colLim m =>
          refine ⟨rowTail 0, isRegularOpen_rowTail 0, Or.inl rfl, ?_⟩
          rintro (h | ⟨n', -, h1 | ⟨k, h⟩ | ⟨m', h⟩⟩) <;> cases ‹_›
        | topRow => exact (hxy rfl).elim
        | topCol =>
          refine ⟨rowTail 0, isRegularOpen_rowTail 0, Or.inl rfl, ?_⟩
          rintro (h | ⟨n', -, h1 | ⟨k, h⟩ | ⟨m', h⟩⟩) <;> cases ‹_›

/-- The diagonal sequence `n ↦ d_{n,n}` converges to both `c` and `r`. -/
theorem not_uniqueSequentialLimitsSpace : ¬ UniqueSequentialLimitsSpace Space := by
  intro h
  have hc : Tendsto (fun n ↦ Space.diag n n) atTop (𝓝 Space.topCol) := by
    rw [tendsto_nhds]
    intro U hU hcU
    obtain ⟨N, hN⟩ := hU.2.2.1 hcU
    exact Filter.eventually_atTop.mpr ⟨N, fun n hn ↦
      hN (Or.inr ⟨n, hn, Or.inr (Or.inr ⟨n, rfl⟩)⟩)⟩
  have hr : Tendsto (fun n ↦ Space.diag n n) atTop (𝓝 Space.topRow) := by
    rw [tendsto_nhds]
    intro U hU hrU
    obtain ⟨N, hN⟩ := hU.2.2.2 hrU
    exact Filter.eventually_atTop.mpr ⟨N, fun n hn ↦
      hN (Or.inr ⟨n, hn, Or.inr (Or.inr ⟨n, rfl⟩)⟩)⟩
  have heq : Space.topCol = Space.topRow := h.eq_of_tendsto hc hr
  cases heq

/-- `Space` is not weak Hausdorff: the continuous image of `OnePoint ℕ` sending `n ↦ d_{n,n}` and
`∞ ↦ c` has `r` in its closure. -/
theorem not_weakHausdorffSpace : ¬ WeakHausdorffSpace Space := by
  intro hw
  let f : OnePoint ℕ → Space := OnePoint.rec Space.topCol (fun n ↦ Space.diag n n)
  have hf : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro x
    cases x with
    | coe n =>
      rw [ContinuousAt, tendsto_nhds]
      intro U _ hU
      have hopen : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
        simpa [image_singleton] using
          OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete ({n} : Set ℕ))
      filter_upwards [hopen.mem_nhds rfl] with y hy
      rw [mem_singleton_iff] at hy
      exact hy ▸ hU
    | infty =>
      rw [ContinuousAt, tendsto_nhds]
      intro U hU hUc
      obtain ⟨N, hN⟩ := hU.2.2.1 hUc
      let V : Set (OnePoint ℕ) := ((↑) '' (Finset.range N : Set ℕ))ᶜ
      have hVopen : IsOpen V := by
        rw [isOpen_compl_iff]
        exact ((Finset.finite_toSet (Finset.range N)).isCompact.image
          OnePoint.continuous_coe).isClosed
      have hVmem : (OnePoint.infty : OnePoint ℕ) ∈ V := by
        simp [V]
      filter_upwards [hVopen.mem_nhds hVmem] with y hy
      cases y with
      | infty => exact hUc
      | coe n =>
        have hn : N ≤ n := by
          by_contra hlt
          exact hy ⟨n, Finset.mem_range.mpr (not_le.mp hlt), rfl⟩
        exact hN (Or.inr ⟨n, hn, Or.inr (Or.inr ⟨n, rfl⟩)⟩)
  have hclosed : IsClosed (range f) := WeakHausdorffSpace.isClosed_range hf
  have hrcl : Space.topRow ∈ closure (range f) := by
    rw [mem_closure_iff]
    intro U hU hrU
    obtain ⟨N, hN⟩ := hU.2.2.2 hrU
    exact ⟨Space.diag N N, hN (Or.inr ⟨N, le_rfl, Or.inr (Or.inr ⟨N, rfl⟩)⟩),
      ⟨(N : OnePoint ℕ), rfl⟩⟩
  rw [hclosed.closure_eq] at hrcl
  rcases hrcl with ⟨x, hx⟩
  cases x <;> cases hx

/-- Retraction of `Space` onto `{d_{n,n}} ∪ {r}`. -/
def diagRetract : Space → Space
  | .colPriv m k => .diag (max m k) (max m k)
  | .rowPriv n k => .diag (max n k) (max n k)
  | .diag m n => .diag (max m n) (max m n)
  | .colLim _ => .topRow
  | .rowLim _ => .topRow
  | .topCol => .topRow
  | .topRow => .topRow

/-- `Space` fails closed retracts, witnessed by `diagRetract`. -/
theorem not_closedRetracts : ¬ ClosedRetracts Space := by
  intro hcr
  let A : Set Space := {x | x = .topRow ∨ ∃ n, x = .diag n n}
  have hcont : Continuous diagRetract := by
    rw [continuous_def]
    intro U hU
    refine ⟨fun m hm ↦ ?_, fun n hn ↦ ?_, fun hc ↦ ?_, fun hr ↦ ?_⟩
    · obtain ⟨N, hN⟩ := hU.2.2.2 hm
      refine ⟨(Finset.range N).finite_toSet.subset fun k hk ↦ ?_,
              (Finset.range N).finite_toSet.subset fun j hj ↦ ?_⟩
      · by_contra hlt
        have hkN : N ≤ max m k := le_trans (not_lt.mp (by simpa using hlt)) (le_max_right m k)
        exact hk (hN (Or.inr ⟨max m k, hkN, Or.inr (Or.inr ⟨max m k, rfl⟩)⟩))
      · by_contra hlt
        have hjN : N ≤ max m j := le_trans (not_lt.mp (by simpa using hlt)) (le_max_right m j)
        exact hj (hN (Or.inr ⟨max m j, hjN, Or.inr (Or.inr ⟨max m j, rfl⟩)⟩))
    · obtain ⟨N, hN⟩ := hU.2.2.2 hn
      refine ⟨(Finset.range N).finite_toSet.subset fun k hk ↦ ?_,
              (Finset.range N).finite_toSet.subset fun m hm ↦ ?_⟩
      · by_contra hlt
        have hkN : N ≤ max n k := le_trans (not_lt.mp (by simpa using hlt)) (le_max_right n k)
        exact hk (hN (Or.inr ⟨max n k, hkN, Or.inr (Or.inr ⟨max n k, rfl⟩)⟩))
      · by_contra hlt
        have hmN : N ≤ max m n := le_trans (not_lt.mp (by simpa using hlt)) (le_max_left m n)
        exact hm (hN (Or.inr ⟨max m n, hmN, Or.inr (Or.inr ⟨max m n, rfl⟩)⟩))
    · obtain ⟨N, hN⟩ := hU.2.2.2 hc
      refine ⟨N, fun x hx ↦ ?_⟩
      rcases hx with rfl | ⟨m, hm, rfl | ⟨k, rfl⟩ | ⟨n, rfl⟩⟩
      · exact hc
      · exact hc
      · exact hN (Or.inr ⟨max m k, hm.trans (le_max_left m k), Or.inr (Or.inr ⟨max m k, rfl⟩)⟩)
      · exact hN (Or.inr ⟨max m n, hm.trans (le_max_left m n), Or.inr (Or.inr ⟨max m n, rfl⟩)⟩)
    · obtain ⟨N, hN⟩ := hU.2.2.2 hr
      refine ⟨N, fun x hx ↦ ?_⟩
      rcases hx with rfl | ⟨n, hn, rfl | ⟨k, rfl⟩ | ⟨m, rfl⟩⟩
      · exact hr
      · exact hr
      · exact hN (Or.inr ⟨max n k, hn.trans (le_max_left n k), Or.inr (Or.inr ⟨max n k, rfl⟩)⟩)
      · exact hN (Or.inr ⟨max m n, hn.trans (le_max_right m n), Or.inr (Or.inr ⟨max m n, rfl⟩)⟩)
  have hmem : ∀ x, diagRetract x ∈ A := by
    intro x
    cases x <;> simp [diagRetract, A]
  have heq : EqOn diagRetract id A := by
    intro x hx
    rcases hx with rfl | ⟨n, rfl⟩ <;> simp [diagRetract]
  have hclosed : IsClosed A := hcr.out A diagRetract hcont hmem heq
  have hccl : Space.topCol ∈ closure A := by
    rw [mem_closure_iff]
    intro U hU hcU
    obtain ⟨N, hN⟩ := hU.2.2.1 hcU
    exact ⟨Space.diag N N, hN (Or.inr ⟨N, le_rfl, Or.inr (Or.inr ⟨N, rfl⟩)⟩), Or.inr ⟨N, rfl⟩⟩
  rw [hclosed.closure_eq] at hccl
  rcases hccl with h | ⟨n, h⟩ <;> cases h

end TopologyByExample.SatW2PsiTwoLimit

