/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Forest.Order
public import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.FilledTowers.Orbit.Forest.Formula
import TopologyByExample.Forcing.FilledTowers.Orbit.Forest.Thin
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Preservation.PropertyK

/-!
# The countable chain condition for the specialisation stages

A code determines a finite assignment of colours in the joined forest.
Whenever these assignments have compatible extensions, the codes
themselves have a common refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit.Forest

open TransitiveModel

open CoherentTree FSFrame

variable {O C f E R W d p q A : ZFSet.{u}} {V : Set ZFSet.{u}}

/-- The assignment presented by a set of entries. -/
def colours (O C f R d : ZFSet.{u}) : Set ZFSet.{u} :=
  {z | ∃ a ∈ C, ∃ i ∈ O, ∃ n ∈ ZFSet.omega, Assign O C f R d a i n ∧
    z = ZFSet.pair (ZFSet.pair a i) n}

theorem finite_colours (hf : IsInjection (ZFSet.prod O ZFSet.omega) O f)
    (hd : Part C O d) : (colours O C f R d).Finite := by
  let r (z w : ZFSet.{u}) := ∃ g ∈ C, ∃ i ∈ O, ∃ n ∈ ZFSet.omega,
    z = ZFSet.pair g (apply f (ZFSet.pair i n)) ∧
    w = ZFSet.pair (ZFSet.pair (trim O C R i g) i) n
  refine finite_of_relation hd.2 r ?_ ?_
  · rintro _ _ _ _ ⟨g, -, i, hi, n, hn, rfl, rfl⟩ ⟨g', -, j, hj, m, hm, e, rfl⟩
    obtain ⟨rfl, ee⟩ := ZFSet.pair_inj.mp e
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hf.apply_inj
      (ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩) (ZFSet.pair_mem_prod.mpr ⟨hj, hm⟩) ee)
    rfl
  rintro _ ⟨a, -, i, hi, n, hn, ⟨-, g, hg, h, rfl⟩, rfl⟩
  exact ⟨_, h, g, hg, i, hi, n, hn, rfl, rfl⟩

private def Presents (O C f E R p X : ZFSet.{u}) :=
  ∀ a ∈ C, ∀ i ∈ O, ∀ n ∈ ZFSet.omega, Assign O C f R (neg E p) a i n →
    ZFSet.pair (ZFSet.pair a i) n ∈ X

variable [TransitiveModel V]

private theorem presentation (ht : Table O C E) (hf : IsInjection (ZFSet.prod O ZFSet.omega) O f)
    (ho : O ∈ V) (hc : C ∈ V) (hp : p ∈ O) :
    ∃ X ∈ colourConditions V (ZFSet.prod C O) (arcs O C R), Presents O C f E R p X := by
  have hm := prod_mem hc ho
  obtain ⟨X, hx, he⟩ := exists_mem_finSubsetsIn (prod_mem hm omega_mem)
    (finite_colours (R := R) hf (ht.right p hp)) (by
      rintro _ ⟨_, ha, _, hi, _, hn, -, rfl⟩
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hi⟩, hn⟩)
  refine ⟨X, ZFSet.mem_sep.mpr ⟨hx, ?_⟩, fun a ha i hi n hn h ↦
    (he _).mpr ⟨a, ha, i, hi, n, hn, h, rfl⟩⟩
  intro x hx y hy h
  obtain ⟨a, ha, i, hi, n, hn, hs, rfl⟩ := (he x).mp hx
  obtain ⟨b, hb, j, hj, m, _, ht, rfl⟩ := (he y).mp hy
  obtain ⟨_, -, _, -, _, -, h₁, h₂, hd⟩ := mem_colourOrder.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
  exact hs.1 a ha i hi b hb j hj _ hn hs.2 ht.2 (mem_arcs.mp hd).2.2.2.2

private theorem compatible (h : Order V O C f E R W) (ht : Table O C E)
    (hx : ZFSet.prod C O ∈ V) (hd : arcs O C R ∈ V) (hp : p ∈ O) (hq : q ∈ O)
    {X Y : ZFSet.{u}} (hX : Presents O C f E R p X) (hY : Presents O C f E R q Y)
    (hxy : (colourPoset V _ _ hx hd).Compat X Y) :
    ∃ r ∈ O, ZFSet.pair r p ∈ W ∧ ZFSet.pair r q ∈ W := by
  obtain ⟨Z, hz, h₁, h₂⟩ := hxy
  have hn := ((mem_colourConditions hx).mp hz).2.2.2
  refine h.join ht hp hq ?_
  intro a ha i hi b hb j hj n hnm ha' hb'
  have haZ := (colourPoset_le_iff.mp h₁).2.2 (hX a ha i hi n hnm ha')
  have hbZ := (colourPoset_le_iff.mp h₂).2.2 (hY b hb j hj n hnm hb')
  have hai := ZFSet.pair_mem_prod.mpr ⟨ha, hi⟩
  have hbj := ZFSet.pair_mem_prod.mpr ⟨hb, hj⟩
  exact ⟨fun he ↦ hn _ haZ _ hbZ (mem_colourOrder.mpr
    ⟨_, hai, _, hbj, n, hnm, rfl, rfl, mem_arcs.mpr ⟨ha, hi, hb, hj, he⟩⟩),
    fun he ↦ hn _ hbZ _ haZ (mem_colourOrder.mpr
      ⟨_, hbj, _, hai, n, hnm, rfl, rfl, mem_arcs.mpr ⟨hb, hj, ha, hi, he⟩⟩)⟩

/-- The order on codes satisfies the countable chain condition. -/
theorem Order.ccc (h : Order V O C f E R W) (ht : Table O C E)
    (hf : IsInjection (ZFSet.prod O ZFSet.omega) O f) (he : O = aleph1In V)
    (hc : C ∈ V) (hm : f ∈ V) (hE : E ∈ V) (hr : R ∈ V) (P : ForcingPoset V)
    (hp : P.P = O) (hw : P.le = W) : HasCCC V P := by
  subst O W
  by_cases ha : Active V (aleph1In V) C R
  · have ho := aleph1In_mem (M := V)
    have hx := prod_mem hc ho
    have hd := arcs_mem ho hc hr
    have hc' : HasCCC V (colourPoset V _ _ hx hd) := fun A hA h ↦
      (ha.thin ht.blocks hc hr).thinIn (fun _ h ↦ h) A hA h.1 h.2
    refine hc'.of_relation (R := Presents (aleph1In V) C f E R) ?_
      (fun _ h ↦ presentation ht hf ho hc (hp ▸ h)) ?_
    · unfold Definable2 Presents neg pairSnd
      zfparams [ho, hc, hm, hE, hr] using [uniform_assign]
    intro p hp' q hq _ _ _ _ hX hY hh
    obtain ⟨r, hr, h₁, h₂⟩ := compatible h ht hx hd (hp ▸ hp') (hp ▸ hq) hX hY hh
    exact ⟨r, hp ▸ hr, h₁, h₂⟩
  intro A hA h'
  refine isCountableIn_of_finite hA (Set.Subsingleton.finite ?_)
  intro p hp' q hq
  by_contra hn
  have hp₁ := h'.1 hp'
  have hq₁ := h'.1 hq
  exact h'.2 _ hp' _ hq hn ⟨p, hp₁, P.le_refl _ hp₁,
    (h p (hp ▸ hp₁) q (hp ▸ hq₁)).mpr fun he ↦ (ha he).elim⟩

end TopologyByExample.Forcing.MixedTower.Orbit.Forest
