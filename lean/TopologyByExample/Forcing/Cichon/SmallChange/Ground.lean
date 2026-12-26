/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.SmallChange.Unique
public import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Ground covers for sets of old objects

Given an injection into A in a generic extension, a condition in the
generic and an element of A suffice to identify each point uniquely
in the ground decision relation. This yields a cover of ground size
at most the size of the forcing times the size of A.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.SmallChange

open ZFSet

/-- A condition and an index that decide an entry of a graph. -/
def Decides (P Z A E x w : ZFSet.{u}) : Prop :=
  ∃ p ∈ P, ∃ i ∈ A, w = pair p i ∧
    ∃ z ∈ prod Z A, z = pair x i ∧ pair p z ∈ E

theorem decides_definable {M : Set ZFSet.{u}} [TransitiveModel M] {P Z A E : ZFSet.{u}}
    (hp : P ∈ M) (hz : Z ∈ M) (ha : A ∈ M) (he : E ∈ M) :
    Definable2 M (Decides P Z A E) := by
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  exact (Delta0Pred.bex_const ht hp (Delta0Pred.bex_const ht ha
    ((Delta0Pred.isPair ht hn 1 0 3).and
      (Delta0Pred.bex_const ht (TransitiveModel.prod_mem hz ha)
        ((Delta0Pred.isPair ht hn 3 1 0).and
          (Delta0Pred.pair_mem_const ht hn he 2 0)))))).toDefinable

theorem ground_cover (M : CTM.{u}) {Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
    (hg : IsGeneric Q G) {D Z A : ZFSet.{u}} (hz : Z ∈ M.carrier) (ha : A ∈ M.carrier)
    (hs : D ⊆ Z) (hi : HasInjectionIn (M.extend Q hg).carrier D A) :
    ∃ C ∈ M.carrier, D ⊆ C ∧ C ⊆ Z ∧ HasInjectionIn M.carrier C (prod Q.P A) := by
  obtain ⟨g, hgn, hf, hu⟩ := hi
  obtain ⟨E, he, _, hr⟩ := exists_decisions M Q hg hgn (TransitiveModel.prod_mem hz ha)
  have hp := Q.P_mem
  refine unique_cover hz (TransitiveModel.prod_mem hp ha) (decides_definable hp hz ha he)
    hs (fun x hx => ?_)
  obtain ⟨i, hxi, _⟩ := hf.2 x hx
  have hi := (pair_mem_prod.mp (hf.1 hxi)).2
  have hz' := pair_mem_prod.mpr ⟨hs hx, hi⟩
  obtain ⟨p, hpg, hh⟩ := (hr _ hz').mp hxi
  have hpp := hg.subset hpg
  refine ⟨_, pair_mem_prod.mpr ⟨hpp, hi⟩, ⟨p, hpp, i, hi, rfl, _, hz', rfl, hh⟩, ?_⟩
  rintro y _ ⟨q, _, j, _, hw, z, hz, rfl, hm⟩
  obtain ⟨rfl, rfl⟩ := pair_inj.mp hw
  have hyj := (hr _ hz).mpr ⟨_, hpg, hm⟩
  exact hu y (pair_mem_prod.mp (hf.1 hyj)).1 x hx _ hi hyj hxi

end TopologyByExample.Forcing.Reflection.SmallChange
