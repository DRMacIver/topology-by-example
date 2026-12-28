/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.OldClub
import all TopologyByExample.Forcing.Constructible.DiamondStat

/-!
# Ground stationary sets inside new stationary sets

For each condition whose fibre is nonstationary choose a ground club
avoiding it. A single ground club refines all the clubs so chosen.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.HighDiamond

open TransitiveModel MillerReflect

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ μ P : ZFSet.{u}}

private theorem avoids (hk : κ ∈ V) (hr : IsRegularUncountableIn V κ)
    (h1 : aleph1In V ∈ κ) (hp : P ∈ V) (hm : μ ∈ κ) (hs : HasInjectionIn V P μ)
    {R : ZFSet.{u}} (hR : R ∈ V) :
    ∃ D ∈ V, IsClubInAt κ D ∧ ∀ p ∈ P, ∀ a ∈ D, ZFSet.pair p a ∈ R →
      IsStationaryInAt V κ (ZFSet.sep (fun x ↦ ZFSet.pair p x ∈ R) κ) := by
  let T (p C : ZFSet.{u}) := IsClubInAt κ C ∧ ∀ y ∈ C, ZFSet.pair p y ∉ R
  have hcl : Definable2 V IsClubInAt := (pureDelta0_isClubInAt 0 1).toDefinablePred
  have ht : Definable2 V T := by unfold T; zfdef [hcl]
  let L := powersetIn V κ
  have hl : L ∈ V := powersetIn_mem hk
  let W (p C : ZFSet.{u}) := (∃ E ∈ L, T p E) → T p C
  have hw : Definable2 V W := by unfold W; zfdef [ht]
  have htotal (p) (_ : p ∈ P) : ∃ C ∈ L, W p C := by
    by_cases h : ∃ E ∈ L, T p E
    · obtain ⟨C, hc, he⟩ := h
      exact ⟨C, hc, fun _ ↦ he⟩
    exact ⟨κ, (mem_powersetIn hk).mpr ⟨hk, fun _ he ↦ he⟩, fun he ↦ (h he).elim⟩
  obtain ⟨F, hf, hff, hsel⟩ := exists_selector_of_definable hp hl hw htotal
  let Q (x p y : ZFSet.{u}) := x ∈ y ∧ ∃ C ∈ L, ZFSet.pair p C ∈ F ∧ y ∈ C
  have hq : Definable3 V Q := by unfold Q; zfdef
  obtain ⟨D, hd, hD, hd'⟩ := club_witnesses hk hr h1 hp hm hs hq
  refine ⟨D, hd, hD, fun p hpp a ha hpa ↦
    ⟨fun _ h ↦ (ZFSet.mem_sep.mp h).1, fun E he hE ↦ ?_⟩⟩
  by_contra hn
  have htE : T p E :=
    ⟨hE, fun y hy hpy ↦ hn ⟨y, ZFSet.mem_sep.mpr ⟨hE.1 hy, hpy⟩, hy⟩⟩
  obtain ⟨hclub, hmiss⟩ := hsel p hpp ⟨E, (mem_powersetIn hk).mpr ⟨he, hE.1⟩, htE⟩
  apply hmiss a _ hpa
  refine hclub.2.2 a (hD.1 ha) (hd' a ha).1 fun x hx ↦ ?_
  obtain ⟨y, hy, hxy⟩ := hclub.2.1 x (hr.1.1.isTransitive _ (hD.1 ha) hx)
  have hfun := isFunction_of_isFunc hff
  have hpy : Q x p y := ⟨hxy, _, apply_mem_codomain hff hpp,
    pair_apply_mem hfun ((dom_eq_of_isFunc hff).symm ▸ hpp), hy⟩
  obtain ⟨z, hz, hxz, C, -, heq, hzC⟩ := (hd' a ha).2 x hx p hpp ⟨y, hclub.1 hy, hpy⟩
  exact ⟨z, (apply_eq_of_mem hfun heq).symm ▸ hzC, hxz, hz⟩

/-- A stationary set added by small forcing contains a ground stationary set. -/
theorem old_stationary (hk : κ ∈ V) (hr : IsRegularUncountableIn V κ)
    (h1 : aleph1In V ∈ κ) {Q : ForcingPoset V} (hm : μ ∈ κ) (hs : HasInjectionIn V Q.P μ)
    {G : Set ZFSet.{u}} (hG : IsGeneric Q G) {S : ZFSet.{u}}
    (hS : S ∈ genericExtension V Q.P G) (hst : IsStationaryInAt (genericExtension V Q.P G) κ S) :
    ∃ T ∈ V, IsStationaryInAt V κ T ∧ T ⊆ S := by
  obtain ⟨R, hR, he⟩ := ground_relation hG hk hS hst.1
  obtain ⟨D, hd, hD, hd'⟩ := avoids hk hr h1 Q.P_mem hm hs hR
  obtain ⟨a, ha, haD⟩ := hst.2 D (subset_genericExtension Q hG.one_mem hd) hD
  obtain ⟨-, p, hp, hpa⟩ := (he a).mp ha
  have hpp := hG.subset hp
  have hpV := trans Q.P_mem hpp
  refine ⟨_, sep_mem_of_definable ?_ hk, hd' p hpp a haD hpa, fun x hx ↦ ?_⟩
  · zfdef
  obtain ⟨hx, hpx⟩ := ZFSet.mem_sep.mp hx
  exact (he x).mpr ⟨hx, p, hp, hpx⟩

end TopologyByExample.Forcing.HighDiamond
