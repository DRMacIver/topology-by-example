/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.UniversalPredense
public import TopologyByExample.Forcing.HechlerSplitting.Shift

/-!
# Projection of a successor stage of a Hechler iteration

Suppose that the extension at one stage is included in the extension
at a stage of another iteration. The next Hechler coordinate of the
larger model gives a generic extension of the smaller one. The extensions
remain nested and codes for the same condition agree on filter membership.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel Hechler

/-- Every iterand is a copy of Hechler forcing in the corresponding extension. -/
structure HechlerStages {M : CTM.{u}} (B : Book M) : Prop where
  good : ∀ α ∈ aleph2In M.carrier, B.Good α
  copy : ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
    (hK : IsGeneric (B.poset (B.index_lt hα)) K), ∃ e ∈ (M.extend _ hK).carrier,
      IsCopy (M.extend _ hK).carrier (B.rel hα K) (aleph1In M.carrier) e

variable {M N : CTM.{u}} {B : Book M} {C : Book N} {α β : ZFSet.{u}}
  {G K : Set ZFSet.{u}}

/-- Project a successor step of a Hechler iteration to the next step
over a smaller intermediate model, also when the stages have different indices. -/
theorem HechlerStages.project_succ (hb : HechlerStages B) (hc : HechlerStages C)
    (hα : α ∈ aleph2In M.carrier) (hβ : β ∈ aleph2In N.carrier)
    (hK : IsGeneric (B.poset (B.index_lt hα)) K)
    (hG : IsGeneric (C.poset (C.index_succ hβ)) G)
    (hsub : B.ext α K ⊆ C.ext β (C.res G β)) :
    ∃ H, IsGeneric (B.poset (B.index_succ hα)) H ∧ B.res H α = K ∧
      B.ext (insert α α) H ⊆ C.ext (insert β β) G ∧
      ∃ e ∈ B.ext α K, ∃ e' ∈ C.ext β (C.res G β),
        IsCopy (M.extend _ hK).carrier (B.rel hα K) (aleph1In M.carrier) e ∧
        IsCopy (N.extend _ (res_generic (C.index_succ hβ) (C.index_lt hβ)
          (subset_insert_self β) hG)).carrier (C.rel hβ (C.res G β)) (aleph1In N.carrier) e' ∧
        ∀ ξ ∈ aleph1In M.carrier, ∀ ξ' ∈ aleph1In N.carrier, ∀ s ∈ natSeqs,
          ∀ φ ∈ funsIn (M.extend _ hK).carrier natSeqs ZFSet.omega,
            ZFSet.pair ξ (ZFSet.pair s φ) ∈ e → ZFSet.pair ξ' (ZFSet.pair s φ) ∈ e' →
            (ξ ∈ B.coord H α ↔ ξ' ∈ C.coord G β) := by
  have hL := res_generic (C.index_succ hβ) (C.index_lt hβ) (subset_insert_self β) hG
  have := ext_model (B.index_lt hα) hK
  have := ext_model (C.index_lt hβ) hL
  have := ext_model (C.index_succ hβ) hG
  obtain ⟨e, he, hcopy⟩ := hb.copy α hα K hK
  obtain ⟨e', he', hcopy'⟩ := hc.copy β hβ _ hL
  have hg := coord_isGenericSet hβ (hc.good β hβ) hG
  have ho := subset_ext (B.index_lt hα) hK aleph1In_mem
  have ho' := subset_ext (C.index_lt hβ) hL aleph1In_mem
  have hrest := hcopy.generic_earlierFilter hcopy' hsub (rel_isPre hα (hb.good α hα) hK)
    (rel_isPre hβ (hc.good β hβ) hL) ho he ho' (rel_mem_ext hβ hL) he' hg
  obtain ⟨H, hH, hr, heq⟩ := exists_combine hα (hb.good α hα) hK hrest
  refine ⟨H, hH, hr, ?_, e, he, e', he', hcopy, hcopy',
    fun _ hξ _ hξ' _ hs _ hφ h1 h2 ↦ ?_⟩
  · have hle := ext_res_subset (C.index_succ hβ) (C.index_lt hβ) (subset_insert_self β) hG
    refine ext_succ_subset hα hH ?_ ?_
    · rw [hr]
      exact hsub.trans hle
    · rw [heq]
      exact earlierFilter_mem (hsub.trans hle) ho he (hle he')
        (coord_mem_ext (C.index_succ hβ) hG (ZFSet.mem_insert _ _))
  · rw [heq]
    exact hcopy.mem_earlierFilter hcopy' hsub hg hξ hξ' hs hφ h1 h2

end TopologyByExample.Forcing.Book
