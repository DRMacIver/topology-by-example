/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Masters.Bounded

/-!
# Reflecting the collection of masters

A model containing the marking conditions and a member of the order
contains the order relation and the product relation. Thus for any
family of earlier models in it, the set of common masters also belongs
to it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

variable {R₀ : ForcingPoset V}

/-- The marking order relation belongs to every model containing the conditions. -/
theorem relation_mem (hk : Model V θ K) (ha : A ∈ V) (hc : conditions P A ∈ K) :
    (poset P ha).le ∈ K := by
  let C := conditions P A
  let R z := ∃ x y, z = ZFSet.pair x y ∧ Further x y
  have hh : ZFSet.sep R (ZFSet.prod C C) ∈ K := hk.sep (model_prod_mem hk hc hc)
    (PureDelta0.bex_pair 0 (pure_further 1 0)) [] (by simp) fun _ _ ↦ Iff.rfl
  convert hh using 1
  ext z
  rw [ZFSet.mem_sep]
  constructor
  · intro h
    obtain ⟨x, hx, y, hy, rfl, hf⟩ := ZFSet.mem_pairSep.mp h
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, _, _, rfl, hf⟩
  rintro ⟨h, _, _, rfl, hh⟩
  obtain ⟨hx, hy⟩ := ZFSet.pair_mem_prod.mp h
  exact pair_mem_sep.mpr ⟨hx, hy, hh⟩

/-- The product relation belongs to the model whenever the factors do. -/
theorem product_relation_mem (hk : Model V θ K) (hr : R₀.P ∈ K) (hr' : R₀.le ∈ K)
    (hp : P.P ∈ K) (hp' : P.le ∈ K) : (prodPoset R₀ P).le ∈ K := by
  let C := (prodPoset R₀ P).P
  let S z := ∃ x y, z = ZFSet.pair x y ∧ ∃ p u, x = ZFSet.pair p u ∧
    ∃ q v, y = ZFSet.pair q v ∧ R₀.Le p q ∧ P.Le u v
  have hc := model_prod_mem hk hr hp
  have hh : ZFSet.sep S (ZFSet.prod C C) ∈ K := hk.sep (model_prod_mem hk hc hc)
    (PureDelta0.bex_pair 0 (PureDelta0.bex_pair 1 (PureDelta0.bex_pair 2
      ((PureDelta0.pair_mem 3 1 7).and (PureDelta0.pair_mem 2 0 8)))))
    [R₀.le, P.le] (by simp [hr', hp']) fun _ _ ↦ Iff.rfl
  convert hh using 1
  ext z
  rw [ZFSet.mem_sep]
  constructor
  · intro h
    have hs := (prodPoset R₀ P).le_subset h
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hs
    obtain ⟨_, _, _, _, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨_, _, _, _, rfl⟩ := ZFSet.mem_prod.mp hy
    exact ⟨hs, _, _, rfl, _, _, rfl, _, _, rfl, prodPoset_le_iff.mp h⟩
  rintro ⟨-, _, _, rfl, _, _, rfl, _, _, rfl, hh⟩
  exact prodPoset_le_iff.mpr hh

/-- Reflect the set of conditions generic for every indicated model
and simultaneously generic in the product. -/
theorem master_set_mem {ha : A ∈ V} (hk : Model V θ K) (hc : conditions P A ∈ K)
    (hp : Parameters P A K) (ht : T ∈ K) :
    ZFSet.sep (fun q ↦ ∀ L ∈ T, Master (poset P ha) P L q) (conditions P A) ∈ K := by
  let R := poset P ha
  let S := prodPoset R P
  have hr := relation_mem hk ha hc
  have hs := model_prod_mem hk hc hp.order
  have hs' := product_relation_mem hk hc hr hp.order hp.relation
  refine hk.sep hc (PureDelta0.ball 1 (pure_joint 3 4 5 6 0 1))
    [T, R.P, R.le, S.P, S.le] ?_ fun _ _ ↦ ?_
  · exact (show ∀ x ∈ [T, conditions P A, (poset P ha).le, ZFSet.prod (conditions P A) P.P,
      (prodPoset (poset P ha) P).le], x ∈ K by simp [ht, hc, hr, hs, hs'])
  exact forall_congr' fun _ ↦ forall_congr' fun _ ↦ joint_iff

end TopologyByExample.Forcing.CaptureMarks
