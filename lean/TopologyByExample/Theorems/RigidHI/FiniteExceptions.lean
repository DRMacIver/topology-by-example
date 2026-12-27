/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoveringDimCountableSum
import Mathlib.Topology.Metrizable.Basic

/-!
# Dimension bounds over finitely many exceptional values

Separate out the finitely many exceptional fibres of a map
to a metric space. The remaining part of the compact domain
is a countable union of closed subspaces, each embedded in
the target.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.RigidHI

open PolishSpaces

variable {X B ι : Type*} [TopologicalSpace X] [T2Space X] [CompactSpace X]
  [MetricSpace B] [Finite ι]

theorem finite_exceptions {d : ℕ} (hb : CoveringDimLe B d)
    (p : C(X, B)) (a : ι → B)
    (hs : ∀ x y, p x = p y → p x ∉ range a → x = y)
    (hf : ∀ i, CoveringDimLe (p ⁻¹' {a i}) d) : CoveringDimLe X d := by
  obtain ⟨U, ho, he⟩ := (finite_range a).isClosed.isGδ.eq_iInter_nat
  let F : ℕ ⊕ ι → Set X := Sum.elim (fun i ↦ p ⁻¹' (U i)ᶜ) (fun i ↦ p ⁻¹' {a i})
  have hc : ∀ i, IsClosed (F i) := by
    rintro (i | i)
    · exact (ho i).isClosed_compl.preimage p.continuous
    · exact isClosed_singleton.preimage p.continuous
  have hd : ∀ i, CoveringDimLe (F i) d := by
    rintro (i | i)
    · have : CompactSpace (F (.inl i)) := isCompact_iff_compactSpace.mp (hc _).isCompact
      have hi : Injective (fun x : F (.inl i) ↦ p x.val) := by
        intro x y h
        refine Subtype.ext (hs _ _ h ?_)
        intro hx
        rw [he] at hx
        exact x.property (mem_iInter.mp hx i)
      exact coveringDimLe_of_isClosedEmbedding
        ((p.continuous.comp continuous_subtypeVal).isClosedEmbedding hi) hb
    · exact hf i
  obtain ⟨e, h⟩ := exists_surjective_nat (ℕ ⊕ ι)
  refine coveringDimLe_of_iUnion_isClosed (F ∘ e) (fun i ↦ hc _) ?_ (fun i ↦ hd _)
  rw [Function.comp_def, iUnion_congr_of_surjective (g := F) e h (fun _ ↦ rfl)]
  refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
  by_cases hx : p x ∈ range a
  · obtain ⟨i, hi⟩ := hx
    exact ⟨.inr i, hi.symm⟩
  · rw [he, mem_iInter] at hx
    obtain ⟨i, hi⟩ := not_forall.mp hx
    exact ⟨.inl i, hi⟩

end TopologyByExample.RigidHI
