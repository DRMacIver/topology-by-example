/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Book
public import TopologyByExample.Forcing.MixedIteration.Rule

/-!
# Reading the translated requests

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {α β g h ξ : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "Γ" => finSubsetsIn M.carrier W
local notation "κ" => aleph2In M.carrier

namespace Plan

/-- Values of the fixed name on every translate. -/
abbrev answers (p : Plan M) (V : Set ZFSet.{u}) [TransitiveModel V] (α H : ZFSet.{u}) :
    ZFSet.{u} :=
  readings V (fsDomain M.carrier α) p.A (apply p.F α) H

/-- The common parameter used to choose an order over the orbit extension. -/
abbrev parameter (p : Plan M) (V : Set ZFSet.{u}) [TransitiveModel V] (α H : ZFSet.{u}) :
    ZFSet.{u} :=
  request V (fsDomain M.carrier α) p.A (apply p.C α) (apply p.F α)
    p.D p.z p.j (apply p.k α) H

/-- The order before reindexing. -/
abbrev selected (p : Plan M) (V : Set ZFSet.{u}) [TransitiveModel V] (α H : ZFSet.{u}) :
    ZFSet.{u} :=
  factor V (fsDomain M.carrier α) p.A (apply p.C α) (apply p.F α)
    p.D p.z p.j (apply p.k α) p.L H

variable {p : Plan M} {V : Set ZFSet.{u}} [TransitiveModel V] {hα : B.Index α}

local notation "P" => B.poset hα

theorem flips_eq (hv : M.carrier ⊆ V) (hw : aleph1In V = W) :
    finSubsetsIn V (aleph1In V) = Γ := by
  rw [hw, finSubsetsIn_eq_of_subset hv aleph1In_mem]

theorem answer (a : Action P W p.A) (hv : M.carrier ⊆ V) (hw : aleph1In V = W)
    (hg : g ∈ Γ) (hG : IsGeneric P G) (hm : genericSet P G ∈ V) :
    apply (p.answers V α (genericSet P G)) g = B.listed hα (apply p.F α) (move P p.A g G) := by
  have h := reading (hv (fsDomain_mem (B.index_mem hα))) (hv p.table.mem)
    (hv (apply_mem p.lists.mem (B.index_mem hα))) hm ((flips_eq hv hw).symm ▸ hg)
  rw [h, Book.listed, a.set_eq hg hG]
  unfold fsEvalRel
  rw [hw]
  rfl

theorem answer_mul (a : Action P W p.A) (hv : M.carrier ⊆ V) (hw : aleph1In V = W)
    (hg : g ∈ Γ) (hh : h ∈ Γ) (hG : IsGeneric P G) (hm : genericSet P G ∈ V) :
    apply (p.answers V α (genericSet P (move P p.A h G))) g =
      apply (p.answers V α (genericSet P G)) (add g h) := by
  have hm' : genericSet P (move P p.A h G) ∈ V := by
    rw [a.set_eq hh hG]
    exact translate_mem (hv (B.poset hα).P_mem) (hv p.table.mem)
      (hv (mem_of_mem_finSubsetsIn aleph1In_mem hh)) hm
  rw [answer a hv hw hg (a.generic hh hG) hm',
    answer a hv hw (add_fin aleph1In_mem hg hh) hG hm, a.move_mul hg hh]

theorem at_orders (a : Action P W p.A) (hv : M.carrier ⊆ V) (hw : aleph1In V = W)
    (hg : g ∈ Γ) (hG : IsGeneric P G) :
    apply (p.orders V α (genericSet P G)) g =
      p.selected V α (genericSet P (move P p.A g G)) := by
  unfold orders selected
  rw [at_factors (g := g) ((flips_eq hv hw).symm ▸ hg), a.set_eq hg hG]
  rfl

end Plan

end TopologyByExample.Forcing.Orbit
