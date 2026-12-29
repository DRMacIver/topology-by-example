/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiagonalCoin.Labels
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A centred decomposition compatible with the escape argument

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.DiagonalQ.Coin

open TransitiveModel OrbitTree Hechler

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]
  {c e π H i n : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V ZFSet.omega

/-- All conditions with the same finite string have precisely the same
extensions. The stems themselves therefore witness centredness. -/
theorem centred (h : Labels V rndBinSeqs c e) (hsub : V ⊆ N)
    (Q : ForcingPoset N) (hQ : Q.P = W) (hle : Q.le = order W e) :
    IsSigmaCentredIn N Q := by
  have he := hsub h.decoding
  refine isSigmaCentredIn_of_directed_stems rndBinSeqs_mem isCountableIn_rndBinSeqs
    (R := fun s p ↦ apply e p = s) (by zfdef) (fun p hp ↦ ?_)
    (fun s _ p hp q hq hsp hsq ↦ ⟨p, hp, hsp, Q.le_refl p hp, ?_⟩)
  · exact ⟨_, apply_mem_codomain h.func (hQ ▸ hp), rfl⟩
  rw [ForcingPoset.Le, hle]
  exact pair_order.mpr ⟨hQ ▸ hp, hQ ▸ hq, by rw [hsp, hsq]⟩

theorem linked {d : EscapeData.{u}} (h : Labels V rndBinSeqs c e) (hsub : V ⊆ N)
    (hd : d.In N) (hW : d.W = W) (hZ : ∅ ∈ d.Z) (hF : ∅ ∈ d.F) :
    ∃ u ∈ N, ∃ l ∈ N, Linked d (order W e) u l := by
  have he := hsub h.decoding
  obtain ⟨f, hf, hi⟩ := isCountableIn_rndBinSeqs (M := N)
  obtain ⟨u, hu, hu', ht⟩ := exists_selector_of_definable hd.W omega_mem
    (P := fun i k ↦ apply f (apply e i) = k) (by zfdef) fun i h' ↦
      ⟨_, apply_mem_codomain hi.1 (apply_mem_codomain h.func (hW ▸ h')), rfl⟩
  obtain ⟨l, hl, hl', -⟩ := exists_selector_of_definable hd.W hd.Z
    (P := fun _ z ↦ z = ∅) (by zfdef) fun _ _ ↦ ⟨_, hZ, rfl⟩
  refine ⟨u, hu, l, hl, hu', hl', fun p hp q hq hqp n _ hqn _ _ _ ↦
    ⟨∅, hF, fun j hj ↦ (ZFSet.notMem_empty j hj).elim, fun r hr hrn _ _ _ _ ↦ ?_⟩⟩
  have heq : apply e r = apply e q := by
    refine hi.apply_inj (apply_mem_codomain h.func (hW ▸ hr))
      (apply_mem_codomain h.func (hW ▸ hq)) ?_
    rw [ht r hr, ht q hq, (pair_mem_iff_apply_eq hu' hr).mp hrn,
      (pair_mem_iff_apply_eq hu' hq).mp hqn]
  refine ⟨p, hp, (pre h).refl p (hW ▸ hp), pair_order.mpr ⟨hW ▸ hp, hW ▸ hr, ?_⟩⟩
  rw [heq]
  exact (pair_order.mp hqp).2.2

end TopologyByExample.Forcing.DiagonalQ.Coin
