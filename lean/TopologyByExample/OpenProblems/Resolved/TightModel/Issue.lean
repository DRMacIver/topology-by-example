/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Rows
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Reflect

/-!
# Issuing a promise and excluding dense sets of bad rows

We use the anchored form of the promise construction in CccIncidence.Bad.
The dense set may now be in the product with the tree. The proof
applies to every cone, including a smaller cone selected after
the list of bad rows was formed.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Table

variable (D : Table V) {p q t a b z f u x y d g v r i : ZFSet.{u}}

/-- Add an arbitrary legal list dense above b as a new promise. -/
theorem issue (hp : p ∈ D.forcing.poset.P) (hb : b ∈ D.T)
    (hu : u ∈ D.U) (hf : f ∈ D.families) (hl : D.toScheme.Legal u f) (hc : D.Full b f) :
    D.forcing.poset.Le (insert (D.ticket b u f (p ∩ D.X)) p) p := by
  obtain ⟨hv, hs, hct, ht⟩ := D.forcing.mem_conds.mp hp
  let a := p ∩ D.X
  let t := D.ticket b u f a
  have ha : a ∈ D.toScheme.sets := D.toScheme.mem_sets.mpr
    ⟨inter_mem hv D.points, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩
  have he : t ∈ D.universeOf := ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr
    ⟨by simp, ZFSet.pair_mem_prod.mpr ⟨by simp, ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hb, hu⟩, hf⟩, ha⟩⟩⟩))
  have hm := trans D.universeOf_mem he
  have hsub : ∀ x ∈ insert t p, x ∈ D.X → x ∈ p := by
    intro x hx hx'
    rcases ZFSet.mem_insert_iff.mp hx with rfl | h
    · exact (D.ticket_not_point hx').elim
    exact h
  refine D.forcing.le_iff.mpr ⟨D.forcing.mem_conds.mpr ⟨insert_mem hm hv, ?_,
    isCountableIn_insert hm hv hct, ?_⟩, hp, fun _ h ↦ ZFSet.mem_insert_of_mem _ h⟩
  · intro x hx
    rcases ZFSet.mem_insert_iff.mp hx with rfl | h
    · exact he
    exact hs h
  intro x hx
  rcases ZFSet.mem_insert_iff.mp hx with rfl | h
  · exact D.issued.mpr ⟨hb, hu, hf, ha, hl, D.restrict (D.at_start hc p) hsub⟩
  rcases show D.Admit x p from ht x h with
    ⟨hx', hsmall⟩ | ⟨w, hw, v, h₁, g, h₂, c, h₃, he', hl', h₄⟩
  · exact Or.inl ⟨hx', D.mono (insert_mem hm hv) hv hsub hx hx' hsmall⟩
  exact Or.inr ⟨w, hw, v, h₁, g, h₂, c, h₃, he', hl', D.restrict h₄ hsub⟩

variable {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A request dense in the product and preserved by lengthening the tree component. -/
structure Request (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- The request is internal. -/
  formula : Definable2 V R
  /-- A longer reading node is permitted. -/
  up : ∀ x ∈ D.T, ∀ y ∈ D.T, x ⊆ y → ∀ q ∈ D.forcing.poset.P, R x q → R y q
  /-- The product density clause. -/
  dense : ∀ p ∈ D.forcing.poset.P, ∀ x ∈ D.T,
    ∃ q, D.forcing.poset.Le q p ∧ ∃ y ∈ D.T, x ⊆ y ∧ R y q

/-- A solution of the request read at d which obeys a row. -/
def Good (R : ZFSet.{u} → ZFSet.{u} → Prop) (p d z : ZFSet.{u}) : Prop :=
  ∃ q ∈ D.forcing.poset.P, p ⊆ q ∧ Avoid p q z ∧ R d q

/-- All bad rows on one pattern. -/
def bad (R : ZFSet.{u} → ZFSet.{u} → Prop) (u p : ZFSet.{u}) :=
  ZFSet.sep (fun r ↦ ZFSet.pair u r ∈ D.rules ∧ ∃ d ∈ D.T, ∃ z ∈ D.toScheme.sets,
    r = ZFSet.pair d z ∧ ¬ D.Good R p d z) D.testsAt

/-- The list of bad rows is internal. -/
theorem bad_mem (hr : D.Request R) (hu : u ∈ D.U) (hp : p ∈ D.forcing.poset.P) :
    D.bad R u p ∈ D.families := by
  have hu' := trans D.supports hu
  have hp' := trans D.forcing.poset.P_mem hp
  have ht := D.tree
  have hm := D.forcing.poset.P_mem
  have hl := D.tests
  have hs := D.toScheme.sets_mem
  refine (mem_powersetIn D.testsAt_mem).mpr ⟨sep_mem_of_definable ?_ D.testsAt_mem,
    ZFSet.sep_subset⟩
  unfold Good Avoid
  zfdef [hr.formula]

/-- The bad rows cannot be dense on any cone. -/
theorem nowhere (hr : D.Request R) (hu : u ∈ D.U) (hp : p ∈ D.forcing.poset.P)
    (hb : b ∈ D.T) : ¬ D.Full b (D.bad R u p) := by
  intro hbad
  have hi := D.issue hp hb hu (D.bad_mem hr hu hp) (fun _ h ↦ (ZFSet.mem_sep.mp h).2.1) hbad
  obtain ⟨q, hq, y, hy, hby, hyq⟩ := hr.dense _ hi.mem_left b hb
  have ht := (D.forcing.le_iff.mp hq).2.2 (ZFSet.mem_insert _ _)
  have live := (D.issued.mp ((D.forcing.mem_conds.mp hq.mem_left).2.2.2 _ ht)).2.2.2.2.2
  obtain ⟨d, hd, hyd, z, -, hz, ha⟩ := live y hy hby
  obtain ⟨-, -, d', -, z', -, he, hn⟩ := ZFSet.mem_sep.mp hz
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact hn ⟨q, hq.mem_left, (D.forcing.le_iff.mp (hq.trans hi)).2.2,
    fun x hx hxz ↦ (ZFSet.mem_inter.mp (ha x hx hxz)).1, hr.up y hy d hd hyd q hq.mem_left hyq⟩

end Table

end TopologyByExample.Forcing.TreePromises
