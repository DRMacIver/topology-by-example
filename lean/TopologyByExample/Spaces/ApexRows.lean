/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosureCovers
public import TopologyByExample.Theorems.CompactBounded
public import TopologyByExample.Theorems.StarCovering
public import TopologyByExample.Theorems.PointwiseCountableType
public import TopologyByExample.Theorems.StrongFrechetUrysohn
import Mathlib.Analysis.Real.Cardinality

/-!
# Convergent rows with an apex approached only through isolated points

The complement of the set of row limits and the individual rows form
an open cover witnessing failure of strong star-Lindelöfness. Every open
cover nevertheless has a finite subfamily with dense union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ApexRows

/-- Convergent sequences, one for each real, and their common exterior point. -/
inductive Point
  /-- The apex. -/
  | apex
  /-- The limit in a row. -/
  | tip (i : ℝ)
  /-- An isolated point. -/
  | cell (i : ℝ) (m : ℕ)

open Point

instance : Nonempty Point := ⟨apex⟩

instance : Nontrivial Point := ⟨apex, tip 0, by simp⟩

instance : TopologicalSpace Point where
  IsOpen U := (∀ i, tip i ∈ U → ∀ᶠ m in atTop, cell i m ∈ U) ∧
    (apex ∈ U → ∀ᶠ i in cofinite, ∀ m, cell i m ∈ U)
  isOpen_univ := ⟨fun _ _ ↦ .of_forall fun _ ↦ trivial, fun _ ↦ .of_forall fun _ _ ↦ trivial⟩
  isOpen_inter _ _ hu hv := ⟨fun i h ↦ (hu.1 i h.1).and (hv.1 i h.2), fun h ↦
    ((hu.2 h.1).and (hv.2 h.2)).mono fun _ hi m ↦ ⟨hi.1 m, hi.2 m⟩⟩
  isOpen_sUnion _ h := by
    constructor
    · rintro i ⟨U, hu, hx⟩
      exact ((h U hu).1 i hx).mono fun _ hm ↦ mem_sUnion_of_mem hm hu
    · rintro ⟨U, hu, hx⟩
      exact ((h U hu).2 hx).mono fun _ hi m ↦ mem_sUnion_of_mem (hi m) hu

private def row (i : ℝ) := insert (tip i) (range (cell i))

private theorem tendsto_cell (i : ℝ) : Tendsto (cell i) atTop (𝓝 (tip i)) :=
  tendsto_nhds.mpr fun _ ho hx ↦ ho.1 i hx

private theorem cell_clopen (i : ℝ) (m : ℕ) : IsClopen ({cell i m} : Set Point) := by
  refine ⟨isOpen_compl_iff.mp ⟨fun _ _ ↦ ?_, fun _ ↦ ?_⟩, ⟨by simp, by simp⟩⟩
  · exact (eventually_gt_atTop m).mono fun _ h he ↦ h.ne' (cell.inj he).2
  exact (eventually_cofinite_ne i).mono fun _ h _ he ↦ h (cell.inj he).1

private theorem row_clopen (i : ℝ) : IsClopen (row i) := by
  refine ⟨isOpen_compl_iff.mp ⟨fun j hj ↦ ?_, fun _ ↦ ?_⟩, ⟨fun j hj ↦ ?_, by simp [row]⟩⟩
  · have h : j ≠ i := by simpa [row] using hj
    exact .of_forall fun _ ↦ by simp [row, Ne.symm h]
  · exact (eventually_cofinite_ne i).mono fun _ h _ ↦ by simp [row, Ne.symm h]
  obtain rfl : j = i := by simpa [row] using hj
  exact .of_forall fun m ↦ mem_insert_of_mem _ (mem_range_self m)

instance : TotallySeparatedSpace Point := by
  refine totallySeparatedSpace_iff_exists_isClopen.mpr ?_
  rintro (_ | i | ⟨i, m⟩) (_ | j | ⟨j, n⟩) he
  · exact (he rfl).elim
  · exact ⟨_, (row_clopen j).compl, by simp [row], by simp [row]⟩
  · exact ⟨_, (cell_clopen j n).compl, he, by simp⟩
  · exact ⟨_, row_clopen i, by simp [row], by simp [row]⟩
  · exact ⟨_, row_clopen i, by simp [row], by simpa [row, ne_comm] using he⟩
  · exact ⟨_, (cell_clopen j n).compl, he, by simp⟩
  all_goals exact ⟨_, cell_clopen i m, rfl, he.symm⟩

