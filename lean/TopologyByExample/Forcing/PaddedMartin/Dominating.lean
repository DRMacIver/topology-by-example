/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LongMixedTower.WideNames
import TopologyByExample.Forcing.LongMixedTower.WideQSet
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer029
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.CompactnessFails.Levels

/-!
# A small dominating family from cofinally many Hechler stages

The earlier models are coded internally on the reals. For each of the
designated stages one can thus select a real dominating every function of
that stage. The family of these reals is dominating in the full extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PaddedMartin

open TransitiveModel

variable {M : CTM.{u}} {I : Frame M.carrier} {book : ZFSet.{u}} {hb : book ∈ M.carrier}
  {hbf : ZFSet.IsFunc I.L I.names book} {G : Set ZFSet.{u}}

private theorem dominates_level (hlim : IsLimitOrdinal I.L)
    (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G)
    {β} {hβ : β ∈ I.L} (h : I.IsHechlerStage hb hbf hβ) :
    ∃ g ∈ omegaFunsIn (M.extend _ hG).carrier, ∀ f ∈ I.level G β,
      ZFSet.IsFunc ZFSet.omega ZFSet.omega f → EventuallyLe f g := by
  have hs := hlim.2.2 β hβ
  have hsi := ZFSet.mem_insert_of_mem I.L hs
  have hK := I.isGeneric_stage hb hbf hs hG
  have hr : I.res (I.res G (insert β β)) β = I.res G β := by
    ext p
    exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, I.conds_mono (trans I.L_mem hβ)
      (trans I.L_mem hs) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) h.2⟩, h.2⟩⟩
  have hK' : IsGeneric (I.before hb hbf hβ) (I.res (I.res G (insert β β)) β) :=
    hr ▸ I.isGeneric_stage hb hbf hβ hG
  have hsub := I.stage_subset_final hb hbf hs hG
  have hlev : (M.extend _ hK').carrier = I.level G β := by
    change genericExtension _ _ _ = genericExtension _ _ _
    rw [hr]
    rfl
  obtain ⟨⟨g, hg, h1⟩, -⟩ := h.exists_reals hsi hK hK'
  obtain ⟨hgN, hgf⟩ := mem_omegaFunsIn.mp hg
  exact ⟨g, mem_omegaFunsIn.mpr ⟨hsub hgN, hgf⟩, fun f hf hff ↦
    h1 f (mem_omegaFunsIn.mpr ⟨hlev ▸ hf, hff⟩)⟩

/-- The dominating number is at most ℵ₂. -/
theorem dominating (hlim : IsLimitOrdinal I.L)
    (hbound : ∀ K ∈ M.carrier, HasInjectionIn M.carrier K (aleph1In M.carrier) →
      K ⊆ I.L → ∃ γ ∈ I.L, K ⊆ γ)
    (hc : HasCCC M.carrier (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)))
    (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G)
    {D : ZFSet.{u}} (hD : D ∈ M.carrier) (hs : D ⊆ I.L)
    (hi : HasInjectionIn M.carrier D (aleph2In M.carrier))
    (hcof : ∀ β ∈ I.L, ∃ α ∈ D, β ∈ α)
    (hh : ∀ α, ∀ hα : α ∈ I.L, α ∈ D → I.IsHechlerStage hb hbf hα) :
    ∃ A ∈ (M.extend _ hG).carrier, HasInjectionIn (M.extend _ hG).carrier A
      (aleph2In (M.extend _ hG).carrier) ∧ IsDominatingIn (M.extend _ hG).carrier A := by
  let N := (M.extend _ hG).carrier
  have : TransitiveModel N := (M.extend _ hG).model
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have hD' := hsub hD
  have hi' : HasInjectionIn N D (aleph2In N) := by
    rw [ccc_aleph2In_eq M _ hc hG]
    exact hi.in_larger_model hsub
  have hw := omega_mem (M := M.carrier)
  have hww := prod_mem hw hw
  obtain ⟨S, hS, hSV⟩ := I.exists_level hb hbf hG hww
  have hO := omegaFunsIn_mem (M := N)
  have hω := omega_mem (M := N)
  change S ∈ N at hS
  have hle : Definable2 N EventuallyLe := CompactnessFails.definable_eventuallyLe
  obtain ⟨F, hF, hFf, h⟩ := exists_selector_of_definable (M := N) (P := fun β g ↦
    ∀ f ∈ omegaFunsIn N, ZFSet.pair β f ∈ S → EventuallyLe f g) hD' hO (by zfdef [hle])
    fun β hβ ↦ by
      obtain ⟨g, hg, h⟩ := dominates_level hlim hG (hh β (hs hβ) hβ)
      refine ⟨g, hg, fun f hf hfS ↦ ?_⟩
      have hff := (mem_omegaFunsIn.mp hf).2
      exact h f ((hSV β (hs hβ) f hff.1).mp hfS) hff
  refine ⟨ran F, ran_mem hF, hasInjectionIn_trans (ran_mem hF) hD' aleph2In_mem
    (hasInjectionIn_ran_of_func hD' hF hFf) hi', fun g hg ↦ ?_, fun f hf ↦ ?_⟩
  · obtain ⟨β, h⟩ := mem_ran.mp hg
    exact (ZFSet.pair_mem_prod.mp (hFf.1 h)).2
  obtain ⟨hfN, hff⟩ := mem_omegaFunsIn.mp hf
  obtain ⟨β, hβ, _, hfβ⟩ := I.no_new_limit (hb := hb) (hbf := hbf) (ZFSet.mem_insert _ _) hc
    hlim.2.1 hlim.2.2 aleph1In_mem omega_subset_aleph1In hbound hG hww
    (hasInjectionIn_trans hww hw aleph1In_mem CompactnessFails.isCountableIn_prod_omega
      (hasInjectionIn_of_subset hw omega_subset_aleph1In)) hfN hff.1
  obtain ⟨α, ha, hβα⟩ := hcof _ hβ
  have hα := hs ha
  have hs' := (I.L_ord.mem hα).isTransitive _ hβα
  refine ⟨_, mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hFf)
    (dom_eq_of_isFunc hFf ▸ ha)⟩, h α ha f hf ((hSV α hα f hff.1).mpr ?_)⟩
  exact I.extend_subset hb hbf (ZFSet.mem_insert_of_mem _ hα)
    (ZFSet.mem_insert_of_mem _ hβ) hs' (I.isGeneric_stage hb hbf hβ hG)
    (I.isGeneric_stage hb hbf hα hG) (by
      ext p
      exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, I.conds_mono (trans I.L_mem hβ)
        (trans I.L_mem hα) hs' h.2⟩, h.2⟩⟩) hfβ

end TopologyByExample.Forcing.PaddedMartin
