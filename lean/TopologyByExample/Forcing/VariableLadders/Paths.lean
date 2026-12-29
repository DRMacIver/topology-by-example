/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Draw

/-!
# Assembling the runs at the different heights

A path stores the states of the construction. A task may have more
than one occurrence with the same two consecutive states. It suffices
that every task is realised arbitrarily late.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {d b π δ X : ZFSet.{u}}

/-- A path through the choices with all tasks repeated. -/
def Follows (d b π S δ X : ZFSet.{u}) : Prop :=
  apply X ∅ = request ∅ ∅ ∅ ∅ ∧
    (∀ i ∈ ZFSet.omega, ∃ w ∈ ZFSet.prod δ δ, Draw d b π S δ w (apply X i)
      (apply X (insert i i))) ∧
    ∀ w ∈ ZFSet.prod δ δ, ∀ n ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, n ∈ i ∧
      Draw d b π S δ w (apply X i) (apply X (insert i i))

theorem Guide.path (h : Guide V d b π) (he : δ ∈ places V d) :
    ∃ X ∈ powersetIn V (ZFSet.prod ZFSet.omega (requestsIn V)),
      Follows d b π (beginnings V (aleph1In V)) δ X := by
  let S := beginnings V (aleph1In V)
  obtain ⟨hδ, h0, -⟩ := mem_places.mp he
  have hw := aleph1In_mem (M := V)
  have hs := beginnings_mem hw
  have hm := trans hw hδ
  have hc := isCountableIn_of_mem_aleph1In hδ
  have ha : drawings S δ ∈ V := prod_mem hs (prod_mem (prod_mem hm omega_mem) hm)
  have hstart : request ∅ ∅ ∅ ∅ ∈ drawings S δ := mem_drawings.mpr
    ⟨empty_mem_finSubsetsIn (prod_mem hw omega_mem), ⟨h0, zfNat_mem_omega 0⟩, h0⟩
  have hd := h.sequence
  have hb := h.pairing
  have hi := h.mem
  obtain ⟨X, hx, hf, r, v, hxr, -, hr0, hstep, hv⟩ := exists_run_with_graph ha hstart
    (prod_mem hm hm) (isCountableIn_prod hm hm hc hc) (ZFSet.pair_mem_prod.mpr ⟨h0, h0⟩)
    (R := Draw d b π S δ)
    (by unfold Draw Guessed LadderDiamond.read DiamondTable.entry DiamondTable.code S; zfdef)
    fun _ hw _ ht ↦ draw_total he hw ht
  have hr (i : ℕ) : apply X (zfNat i) = r i :=
    apply_eq_of_mem (isFunction_of_isFunc hf) ((hxr _).mpr ⟨i, rfl⟩)
  refine ⟨X, (mem_powersetIn (prod_mem omega_mem requestsIn_mem)).mpr ⟨hx, ?_⟩,
    (hr 0).trans hr0, fun i hi ↦ ?_, fun w hw n hn ↦ ?_⟩
  · intro z hz
    obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    obtain ⟨s, hs, t, ht, rfl⟩ := ZFSet.mem_prod.mp hy
    obtain ⟨a, ha, m, hm, rfl⟩ := ZFSet.mem_prod.mp ht
    obtain ⟨x, hx, j, hj, rfl⟩ := ZFSet.mem_prod.mp ha
    have hδ' := isOrdinal_aleph1In.subset_of_mem hδ
    exact ZFSet.pair_mem_prod.mpr ⟨hi, mem_requestsIn.mpr ⟨hs, ⟨hδ' hx, hj⟩, hδ' hm⟩⟩
  · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨k, hk, u, hu, he, -⟩ := hstep i
    refine ⟨v i, he ▸ ZFSet.pair_mem_prod.mpr ⟨hk, hu⟩, ?_⟩
    change Draw _ _ _ _ _ _ _ (apply X (zfNat (i+1)))
    rw [hr, hr]
    exact hstep i
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨i, hi, rfl⟩ := hv w hw n
    refine ⟨_, zfNat_mem_omega i, zfNat_mem_iff.mpr hi, ?_⟩
    change Draw _ _ _ _ _ _ _ (apply X (zfNat (i+1)))
    rw [hr, hr]
    exact hstep i

theorem Guide.paths (h : Guide V d b π) :
    ∃ F ∈ V, ∀ δ ∈ places V d, Follows d b π (beginnings V (aleph1In V)) δ (apply F δ) := by
  have hd := h.sequence
  have hb := h.pairing
  have hi := h.mem
  have hs := beginnings_mem (aleph1In_mem (M := V))
  have hr : Definable2 V (Follows d b π (beginnings V (aleph1In V))) := by
    unfold Follows Draw Guessed LadderDiamond.read DiamondTable.entry DiamondTable.code
    zfdef
  obtain ⟨F, hf, _, ht⟩ := exists_selector_of_definable (places_mem hd)
    (powersetIn_mem (prod_mem omega_mem requestsIn_mem)) hr fun _ he ↦ h.path he
  exact ⟨F, hf, ht⟩

end TopologyByExample.Forcing.VariableLadders
