/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Third
public import TopologyByExample.Forcing.ThinSets.Step
import TopologyByExample.Forcing.PartitionForcing.SmallSets

/-!
# The thin set principle in the last model

Fix an uncountable ground family of reals of size `ℵ₁`. A relation on this
family and its auxiliary record are guessed together. Each diagonal pair
contributes an element of the code in the ground model, so a guess of its
trace occurs on the designated set of limits. At the third stage the trace
determines all the hypotheses for forcing a thin set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.ThinSets

open TransitiveModel CompactPoints ProperIteration StageReflect FarRelationRows

variable {M : CTM.{u}} {B : FarRelationRows.Book M} {S : CSIterSpec M (aleph2In M.carrier)}
  {G : Set ZFSet.{u}}

/-- If the third stage is chosen for the thin set formula, the final model
satisfies the principle. -/
theorem last {U : ZFSet.{u}} (hAll : AllPic S) (hGCH : GCHIn M.carrier)
    (hSm : (full S).P ⊆ PartitionForcing.Small M.carrier) (hG : IsGeneric (full S) G)
    (hU : UsesFree B U S)
    (hE : ∀ β, (∀ k, β ∈ offsets M k ↔ 2 = k) →
      ChosenAt S β (thirdChoice pure_codedWitness B)) :
    ThinSetPrincipleIn (finalModel hG).carrier := by
  obtain ⟨X, hX, hs, e, he, hi⟩ := exists_index M.carrier
  have h1 : aleph1In (finalModel hG).carrier = aleph1In M.carrier :=
    proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG
  have hXW := ground_subset hG hX
  have hsW := hs.trans (PartitionForcing.realsIn_mono (ground_subset hG))
  have hiW : HasBijectionIn (finalModel hG).carrier (aleph1In (finalModel hG).carrier) X :=
    ⟨e, ground_subset hG he, by rw [h1]; exact hi⟩
  refine ⟨X, hXW, hsW, hiW, fun R hR hr h ↦ ?_⟩
  obtain ⟨x, hx, -⟩ := hi.1.1.2 _ omega_mem_aleph1In
  have hxX := (ZFSet.pair_mem_prod.mp (hi.1.1.1 hx)).2
  have hd := h.self x hxX
  obtain ⟨T, hT, ht, h⟩ := h.exists_guess hXW hR hr
  have hrel := (h _ (Set.Subset.refl _) rfl hXW hsW hiW T hT fun _ ↦
    ⟨fun hz ↦ ⟨hz, trans hT hz⟩, And.left⟩).1
  rw [← hrel] at hd
  have hxM := shift_mem (trans hX hxX)
  obtain ⟨β, hβ, hβ', C, hC, htrace, hm⟩ := exists_trace_at_third_on pure_codedWitness B hAll
    hGCH hSm hG hU hE hT ht (.inr ⟨_, pair_mem hxM hxM, (mem_relOf.mp hd).2⟩)
  have hN := ground_stage hG hβ
  have h1N := stage_aleph1In_eq hG hAll hβ
  have hXN := hN hX
  have hsN := hs.trans (PartitionForcing.realsIn_mono hN)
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
