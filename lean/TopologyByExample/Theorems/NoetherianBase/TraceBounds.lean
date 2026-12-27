/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoetherianBase.Decomposition
public import TopologyByExample.Theorems.NoetherianBase.HomogeneousAntichain

/-!
# Cardinal bounds from the trace

For a regular open region, a code inside each of its nonempty intersections with
the cells can distinguish all possible traces within that cell. Thus the number
of regular opens whose support lies in the given trace is at most the size of the
local regular open algebra.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.NoetherianBase

namespace Decomposition

variable {X : Type} [TopologicalSpace X] [RegularSpace X] [T1Space X] {U V : Set X}

private theorem cell_embedding {A : Set X} (ha : Cell A) (hv : Region V) (hs : V ⊆ A) :
    Nonempty (RO A ↪ RO V) := by
  rcases ha.2 with h | h
  · obtain ⟨x, hx⟩ := hv.2
    have he : V = A := hs.antisymm fun y hy ↦ (h (hs hx) hy) ▸ hx
    rw [he]
    exact ⟨Embedding.refl _⟩
  · obtain ⟨f, hf, hi⟩ := h.antichain hv hs
    exact ⟨⟨fun x ↦ ⟨f x, hf x⟩, fun x y h ↦
      hi x y (show f x = f y from congrArg Subtype.val h).subset⟩⟩

variable (G : Decomposition X)

/-- All regular open sets supported on a given trace. -/
def supported (G : Decomposition X) (U : Set X) : Set (Set X) :=
  {V | IsRegularOpen V ∧ G.trace V ⊆ G.trace U}

theorem supported_le (hu : IsRegularOpen U) : #(G.supported U) ≤ rho U := by
  let e (i : G.trace U) :=
    (cell_embedding (G.cell _ i.val.property) (G.part_region hu i) inter_subset_right).some
  let t (B : G.supported U) (i : G.trace U) : RO i.val.val :=
    ⟨B.val ∩ i.val.val, B.property.1.inter (G.cell _ i.val.property).1.1,
      inter_subset_right⟩
  let F (B : G.supported U) (i : G.trace U) := (e i (t B i)).val
  have hF (B i) : F B i ∈ RO (G.part U i) := (e i (t B i)).property
  let f (B : G.supported U) : RO U :=
    ⟨assemble (F B), assemble_mem hu fun i ↦ (hF B i).2.trans inter_subset_left⟩
  have he (B i) : (f B).val ∩ G.part U i = F B i := assemble_trace
    (fun i ↦ (G.part_region hu i).1.isOpen) (G.part_disjoint U) (hF B) i
  apply mk_le_of_injective (f := f)
  intro A B h
  refine Subtype.ext (G.trace_ext A.property.1 B.property.1 A.property.2 B.property.2
    fun i ↦ ?_)
  have h' : F A i = F B i := by rw [← he, ← he, h]
  have ht : t A i = t B i := (e i).injective (Subtype.ext h')
  exact congrArg Subtype.val ht

theorem rho_le_of_trace (hu : IsRegularOpen U) (h : G.trace V ⊆ G.trace U) :
    rho V ≤ rho U := by
  apply le_trans _ (G.supported_le hu)
  exact mk_le_mk_of_subset (show RO V ⊆ G.supported U from fun _ hv ↦
    ⟨hv.1, (G.trace_mono hv.2).trans h⟩)

/-- The trace determines the size of the local regular open algebra. -/
theorem rho_eq (hu : IsRegularOpen U) (hv : IsRegularOpen V)
    (h : G.trace U = G.trace V) : rho U = rho V :=
  (G.rho_le_of_trace hv h.subset).antisymm (G.rho_le_of_trace hu h.symm.subset)

end Decomposition

end TopologyByExample.NoetherianBase
