/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.GluedHeights.Space
import Mathlib.Tactic

/-!
# Realizing a supremum of heights

After identifications, the derivatives restrict to the old derivatives
on every component. The label set also gives the height-one example,
by using an empty family of components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GluedHeights

open Set Filter Topology
open Cardinal hiding univ

theorem supreme (hMA : SetTheory.MartinsAxiomKappa ℵ₁) {I : Type}
    (hi : #I ≤ Order.succ ℵ₁) (a : I → Ordinal.{0}) (P : ∀ i, Example (a i))
    {β : Ordinal.{0}} (hb : 0 < β) (hle : ∀ i, a i ≤ β)
    (hcof : ∀ γ < β, 0 < γ → ∃ i, γ < a i) : Nonempty (Example β) := by
  obtain ⟨d⟩ := Diagram.exists_diagram hMA hi P
  refine ⟨{ X := d.Point, size := d.size, stop := ?_, alive := ?_ }⟩
  · apply eq_empty_of_forall_notMem
    rintro (l | ⟨i, x, hx⟩) h
    · exact (mem_iso.mpr (d.base_open l)).2
        (iteratedDerivedSet_antitone _ (show 1 ≤ β by
          simpa only [Order.succ_eq_add_one, zero_add] using (Order.succ_le_of_lt hb)) h)
    rw [d.upper_eq i x hx] at h
    have ht := (Weiss.mem_derivative_iff (d.open_embedding i) x β).mp h
    exact (P i).stop.subset (iteratedDerivedSet_antitone _ (hle i) ht)
  intro γ hγ
  rcases eq_or_ne γ 0 with h | h
  · have hne : Nonempty Labels := mk_ne_zero_iff.mp (size_labels.trans_ne
      (aleph_pos 1).ne')
    rw [h, iteratedDerivedSet_zero]
    exact ⟨.base hne.some, mem_univ _⟩
  obtain ⟨i, hi⟩ := hcof γ hγ (pos_of_ne_zero h)
  obtain ⟨x, hx⟩ := (P i).alive γ hi
  exact ⟨_, (Weiss.mem_derivative_iff (d.open_embedding i) x γ).mpr hx⟩

end TopologyByExample.OpenProblems.Resolved.GluedHeights
