/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.PureBridges
public import TopologyByExample.Forcing.Definability.PurePairs
public import TopologyByExample.Forcing.Model.Mostowski

/-!
# The Mostowski collapse in a model

The Mostowski collapse of a set of a transitive model, as a function which is an element of the
model.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The Mostowski collapse function on `H` as an internal `ZFSet` graph via `wfRecGraph`. -/
def mostowskiCollapseGraph (H : ZFSet.{u}) : ZFSet.{u} :=
  wfRecGraph (fun _ r => ran (restrict r H)) H

theorem wfRec_collapseStep_eq (H x : ZFSet.{u}) :
    wfRec (fun _ r => ran (restrict r H)) x = mostowskiCollapse { z : ZFSet.{u} | z ∈ H } x := by
  refine ZFSet.mem_wf.induction (C := fun x =>
      wfRec (fun _ r => ran (restrict r H)) x = mostowskiCollapse { z : ZFSet.{u} | z ∈ H } x)
    x fun x ih => ?_
  rw [wfRec_eq]
  ext z
  rw [mem_mostowskiCollapse]
  simp only [mem_ran, mem_restrict, mem_wfRecGraph, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨y, ⟨y', hy'x, hp⟩, _, hyH, _, hp2⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    exact ⟨y, hyH, hy'x, (ih y hy'x).symm⟩
  · rintro ⟨y, hyH, hyx, rfl⟩
    exact ⟨y, ⟨y, hyx, congrArg (ZFSet.pair y) (ih y hyx).symm⟩, y, hyH,
      mostowskiCollapse { z : ZFSet.{u} | z ∈ H } y, rfl⟩

theorem mostowskiCollapseGraph_mem {H : ZFSet.{u}} (hHM : H ∈ M) :
    mostowskiCollapseGraph H ∈ M := by
  have hStepM : ∀ x ∈ M, ∀ r ∈ M, ran (restrict r H) ∈ M :=
    fun _ _ _ hr => ran_mem (restrict_mem hr hHM)
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=x, 1=r, 2=y, 3=H`
      (∀ v ∈ ρ 2, ∃ u ∈ ρ 3, ZFSet.pair u v ∈ ρ 1) ∧
      (∀ v ∈ ran (ρ 1), ∀ u ∈ ρ 3, ZFSet.pair u v ∈ ρ 1 → v ∈ ρ 2)) :=
    (PureDelta0.ball 2 (PureDelta0.bex 4 (PureDelta0.pair_mem 0 1 3))).and
      (PureDelta0.ball_ran 1 (PureDelta0.ball 4
        ((PureDelta0.pair_mem 0 1 3).imp (PureDelta0.mem 1 4))))
  have hD3 := hRaw.toDefinable3 (M := M) [H] (fun z hz => by
    simp only [List.mem_singleton] at hz; exact hz ▸ hHM)
  have hDef : Definable3 M (fun _ r y => y = ran (restrict r H)) :=
    hD3.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      constructor
      · rintro ⟨h1, h2⟩; ext v
        rw [mem_ran]
        constructor
        · intro hv; obtain ⟨u, huH, huv⟩ := h1 v hv
          exact ⟨u, mem_restrict.mpr ⟨huv, u, huH, v, rfl⟩⟩
        · rintro ⟨u, hu⟩
          obtain ⟨huv, u', hu'H, v', hp⟩ := mem_restrict.mp hu
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          exact h2 v (mem_ran.mpr ⟨u, huv⟩) u hu'H huv
      · intro h; rw [h]
        refine ⟨fun v hv => ?_, fun v _ u huH huv => ?_⟩
        · obtain ⟨u, hu⟩ := mem_ran.mp hv
          obtain ⟨huv, u', hu'H, v', hp⟩ := mem_restrict.mp hu
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          exact ⟨u, hu'H, huv⟩
        · exact mem_ran.mpr ⟨u, mem_restrict.mpr ⟨huv, u, huH, v, rfl⟩⟩
  exact wfRecGraph_mem hStepM hDef hHM

end TopologyByExample.Forcing