private theorem dense_of_cells {A : Set Point} (h : ∀ i m, cell i m ∈ A) : Dense A := by
  apply dense_iff_inter_open.mpr
  rintro U hu ⟨(_ | i | ⟨i, m⟩), hx⟩
  · obtain ⟨j, hj⟩ := (hu.2 hx).exists
    exact ⟨_, hj 0, h _ _⟩
  · obtain ⟨m, hm⟩ := (hu.1 i hx).exists
    exact ⟨_, hm, h _ _⟩
  exact ⟨_, hx, h _ _⟩

/-- The cells are isolated and dense. -/
theorem denseIsolated : DenseIsolatedPoints Point :=
  dense_of_cells fun i m ↦ (cell_clopen i m).isOpen

/-- The topology admits every set containing the isolated points. -/
theorem submaximal : SubmaximalSpace Point := by
  intro A hd
  have h (i : ℝ) (m : ℕ) : cell i m ∈ A := by
    obtain ⟨y, hy, hm⟩ := hd.inter_open_nonempty _ (cell_clopen i m).isOpen
      (singleton_nonempty _)
    exact (mem_singleton_iff.mp hy) ▸ hm
  exact ⟨fun i _ ↦ .of_forall (h i), fun _ ↦ .of_forall h⟩

/-- Cover the finitely many exceptional rows using compactness. -/
theorem hClosed : HClosedSpace Point := by
  classical
  refine ⟨inferInstance, QuasiHClosedSpace.iff_dense.mpr fun U ho hc ↦ ?_⟩
  choose W hw hm using StarCover.covered hc
  let E := {i | ¬ ∀ m, cell i m ∈ W apex}
  have he : E.Finite := eventually_cofinite.mp ((ho _ (hw _)).2 (hm apex))
  have hk : IsCompact (⋃ i ∈ E, row i) :=
    he.isCompact_biUnion fun i _ ↦ (tendsto_cell i).isCompact_insert_range
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover W (fun x ↦ ho _ (hw x))
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩)
  refine ⟨(insert apex F).image W, ?_, dense_of_cells ?_⟩
  · intro V hv
    obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hv
    exact hw x
  intro i m
  by_cases hi : i ∈ E
  · obtain ⟨x, hx, hx'⟩ := mem_iUnion₂.mp
      (hf (mem_iUnion₂.mpr ⟨i, hi, mem_insert_of_mem _ (mem_range_self m)⟩))
    exact mem_iUnion₂.mpr ⟨_, Finset.mem_image_of_mem W (Finset.mem_insert_of_mem hx), hx'⟩
  exact mem_iUnion₂.mpr ⟨_, Finset.mem_image_of_mem W (Finset.mem_insert_self _ _),
    (not_not.mp hi) m⟩

private def cover : Option ℝ → Set Point
  | none => (range tip)ᶜ
  | some i => row i

private theorem cover_open (i : Option ℝ) : IsOpen (cover i) := by
  cases i with
  | none => exact ⟨by simp [cover], fun _ ↦ .of_forall fun _ _ ↦ by simp [cover]⟩
  | some j => exact (row_clopen j).isOpen

private theorem cover_all : ∀ x : Point, ∃ i, x ∈ cover i := by
  rintro (_ | i | ⟨i, m⟩)
  · exact ⟨none, by simp [cover]⟩
  · exact ⟨some i, by simp [cover, row]⟩
  exact ⟨none, by simp [cover]⟩

private theorem tip_cover {i : ℝ} {j : Option ℝ} (h : tip i ∈ cover j) : j = some i := by
  cases j with
  | none => exact (h (mem_range_self _)).elim
  | some j => exact congrArg some (by simpa [cover, row, eq_comm] using h)

private def tag : Point → ℝ
  | apex => 0
  | tip i | cell i _ => i

