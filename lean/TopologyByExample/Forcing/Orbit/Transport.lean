/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Translate
public import TopologyByExample.Forcing.Orbit.Stages

/-!
# Reindexing the entire product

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

variable {p : Plan M} {V : Set ZFSet.{u}} [TransitiveModel V] {hα : B.Index α}

local notation "P" => B.poset hα

private theorem inside (g X : ZFSet.{u}) : add (g \ X) g ⊆ X := by
  intro x hx
  simp only [mem_add, ZFSet.mem_sdiff] at hx
  tauto

private theorem regroup (d g X : ZFSet.{u}) :
    add (add d (g \ X)) g = add (add (g \ X) g) d := by
  rw [add_assoc, add_comm d]

/-- The change at a later coordinate is the part outside its prescribed set.
The remaining part has no effect on the individual factor. -/
theorem orders_move (s : First B p.R) (a : Action P W p.A) (hpos : ∅ ∈ α)
    (hv : M.carrier ⊆ V) (hw : aleph1In V = W) (hg : g ∈ Γ)
    (hG : IsGeneric P G) (hm : genericSet P G ∈ V) (d) (hd : d ∈ Γ) :
    apply (p.orders V α (genericSet P (move P p.A g G))) (add d (g \ apply p.C α)) =
      apply (p.orders V α (genericSet P G)) d := by
  have hdg := add_fin aleph1In_mem hd (off_mem hg (apply p.C α))
  have hi := add_fin aleph1In_mem (off_mem hg (apply p.C α)) hg
  have hm' : genericSet P (move P p.A d G) ∈ V := by
    rw [a.set_eq hd hG]
    exact translate_mem (hv (B.poset hα).P_mem) (hv p.table.mem)
      (hv (mem_of_mem_finSubsetsIn aleph1In_mem hd)) hm
  rw [at_orders a hv hw hdg (a.generic hg hG), at_orders a hv hw hd hG,
    a.move_mul hdg hg, regroup, ← a.move_mul hi hd]
  exact selected_move s a hpos hv hw hi (inside _ _) (a.generic hd hG) hm'

theorem At.product {hα : α ∈ κ} (r : p.At B hα) (hn : α ≠ ∅)
    (hG : IsGeneric (B.poset (B.index_lt hα)) G) :
    B.rel hα G = OrbitProduct.order W Γ p.e
      (p.orders (M.extend _ hG).carrier α (genericSet (B.poset (B.index_lt hα)) G)) := by
  rw [r.later hn hG, flips_eq (show M.carrier ⊆ (M.extend _ hG).carrier from B.subset_ext _ hG)
    (B.aleph1_stage _ hG), B.aleph1_stage _ hG]

theorem At.equivariant {hα : α ∈ κ} (r : p.At B hα) (s : First B p.R)
    (a : Action (B.poset (B.index_lt hα)) W p.A) (hY : α ∉ dom p.Y) :
    Equivariant B p.π p.e p.C p.Y p.A hα := by
  by_cases hn : α = ∅
  · subst α
    exact s.equivariant p.layout _ a
  have hpos := empty_mem_of_isOrdinal (isOrdinal_aleph2In.mem hα) hn
  intro G hG g hg i hi y hy h
  have ht := r.product hn (a.generic hg hG)
  simp only [a.extension_eq hg hG] at ht
  rw [r.product hn hG] at h
  rw [ht, labels_later hn hY]
  exact (p.layout.codes.order_iff (off_mem hg _) hi hy
    (orders_move (V := (M.extend _ hG).carrier) s a hpos (B.subset_ext _ hG)
      (B.aleph1_stage _ hG) hg hG
      (genericSet_mem_genericExtension _ hG.toIsFilter))).mpr h

end Plan

end TopologyByExample.Forcing.Orbit
