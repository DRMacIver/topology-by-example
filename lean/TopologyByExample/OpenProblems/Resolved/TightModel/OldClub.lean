/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Forces.Truth
public import TopologyByExample.Forcing.NoNewReals.Base
public import TopologyByExample.OpenProblems.Resolved.TightModel.ClubAt

/-!
# Ground witnesses to clubs after small forcing

Represent a new subset by a ground relation on conditions and ordinals.
Simultaneous closure under witnesses in each fibre then gives a ground
club inside an arbitrary new club.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.HighDiamond

open TransitiveModel MillerReflect

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ μ P : ZFSet.{u}}
open NoNewReals

/-- A subset in a generic extension is a union, along the generic filter,
of the sections of a single ground relation. -/
theorem ground_relation {Q : ForcingPoset V} {G : Set ZFSet.{u}} (hG : IsGeneric Q G)
    (hk : κ ∈ V) {A : ZFSet.{u}} (ha : A ∈ genericExtension V Q.P G) (hsub : A ⊆ κ) :
    ∃ R ∈ V, ∀ x, x ∈ A ↔ x ∈ κ ∧ ∃ p ∈ G, ZFSet.pair p x ∈ R := by
  obtain ⟨τ, hτ, hn, rfl⟩ := ha
  let D p x := ∃ σ ∈ V, σ = check Q.one x ∧ ForcesMem Q p σ τ
  have hck : Definable2 V fun y x ↦ y = check Q.one x :=
    ((definable2_check Q.one_mem).reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hfm := definable3_forcesMem Q
  have hd : Definable2 V D := by unfold D; zfdef [hck, hfm]
  refine ⟨_, pairSep_mem hd Q.P_mem hk, fun x ↦ ?_⟩
  have he (hx : x ∈ κ) := truth_mem hG (check_mem Q.one_mem (trans hk hx)) hτ
    (isName_check Q.one_mem_P x) hn
  constructor
  · intro h
    have hx := hsub h
    obtain ⟨p, hp, hf⟩ := (he hx).mp (by rwa [val_check hG.one_mem])
    exact ⟨hx, p, hp, pair_mem_pairSep.mpr ⟨hG.subset hp, hx, _,
      check_mem Q.one_mem (trans hk hx), rfl, hf⟩⟩
  rintro ⟨hx, p, hp, h⟩
  obtain ⟨-, -, _, -, rfl, hf⟩ := pair_mem_pairSep.mp h
  simpa only [val_check hG.one_mem] using (he hx).mpr ⟨p, hp, hf⟩

/-- A club in the extension by a poset of size below κ contains a ground club. -/
theorem old_club (hk : κ ∈ V) (hr : IsRegularUncountableIn V κ)
    (h1 : aleph1In V ∈ κ) {Q : ForcingPoset V} (hm : μ ∈ κ) (hs : HasInjectionIn V Q.P μ)
    {G : Set ZFSet.{u}} (hG : IsGeneric Q G) {C : ZFSet.{u}}
    (hc : C ∈ genericExtension V Q.P G) (hclub : IsClubInAt κ C) :
    ∃ D ∈ V, IsClubInAt κ D ∧ D ⊆ C := by
  obtain ⟨R, hR, he⟩ := ground_relation hG hk hc hclub.1
  let T (x p y : ZFSet.{u}) := x ∈ y ∧ ZFSet.pair p y ∈ R
  have ht : Definable3 V T := by unfold T; zfdef
  obtain ⟨D, hd, hD, h⟩ := club_witnesses hk hr h1 Q.P_mem hm hs ht
  refine ⟨D, hd, hD, fun a ha ↦ hclub.2.2 a (hD.1 ha) (h a ha).1 fun x hx ↦ ?_⟩
  obtain ⟨y, hy, hxy⟩ := hclub.2.1 x (hr.1.1.1.isTransitive _ (hD.1 ha) hx)
  obtain ⟨hyκ, p, hp, hpy⟩ := (he y).mp hy
  obtain ⟨z, hz, hxz, hpz⟩ := (h a ha).2 x hx p (hG.subset hp) ⟨y, hyκ, hxy, hpy⟩
  exact ⟨z, (he z).mpr ⟨hr.1.1.1.isTransitive _ (hD.1 ha) hz, p, hp, hpz⟩, hxz, hz⟩

end TopologyByExample.Forcing.HighDiamond
