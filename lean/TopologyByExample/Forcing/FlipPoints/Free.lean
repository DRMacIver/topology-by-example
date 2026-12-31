/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FlipPoints.Uniform
public import TopologyByExample.Forcing.ProperIteration.Stages

/-!
# One free coordinate defeats all later predictions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FlipPoints

open TransitiveModel PPointLimit NoNewReals ProperIteration CoherentNormality CSIter

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)}
  {E Q c o : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "κ" => aleph2In M.carrier

/-- One free bit stage after the stationary set and the tests have
appeared suffices for all predictions in the final model. -/
theorem at_stage (h : ChainIter S o)
    (he : ∀ θ K c (hc : c ∈ κ), ExtendsAt S o θ K hc)
    (hproper : CSIterAllProper M S) (hG : IsGeneric (full S) G) (hc : c ∈ κ)
    (hE : E ∈ (M.extend _ (generic_upTo hG hc)).carrier)
    (hQ : Q ∈ (M.extend _ (generic_upTo hG hc)).carrier)
    (hs : IsStationaryIn (M.extend _ (generic_upTo hG hc)).carrier E)
    (ht : ∃ R, CoinChains.Bits (current (hc := hc) (generic_upTo hG hc)) R) :
    HasUnpredictableSet (M.extend _ hG).carrier W ZFSet.omega E Q := by
  have hi := ZFSet.mem_insert_of_mem κ hc
  have hb := succ_stage hc S
  have hu := generic_upTo hG hc
  have hw := iter_aleph1 hproper hi hu
  have hf := h.fusion_of_steps fun c hc θ K ↦ he θ K c hc
  let P := csIterPoset M S hb
  have hcb : c ⊆ insert c c := fun _ hx ↦ ZFSet.mem_insert_of_mem _ hx
  have hsub : (before S hc).P ⊆ P.P :=
    csIterP_mono S (csIter_mem_M S hi) (csIter_mem_M S hb) hcb
  obtain ⟨Y, hy, hY⟩ := exists_last S hc hb
  obtain ⟨R, ht⟩ := ht
  obtain ⟨τ, hτ, hτn, rfl⟩ := ht.mem
  obtain ⟨A, ha, han, hA⟩ := exists_hits (P := P) (aleph1In_mem (M := M.carrier)) hy
    (isName_of_subset hsub hY.name) hτ (isName_of_subset hsub hτn)
  obtain ⟨ε, hε, hεn, rfl⟩ := hE
  obtain ⟨χ, hχ, hχn, rfl⟩ := hQ
  have hn : Names P ε χ A :=
    ⟨hε, isName_of_subset hsub hεn, hχ, isName_of_subset hsub hχn, ha, han⟩
  have hv {σ} (hn : IsName (before S hc).P σ) :
      val G σ = val (upTo (S := S) c G) σ := val_eq_of_inter_eq (Set.ext fun _ ↦ and_comm) hn
  rw [← hv hεn, ← hv hχn]
  have hJ := csIter_generic_restrict S hb (ZFSet.mem_insert κ κ) (stage_subset S hb) hG
  have hva : val G A ⊆ W := by
    rw [val_eq_of_inter_eq (Pβ := P.P) (K := {x | x ∈ P.P ∧ x ∈ G}) (Set.ext fun _ ↦ and_comm) han]
    exact (hA _ hJ).1
  refine unpredictable h he hG hn hva fun p hp l hl ↦ ?_
  have hpP := hG.subset hp
  have hr : restrict p (insert c c) ∈ P.P := (mem_stage hb).mpr
    ⟨restrict_mem_P hb hpP, dom_restrict_subset⟩
  refine choose hu hY hy (hf.noNew hi) hw hεn hχn hτn hs ht hA l hl hr ?_
  rw [restrict_restrict_of_subset hcb]
  exact ⟨(mem_stage hi).mpr ⟨restrict_mem_P hi hpP, dom_restrict_subset⟩,
    hG.upward hp (restrict_mem_P hi hpP) (le_restrict hi hpP)⟩

end TopologyByExample.Forcing.FlipPoints
