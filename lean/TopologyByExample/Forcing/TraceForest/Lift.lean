/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceForest.First
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Definability.PureToDefinable

/-!
# Cofinal parts survive the restriction

If the gap function eventually dominates a control function for an embedding,
the embedding preserves all edges whose lower image lies above the cutoff.
The proof uses that every predecessor of an image is again an image.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceForest

open TransitiveModel

open CoherentTree FreeBranches FreePoset FreeTower

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {S T e f F x y β : ZFSet.{u}}

local notation "O" => aleph1In V

/-- Strict eventual domination at the specified ordinal. -/
def Faster (W F f : ZFSet.{u}) : Prop :=
  ∃ δ ∈ W, ∀ β ∈ W, δ ∈ β → apply f β ∈ apply F β

private theorem between (ht : IndexTree V O T) (h : Embeds V S e T)
    (hc : Controls O T e f) (hF : ZFSet.IsFunc O O F)
    (hb : β ∈ O) (hfb : apply f β ∈ apply F β) (hy : y ∈ ran e)
    (hby : β ∈ y) (hny : y ∉ apply F β) :
    ∃ z ∈ O, β ∈ z ∧ z ∈ apply F β ∧ ZFSet.pair z y ∈ T := by
  induction y using ZFSet.inductionOn with
  | _ y ih =>
    have he : ∃ z ∈ O, β ∈ z ∧ ZFSet.pair z y ∈ T := by
      by_contra! hn
      exact hny ((isOrdinal_aleph1In.mem (apply_mem_codomain hF hb)).mem_trans
        (hc β hb y hy ⟨hby, hn⟩) hfb)
    obtain ⟨z, hz, hbz, hzy⟩ := he
    by_cases hfz : z ∈ apply F β
    · exact ⟨z, hz, hbz, hfz, hzy⟩
    obtain ⟨b, he⟩ := mem_ran.mp hy
    obtain ⟨hb', hy'⟩ := ZFSet.pair_mem_prod.mp (h.sub he)
    obtain ⟨a, -, ha, -⟩ := h.pull b hb' y hy' z hz he hzy
    obtain ⟨t, htm, ht', hf', htz⟩ := ih z (edge_lt ht hzy) (mem_ran.mpr ⟨a, ha⟩) hbz hfz
    exact ⟨t, htm, ht', hf', ht.trans _ htm _ hz _ hy' htz hzy⟩

theorem trim_lift (ht : IndexTree V O T) (hs : Thin V S) (he : e ∈ V)
    (h : Embeds V S e T) (hc : Controls O T e f) (hF : ZFSet.IsFunc O O F)
    (hd : Faster O F f) : ∃ E ∈ V, Lift O S E (trim O T F) := by
  obtain ⟨δ, hδ, hfb⟩ := hd
  have hw := aleph1In_mem (M := V)
  have hm := trans hw hδ
  let E := ZFSet.pairSep (fun a x ↦ ZFSet.pair a x ∈ e ∧ δ ∈ x) O O
  refine ⟨E, pairSep_mem (by zfdef) hw hw, fun p hp ↦ ?_, fun γ hγ ↦ ?_,
    fun a ha b hb x hx y hy h₁ h₂ he ↦ ?_⟩
  · obtain ⟨a, ha, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hx⟩
  · obtain ⟨ξ, hξ, hγξ, hδξ⟩ := exists_mem_aleph1In_above hγ hδ
    obtain ⟨a, ha, x, hx, he, hξa, hξx, -⟩ := h.above ∅ (empty_mem _)
      ((finitePartIn_iff (empty_mem _)).mpr ⟨ZFSet.empty_subset _, by simp⟩) ξ hξ
    exact ⟨a, ha, (isOrdinal_aleph1In.mem ha).mem_trans hγξ hξa, x, hx,
      pair_mem_pairSep.mpr ⟨ha, hx, he, (isOrdinal_aleph1In.mem hx).mem_trans hδξ hξx⟩⟩
  obtain ⟨-, -, hax, hδx⟩ := pair_mem_pairSep.mp h₁
  obtain ⟨-, -, hby, -⟩ := pair_mem_pairSep.mp h₂
  refine pair_mem_pairSep.mpr ⟨hx, hy, (h.step hax hby (hs.lt _ _ he)).2 he, ?_⟩
  intro β hβ hxβ
  exact between ht h hc hF hβ (hfb _ hβ (hxβ hδx)) (mem_ran.mpr ⟨b, hby⟩)

end TopologyByExample.Forcing.TraceForest
