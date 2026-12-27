/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Markers
public import TopologyByExample.Theorems.Approachability.Listed

/-!
# Querying a coded graph at an ordinal marker

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Record Expr CantorColouring

open Forcing ZFFormula

variable {L : Type} [LinearOrder L] [WellFoundedLT L] {f : Table L} {m a g d : L}

theorem pair_in_transitive {M : Set ZFSet.{0}} (hM : IsTransitiveClass M)
    {ρ : ℕ → ZFSet.{0}} (h : ρ 2 ∈ M) :
    Realize M (.bex 2 (.isPair 1 2 0)) ρ ↔ ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2 := by
  rw [realize_bex_of_transitive hM h]
  constructor
  · rintro ⟨p, hp, hr⟩
    have he : p = ZFSet.pair (ρ 0) (ρ 1) :=
      (realize_isPair hM (ρ := envCons p ρ) (p := 0) (hM h hp)).mp hr
    exact he ▸ hp
  · intro hp
    exact ⟨_, hp, (realize_isPair hM (ρ := envCons _ ρ) (p := 0) (hM h hp)).mpr rfl⟩

theorem Complete.graph_query (hf : Complete f) {z : Record L}
    (hz : (f z).value ∈ lStage (number g)) :
    ∃ q : Query, ∀ x y, q.eval (prior f g) [x, y, z] ↔
      (∃ b, y = mark b) ∧ ZFSet.pair (f x).value (f y).value ∈ (f z).value := by
  let A := Record L × Record L
  let a (_ : A) := g
  let x (i : A) := i.1
  let y (i : A) := i.2
  let c (_ : A) := z
  let v := [x, y, c]
  let ρ : ℕ → A → Record L
    | 0 => x
    | 1 => y
    | _ => c
  have hr : ∀ n, ρ n ∈ v := by
    rintro (_ | _ | n) <;> simp [ρ, v]
  have hm := read_marker (f := f) (a := a) (x := y) (v := v) (by simp [v])
  have ht : IsTransitiveClass {w | w ∈ lStage (number g)} :=
    fun _ _ hu hw ↦ isTransitive_lStage _ _ hu hw
  obtain ⟨q, hq⟩ := hm.and (read_realize hf (.bex 2 (.isPair 1 2 0)) hr)
  exact ⟨q, fun u w ↦ (hq (u, w)).trans (and_congr_right fun _ ↦
    pair_in_transitive ht (ρ := environment f ρ (u, w)) hz)⟩

end TopologyByExample.Approachability
