/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BranchSelections.Prefix

/-!
# Compatible prefixes and a weak selection

Compatibility is clopen for the product topology on two copies of the
prefix space. Its sections at branch points are compact. Lexicographic
comparison gives a continuous weak selection on each copy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.BranchSelections

open RecentProgress3Part2 Sum


namespace Prefix

open TopologyByExample.PsiSpace

variable {S : Set (ℕ → ℕ)}

/-- Agreement at every position defined in both words. -/
def agree (x y : Tree S) : Prop :=
  ∀ i, read x i ≠ none → read y i ≠ none → read x i = read y i

theorem agree_comm (x y : Tree S) : agree x y ↔ agree y x :=
  ⟨fun h i hi hj => (h i hj hi).symm, fun h i hi hj => (h i hj hi).symm⟩

theorem agree_tip (s t : S) : agree (tip s) (tip t) ↔ s = t := by
  refine ⟨fun h => Subtype.ext (funext fun i => ?_), ?_⟩
  · simpa using h i (by simp) (by simp)
  · rintro rfl i _ _
    rfl

theorem agree_entry (m : ℕ) (s : S) :
    agree (nat m) (tip s) ↔ m ∈ trace s.val := by
  constructor
  · intro h
    let a := code.symm m
    have e : a = words s.val a.length := by
      refine List.ext_getElem? fun i => ?_
      by_cases hi : i < a.length
      · rw [entry hi, ← read_tip s]
        exact h i (by change a[i]? ≠ _; simp [hi]) (by simp)
      · rw [List.getElem?_eq_none (not_lt.mp hi),
          List.getElem?_eq_none (by simpa using not_lt.mp hi)]
    exact ⟨a.length, (congrArg code e.symm).trans (code.apply_symm_apply m)⟩
  · rintro ⟨n, rfl⟩ i hi -
    rw [read, Equiv.symm_apply_apply] at hi ⊢
    rw [read_tip, entry (show i < n from lt_of_not_ge fun h =>
      hi (List.getElem?_eq_none (by simpa using h)))]

theorem agree_section (s : S) :
    {x | agree x (tip s)} = basic ⟨trace s.val, mem_image_of_mem _ s.property⟩ ∅ := by
  ext x
  rcases cases_tree x with ⟨n, rfl⟩ | ⟨t, rfl⟩
  · simp [inl_mem_basic_iff, agree_entry]
  · rw [mem_ofPred, agree_tip, ← tip_injective.eq_iff]
    simp only [tip, point.injEq, inr_mem_basic_iff]

theorem compact_section (s : S) : IsCompact {x | agree x (tip s)} := by
  rw [agree_section]
  exact isCompact_basic _ _

private theorem finite_case (m : ℕ) (z : Tree S) (h : agree (nat m) z) :
    ∀ᶠ y in 𝓝 z, agree (nat m) y := by
  have hfin := (eventually_all_finite (finite_Iio (code.symm m).length)).mpr
    (fun i _ => stable z i)
  filter_upwards [hfin] with y hy
  intro i hi hi'
  have ih : i < (code.symm m).length :=
    lt_of_not_ge fun hn => hi (List.getElem?_eq_none hn)
  rw [hy i ih] at hi' ⊢
  exact h i hi hi'

private theorem shared (s : S) {x y : Tree S} (hx : agree x (tip s))
    (hy : agree y (tip s)) : agree x y := by
  intro i hi hj
  exact (hx i hi (by simp)).trans (hy i hj (by simp)).symm

