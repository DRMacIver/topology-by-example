/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Order
public import TopologyByExample.Forcing.OrbitTree.Coord

/-!
# The flip read by the first coordinate

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel

variable {M : CTM.{u}} {B : Book M}
  {R D π N z j e C Y A p q i α β g h : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "Γ" => finSubsetsIn M.carrier W
local notation "κ" => aleph2In M.carrier

open OrbitTree

/-- The tree presentation of the initial relation persists over the empty stage. -/
structure First (B : Book M) (R : ZFSet.{u}) : Prop where
  good : B.Good ∅
  eq : ∀ h₀ : ∅ ∈ aleph2In M.carrier, ∀ K, IsGeneric (B.poset (B.index_lt h₀)) K →
    B.rel h₀ K = R

variable (t : Table M.carrier π e C Y A) (l : Layout M.carrier R D π N z j e C Y)
  (f : First B R) {hα : B.Index α} (a : Action (B.poset hα) (aleph1In M.carrier) A)

include f l in
theorem First.equivariant (h₀ : ∅ ∈ κ) (a₀ : Action (B.poset (B.index_lt h₀)) W A) :
    Equivariant B π e C Y A h₀ := by
  intro H hH g hg i hi k hk h
  rw [f.eq h₀ H hH] at h
  rw [f.eq h₀ _ (a₀.generic hg hH), labels_zero]
  exact (l.start.order_iff g hg i hi k hk).mpr h

include t l a in
private theorem coord_forward (hg : g ∈ Γ) (hG : IsGeneric (B.poset hα) G)
    (hi : i ∈ B.coord G ∅) :
    apply (apply π g) i ∈ B.coord (move (B.poset hα) A g G) ∅ := by
  obtain ⟨hi, p, hp, hp'⟩ := Book.mem_coord.mp hi
  have hm := Book.domain_mono B.index_top hα (B.index_subset hα) (hG.subset hp)
  have hd : (∅ : ZFSet.{u}) ∈ dom p := mem_dom.mpr ⟨_, hp'⟩
  have hd' : (∅ : ZFSet.{u}) ∈ dom (apply (apply A g) p) := by rwa [t.support hg hm]
  have h := pair_apply_mem ((mem_fsDomain aleph2In_mem).mp (t.point hg hm)).2.2.1 hd'
  rw [t.value hg hm hd, labels_zero, apply_eq_of_mem
    ((mem_fsDomain aleph2In_mem).mp hm).2.2.1 hp'] at h
  exact Book.mem_coord.mpr ⟨apply_mem_codomain (l.start.func g hg) hi, _,
    (a.back hg (hG.subset hp)).mpr hp, h⟩

include t l f a in
theorem Table.branch_flip (hg : g ∈ Γ) (hG : IsGeneric (B.poset hα) G) (hpos : ∅ ∈ α) :
    branch W D (B.coord (move (B.poset hα) A g G) ∅) = add (branch W D (B.coord G ∅)) g := by
  have hH := a.generic hg hG
  refine l.start.branch_flip hg (coord_generic f.good f.eq hG hpos)
    (coord_generic f.good f.eq hH hpos) fun i hi ↦
      ⟨coord_forward t l a hg hG, fun h ↦ ?_⟩
  have h' := coord_forward t l a hg hH h
  have he : apply (apply π g) (apply (apply π g) i) = i := by
    rw [l.start.mul g hg g hg i hi]
    change apply (apply π (add g g)) i = i
    rw [add_self, l.start.id i hi]
  rwa [he, a.move_mul hg hg, add_self, a.move_empty hG] at h'

include l f in
theorem First.node_mem {ξ : ZFSet.{u}} (hG : IsGeneric (B.poset hα) G)
    (hpos : ∅ ∈ α) (hξ : ξ ∈ W) : node (branch W D (B.coord G ∅)) ξ ∈ N := by
  have h : node (add (branch W D (B.coord G ∅)) ∅) ξ ∈ N :=
    l.start.node_mem (coord_generic f.good f.eq hG hpos) (empty_mem_finSubsetsIn aleph1In_mem) hξ
  rwa [add_empty] at h

end TopologyByExample.Forcing.Orbit
