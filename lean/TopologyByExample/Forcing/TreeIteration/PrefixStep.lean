/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeIteration.PrefixNarrow

/-!
# Success of a mixture and protection of the successor coordinate

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreeIterPrefix

variable [TreeIteration.{u}]

open TreeIterLocal

variable {M : CTM.{u}} {β δ η ξ p q r s t A f D : ZFSet.{u}}
  {hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {hη : η ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {n : ℕ} {L E : Finset ZFSet.{u}}

/-- Prefix density is preserved when taking a mixture over a shorter prefix.
At each required test one first strengthens to choose a branch of the mixture. -/
theorem Goal.mix_success (H : Goal M hδ hβ n L p D) (hηδ : η ⊆ δ)
    (T : TreeIterMix.Data M hη hβ p t A f)
    (Q : TreeIterMix.Selected M η β t A f q)
    (hc : ∀ a ∈ A, Success hδ D (apply f a)) :
    Success hδ D q := by
  let S := TreeIteration.spec M
  intro r hr
  have hrη := csIter_le_restrict S hη hδ hr
  rw [restrict_restrict_of_subset hηδ, Q.res] at hrη
  obtain ⟨a, ha, w, hw, hwr, hwa⟩ := T.hd _ hrη
  obtain ⟨_, _, hur, huw⟩ := csIterConcat_props S hη hδ hηδ hw hr.mem_left hwr
  have hua := huw.trans ((csIter_le_iff_of_mem S hη hδ hηδ hw (T.ha.1 ha)).mpr hwa)
  have hbranch := T.below_branch Q hδ H.sub ha (hur.trans hr) hua
  obtain ⟨s, hs, hsD⟩ := hc a ha _ hbranch
  have hsr := hs.trans hur
  have hsa := hs.trans hua
  have hsq := hsr.trans hr
  have hsf := hs.trans hbranch
  obtain ⟨_, hres, hvq, hvs⟩ :=
    csIterConcat_props S hδ hβ H.sub hs.mem_left (T.core.valid Q) hsq
  have hva := hvs.trans ((csIter_le_iff_of_mem S hδ hβ H.sub
    hs.mem_left hsa.mem_right).mpr hsa)
  have hvf := T.below_branch Q hβ (fun _ h => h) ha
    (by rw [CSIter.restrict_self Q.func Q.sub]; exact hvq) hva
  have hf := (mem_csIterP S hβ).mp (T.hle a ha).mem_left
  rw [CSIter.restrict_self hf.2.1 hf.2.2.1] at hvf
  have hle := (csIterConcat_props S hδ hβ H.sub hs.mem_left (T.hle a ha).mem_left hsf).2.2.1
  exact ⟨s, hsr, H.down _ (hle.trans (T.hle a ha)) hsD _
    (le_concat S hδ hβ H.sub hsf hvf (by rw [hres]; exact .refl hs.mem_left))⟩

/-- Protect the last coordinate of the successor prefix, and combine its chosen
continuations while preserving the remaining protected levels. -/
theorem Goal.extend (H : Goal M hδ hβ n L p D)
    (hξ : ξ ∈ aleph2In M.carrier) (hξp : ξ ∈ dom p) (hηδ : insert ξ ξ ⊆ δ)
    (hE : ∀ ζ ∈ E, ζ ∈ dom p ∧ ζ ∉ insert ξ ξ)
    (hdense : ∀ s, (succPoset M hξ).Le s (restrict p (insert ξ ξ)) →
      ∃ u ∈ successful M hδ hβ n E p D, (succPoset M hξ).Le (restrict u (insert ξ ξ)) s) :
    ∃ q, (csIterPoset M (TreeIteration.spec M) hβ).Le q p ∧ Success hδ D q ∧
      TreeIterKeep M hξ (zfNat n) q p ∧ Protect M n E q p := by
  let S := TreeIteration.spec M
  have hsub : insert ξ ξ ⊆ β := fun _ h => H.sub (hηδ h)
  obtain ⟨t, A, f, T, htk, hc⟩ :=
    H.narrow hξ hξp hsub (fun ζ h => (hE ζ h).1) hdense
  obtain ⟨q, Q⟩ := T.core.exists_selected
  refine ⟨q, T.le Q, H.mix_success hηδ T Q (fun a h => (hc a h).1), ?_,
    fun ζ hζ h => T.keep Q hζ (hE ζ h).1 (hE ζ h).2 (fun a ha => (hc a ha).2 ζ hζ h)⟩
  have hξη : ξ ∈ insert ξ ξ := ZFSet.mem_insert _ _
  have hsubξ : ξ ⊆ insert ξ ξ := fun _ h => ZFSet.mem_insert_of_mem _ h
  have hξq := T.dom_subset Q hξp
  have hp := ((mem_csIterP S hβ).mp H.mem).2.1
  rw [← Q.res] at htk
  unfold TreeIterKeep at htk
  rw [restrict_restrict_of_subset hsubξ, apply_restrict Q.func hξq hξη,
    apply_restrict hp hξp hξη] at htk
  exact htk

end TopologyByExample.Forcing.TreeIterPrefix
