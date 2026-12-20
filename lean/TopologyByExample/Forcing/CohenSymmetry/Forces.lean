/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Copy

/-!
# Restriction and renaming of the forcing relation for nice names

A ground element belongs to a name in every generic extension through a
condition precisely when the corresponding witness set is predense below it.
This yields locality and invariance for membership in nice Cohen names.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {p q A B d τ σ κ : ZFSet.{u}}

/-- Ground witnesses for membership of a fixed ground element in a name. -/
structure Represents (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (d τ A : ZFSet.{u}) : Prop where
  /-- The element belongs to the ground model. -/
  point : d ∈ M.carrier
  /-- The name belongs to the ground model. -/
  mem : τ ∈ M.carrier
  /-- The name is a forcing name. -/
  name : IsName P.P τ
  /-- The witnesses form a ground set. -/
  ground : A ∈ M.carrier
  /-- Witnesses are conditions. -/
  sub : A ⊆ P.P
  /-- Membership is read off from the filter. -/
  eval : ∀ G, IsGeneric P G → (d ∈ val G τ ↔ ∃ a ∈ A, a ∈ G)

/-- A semantic criterion for ground membership expressed entirely in terms of
compatibility with witnesses. -/
theorem Represents.forces_iff (h : Represents M P d τ A) (hp : p ∈ P.P) :
    ForcesMem P p (check P.one d) τ ↔ PredenseAt P p A := by
  rw [forcesMem_iff_forall_generic M P hp (check_mem P.one_mem h.point) h.mem
    (isName_check P.one_mem_P d) h.name]
  constructor
  · intro hf q hq hqp
    obtain ⟨G, hG, hqG⟩ := exists_generic M P hq
    have hd := hf G hG (hG.upward hqG hp hqp)
    rw [val_check hG.one_mem] at hd
    obtain ⟨a, ha, haG⟩ := (h.eval G hG).mp hd
    exact ⟨a, ha, hG.toIsFilter.compat hqG haG⟩
  intro hd G hG hpG
  rw [val_check hG.one_mem, h.eval G hG]
  have hdef : Definable1 M.carrier (fun q ↦ ∃ a ∈ A, P.Le q a) :=
    DefinablePred.bex_const trans h.ground (P.delta0_le 1 0).toDefinable
  obtain ⟨q, hqG, ⟨a, ha, hqa⟩, _⟩ := hG.meets_definable_denseBelow hpG hdef (by
    intro s hs hsp
    obtain ⟨a, ha, r, hr, hrs, hra⟩ := hd s hs hsp
    exact ⟨r, hr, hrs, a, ha, hra⟩)
  exact ⟨a, ha, hG.upward hqG (h.sub ha) hqa⟩

/-- Invariance under renaming the coordinates of all the witnesses and of
the part of the condition on those coordinates. -/
theorem forces_iff_renamed (hk : κ ∈ M.carrier)
    (ha : Represents M (cohenPoset M.carrier κ hk) d τ A)
    (hb : Represents M (cohenPoset M.carrier κ hk) d σ B)
    (hp : p ∈ (cohenPoset M.carrier κ hk).P) (hq : q ∈ (cohenPoset M.carrier κ hk).P)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hr : Renaming κ R)
    (hab : Transfers R A B) (hba : Transfers (fun j i ↦ R i j) B A)
    (hpq : Copies R p q) (hqp : Copies (fun j i ↦ R i j) q p) :
    let P := cohenPoset M.carrier κ hk
    ForcesMem P p (check P.one d) τ ↔ ForcesMem P q (check P.one d) σ := by
  dsimp only
  rw [ha.forces_iff hp, hb.forces_iff hq]
  exact ⟨hab.predense hk hr hb.sub hp hpq, hba.predense hk hr.symm ha.sub hq hqp⟩

/-- The forcing relation depends only on assignments at coordinates of the
witness set. In particular, deleting all other assignments preserves it. -/
theorem forces_iff_on_support (hk : κ ∈ M.carrier)
    (ha : Represents M (cohenPoset M.carrier κ hk) d τ A)
    (hp : p ∈ (cohenPoset M.carrier κ hk).P) (hq : q ∈ (cohenPoset M.carrier κ hk).P)
    (he : ∀ i ∈ coordinates A, ∀ m u, Bit p i m u ↔ Bit q i m u) :
    let P := cohenPoset M.carrier κ hk
    ForcesMem P p (check P.one d) τ ↔ ForcesMem P q (check P.one d) τ := by
  let R (i j : ZFSet.{u}) := i = j ∧ i ∈ coordinates A
  have hr : Renaming κ R := by
    refine ⟨?_, fun h h' ↦ h.1.symm.trans h'.1, fun h h' ↦ h.1.trans h'.1.symm⟩
    rintro i _ ⟨rfl, hi⟩
    obtain ⟨a, h, m, b, hb⟩ := mem_coordinates.mp hi
    exact ⟨(bit_bounds hk (ha.sub h) hb).1.1, (bit_bounds hk (ha.sub h) hb).1.1⟩
  have htr : Transfers R A A :=
    fun a h ↦ ⟨a, h, fun j m u hu ↦
      ⟨j, ⟨rfl, mem_coordinates.mpr ⟨a, h, m, u, hu⟩⟩, hu⟩⟩
  have htr' : Transfers (fun j i ↦ R i j) A A :=
    fun a h ↦ ⟨a, h, fun j m u hu ↦
      ⟨j, ⟨rfl, mem_coordinates.mpr ⟨a, h, m, u, hu⟩⟩, hu⟩⟩
  refine forces_iff_renamed hk ha ha hp hq hr htr htr' ?_ ?_
  · rintro i _ ⟨rfl, hi⟩ m u
    exact (he _ hi m u).mp
  rintro i _ ⟨rfl, hi⟩ m u
  exact (he _ hi m u).mpr

end TopologyByExample.Forcing.CohenSymmetry
