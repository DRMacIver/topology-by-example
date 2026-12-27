/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofSpecializes
import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Extensions with finitely many exceptions in each basic neighbourhood

Taking the closure of each owner's singleton in the corresponding column
gives a closed relation even when the owner itself is not closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology
open scoped OnePoint

namespace TopologyByExample.LindelofProductAgreement

variable {X D E : Type*} [TopologicalSpace X] [TopologicalSpace E]

private def graph (r : D → X) : Set (X × OnePoint D) :=
  {z | ∀ d : D, z.2 = ↑d → r d ⤳ z.1}

private theorem open_column [TopologicalSpace D] [DiscreteTopology D] (d : D) :
    IsOpen ({↑d} : Set (OnePoint D)) := by
  rw [← image_singleton]
  exact OnePoint.isOpen_image_coe.mpr (isOpen_discrete _)

private theorem closed_graph [TopologicalSpace D] [DiscreteTopology D] (r : D → X) :
    IsClosed (graph r) := by
  have he : graph r = ⋂ d : D,
      (Prod.snd ⁻¹' ({↑d}ᶜ : Set (OnePoint D))) ∪ Prod.fst ⁻¹' closure {r d} := by
    ext z
    simp [graph, specializes_iff_mem_closure, or_iff_not_imp_left]
  rw [he]
  exact isClosed_iInter fun d ↦ ((open_column d).isClosed_compl.preimage continuous_snd).union
    (isClosed_closure.preimage continuous_fst)

/-- Adding leaves with finitely many exceptions over each basic neighbourhood
preserves and reflects all four covering conditions. -/
theorem of_leaf_extension {e : X → E} (he : IsClosedEmbedding e) (s : D → E) (r : D → X)
    (hc : ∀ y, y ∈ range e ∨ y ∈ range s) (hn : ∀ U : Set E, IsOpen U → ∀ x, e x ∈ U →
      ∃ (V : Set X) (F : Set D), IsOpen V ∧ x ∈ V ∧ F.Finite ∧
        (∀ y ∈ V, e y ∈ U) ∧ ∀ d, r d ∈ V → d ∉ F → s d ∈ U) :
    LindelofProductAgreement E X := by
  let : TopologicalSpace D := ⊥
  have : DiscreteTopology D := ⟨rfl⟩
  let q : graph r → E := fun z ↦ z.val.2.elim (e z.val.1) s
  have hs : Surjective q := by
    intro y
    rcases hc y with ⟨x, rfl⟩ | ⟨d, rfl⟩
    · exact ⟨⟨(x, ∞), fun d h ↦ (OnePoint.infty_ne_coe d h).elim⟩, rfl⟩
    refine ⟨⟨(r d, ↑d), fun i h ↦ ?_⟩, rfl⟩
    exact (OnePoint.coe_injective h : d = i) ▸ specializes_refl _
  refine of_proper_image he
    (isProperMap_fst_of_compactSpace.comp (closed_graph r).isClosedEmbedding_subtypeVal.isProperMap)
    ?_ hs
  refine continuous_def.mpr fun U hu ↦ isOpen_iff_forall_mem_open.mpr ?_
  rintro ⟨⟨x, z⟩, hz⟩ h
  induction z using OnePoint.rec with
  | coe d =>
    refine ⟨{w : graph r | w.val.2 = ↑d}, ?_,
      (open_column d).preimage (continuous_snd.comp continuous_subtypeVal), rfl⟩
    rintro ⟨⟨y, w⟩, hw⟩ (heq : w = ↑d)
    subst w
    exact h
  | infty =>
    obtain ⟨V, F, hv, hx, hf, hvu, hl⟩ := hn U hu x h
    let W := ((↑) '' F : Set (OnePoint D))ᶜ
    have hw : IsOpen W :=
      OnePoint.isOpen_compl_image_coe.mpr ⟨isClosed_discrete _, hf.isCompact⟩
    refine ⟨Subtype.val ⁻¹' (V ×ˢ W), ?_, (hv.prod hw).preimage continuous_subtypeVal,
      hx, OnePoint.infty_notMem_image_coe⟩
    rintro ⟨⟨y, w⟩, hy⟩ ⟨hyv, hwf⟩
    induction w using OnePoint.rec with
    | infty => exact hvu y hyv
    | coe d =>
      exact hl d ((hy d rfl).mem_open hv hyv) fun hd ↦ hwf (mem_image_of_mem _ hd)

end TopologyByExample.LindelofProductAgreement
