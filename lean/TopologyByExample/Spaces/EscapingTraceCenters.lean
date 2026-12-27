/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceDiagonal
public import TopologyByExample.Spaces.EscapingTraceAvoidance

/-!
# Centred sequences of basic open sets

Once a family of avoiding covers is available, any centred sequence
of basic open sets refining the covers has a common closure point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Filter Topology

variable {X : Type} [TopologicalSpace X] (M : Data X)

/-- One point from the closure of each member of a centred sequence. -/
theorem centered {W : ℕ → X → Set X}
    (ha : ∀ a : Subtype M.Escapes, ∃ n, ∀ x, W n x ∉ M.point a.val)
    (B : ℕ → M.core.base) (hw : ∀ n, ∃ x, (B n).val ⊆ W n x)
    (h : ∀ k, ∃ x : X, ∀ n ≤ k, x ∈ (B n).val) :
    ∃ x : X, ∀ n, x ∈ closure (B n).val := by
  obtain ⟨i, hi, hp⟩ := M.diagonal B h
  have he : ∃ x : X, (M.point i : Filter X) ≤ 𝓝 x := by
    by_contra hn
    obtain ⟨n, hn'⟩ := ha ⟨i, hi, hn⟩
    obtain ⟨x, hx⟩ := hw n
    exact hn' x (mem_of_superset (hp n) hx)
  obtain ⟨x, hx⟩ := he
  refine ⟨x, fun n ↦ mem_closure_iff.mpr fun U hu hU ↦ ?_⟩
  exact Filter.nonempty_of_mem (inter_mem (hx (hu.mem_nhds hU)) (hp n))

theorem refines [RegularSpace X] {W V : ℕ → X → Set X}
    (hw : ∀ n x, IsOpen (W n x) ∧ x ∈ W n x)
    (hv : ∀ n x, IsOpen (V n x) ∧ x ∈ V n x) (n : ℕ) (x : X) :
    ∃ i : M.core.base, x ∈ i.val ∧ i.val ⊆ W n x ∧
      ∀ m ≤ n, closure i.val ⊆ V m x := by
  have hx : x ∈ ⋂ m ∈ Iic n, V m x := mem_iInter₂.mpr fun m _ ↦ (hv m x).2
  have ho : IsOpen (⋂ m ∈ Iic n, V m x) :=
    (finite_Iic n).isOpen_biInter fun m _ ↦ (hv m x).1
  obtain ⟨B, hb, hp, hs⟩ := M.core.basis.exists_closure_subset
    (((hw n x).1.inter ho).mem_nhds ⟨(hw n x).2, hx⟩)
  exact ⟨⟨B, hb⟩, hp, subset_closure.trans (hs.trans inter_subset_left),
    fun m hm ↦ (hs.trans inter_subset_right).trans (iInter₂_subset m hm)⟩

end TopologyByExample.EscapingTraces.Data
