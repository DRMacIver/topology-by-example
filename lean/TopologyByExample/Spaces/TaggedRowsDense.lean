/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsConditions

/-!
# Dense extensions of countable matrices

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

namespace Matrix

namespace Condition

variable {T : Template}

theorem commit (p : Condition T) {S : Set Height} (hs : S.Countable) :
    ∃ q ≤ p, S ⊆ q.cols := by
  let q : Condition T := { p with
    cols := p.cols ∪ S
    hc := p.hc.union hs
    good := fun h ↦ ⟨(p.good h).1, Or.inl (p.good h).2.1, (p.good h).2.2⟩ }
  exact ⟨q, ⟨Subset.rfl, subset_union_left, Subset.rfl, fun _ _ _ _ ↦ Iff.rfl,
    fun _ hd ↦ same hd fun _ _ ↦ Iff.rfl⟩, subset_union_right⟩

theorem positive (p : Condition T) (d : Label) (a : Height) :
    ∃ q ≤ p, ∃ i, a < i ∧ (d, i) ∈ q.bits := by
  obtain ⟨b, hb⟩ := height_bound p.hc
  obtain ⟨i, hi, ht⟩ := T.cofinal d (max a b)
  have hn : i ∉ p.cols := fun h ↦ (hb i h).not_ge ((le_max_right _ _).trans hi.le)
  let q : Condition T := { p with
    rows := insert d p.rows
    cols := insert i p.cols
    bits := insert (d, i) p.bits
    hr := p.hr.insert _
    hc := p.hc.insert _
    ha := Or.inr p.ha
    good := by
      rintro e j (he | he)
      · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
        exact ⟨mem_insert _ _, mem_insert _ _, ht⟩
      exact ⟨Or.inr (p.good he).1, Or.inr (p.good he).2.1, (p.good he).2.2⟩ }
  have keep (e) (j) (hj : j ∈ p.cols) : (e, j) ∈ q.bits ↔ (e, j) ∈ p.bits :=
    or_iff_right (fun h ↦ hn ((Prod.mk.inj h).2 ▸ hj))
  refine ⟨q, ⟨subset_insert _ _, subset_insert _ _, Subset.rfl,
    fun e _ ↦ keep e, ?_⟩, i, (le_max_left _ _).trans_lt hi, mem_insert _ _⟩
  intro e he
  by_cases h : e ∈ p.rows
  · exact same h (keep e)
  exact blank fun j hj hh ↦ h (p.good ((keep e j hj).mp hh)).1

theorem hit (p : Condition T) (r : ℝ) :
    ∃ q ≤ p, ∃ j, (j, r) ∈ q.collapse := by
  have := p.hu.to_subtype
  obtain ⟨j, hb⟩ := bound_countable (fun x : p.collapse ↦ x.val.1)
  have hj : j ∉ Prod.fst '' p.collapse := by
    rintro ⟨x, hx, rfl⟩
    exact (hb ⟨x, hx⟩).false
  let q : Condition T := { p with
    collapse := insert (j, r) p.collapse
    hu := p.hu.insert _
    unique := by
      rintro k s t (hs | hs) (ht | ht)
      · exact (Prod.mk.inj hs).2.trans (Prod.mk.inj ht).2.symm
      · exact (hj ⟨_, ht, (Prod.mk.inj hs).1⟩).elim
      · exact (hj ⟨_, hs, (Prod.mk.inj ht).1⟩).elim
      exact p.unique hs ht }
  exact ⟨q, ⟨Subset.rfl, Subset.rfl, subset_insert _ _, fun _ _ _ _ ↦ Iff.rfl,
    fun _ hd ↦ same hd fun _ _ ↦ Iff.rfl⟩, j, mem_insert _ _⟩

end Condition

end Matrix

end TopologyByExample.TaggedRows
