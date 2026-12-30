/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LabelledCylindersHeight
public import TopologyByExample.Theorems.CompleteProperties

/-!
# Completeness and clopen separation

An ultrafilter choosing a basic neighbourhood at every level either chooses cylinders
of arbitrarily high level or sees only finitely many marked cells. In the latter case
it contains all tails of one added row. This proves Čech completeness. The two
endpoint levels of the height give disjoint zero sets with no clopen separator.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace PiNat
open scoped unitInterval

namespace TopologyByExample.LabelledCylinders

variable {ι : Type} [Infinite ι]

open Space

/-- An ultrafilter that contains cylinders of every length converges to a word. -/
theorem converges_to_word (F : Ultrafilter (Space ι))
    (h : ∀ n, ∃ d, basic (ordinary d) n ∈ F) :
    ∃ d, (F : Filter (Space ι)) ≤ 𝓝 (ordinary d) := by
  choose d hd using h
  let e : Word ι := fun i ↦ d (i + 1) i
  refine ⟨e, fun U hu ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_nhds_iff.mp hu
  have he : e ∈ cylinder (d n) n := by
    intro i hi
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem (Filter.inter_mem (hd (i + 1)) (hd n))
    obtain ⟨w, hw, hw'⟩ := (denseEmbedding (ι := ι)).2.exists_mem_open
      ((isOpen_basic _ _).inter (isOpen_basic _ _)) ⟨x, hx⟩
    exact (hw i (Nat.lt_succ_self _)).symm.trans (hw' i hi)
  have heq : basic (ordinary e) n = basic (ordinary (d n)) n :=
    congrArg enlarge (mem_cylinder_iff_eq.mp he)
  rw [heq] at hn
  exact mem_of_superset (hd n) hn

/-- An ultrafilter missing all cylinders of some fixed length can hold only finitely
many marked cells. Their marking coordinates are bounded and pairwise distinct. -/
theorem cells_finite (F : Ultrafilter (Space ι)) {n : ℕ}
    (h : ∀ d, basic (ordinary d) n ∉ F) :
    {p : Row ι × ℕ | enlarge (p.1.cell p.2) ∈ F}.Finite := by
  refine (finite_Iio n).of_injOn (f := fun p ↦ p.1.len p.2) ?_ ?_
  · rintro ⟨r, j⟩ hp
    by_contra hn
    have hle : n ≤ r.len j := le_of_not_gt hn
    exact h _ (mem_of_superset hp (enlarge_mono ((r.cell_subset j).trans
      (cylinder_anti _ hle))))
  · rintro ⟨r, i⟩ hi ⟨s, j⟩ hj he
    change r.len i = s.len j at he
    change enlarge (r.cell i) ∈ F at hi
    change enlarge (s.cell j) ∈ F at hj
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem (Filter.inter_mem hi hj)
    have ho (r : Row ι) (m) : IsOpen (enlarge (r.cell m)) :=
      isOpen_basic (ordinary (update (r.word m) (r.len m) (label ι r))) (r.len m + 1)
    obtain ⟨w, hw, hw'⟩ := (denseEmbedding (ι := ι)).2.exists_mem_open
      ((ho r i).inter (ho s j)) ⟨x, hx⟩
    change w ∈ r.cell i at hw
    change w ∈ s.cell j at hw'
    have hrs := (label ι).injective ((Row.letter_eq hw).symm.trans
      ((congrArg w he).trans (Row.letter_eq hw')))
    subst s
    exact congrArg (Prod.mk r) (r.distinct ((Row.split_eq hw).symm.trans (Row.split_eq hw')))

private theorem tail_step (r : family ι) (n : ℕ) :
    basic (added r) n ⊆ enlarge (r.val.cell n) ∪ basic (added r) (n + 1) := by
  intro x hx
  by_contra h
  have ho : IsClopen (enlarge (r.val.cell n)) :=
    isClopen_basic (ordinary (update (r.val.word n) (r.val.len n) (label ι r.val)))
      (r.val.len n + 1)
  obtain ⟨w, hw, hw'⟩ := (denseEmbedding (ι := ι)).2.exists_mem_open
    ((isOpen_basic (added r) n).inter
      (ho.isClosed.union (isClopen_basic (added r) (n + 1)).isClosed).isOpen_compl) ⟨x, hx, h⟩
  obtain ⟨j, hj, hc⟩ := hw
  rcases hj.eq_or_lt with rfl | hj
  · exact hw' (Or.inl hc)
  · exact hw' (Or.inr ⟨j, hj, hc⟩)

private theorem cell_or_converges (F : Ultrafilter (Space ι)) (r : family ι) (n : ℕ)
    (hn : basic (added r) n ∈ F) :
    (∃ j ≥ n, enlarge (r.val.cell j) ∈ F) ∨ (F : Filter (Space ι)) ≤ 𝓝 (added r) := by
  apply or_iff_not_imp_left.mpr
  intro h
  push Not at h
  have hall (j : ℕ) (hj : n ≤ j) : basic (added r) j ∈ F := by
    induction j, hj using Nat.le_induction with
    | base => exact hn
    | succ j hj ih =>
      exact (Ultrafilter.union_mem_iff.mp
        (mem_of_superset ih (tail_step r j))).resolve_left (h j hj)
  intro U hu
  obtain ⟨m, hm⟩ := mem_nhds_iff.mp hu
  exact mem_of_superset (hall (max n m) (le_max_left _ _))
    ((basic_anti _ (le_max_right _ _)).trans hm)

/-- A nonconvergent ultrafilter contains only finitely many members of this base. -/
theorem basis_finite (F : Ultrafilter (Space ι))
    (h : ∀ x, ¬ (F : Filter (Space ι)) ≤ 𝓝 x) :
    {U ∈ basis ι | U ∈ F}.Finite := by
  have hc : ¬ ∀ n, ∃ d, basic (ordinary d) n ∈ F := by
    intro h'
    obtain ⟨d, hd⟩ := converges_to_word F h'
    exact h (ordinary d) hd
  push Not at hc
  obtain ⟨k, hk⟩ := hc
  let A (m : ℕ) := {U : Set (Space ι) | U ∈ F ∧ ∃ d, U = basic (ordinary d) m}
  have ha (m : ℕ) : (A m).Subsingleton := by
    rintro _ ⟨hd, d, rfl⟩ _ ⟨he, e, rfl⟩
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem (Filter.inter_mem hd he)
    obtain ⟨w, hw, hw'⟩ := (denseEmbedding (ι := ι)).2.exists_mem_open
      ((isOpen_basic _ _).inter (isOpen_basic _ _)) ⟨x, hx⟩
    exact congrArg enlarge ((mem_cylinder_iff_eq.mp (show w ∈ cylinder d m from hw)).symm.trans
      (mem_cylinder_iff_eq.mp (show w ∈ cylinder e m from hw')))
  let B (p : Row ι × ℕ) := (fun n ↦ enlarge (p.1.tail n)) '' Iic p.2
  have hb (p : Row ι × ℕ) : (B p).Finite := (finite_Iic _).image _
  apply (((finite_Iio k).biUnion fun m _ ↦ (ha m).finite).union
    ((cells_finite F hk).biUnion fun p _ ↦ hb p)).subset
  rintro _ ⟨⟨x, n, rfl⟩, hn⟩
  cases x with
  | ordinary d =>
    have hlt : n < k := lt_of_not_ge fun h' ↦ hk d (mem_of_superset hn (basic_anti _ h'))
    exact Or.inl (mem_biUnion hlt (show basic (ordinary d) n ∈ A n from ⟨hn, d, rfl⟩))
  | added r =>
    obtain ⟨j, hj, he⟩ := (cell_or_converges F r n hn).resolve_right (h _)
    exact Or.inr <| mem_iUnion₂.mpr ⟨(r.val, j), he, n, hj, rfl⟩

/-- The centred basic neighbourhoods at successive levels form a complete sequence
of covers. -/
theorem completeCovers : CompleteCovers (Space ι) := by
  refine ⟨fun n x ↦ basic x n, fun n x ↦ mem_nhds_iff.mpr ⟨n, Subset.rfl⟩, fun F h ↦ ?_⟩
  by_cases hc : ∀ n, ∃ d, basic (ordinary d) n ∈ F
  · obtain ⟨d, hd⟩ := converges_to_word F hc
    exact ⟨ordinary d, hd⟩
  push Not at hc
  obtain ⟨k, hk⟩ := hc
  obtain ⟨m, hm⟩ := ((cells_finite F hk).image Prod.snd).bddAbove
  let n := max k (m + 1)
  obtain ⟨x, hx⟩ := h n
  cases x with
  | ordinary d =>
    exact (hk d (mem_of_superset hx (basic_anti _ (le_max_left _ _)))).elim
  | added r =>
    rcases cell_or_converges F r n hx with ⟨a, ha, hf⟩ | hlim
    · exact ((show m < a from (le_max_right _ _).trans ha).not_ge
        (hm ⟨(r.val, a), hf, rfl⟩)).elim
    exact ⟨added r, hlim⟩

/-- The space is Čech complete. -/
theorem cechCompleteSpace : CechCompleteSpace (Space ι) :=
  ⟨inferInstance, completeCovers⟩

/-- The height separates the endpoint levels by zero sets, but no clopen can do so. -/
theorem not_stronglyZeroDimensionalSpace : ¬ StronglyZeroDimensionalSpace (Space ι) := by
  intro h
  let f : Space ι → ℝ := fun x ↦ (level x : ℝ)
  have hf : Continuous f := continuous_subtypeVal.comp continuous_level
  refine inseparable_levels (ι := ι) (h.out _ _ ⟨f, hf, ?_⟩
    ⟨fun x ↦ f x - 1, hf.sub continuous_const, ?_⟩ ?_)
  · ext x
    change f x = 0 ↔ level x = 0
    exact ⟨fun h ↦ Subtype.ext h, fun h ↦ congrArg Subtype.val h⟩
  · ext x
    change f x - 1 = 0 ↔ level x = 1
    rw [sub_eq_zero]
    exact ⟨fun h ↦ Subtype.ext h, fun h ↦ congrArg Subtype.val h⟩
  · exact disjoint_left.mpr fun _ h0 h1 ↦
      (zero_ne_one (α := I)) ((show level _ = 0 from h0).symm.trans h1)

end TopologyByExample.LabelledCylinders
