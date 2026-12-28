/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Third
public import TopologyByExample.Forcing.ThinSets.Step

/-!
# The thin set principle in the last model

Fix an uncountable ground family of reals of size `ℵ₁`. A relation on this
family and its auxiliary record are guessed together. At the third stage
the trace determines all the hypotheses, so we can choose a totally proper
order forcing a thin set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.ThinSets

open TransitiveModel CompactPoints ProperIteration StageReflect FarRelationRows

variable {M : CTM.{u}} {B : FarRelationRows.Book M} {S : CSIterSpec M (aleph2In M.carrier)}
  {G : Set ZFSet.{u}}

private theorem reals_mono {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    (h : V ⊆ W) : realsIn V ⊆ realsIn W := by
  intro x hx
  obtain ⟨hx, hs⟩ := (mem_powersetIn omega_mem).mp hx
  exact (mem_powersetIn omega_mem).mpr ⟨h hx, hs⟩

/-- If the third stage is chosen for the thin set formula, the final model
satisfies the principle. -/
theorem last (hAll : AllPic S) (hGCH : GCHIn M.carrier)
    (hSm : (full S).P ⊆ PartitionForcing.Small M.carrier) (hG : IsGeneric (full S) G)
    (hU : UsesFree B (aleph2In M.carrier) S)
    (hE : ∀ β, (∀ k, β ∈ offsets M k ↔ 2 = k) →
      ChosenAt S β (thirdChoice pure_codedWitness B)) :
    ThinSetPrincipleIn (finalModel hG).carrier := by
  obtain ⟨X, hX, hs, e, he, hi⟩ := exists_index M.carrier
  have h1 : aleph1In (finalModel hG).carrier = aleph1In M.carrier :=
    proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG
  have hXW := ground_subset hG hX
  refine ⟨X, hXW, hs.trans (reals_mono (ground_subset hG)), ⟨e, ground_subset hG he,
    by rw [h1]; exact hi⟩, fun R hR hr h ↦ ?_⟩
  obtain ⟨T, hT, ht, h⟩ := h.exists_guess hXW hR hr
  obtain ⟨β, hβ, hβ', C, hC, htrace, hm⟩ := exists_trace_at_third pure_codedWitness B hAll
    hGCH hSm hG hU hE hT ht
  have hN := ground_stage hG hβ
  have h1N := stage_aleph1In_eq hG hAll hβ
  have hXN := hN hX
  have hsN := hs.trans (reals_mono hN)
  have hiN : HasBijectionIn (stage hG hβ).carrier (aleph1In (stage hG hβ).carrier) X :=
    ⟨e, hN he, by rw [← h1N, h1]; exact hi⟩
  obtain ⟨hrN, ha⟩ := h _ (stage_subset hG hβ) h1N hXN hsN hiN C hC htrace
  have hRN : R ∈ (stage hG hβ).carrier := hrN ▸ relOf_mem hC
  have hCH := ProperIteration.csIter_ch S (gchIn_implies_chIn hGCH) hAll hβ (generic_upTo hG hβ)
  obtain ⟨Q, hQ, hthin⟩ := ha.exists_step hCH hXN hRN hsN hiN
  have hstep := stage_mono hG hβ hβ' fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  refine HasThinSet.mono ?_ (stage_subset hG hβ') (stage_aleph1In_eq hG hAll hβ') (hstep hXN)
  apply (codedWitness_iff hstep hC hXN hsN hrN hr ha.self).mp
  exact hm ⟨Q, hQ, fun H hH ↦ (codedWitness_iff (W := ((stage hG hβ).extend Q hH).carrier)
    (subset_genericExtension _ hH.one_mem)
    hC hXN hsN hrN hr ha.self).mpr (hthin H hH)⟩

end TopologyByExample.Forcing.ThinSets
