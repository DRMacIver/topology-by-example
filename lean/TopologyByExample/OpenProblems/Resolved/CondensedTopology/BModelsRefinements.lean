/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BModelsPath

/-!
# Coding refinements in the model

For each cylinder and each dense open requirement, store a dense set below
the associated condition and a choice of a refined cylinder for every
member of that set. This allows a family closed under function evaluation
to recover the corresponding refinements.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.UniversalBaire

open TransitiveModel


variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {L A G f D O U T : ZFSet.{u}}

/-- The index of a cylinder and a dense open requirement. -/
abbrev request (x n j : ZFSet.{u}) := ZFSet.pair x (ZFSet.pair n j)

/-- Two tables recording dense sets and the refinements they offer. -/
structure Refinements (Q : ForcingPoset V) (G D U T : ZFSet.{u}) : Prop where
  sets : U ∈ V
  choices : T ∈ V
  dense : ∀ x ∈ inputs Q, ∀ n ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
    Q.IsDenseBelow (position G x n) (apply U (request x n j))
  step : ∀ x ∈ inputs Q, ∀ n ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ∀ q ∈ apply U (request x n j),
    ∃ y ∈ inputs Q, ∃ m ∈ ZFSet.omega, apply T (ZFSet.pair (request x n j) q) = ZFSet.pair y m ∧
      n ∈ m ∧ Same n x y ∧ Q.Le q (position G y m) ∧ Inside (inputs Q) (apply D j) y m

private def Refines (Q : ForcingPoset V) (G D a q b : ZFSet.{u}) : Prop :=
  ∃ x ∈ inputs Q, ∃ n ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega, a = request x n j ∧
    ∃ y ∈ inputs Q, ∃ m ∈ ZFSet.omega, b = ZFSet.pair y m ∧
      n ∈ m ∧ Same n x y ∧ Q.Le q (position G y m) ∧ Inside (inputs Q) (apply D j) y m

/-- Every approximation supplies internal tables for all dense open requirements. -/
theorem Advice.refinements (h : Advice Q L A G f O D) : ∃ U T, Refinements Q G D U T := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hx := inputs_mem Q
  have hp := Q.P_mem
  have hg := ((mem_funsIn hx hx).mp h.paths).1
  have hd := ((mem_funsIn hw (powersetIn_mem hx)).mp h.tests).1
  have hr : Definable3 V (Refines Q G D) := by
    unfold Refines Inside Same position request
    zfdef [definable_le Q]
  let I := ZFSet.prod (inputs Q) (ZFSet.prod ZFSet.omega ZFSet.omega)
  let B := ZFSet.prod (inputs Q) ZFSet.omega
  have hi : I ∈ V := prod_mem hx (prod_mem hw hw)
  have hb : B ∈ V := prod_mem hx hw
  let R a q := ∃ b ∈ B, Refines Q G D a q b
  have hR : Definable2 V R := by unfold R; zfdef [hr]
  let SetSpec (a E : ZFSet.{u}) := ∀ q ∈ Q.P, q ∈ E ↔ R a q
  have hS : Definable2 V SetSpec := by unfold SetSpec; zfdef [hR]
  obtain ⟨U, hu, huf, hset⟩ := exists_selector_of_definable hi (powersetIn_mem hp) hS
    (fun a ha ↦ by
      have hav := trans hi ha
      have hE : ZFSet.sep (R a) Q.P ∈ V := sep_mem_of_definable (by zfdef [hR]) hp
      refine ⟨_, (mem_powersetIn hp).mpr ⟨hE, ZFSet.sep_subset⟩, fun q hq ↦ ?_⟩
      exact ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hq, h⟩⟩)
  let Spec z b := ∀ a ∈ I, ∀ q ∈ Q.P, z = ZFSet.pair a q → R a q → Refines Q G D a q b
  have hs : Definable2 V Spec := by unfold Spec; zfdef [hR, hr]
  obtain ⟨T, ht, -, hsel⟩ := exists_selector_of_definable (prod_mem hi hp) hb hs
    (fun z hz ↦ by
      obtain ⟨a, ha, q, hq, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨b, hb, h⟩ : ∃ b ∈ B, R a q → Refines Q G D a q b := by
        by_cases h : R a q
        · obtain ⟨b, hb, h⟩ := h
          exact ⟨b, hb, fun _ ↦ h⟩
        obtain ⟨x, hx, -, -, -⟩ := ZFSet.mem_prod.mp ha
        exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.omega_zero⟩, fun r ↦ (h r).elim⟩
      refine ⟨b, hb, fun _ _ _ _ he ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h)
  have hreq {x n j} (h1 : x ∈ inputs Q) (h2 : n ∈ ZFSet.omega) (h3 : j ∈ ZFSet.omega) :
      request x n j ∈ I := ZFSet.pair_mem_prod.mpr ⟨h1, ZFSet.pair_mem_prod.mpr ⟨h2, h3⟩⟩
  refine ⟨U, T, hu, ht, ?_, ?_⟩
  · intro x h1 n h2 j h3 p _ hle
    obtain ⟨ho, hd⟩ := h.approx.2.1 j h3
    obtain ⟨y, hy, m, hm, hnm, hs, hl, ht⟩ := h.refine_open h1 h2 hle ho hd
    exact ⟨_, (hset _ (hreq h1 h2 h3) _ hl.mem_left).mpr
      ⟨_, ZFSet.pair_mem_prod.mpr ⟨hy, hm⟩, x, h1, n, h2, j, h3, rfl,
        y, hy, m, hm, rfl, hnm, hs, .refl hl.mem_left, ht⟩, hl⟩
  intro x h1 n h2 j h3 q hq
  have ha := hreq h1 h2 h3
  have hqp := ((mem_powersetIn hp).mp (apply_mem_codomain huf ha)).2 hq
  obtain ⟨x', -, n', -, j', -, e, hh⟩ := hsel _ (ZFSet.pair_mem_prod.mpr ⟨ha, hqp⟩)
    _ ha q hqp rfl ((hset _ ha q hqp).mp hq)
  obtain ⟨rfl, e'⟩ := ZFSet.pair_inj.mp e
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e'
  exact hh

end TopologyByExample.Forcing.UniversalBaire
