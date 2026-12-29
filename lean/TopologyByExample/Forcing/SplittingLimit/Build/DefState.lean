/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.DefFrame

/-!
# Definability of state and extension

We test the fields read directly from a state code. Agreement of each pair
of states is then a definable ternary relation, with the bound as its first
argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]

theorem definable_working :
    Definable2 V fun a S ↦ Working V a (treeOf S) (requestsOf S) (rowsOf S) := by
  let P := fun a S ↦ Frame V a (treeOf S) ∧ IsCountableIn V (requestsOf S) ∧
    (∀ q ∈ requestsOf S, Valid V a (treeOf S) q) ∧
    Active V a (apply (treeOf S) a) (rowsOf S) ∧ (∀ r ∈ rowsOf S, Encoded r) ∧
    Engaged (apply (treeOf S) a) (rowsOf S) ∧
    Served (apply (treeOf S) a) (rowsOf S) (requestsOf S)
  have hd : Definable2 V P := by
    unfold P treeOf requestsOf rowsOf Encoded Engaged
    zfdef [definable_frame, definable1_isCountableIn, valid_definable,
      definable_active, served_definable]
  refine DefinablePred.of_iff hd fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨hf, hc, hv, ha, hr, he, hs⟩
    exact ⟨hf, pin_mem (hρ 1), hc, hv, ha, hr, he, hs⟩
  exact fun h ↦ ⟨h.frame, h.qc, h.valid, h.act, h.encoded, h.engaged, h.served⟩

theorem definable_register :
    Definable2 V fun a S ↦ Register V a (treeOf S) (requestsOf S) (registry S) := by
  let P := fun a S ↦ (∀ j ∈ registry S, Plate V a (treeOf S) (requestsOf S) j) ∧
    ∀ i ∈ registry S, ∀ j ∈ registry S, fst i = fst j → i = j
  have hd : Definable2 V P := by
    unfold P Plate fixed treeOf requestsOf registry
    zfdef
  refine DefinablePred.of_iff hd fun ρ hρ ↦ ?_
  exact ⟨fun h ↦ ⟨high_mem (hρ 1), h.1, h.2⟩, fun h ↦ ⟨h.plate, h.unique⟩⟩

theorem definable_state : Definable2 V (State V) := by
  have hd : Definable2 V fun _ S ↦ S = pack (treeOf S) (registry S)
      (requestsOf S) (rowsOf S) := by
    unfold treeOf registry requestsOf rowsOf
    zfdef
  refine (DefinablePred.and hd (DefinablePred.and definable_working
    definable_register)).of_iff fun _ _ ↦ ?_
  exact ⟨fun h ↦ ⟨h.1, h.2.1, h.2.2⟩, fun h ↦ ⟨h.code, h.work, h.reg⟩⟩

theorem definable_continues : Definable3 V Continues := by
  let P := fun (a S T : ZFSet.{u}) ↦
    (∀ b ∈ insert a a, apply (treeOf T) b = apply (treeOf S) b) ∧
    registry S ⊆ registry T ∧ (∀ j ∈ registry T, fst j ∈ a → j ∈ registry S) ∧
    requestsOf S ⊆ requestsOf T ∧ rowsOf S ⊆ rowsOf T
  have hd : Definable3 V P := by
    unfold P treeOf registry requestsOf rowsOf
    zfdef
  refine DefinablePred.of_iff hd fun _ _ ↦ ?_
  constructor
  · rintro ⟨hs, ho, hp, hq, hr⟩
    exact ⟨⟨hs, ho, hp⟩, hq, hr⟩
  exact fun h ↦ ⟨h.agree.same, h.agree.old, h.agree.prior, h.requests, h.rows⟩

end TopologyByExample.Forcing.SplittingLimit.Build