private theorem tag_row {i : ℝ} {x : Point} (hx : x ∈ row i) : tag x = i := by
  rcases hx with rfl | ⟨m, rfl⟩ <;> rfl

/-- Each row limit has only its own row in the cover. -/
theorem not_stronglyStarLindelof : ¬ StarCover.StronglyStarLindelof Point := by
  intro h
  obtain ⟨A, ha, hm⟩ := StarCover.PointStar.elim (b := .countable) h cover cover_open cover_all
  apply Cardinal.not_countable_real
  apply ((show A.Countable from ha).image tag).mono
  intro i _
  obtain ⟨j, hj, x, hx, hx'⟩ := hm (tip i)
  rw [tip_cover hj] at hx'
  exact ⟨x, hx, tag_row hx'⟩

private theorem tips_finite {K : Set Point} (hk : IsCompact K) : (tip ⁻¹' K).Finite := by
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover cover cover_open
    (fun x _ ↦ mem_iUnion.mpr (cover_all x))
  have hi : Function.Injective (@some ℝ) := fun _ _ h ↦ Option.some.inj h
  refine (F.finite_toSet.preimage hi.injOn).subset ?_
  intro i hi
  obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp (hf hi)
  exact (tip_cover hm ▸ hj : some i ∈ F)

private theorem tip_of_cells {K : Set Point} (hk : IsCompact K) {i : ℝ}
    (h : ∀ m, cell i m ∈ K) : tip i ∈ K :=
  hk.isClosed.mem_of_tendsto (tendsto_cell i) (.of_forall h)

/-- The isolated singletons in countably many whole rows have no compact transversal. -/
theorem not_compactBounded : ¬ CompactBoundedSpace Point := by
  intro h
  obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ × ℕ)
  obtain ⟨K, hk, hm⟩ := h (fun n ↦ {cell (f n).1 (f n).2})
    (fun n ↦ (cell_clopen _ _).isOpen) (fun n ↦ singleton_nonempty _)
  refine infinite_univ (((tips_finite hk).preimage
    (Nat.cast_injective (R := ℝ)).injOn).subset fun i _ ↦ tip_of_cells hk fun m ↦ ?_)
  obtain ⟨n, hn⟩ := hf (i, m)
  obtain ⟨y, hy, hy'⟩ := hm n
  rw [mem_singleton_iff.mp hy, hn] at hy'
  exact hy'

/-- A countable neighbourhood base at a compact set through the apex would
force it to contain all the cells of all but countably many rows. -/
theorem not_pointwiseCountableType : ¬ PointwiseCountableType Point := by
  intro h
  obtain ⟨K, ha, hk, hb⟩ := h apex
  obtain ⟨B, hB⟩ := (𝓝ˢ K).exists_antitone_basis
  choose V ho hs hv using fun n ↦ mem_nhdsSet_iff_exists.mp (hB.mem n)
  let E (n : ℕ) := {i | ¬ ∀ m, cell i m ∈ V n}
  have he (n : ℕ) : (E n).Finite := eventually_cofinite.mp ((ho n).2 (hs n ha))
  apply Cardinal.not_countable_real
  apply ((tips_finite hk).countable.union (countable_iUnion fun n ↦ (he n).countable)).mono
  intro i _
  by_cases hi : i ∈ ⋃ n, E n
  · exact .inr hi
  refine .inl (tip_of_cells hk fun m ↦ ?_)
  by_contra hn
  have hc : ({cell i m} : Set Point)ᶜ ∈ 𝓝ˢ K :=
    isClosed_singleton.isOpen_compl.mem_nhdsSet.mpr (subset_compl_singleton_iff.mpr hn)
  obtain ⟨n, hsub⟩ := hB.mem_iff.mp hc
  have hit := not_not.mp (show ¬ ¬ ∀ m, cell i m ∈ V n from
    fun he ↦ hi (mem_iUnion.mpr ⟨n, he⟩))
  exact hsub (hv n (hit m)) rfl


private def outer (F : Finset ℝ) : Set Point :=
  insert apex {x | ∃ i ∉ F, ∃ m, x = cell i m}

