/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductBoxes

/-!
# The one-coordinate subspaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}

open Classical in
/-- Vary a single coordinate and leave all others at the centre. -/
def axis (b : ∀ i, X i) (i : I) (y : X i) : Space b :=
  ⟨Function.update b i y, (finite_singleton i).subset (by
    intro j hj
    by_contra he
    exact hj (Function.update_of_ne he y b))⟩

omit [∀ i, TopologicalSpace (X i)] in
@[simp] theorem axis_at (i : I) (y : X i) : (axis b i y).val i = y :=
  by classical exact Function.update_self i y b

omit [∀ i, TopologicalSpace (X i)] in
theorem axis_off {i j : I} (h : j ≠ i) (y : X i) : (axis b i y).val j = b j :=
  by classical exact Function.update_of_ne h y b

theorem axis_embedding (b : ∀ i, X i) (i : I) : IsEmbedding (axis b i) := by
  classical
  have hf : Continuous (axis b i) := by
    apply Continuous.subtype_mk
    apply continuous_pi
    intro j
    by_cases h : j = i
    · subst j
      simp only [Function.update_self]
      exact continuous_id
    simp only [Function.update_of_ne h]
    exact continuous_const
  apply IsEmbedding.of_comp hf (continuous_coord i)
  have he : (fun x : Space b ↦ x.val i) ∘ axis b i = id :=
    funext fun y ↦ axis_at i y
  rw [he]
  exact IsEmbedding.id

theorem axis_closed [∀ i, T1Space (X i)] (b : ∀ i, X i) (i : I) :
    IsClosedEmbedding (axis b i) := by
  refine ⟨axis_embedding b i, ?_⟩
  have he : range (axis b i) = ⋂ j ∈ ({i} : Set I)ᶜ, {x : Space b | x.val j = b j} := by
    ext x
    refine ⟨?_, fun hx ↦ ⟨x.val i, Subtype.ext ?_⟩⟩
    · rintro ⟨y, rfl⟩
      exact mem_iInter₂.mpr fun _ h ↦ axis_off h y
    funext j
    by_cases hj : j = i
    · subst j
      exact axis_at i _
    exact (axis_off hj _).trans (mem_iInter₂.mp hx j hj).symm
  rw [he]
  exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
    isClosed_singleton.preimage (continuous_coord j)

end TopologyByExample.WeakProduct
