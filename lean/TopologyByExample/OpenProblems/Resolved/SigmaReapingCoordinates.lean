/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

/-!
# Coordinate splitting on a set of size ℵ₁

As recorded in the catalogue after issue 46, the coordinate sets of an injection into
Cantor space split every uncountable set at some coordinate. Otherwise, outside countably
many exceptions all points would have identical codes. Thus the second infimum in
TBE-OP-3481 is over the empty set, whereas the first is positive.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SigmaReapingCoordinates

private theorem split {I : Type} (e : I ↪ Set ℕ) (A : Set I) (hA : #A = ℵ₁)
    (h : ∀ n : ℕ, #(A ∩ {x | n ∈ e x} : Set I) < ℵ₁ ∨
      #(A \ {x | n ∈ e x} : Set I) < ℵ₁) : False := by
  have aux (n : ℕ) : ∃ S : Set I, S.Countable ∧
      ∀ x ∈ A \ S, ∀ y ∈ A \ S, (n ∈ e x ↔ n ∈ e y) := by
    rcases h n with hn | hn
    · refine ⟨_, le_aleph0_iff_set_countable.mp (lt_aleph_one_iff.mp hn), ?_⟩
      exact fun x hx y hy ↦ ⟨fun hnx ↦ (hx.2 ⟨hx.1, hnx⟩).elim,
        fun hny ↦ (hy.2 ⟨hy.1, hny⟩).elim⟩
    · refine ⟨_, le_aleph0_iff_set_countable.mp (lt_aleph_one_iff.mp hn), ?_⟩
      exact fun x hx y hy ↦ ⟨fun _ ↦ by_contra fun hn' ↦ hy.2 ⟨hy.1, hn'⟩,
        fun _ ↦ by_contra fun hn' ↦ hx.2 ⟨hx.1, hn'⟩⟩
  choose S hc he using aux
  have hsub : (A \ ⋃ n, S n).Subsingleton := by
    intro x hx y hy
    apply e.injective
    ext n
    exact he n x ⟨hx.1, fun h ↦ hx.2 (mem_iUnion.mpr ⟨n, h⟩)⟩ y
      ⟨hy.1, fun h ↦ hy.2 (mem_iUnion.mpr ⟨n, h⟩)⟩
  have hcnt := hsub.countable.union (countable_iUnion hc)
  rw [sdiff_union_self] at hcnt
  exact aleph0_lt_aleph_one.not_ge (hA ▸ le_aleph0_iff_set_countable.mpr
    (hcnt.mono subset_union_left))

private theorem inf_ne {s t : Set Cardinal.{0}} (h : sInf s = sInf t)
    (hs : s.Nonempty) (hp : ∀ μ ∈ s, μ ≠ 0) (ht : ∀ μ ∈ t, False) : False := by
  have he : t = ∅ := eq_empty_of_forall_notMem ht
  rw [he, Cardinal.sInf_empty] at h
  exact hp _ (csInf_mem hs) h

/-- TBE-OP-3481. With the stated quantifiers the two infima differ in ZFC. -/
public theorem disproved :
    ¬ PorterWoodsMonkSetTheory.GeneralizedReapingEqualsSigmaReapingAtAlephOne := by
  intro h
  let I := (ℵ₁ : Cardinal.{0}).out
  have hI : #I = ℵ₁ := mk_out _
  apply inf_ne (h I hI)
  · let F := {A : Set I | #A = ℵ₁}
    refine ⟨#F, F, rfl, fun _ hA ↦ hA, fun B ↦ ?_⟩
    by_cases hb : #B < ℵ₁
    · exact ⟨univ, show #(univ : Set I) = ℵ₁ by rw [mk_univ, hI], Or.inl (by simpa using hb)⟩
    · exact ⟨B, ((mk_set_le B).trans_eq hI).antisymm (le_of_not_gt hb), Or.inr (by simp)⟩
  · rintro _ ⟨F, rfl, _, hF⟩
    obtain ⟨A, ha, _⟩ := hF ∅
    exact mk_ne_zero_iff.mpr ⟨⟨A, ha⟩⟩
  · rintro _ ⟨F, _, hF, hs⟩
    obtain ⟨e⟩ : Nonempty (I ↪ Set ℕ) := (show #I ≤ #(Set ℕ) by
      rw [hI, mk_set_nat]
      exact aleph_one_le_continuum)
    obtain ⟨A, ha, hA⟩ := hs fun n ↦ {x | n ∈ e x}
    exact split e A (hF A ha) hA

end TopologyByExample.OpenProblems.Resolved.SigmaReapingCoordinates
