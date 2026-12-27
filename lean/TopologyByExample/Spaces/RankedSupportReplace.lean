/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSupportCopies
import all TopologyByExample.Spaces.RankedSupports

/-!
# Replacing finitely many coordinates on a repeated label

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.RankedSupports

namespace Copies

variable {F : Set Label} {a : Label} {x : Label → Bool}

theorem admitted {V} (hv : Rich V) (h : F ⊆ strip) : ∀ d ∈ F, V d := by
  intro d hd
  obtain ⟨n, rfl⟩ := h hd
  exact mark_valid hv _

private theorem original (ha : Valid a) (hf : F.Finite) (ht : F ⊆ strip)
    (hx : ∀ d, x d = true → d ∈ supp a ∪ F) : x ∈ rows Valid := by
  by_cases hs : (supp a).Finite
  · refine rich.mem_rows ((hs.union hf).subset fun d hd ↦ hx d hd) ?_
    intro d hd
    exact (hx d hd).elim (rules.child ha d) (admitted rich ht d)
  have hb := high ha hs
  let T := {d | x d = true}
  have hc := ((countable_supp a).union hf.countable).mono (show T ⊆ supp a ∪ F from
    fun d hd ↦ hx d hd)
  obtain ⟨b, hr, he⟩ := realize T hc (rank a)
  refine ⟨b, ?_, funext fun d ↦ Bool.eq_iff_iff.mpr (by rw [code_true, he]; rfl)⟩
  change Valid b
  rw [valid_iff, hr, he]
  refine ⟨fun d hd ↦ ?_, fun c hr hv ↦ ?_⟩
  · rcases hx d hd with h | h
    · exact ((valid_iff _).mp ha).1 d h
    obtain ⟨n, rfl⟩ := ht h
    exact ⟨hb, mark_valid rich _⟩
  obtain ⟨K, hk, hK⟩ := ((valid_iff _).mp ha).2 c hr hv
  refine ⟨_, hk.union hf, fun d hd heq ↦ ?_⟩
  rcases hx d hd with h | h
  · exact .inl (hK _ h (heq.mono subset_union_left))
  exact .inr h

private theorem ideal (ha : RankedIdeal.Valid a) (hf : F.Finite) (ht : F ⊆ strip)
    (hx : ∀ d, x d = true → d ∈ supp a ∪ F) : x ∈ rows RankedIdeal.Valid := by
  classical
  let y : Label → Bool := fun d ↦ decide (d ∈ F)
  have hm : y ∈ rows RankedIdeal.Valid := RankedIdeal.rich.mem_rows (by simpa [y] using hf)
    (fun d hd ↦ admitted RankedIdeal.rich ht d (by simpa [y] using hd))
  obtain ⟨b, hb, he⟩ := hm
  obtain ⟨c, hc, hv⟩ := RankedIdeal.union ha hb
  refine RankedIdeal.mem_of_subset hv fun d hd ↦ ?_
  rw [hc, mem_union, ← code_true b, he]
  simpa [y] using hx d hd

/-- Only finitely many marked labels can be introduced. -/
theorem replace (b : Bool) (u : ↥(rows (rule b))) (hf : F.Finite) (ht : F ⊆ strip)
    (hx : ∀ d, x d = true → u.val d = true ∨ d ∈ F) : x ∈ rows (rule b) := by
  obtain ⟨a, ha, he⟩ := u.property
  have hs : ∀ d, x d = true → d ∈ supp a ∪ F := by
    intro d hd
    rw [mem_union, ← code_true, he]
    exact hx d hd
  cases b
  · exact original ha hf ht hs
  exact ideal ha hf ht hs

end Copies

end TopologyByExample.RankedSupports
