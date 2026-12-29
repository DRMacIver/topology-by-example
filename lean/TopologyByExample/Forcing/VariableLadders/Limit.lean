/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Cover
public import TopologyByExample.Forcing.VariableLadders.Support

/-!
# Unions at a limit height

Every ladder strictly below the height has already been covered on
each occupied strip. A ladder above the height sees only finitely many
values. Only the ladder at the height itself needs separate treatment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Edges.{u}}
variable {B b c U p q e d : ZFSet.{u}}

/-- The second coordinates in the condition are all below d. -/
def Below (p d : ZFSet.{u}) : Prop := ∀ c y v, mark c y v ∈ p → y ∈ d

theorem sub_join (h : p ∈ U) : p ⊆ ZFSet.sUnion U :=
  fun _ hx ↦ ZFSet.mem_sUnion.mpr ⟨p, h, hx⟩

namespace Edges

/-- A countable directed family of legal conditions. -/
structure Family (D : Edges.{u}) (V : Set ZFSet.{u}) [TransitiveModel V] (B b U : ZFSet.{u}) :
    Prop where
  /-- The family belongs to the model. -/
  mem : U ∈ V
  /-- The family is countable there. -/
  cnt : IsCountableIn V U
  /-- All members are legal. -/
  each : ∀ p ∈ U, D.Legal V B b p
  /-- Any two have a common strengthening in the family. -/
  directed : ∀ p ∈ U, ∀ q ∈ U, ∃ r ∈ U, p ⊆ r ∧ q ⊆ r

theorem Family.function (h : D.Family V B b U) : IsFunction (ZFSet.sUnion U) := by
  refine ⟨fun z hz ↦ ?_, fun x y v hy hv ↦ ?_⟩
  · obtain ⟨p, hp, hx⟩ := ZFSet.mem_sUnion.mp hz
    exact (h.each _ hp).fn.1 z hx
  · obtain ⟨p, hp, hy'⟩ := ZFSet.mem_sUnion.mp hy
    obtain ⟨q, hq, hv'⟩ := ZFSet.mem_sUnion.mp hv
    obtain ⟨r, hr, hs, ht⟩ := h.directed _ hp _ hq
    exact (h.each _ hr).fn.2 x y v (hs hy') (ht hv')

theorem Legal.filled_obeys (hp : D.Legal V B b p) (h : D.Valid V)
    (he : e ∈ D.E) (hs : p ⊆ q) (hf : IsFunction q) (hc : Filled p c e) :
    D.Obeys B q c e := by
  obtain ⟨k, hk, ho⟩ := hp.obeys_all c he
  refine ⟨_, hk, fun i hi hki v hv hx ↦ ?_⟩
  obtain ⟨w, hw, hw'⟩ := hc _ (h.tip_lt he hi)
  rw [hf.2 _ _ _ hx (hs hw')]
  exact (ho _ hi hki _ hw hw').imp_right fun hg ↦ hg.mono hs

theorem Family.join (h : D.Family V B b U) (hv : D.Valid V) (hd : d ∈ aleph1In V)
    (hb : ∀ p ∈ U, Below p d)
    (hf : ∀ c ∈ strips (ZFSet.sUnion U), ∀ e ∈ d, ∃ p ∈ U, Filled p c e)
    (ht : d ∈ D.E → ∀ c ∈ strips (ZFSet.sUnion U), D.Obeys B (ZFSet.sUnion U) c d) :
    D.Legal V B b (ZFSet.sUnion U) := by
  refine ⟨sUnion_mem h.mem, ?_,
    isCountableIn_sUnion_of_isCountableIn h.mem h.cnt (fun _ hp ↦ (h.each _ hp).count),
    h.function, fun c _ e he ↦ ?_⟩
  · intro x hx
    obtain ⟨p, hp, hx'⟩ := ZFSet.mem_sUnion.mp hx
    exact (h.each _ hp).sub hx'
  · by_cases hc : c ∈ strips (ZFSet.sUnion U)
    · rcases (isOrdinal_aleph1In.mem (hv.sub he)).mem_trichotomous
          (isOrdinal_aleph1In.mem hd) with hlt | rfl | hgt
      · obtain ⟨p, hp, hf'⟩ := hf c hc e hlt
        exact (h.each _ hp).filled_obeys hv he (sub_join hp) h.function hf'
      · exact ht he c hc
      · apply eventually_nat.mpr
        filter_upwards [hv.cofinal he hgt] with i hi v _ hx
        obtain ⟨p, hp, hx'⟩ := ZFSet.mem_sUnion.mp hx
        exact (ZFSet.mem_asymm hi (hb _ hp _ _ _ hx')).elim
    · exact ⟨_, zfNat_mem_omega 0, fun _ _ _ _ _ hm ↦
        (hc (mem_strips.mpr ⟨_, _, hm⟩)).elim⟩

end Edges

end TopologyByExample.Forcing.VariableLadders
