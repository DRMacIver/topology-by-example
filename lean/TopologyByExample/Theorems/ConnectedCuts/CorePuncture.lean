/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.CoreComparison

/-!
# The canonical core after at most one puncture

Removing at most one point outside the core makes the core a dispersion
set. It remains the canonical core of the remaining space. After every
further relative closed countable deletion, a good component still
contains all undeleted core points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Kernels

open Conj5Restoration Conj5ClosedCoreObstruction

variable {X : Type*} [TopologicalSpace X]

/-- Every closed countable deletion within the subspace leaves the
remaining points of the given set in a single good component. -/
def Retains (Y K : Set X) : Prop :=
  ∀ S : Set X, S ⊆ Y → IsClosed (Subtype.val ⁻¹' S : Set Y) → S.Countable →
    ∃ x ∈ Y \ S, Good (connectedComponentIn (Y \ S) x) ∧
      K \ S ⊆ connectedComponentIn (Y \ S) x

variable [PolishSpace X] [BiconnectedSpace X]
  (hX : Good (univ : Set X)) (hn : NoCore X)

theorem surviving_good_component (S : ClosedCountable X) :
    ∃ x ∈ S.valᶜ, Good (connectedComponentIn S.valᶜ x) ∧
      canonicalCore hX hn \ S.val ⊆ connectedComponentIn S.valᶜ x := by
  obtain ⟨x, hx, hg⟩ := exists_good_connectedComponentIn S.property.1.isOpen_compl.isGδ
    (not_small_compl_of_no_closedCountableCore hX hn S)
  refine ⟨x, hx, hg, ?_⟩
  have hs := survivingComponent_max hX hn S (connectedComponentIn_subset S.valᶜ x)
    isPreconnected_connectedComponentIn hg.nontrivial
  exact (canonicalCore_diff_subset_survivingComponent hX hn S).trans
    ((survivingComponent_isPreconnected hX hn S).subset_connectedComponentIn
      (hs (mem_connectedComponentIn hx)) (survivingComponent_subset hX hn S))

theorem retains_of_deletion {Y : Set X} (h : IsClosed Yᶜ) (hc : Yᶜ.Countable)
    (ho : Yᶜ ⊆ (canonicalCore hX hn)ᶜ) : Retains Y (canonicalCore hX hn) := by
  intro S hs hcls hcnt
  let T : ClosedCountable Y := ⟨Subtype.val ⁻¹' S, hcls, hcnt.preimage Subtype.val_injective⟩
  have he : (augment h hc T).val = Yᶜ ∪ S := by
    change Yᶜ ∪ Subtype.val '' (Subtype.val ⁻¹' S : Set Y) = _
    rw [Subtype.image_preimage_coe, inter_eq_right.mpr hs]
  have hq := surviving_good_component hX hn (augment h hc T)
  rw [he, compl_union, compl_compl, ← sdiff_eq] at hq
  obtain ⟨x, hx, hg, hk⟩ := hq
  refine ⟨x, hx, hg, fun y hy ↦ hk ⟨hy.1, ?_⟩⟩
  exact fun he ↦ he.elim (fun hu ↦ ho hu hy.1) hy.2

/-- Strengthened canonical core alternative with the intrinsic core
unchanged and the full residual deletion conclusion. -/
theorem puncture_preserves_core :
    ∃ F : Set X, F.Subsingleton ∧ F ⊆ (canonicalCore hX hn)ᶜ ∧
      ∃ hY : Good Fᶜ, relativeCore hn hY = canonicalCore hX hn ∧
        IsTotallyDisconnected (Fᶜ \ canonicalCore hX hn) ∧
        Retains Fᶜ (canonicalCore hX hn) := by
  obtain ⟨F, hf, ho, ht⟩ := exists_atMostOne_puncture_canonicalCore_dispersion hX hn
  have hY : Good Fᶜ := by
    simpa only [compl_eq_univ_sdiff] using hX.diff_finite hf.finite
  have hc : IsClosed (Fᶜ)ᶜ := by rw [compl_compl]; exact hf.finite.isClosed
  have hcnt : (Fᶜ)ᶜ.Countable := by rw [compl_compl]; exact hf.countable
  have hm : (Fᶜ)ᶜ ⊆ (canonicalCore hX hn)ᶜ := by rwa [compl_compl]
  exact ⟨F, hf, ho, hY, relativeCore_preserved hX hn hY hc hcnt hm,
    totallyDisconnected_mono ht (fun _ hy h ↦ h.elim hy.2 hy.1),
    retains_of_deletion hX hn hc hcnt hm⟩

end Kernels

end TopologyByExample.ConnectedCuts