/-- The prefix comparison is clopen. -/
theorem clopen_agree (S : Set (ℕ → ℕ)) : IsClopen {p : Tree S × Tree S | agree p.1 p.2} := by
  constructor
  · apply isOpen_compl_iff.mp
    apply isOpen_iff_mem_nhds.mpr
    rintro ⟨x, y⟩ h
    change ¬ agree x y at h
    unfold agree at h
    push Not at h
    obtain ⟨i, hx, hy, he⟩ := h
    filter_upwards [prod_mem_nhds (stable x i) (stable y i)] with z hz
    intro h
    exact he (hz.1.symm.trans ((h i (hz.1.symm ▸ hx) (hz.2.symm ▸ hy)).trans hz.2))
  · apply isOpen_iff_mem_nhds.mpr
    rintro ⟨x, y⟩ h
    change agree x y at h
    rcases cases_tree x with ⟨m, rfl⟩ | ⟨s, rfl⟩
    · filter_upwards [prod_mem_nhds ((isOpen_singleton_nat m).mem_nhds rfl)
        (finite_case m y h)] with z hz
      exact (show z.1 = nat m from hz.1).symm ▸ hz.2
    rcases cases_tree y with ⟨n, rfl⟩ | ⟨t, rfl⟩
    · filter_upwards [prod_mem_nhds (finite_case n _ ((agree_comm _ _).mp h))
        ((isOpen_singleton_nat n).mem_nhds rfl)] with z hz
      exact (show z.2 = nat n from hz.2).symm ▸ ((agree_comm _ _).mp hz.1)
    obtain rfl := (agree_tip s t).mp h
    have ho : {z | agree z (tip s)} ∈ 𝓝 (tip s) := by
      rw [agree_section]
      exact (isOpen_basic _ _).mem_nhds (mem_basic _ _)
    filter_upwards [prod_mem_nhds ho ho] with z hz
    exact shared s hz.1 hz.2

private def lex (x y : Tree S) : Prop :=
  ∃ n, (∀ i < n, read x i = read y i) ∧
    Encodable.encode (read x n) < Encodable.encode (read y n)

private theorem lex_asym (x y : Tree S) (h : lex x y) : ¬ lex y x := by
  obtain ⟨n, hn, he⟩ := h
  rintro ⟨m, hm, hf⟩
  rcases lt_trichotomy n m with h | h | h
  · exact he.ne (congrArg _ (hm n h).symm)
  · exact (h ▸ he : Encodable.encode (read x m) < _).not_gt hf
  · exact hf.ne (congrArg _ (hn m h).symm)

/-- Lexicographic comparison of letters, with a separate symbol for a
missing entry, gives a continuous weak selection. -/
theorem has_pick (S : Set (ℕ → ℕ)) : HasWeakSelection (Tree S) := by
  apply Solutions.TbeOp0906.hasWeakSelection_of_tournament lex
  · intro x y hxy
    refine ⟨lex_asym x y, fun h => ?_⟩
    obtain ⟨n, hn, hm⟩ := wellFounded_lt.has_min {i | read x i ≠ read y i}
      (Function.ne_iff.mp (distinguishes.ne hxy))
    have he : ∀ i < n, read x i = read y i :=
      fun i hi => Classical.byContradiction fun hf => hm i hf hi
    rcases lt_or_gt_of_ne (Encodable.encode_injective.ne hn) with hl | hl
    · exact ⟨n, he, hl⟩
    · exact (h ⟨n, fun i hi => (he i hi).symm, hl⟩).elim
  · rintro x y - ⟨n, hn, hl⟩
    have hu (w : Tree S) := (eventually_all_finite (finite_Iic n)).mpr
      (fun i _ => stable w i)
    filter_upwards [prod_mem_nhds (hu x) (hu y)] with z hz
    have ht : Encodable.encode (read z.1 n) < Encodable.encode (read z.2 n) := by
      rwa [hz.1 n self_mem_Iic, hz.2 n self_mem_Iic]
    exact ⟨⟨n, fun i hi => by
      rw [hz.1 i (mem_Iic.mpr hi.le), hz.2 i (mem_Iic.mpr hi.le), hn i hi], ht⟩,
      fun e => ht.ne (congrArg (fun w => Encodable.encode (read w n)) e)⟩

end Prefix

end TopologyByExample.OpenProblems.Resolved.BranchSelections
