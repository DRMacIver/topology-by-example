/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Escape
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The old reals in an escaping sequence

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.EscapeData

open TransitiveModel

/-- Given countably many nowhere dense trees there is a point of the original
sequence outside all of them. This keeps track of the witness when the sequence
was already present before forcing. -/
theorem Escapes.nonmeagre_ran {N : Set ZFSet.{u}} [TransitiveModel N] {d : EscapeData.{u}}
    (hd : d.In N) (h : d.Escapes N) (hW : d.W = aleph1In N) (hZ : ∅ ∈ d.Z) (hF : ∅ ∈ d.F) :
    ∀ ℱ ∈ N, IsCountableIn N ℱ → (∀ T ∈ ℱ, IsNowhereDenseTree T) →
      ∃ x ∈ ran d.l, ∀ T ∈ ℱ, ¬ InTreeBody x T := by
  intro ℱ hℱ hc ht
  have hw := hd.W
  have hl := hd.l
  have hr := rndBinSeqs_mem (M := N)
  let R (T β : ZFSet.{u}) := ∀ ξ ∈ d.W, β ∈ ξ → ¬ InTreeBody (apply d.l ξ) T
  have hR : Definable2 N R := by unfold R InTreeBody; zfdef
  obtain ⟨α, hα, ha⟩ := exists_countable_bound hℱ hc hR fun T hT ↦ by
    have hm := trans hℱ hT
    let C := ZFSet.pairSep (fun s _ ↦ s ∉ T) rndBinSeqs d.F
    have hC : C ∈ N := pairSep_mem (by zfdef) hr hd.F
    obtain ⟨β, hβ, hb⟩ := h C hC
    refine ⟨β, hW ▸ hβ, fun ξ hξ he hf ↦ hb ξ ∅
      ⟨hξ, hZ, fun s hs ↦ ?_, _, apply_mem_codomain hd.func hξ,
        pair_apply_mem_of_isFunc hd.func hξ, fun t ht _ _ hc htx _ ↦
          (pair_mem_pairSep.mp hc).2.2 (hf _ ht htx)⟩ he⟩
    obtain ⟨t, ht', hst, hne⟩ := (ht _ hT).2 s hs
    exact ⟨t, ht', hst, ∅, hF, fun n _ ↦ ZFSet.notMem_empty n,
      pair_mem_pairSep.mpr ⟨ht', hF, hne⟩⟩
  have hα' : α ∈ d.W := hW ▸ hα
  refine ⟨_, apply_mem_ran_of_isFunc hd.func hα', fun T hT ↦ ?_⟩
  obtain ⟨β, hβ, hr'⟩ := ha T hT
  exact hr' α hα' hβ

end TopologyByExample.Forcing.EscapeData
