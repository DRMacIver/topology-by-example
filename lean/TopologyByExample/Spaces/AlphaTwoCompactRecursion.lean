/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoCompactStage

/-!
# Recursion through the countable ordinals

At limits each finite subfamily occurs together by some earlier stage, so the
free reserve condition passes to the union.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.CompactRamsey

open RamseyGroup (D F Pos reserve reserve_large)

variable {α β : OmegaOne}

/-- The family assembled before a stage. -/
def past (s : Iio α → Node) : Set (Set K) :=
  range row ∪ ⋃ i, {(s i).tri, (s i).seq}

private theorem past_countable (s : Iio α → Node) : (past s).Countable := by
  have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
  exact (countable_range row).union <| countable_iUnion fun i ↦
    (countable_singleton _).insert _

/-- The family prescribed before stage α. -/
def beforeAt (q : OmegaOne → Node) (α : OmegaOne) := past fun i : Iio α ↦ q i.val

/-- The family prescribed through stage α. -/
def through (q : OmegaOne → Node) (α : OmegaOne) := after (beforeAt q α) (q α)

theorem earlier (q : OmegaOne → Node) (h : β < α) : through q β ⊆ beforeAt q α := by
  rintro P (rfl | rfl | hr | hp)
  · exact .inr (mem_iUnion.mpr ⟨⟨β, h⟩, .inr rfl⟩)
  · exact .inr (mem_iUnion.mpr ⟨⟨β, h⟩, .inl rfl⟩)
  · exact .inl hr
  obtain ⟨i, hi⟩ := mem_iUnion.mp hp
  exact .inr (mem_iUnion.mpr ⟨⟨i.val, i.property.trans h⟩, hi⟩)

theorem through_mono (q : OmegaOne → Node) : Monotone (through q) := by
  intro β α h
  rcases h.eq_or_lt with rfl | ha
  · exact Subset.rfl
  exact fun _ hp ↦ .inr (.inr (earlier q ha hp))

private theorem earlier_set (q : OmegaOne → Node) {P : Set K}
    (hp : P ∈ beforeAt q α) (hn : P ∉ range row) : ∃ i : Iio α, P ∈ through q i.val := by
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hp.resolve_left hn)
  exact ⟨i, hi.elim (fun h ↦ .inr (.inl h)) (fun h ↦ .inl h)⟩

variable {r : Plan}

private theorem limit_good (hr : Runnable r) (q : OmegaOne → Node)
    (hg : ∀ β < α, r.fits (through q β)) :
    r.fits (beforeAt q α) := by
  classical
  intro H hh hf
  by_cases h : H ⊆ range row
  · exact hr.rows H h hf
  let T := H \ range row
  have : Fintype T := (show T.Finite from hf.sdiff).fintype
  obtain ⟨P, hp, hn⟩ := not_subset.mp h
  have : Nonempty T := ⟨⟨P, hp, hn⟩⟩
  choose f hmem using fun P : T ↦ earlier_set q (hh P.property.1) P.property.2
  obtain ⟨R, -, hm⟩ := Finset.univ.exists_max_image f Finset.univ_nonempty
  refine hg _ (f R).property H (fun P hP ↦ ?_) hf
  by_cases h' : P ∈ range row
  · exact .inr (.inr (.inl h'))
  let U : T := ⟨P, hP, h'⟩
  exact through_mono q (show (f U).val ≤ (f R).val from hm U (Finset.mem_univ U)) (hmem U)

private theorem limit_admissible (q : OmegaOne → Node)
    (hg : ∀ β < α, Admissible (through q β)) : Admissible (beforeAt q α) := by
  intro P hp
  by_cases h : P ∈ range row
  · exact rows_admissible P h
  obtain ⟨i, hi⟩ := earlier_set q hp h
  exact hg _ i.property P hi

private theorem advance (hr : Runnable r) (a : Matrix) (s : Iio α → Node) :
    ∃ n, r.fits (past s) → Admissible (past s) →
      (∀ i m, Null (s i).char (row m)) →
      Accepted r (past s) (fun i ↦ (s i).char) a n := by
  by_cases h : r.fits (past s) ∧ Admissible (past s) ∧ ∀ i m, Null (s i).char (row m)
  · obtain ⟨n, hn⟩ := hr.choose (fun i ↦ (s i).char) a (past_countable s)
      subset_union_left h.1 h.2.1 h.2.2
    exact ⟨n, fun _ _ _ ↦ hn⟩
  exact ⟨⟨0, ∅, ∅⟩, fun hg ha hc ↦ (h ⟨hg, ha, hc⟩).elim⟩

private def build (hr : Runnable r) (b : OmegaOne → Matrix) : OmegaOne → Node :=
  wellFounded_lt.fix fun α rec ↦ (advance hr (b α) fun i : Iio α ↦ rec i.val i.property).choose

private theorem valid (hr : Runnable r) (b : OmegaOne → Matrix) (α : OmegaOne) :
    Accepted r (beforeAt (build hr b) α) (fun i : Iio α ↦ (build hr b i.val).char)
      (b α) (build hr b α) := by
  induction α using (wellFounded_lt (α := OmegaOne)).induction with
  | h α ih =>
    have hg := limit_good (α := α) hr (build hr b) (fun β h ↦ (ih β h).good)
    have ha := limit_admissible (α := α) (build hr b) (fun β h ↦ (ih β h).admissible)
    let s := fun i : Iio α ↦ build hr b i.val
    have he : build hr b α = (advance hr (b α) s).choose := by
      rw [build, WellFounded.fix_eq]
      rfl
    rw [he]
    exact (advance hr (b α) s).choose_spec hg ha fun i m ↦
      (ih _ i.property).respects (row m) (.inr (.inr (.inl (mem_range_self m))))

/-- A completed run through the book of matrices. -/
structure System (r : Plan) where
  /-- The schedule. -/
  b : OmegaOne → Matrix
  /-- The decisions. -/
  q : OmegaOne → Node
  book : Book b
  accepted : ∀ α, Accepted r (beforeAt q α) (fun i : Iio α ↦ (q i.val).char) (b α) (q α)

open Cardinal

theorem exists_run (hr : Runnable r) (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) : Nonempty (System r) :=
  let b := (book hCH).choose
  ⟨⟨b, build hr b, (book hCH).choose_spec, valid hr b⟩⟩

theorem exists_system (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) : Nonempty (System reservePlan) :=
  exists_run reserve_runs hCH

/-- The construction under CH. -/
def system (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) : System reservePlan :=
  Classical.choice (exists_system hCH)

end TopologyByExample.Alpha.CompactRamsey
