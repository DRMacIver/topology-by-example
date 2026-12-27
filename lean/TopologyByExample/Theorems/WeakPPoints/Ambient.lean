/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.WeakP

/-!
# Weak P-points in the Stone–Čech compactification

Regularity allows a uniform ultrafilter to avoid fewer than κ nonuniform
ultrafilters at once. Combine this with separation in the uniform subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

open Filter

variable {κ : Cardinal.{0}} {X : Type} {p : Uniform X κ}

/-- The ambient weak P-property for a point satisfying the pair constraints. -/
theorem PairConstraints.ambient (h : PairConstraints p) (hr : κ.IsRegular) (hx : #X = κ)
    (S : Set (Ultrafilter X)) (hs : #S < κ) (hn : p.val ∉ S) : p.val ∉ closure S := by
  let T : Set (Uniform X κ) := Subtype.val ⁻¹' S
  have ht : #T < κ := Below.preimage hs Subtype.val_injective
  obtain ⟨B, hb, he⟩ := h.avoids T ht.le hn
  have hd (q : S) : ∃ D : Set X, Below κ D ∧ (B ∈ q.val → D ∈ q.val) := by
    by_cases ha : B ∈ q.val
    · have hu : ¬ ∀ s : Set X, s ∈ q.val → #s = κ :=
        fun hq ↦ he ⟨q.val, hq⟩ q.property ha
      push Not at hu
      obtain ⟨s, hq, hn⟩ := hu
      exact ⟨s, lt_of_le_of_ne ((mk_set_le s).trans_eq hx) hn, fun _ ↦ hq⟩
    · exact ⟨∅, below_empty hr.aleph0_le, fun h ↦ (ha h).elim⟩
  choose D hd hq using hd
  let V := B \ ⋃ q, D q
  have hv : V ∈ p.val := mem_of_almost (p := p) hb ((below_iUnion hr hs hd).mono
    fun _ h ↦ Classical.byContradiction fun hn ↦ h.2 ⟨h.1, hn⟩)
  intro h
  obtain ⟨q, hvq, hqs⟩ := mem_closure_iff_nhds.mp h _
    ((ultrafilter_isOpen_basic V).mem_nhds hv)
  have hqv := q.sdiff_mem_iff.mp hvq
  exact hqv.2 (mem_of_superset (f := (q : Filter X)) (hq ⟨q, hqs⟩ hqv.1)
    (subset_iUnion D ⟨q, hqs⟩))

end TopologyByExample.WeakPPoints