private theorem outer_open (F : Finset ℝ) : IsOpen (outer F) := by
  refine ⟨by simp [outer], fun _ ↦ ?_⟩
  exact (show ∀ᶠ i in cofinite, i ∉ F from F.finite_toSet.compl_mem_cofinite).mono
    fun i hi m ↦ .inr ⟨i, hi, m, rfl⟩

private theorem apex_selection {A : ℕ → Set Point} (h : ∀ n, apex ∈ closure (A n)) :
    ∃ a : ℕ → Point, (∀ n, a n ∈ A n) ∧ Tendsto a atTop (𝓝 apex) := by
  classical
  choose f hf hm using fun n F ↦
    mem_closure_iff.mp (h n) _ (outer_open F) (mem_insert _ _)
  let F : ℕ → Finset ℝ := Nat.rec ∅ fun n S ↦ insert (tag (f n S)) S
  let a (n : ℕ) := f n (F n)
  have mono : Monotone F := monotone_nat_of_le_succ fun n ↦ Finset.subset_insert _ _
  have avoid (i : ℝ) : ∀ᶠ n in atTop, ∀ m, a n ≠ cell i m := by
    by_cases he : ∃ k m, a k = cell i m
    · obtain ⟨k, m, hk⟩ := he
      have hi : i ∈ F (k + 1) := by
        change i ∈ insert (tag (a k)) (F k)
        rw [hk]
        exact Finset.mem_insert_self _ _
      refine (eventually_ge_atTop (k + 1)).mono fun n hn l hl ↦ ?_
      have hx : a n ∈ outer (F n) := hf n _
      rw [hl] at hx
      obtain ⟨j, hj, t, ht⟩ := Or.resolve_left hx (by simp)
      exact hj ((cell.inj ht).1 ▸ mono hn hi)
    push Not at he
    exact .of_forall he
  refine ⟨a, fun _ ↦ hm _ _, tendsto_nhds.mpr fun U ho hx ↦ ?_⟩
  have he := eventually_cofinite.mp (ho.2 hx)
  refine ((eventually_all_finite he).mpr fun i _ ↦ avoid i).mono fun n hn ↦ ?_
  have hy : a n ∈ outer (F n) := hf n _
  rcases hy with heq | ⟨i, _, m, heq⟩
  · exact heq.symm ▸ hx
  by_contra hbad
  exact hn i (fun h ↦ hbad (heq.symm ▸ h m)) m heq

private theorem tip_selection {i : ℝ} {A : ℕ → Set Point} (h : ∀ n, tip i ∈ closure (A n)) :
    ∃ a : ℕ → Point, (∀ n, a n ∈ A n) ∧ Tendsto a atTop (𝓝 (tip i)) := by
  let V (n : ℕ) := insert (tip i) (cell i '' Ici n)
  have ho (n : ℕ) : IsOpen (V n) := by
    refine ⟨fun j hj ↦ ?_, by simp [V]⟩
    obtain rfl : j = i := by simpa [V] using hj
    exact (eventually_ge_atTop n).mono fun m hm ↦ .inr (mem_image_of_mem _ hm)
  choose a ha hm using fun n ↦ mem_closure_iff.mp (h n) _ (ho n) (mem_insert _ _)
  refine ⟨a, hm, tendsto_nhds.mpr fun U hu hx ↦ ?_⟩
  obtain ⟨N, hn⟩ := eventually_atTop.mp (hu.1 i hx)
  refine (eventually_ge_atTop N).mono fun n hN ↦ ?_
  rcases ha n with he | ⟨m, hm, he⟩
  · exact he.symm ▸ hx
  exact he ▸ hn m (hN.trans hm)

/-- At the apex one can avoid all the rows used by earlier selections. -/
theorem strictlyFrechet : StrictlyFrechetUrysohn Point := by
  rintro A (_ | i | ⟨i, m⟩) h
  · exact apex_selection h
  · exact tip_selection h
  refine ⟨fun _ ↦ cell i m, fun n ↦ ?_, tendsto_const_nhds⟩
  obtain ⟨y, hy, hm⟩ := mem_closure_iff.mp (h n) _ (cell_clopen i m).isOpen rfl
  exact (mem_singleton_iff.mp hy) ▸ hm

end TopologyByExample.ApexRows
