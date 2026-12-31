/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Step
public import TopologyByExample.Forcing.Tracked.Sparse.List
import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# Building the topology through all countable heights

Choice recursion selects the coordinates at a level in a single step.
The induction reconstructs continuity of the tracks before making each
choice, so the hypotheses of the colouring lemma hold at every stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {H a b g s i : ZFSet.{u}}

theorem base_restrict (V : Set ZFSet.{u}) [TransitiveModel V] (hf : IsFunction H)
    (hs : b ⊆ dom H) : base V (restrict H b) b = base V H b := by
  have hl : lits V (restrict H b) b = lits V H b := by
    ext A
    rw [lits, lits, ZFSet.mem_sep, ZFSet.mem_sep]
    apply and_congr_right
    intro _
    refine exists_congr fun c ↦ and_congr_right fun hc ↦ ?_
    unfold Lit test read
    rw [apply_restrict hf (hs hc) hc]
  rw [base, base, hl]

/-- The three inductive hypotheses, read from a partial solution of the recursion. -/
theorem properties (ha : a ∈ V) (ho : ZFSet.IsOrdinal a) (hH : H ∈ V)
    (hf : ZFSet.IsFunc a (tables V) H)
    (h : ∀ b ∈ a, Step V g b (restrict H b) (apply H b)) :
    Splits V H a ∧ Follows V H a ∧ Distributes V g H a := by
  have hw (b) (hb : b ∈ a) : ∀ s ∈ nodes V b,
      Coordinate V g b (base V H b) s (apply (apply H b) s) := by
    have hm := trans ha hb
    have hs : b ⊆ dom H := by rw [dom_eq_of_isFunc hf]; exact ho.subset_of_mem hb
    have ht := (step_iff (restrict_mem hH hm) hm).mp (h b hb)
    rwa [base_restrict V (isFunction_of_isFunc hf) hs] at ht
  exact ⟨⟨hH, fun b hb s hs ↦ (hw b hb s hs).1, fun b hb s hs ↦ (hw b hb s hs).2.1⟩,
    fun b hb s hs ↦ (hw b hb s hs).2.2.1, fun b hb s hs ↦ (hw b hb s hs).2.2.2⟩

/-- Choose the coordinates with one additional sparse set of branches to
distribute at each height. -/
theorem exists_construction_with {w : ZFSet.{u}} (hg : Guesses V g) (hw : SparseList V w) :
    ∃ H, Splits V H (aleph1In V) ∧ Follows V H (aleph1In V) ∧
      Distributes V g H (aleph1In V) ∧
      ∀ a ∈ aleph1In V, ∀ s ∈ nodes V a,
        DistributesAt (base V H a) s (apply w a \ {s}) (apply (apply H a) s) ∧
        ∀ x ∈ paths V, read H a s x ∈ labels := by
  have ho := isOrdinal_aleph1In (M := V)
  have hm := aleph1In_mem (M := V)
  have ht : ∀ a ∈ aleph1In V, ∀ H ∈ V, ZFSet.IsFunc a (tables V) H →
      (∀ b ∈ a, SparseStep V g w b (restrict H b) (apply H b)) →
        ∃ F ∈ tables V, SparseStep V g w a H F := by
    intro a ha H hH hf h
    have ha' := trans hm ha
    obtain ⟨hsp, hh, -⟩ := properties ha' (ho.mem ha) hH hf (fun b hb ↦ (h b hb).1)
    have hl := hh.lines hsp ha' (ho.subset_of_mem ha) (ho.mem ha)
    obtain ⟨F, hF, he⟩ := exists_table_with hg ha hsp hl
      (apply_mem hw.mem ha') (hw.supported a ha) (hw.sparse a ha)
    exact ⟨F, hF, (sparseStep_iff hH ha').mpr he⟩
  obtain ⟨H, hH, h⟩ := exists_ord_seq_of_step hm ho tables_mem tables_empty
    (sparseStep_definable hg.mem hw.mem) ht
  obtain ⟨hH', hf⟩ := (mem_funsIn hm tables_mem).mp hH
  obtain ⟨hsp, hh, hd⟩ := properties hm ho hH' hf (fun b hb ↦ (h b hb).1)
  refine ⟨H, hsp, hh, hd, fun b hb s hs ↦ ?_⟩
  have hm' := trans hm hb
  have hb' : b ⊆ dom H := by rw [dom_eq_of_isFunc hf]; exact ho.subset_of_mem hb
  have ht := ((sparseStep_iff (restrict_mem hH' hm') hm').mp (h b hb) s hs).2
  rwa [base_restrict V (isFunction_of_isFunc hf) hb'] at ht

/-- A table of coordinates which splits all active nodes, preserves the
single-mark limits and distributes every guessed set after its guess. -/
theorem exists_construction (hg : Guesses V g) :
    ∃ H, Splits V H (aleph1In V) ∧ Follows V H (aleph1In V) ∧
      Distributes V g H (aleph1In V) := by
  obtain ⟨w, hw⟩ := hg.exists_sparseList
  obtain ⟨H, hs, hf, hd, -⟩ := exists_construction_with hg hw
  exact ⟨H, hs, hf, hd⟩

end TopologyByExample.Forcing.Tracked
