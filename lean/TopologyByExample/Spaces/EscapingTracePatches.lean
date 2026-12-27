/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceBasic

/-!
# Lifting the trace neighbourhoods

Patch inclusions carry over to the extra points by monotonicity
of each ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Filter Space

variable {X : Type} [TopologicalSpace X] {M : Data X}
  {i j : M.core.base} {a b : Subtype M.Escapes} {k l n : ℕ}

@[simp] theorem old_patch {x : X} : old x ∈ M.patch i k ↔ x ∈ i.val := Iff.rfl

@[simp] theorem added_patch : added n ∈ M.patch i k ↔ n ∈ M.core.trace i ∧ k ≤ n := Iff.rfl

@[simp] theorem limit_patch : limit a ∈ M.patch i k ↔ i.val ∈ M.point a.val := Iff.rfl

@[simp] theorem old_tail {x : X} : old x ∉ M.tail a k := fun h ↦ h

@[simp] theorem added_tail : added n ∈ M.tail a k ↔ n ∈ M.support a.val ∧ k ≤ n := Iff.rfl

@[simp] theorem limit_tail : limit b ∈ M.tail a k ↔ b = a := Iff.rfl

theorem patch_of_core (h : M.core.patch i k ⊆ M.core.patch j l) :
    M.patch i k ⊆ M.patch j l := by
  rintro (x | n | a) hp
  · exact h (show MooreTraces.Data.Space.old x ∈ M.core.patch i k from hp)
  · exact h (show MooreTraces.Data.Space.added n ∈ M.core.patch i k from hp)
  have hs : i.val ⊆ j.val :=
    fun x hx ↦ h (show MooreTraces.Data.Space.old x ∈ M.core.patch i k from hx)
  exact mem_of_superset (limit_patch.mp hp) hs

theorem patch_mono (h : k ≤ l) : M.patch i l ⊆ M.patch i k :=
  patch_of_core (MooreTraces.Data.patch_mono h)

theorem patch_inside (h : i.val ⊆ j.val) (k : ℕ) : ∃ l, M.patch i l ⊆ M.patch j k := by
  obtain ⟨l, hl⟩ := MooreTraces.Data.patch_inside (i := i) (j := j) h k
  exact ⟨l, patch_of_core hl⟩

theorem tail_mono (h : k ≤ l) : M.tail a l ⊆ M.tail a k := by
  rintro (x | n | b) hp
  · exact (old_tail hp).elim
  · exact added_tail.mpr ⟨hp.1, h.trans hp.2⟩
  exact limit_tail.mpr (limit_tail.mp hp)

theorem tail_inside (h : i.val ∈ M.point a.val) (k : ℕ) : ∃ l, M.tail a l ⊆ M.patch i k := by
  obtain ⟨r, hr⟩ := eventually_atTop.mp (M.decides a.val i)
  refine ⟨max k r, ?_⟩
  rintro (x | n | b) hp
  · exact (old_tail hp).elim
  · exact ⟨(hr n ((le_max_right _ _).trans hp.2) hp.1).mpr h, (le_max_left _ _).trans hp.2⟩
  exact limit_patch.mpr ((limit_tail.mp hp).symm ▸ h)

end TopologyByExample.EscapingTraces.Data
