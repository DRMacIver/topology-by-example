/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeIteration.FusionMix
import TopologyByExample.Forcing.PPoint.LimitBranch

/-!
# Tree mixtures with a countable range

A dense supply of suitable prefixes can be thinned to an antichain
even when there is no countable predense subset. What matters for
countable support is the number of different continuations used.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable [TreeIteration.{u}]

/-- Mix a countable family of possible continuations, preserving fusion levels
on active tail coordinates. Densely below the mixture an extension selects a
suitable prefix and continuation. The suitability relation need not be monotone. -/
theorem treeIter_mix_range (M : CTM.{u}) {δ β p r C : ZFSet.{u}}
    {Good : ZFSet.{u} → ZFSet.{u} → Prop}
    (hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hδβ : δ ⊆ β) (n : ℕ) (F : Finset ZFSet.{u})
    (hF : ∀ ξ ∈ F, ξ ∈ dom p ∧ ξ ∉ δ)
    (hp : p ∈ (csIterPoset M (TreeIteration.spec M) hβ).P)
    (hr : (csIterPoset M (TreeIteration.spec M) hδ).Le r (restrict p δ))
    (hC : C ∈ M.carrier) (hc : IsCountableIn M.carrier C)
    (hle : ∀ c ∈ C, (csIterPoset M (TreeIteration.spec M) hβ).Le c p)
    (hkeep : ∀ c ∈ C, ∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ F →
      TreeIterKeep M hξ (zfNat n) c p)
    (hGood : Definable2 M.carrier Good)
    (hd : ∀ s, (csIterPoset M (TreeIteration.spec M) hδ).Le s r →
      ∃ t, (csIterPoset M (TreeIteration.spec M) hδ).Le t s ∧
        ∃ c ∈ C, (csIterPoset M (TreeIteration.spec M) hδ).Le t (restrict c δ) ∧ Good t c) :
    ∃ q, (csIterPoset M (TreeIteration.spec M) hβ).Le q p ∧ restrict q δ = r ∧
      (∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ F → TreeIterKeep M hξ (zfNat n) q p) ∧
      ∀ v, (csIterPoset M (TreeIteration.spec M) hβ).Le v q →
        ∃ w, (csIterPoset M (TreeIteration.spec M) hβ).Le w v ∧
          ∃ t ∈ (csIterPoset M (TreeIteration.spec M) hδ).P, ∃ c ∈ C,
            (csIterPoset M (TreeIteration.spec M) hβ).Le w c ∧
            (csIterPoset M (TreeIteration.spec M) hδ).Le (restrict w δ) t ∧ Good t c := by
  let S := TreeIteration.spec M
  let P := csIterPoset M S hδ
  have hres := ((PPointLimit.definable_le_res P).reindex
    (fun | 0 => 1 | 1 => 2 | _ => 0)).spec (csIter_mem_M S hδ)
  have hrel : Definable2 M.carrier (fun t c ↦ P.Le t (restrict c δ) ∧ Good t c) :=
    hres.and hGood
  obtain ⟨A, hA, ha, hpred, -, f, hf, hfun, hall⟩ :=
    PPointLimit.labelled_antichain hrel hC hr.mem_left hd
  have hfunc : ZFSet.IsFunc A (csIterPoset M S hβ).P f := by
    refine ⟨fun z hz ↦ ?_, hfun.2⟩
    obtain ⟨a, ha, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hfun.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, (hle c hc).mem_left⟩
  have hrange : ran f ⊆ C := by
    intro y hy
    obtain ⟨x, hxy⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hfun.1 hxy)).2
  have H : TreeIterMix.Data M hδ hβ p r A f :=
    ⟨hδβ, hp, hr, hA, isCountableIn_of_subset (ran_mem hf) hC hrange hc, ha, hpred, hf, hfunc,
      fun a h ↦ (hall a h).1, fun _ h ↦ hle _ (apply_mem_codomain hfun h)⟩
  obtain ⟨q, Q⟩ := H.core.exists_selected
  refine ⟨q, H.le Q, Q.res, fun ξ hξ h ↦ ?_, fun v hv ↦ ?_⟩
  · exact H.keep Q hξ (hF ξ h).1 (hF ξ h).2 fun _ ha ↦
      hkeep _ (apply_mem_codomain hfun ha) ξ hξ h
  obtain ⟨a, h, w, hwv, hwa, hwc⟩ := H.branch_below Q hv
  exact ⟨w, hwv, a, ha.1 h, _, apply_mem_codomain hfun h, hwc, hwa, (hall a h).2⟩

end TopologyByExample.Forcing
