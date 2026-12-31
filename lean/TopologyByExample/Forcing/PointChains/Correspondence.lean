/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Decode

/-!
# Common points in the two traces

Corresponding original conditions have the very same countable support
of points at the single index. Whether a point from the base submodel
misses a named family of boxes agrees between the two extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel TreePoset PPointLimit ProperIteration NamedOrder NoNewReals

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
variable {C θ K p p' t O O' : ZFSet.{u}}

/-- A point in a singleton family misses every box in `O`. -/
@[expose] def Miss (V : Set ZFSet.{u}) [TransitiveModel V] (t O : ZFSet.{u}) : Prop :=
  ¬ ∃ b ∈ O, Inside V ∅ t b

/-- The same property with explicit parameters. -/
@[expose] def MissAt (t O R w z : ZFSet.{u}) : Prop :=
  ¬ ∃ b ∈ O, ∀ A ∈ R, ZFSet.pair z A ∈ b →
    ∃ m ∈ w, ∀ j ∈ w, ZFSet.pair m j ∈ t → j ∈ A

theorem pure_missAt (t O R w z : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ MissAt (ρ t) (ρ O) (ρ R) (ρ w) (ρ z) :=
  (PureDelta0.bex O (.ball (R + 1) ((PureDelta0.pair_mem (z + 2) 0 1).imp
    (.bex (w + 2) (.ball (w + 3) ((PureDelta0.pair_mem 1 0 (t + 4)).imp
      (PureDelta0.mem 0 2))))))).not

namespace Bridge

variable (B : Bridge P C θ K G H)
variable {Q : ForcingPoset (M.extend P B.source).carrier}
variable {R : ForcingPoset (M.extend P B.target).carrier}
variable (A : Diagram Q) (D : Diagram R) (hP : Link P K G H Q.P R.P)

include B A D hP

theorem fixed (ht : t ∈ rlsq (M.extend P B.source).carrier)
    (htK : t ∈ genericSubmodel P K G) :
    Link P K G H t t ∧ t ∈ rlsq (M.extend P B.target).carrier := by
  obtain ⟨t', h⟩ := B.image htK
  have ht' := (B.mem_iff h (B.parameters A D hP).2.2.2.2).mp ht
  obtain rfl := B.square h ((mem_powersetIn natPairs_mem).mp ht).2
    ((mem_powersetIn natPairs_mem).mp ht').2
  exact ⟨h, ht'⟩

theorem point (ht : t ∈ A.points) (htK : t ∈ genericSubmodel P K G) :
    t ∈ D.points ∧ t ∈ genericSubmodel P K H := by
  obtain ⟨ht, hp⟩ := ZFSet.mem_sep.mp ht
  obtain ⟨h, ht'⟩ := B.fixed A D hP ht htK
  exact ⟨ZFSet.mem_sep.mpr ⟨ht', (B.mem_iff (B.pair (B.nat ZFSet.omega_zero) h)
    (B.parameters A D hP).1).mp hp⟩, B.mem_right h⟩

theorem miss (ht : t ∈ A.points) (htK : t ∈ genericSubmodel P K G) (hO : Link P K G H O O') :
    Miss (M.extend P B.source).carrier t O ↔ Miss (M.extend P B.target).carrier t O' := by
  have h := (B.fixed A D hP (ZFSet.mem_sep.mp ht).1 htK).1
  exact B.transfer (pure_missAt 0 1 2 3 4) (.cons h (.cons hO
    (.cons (B.parameters A D hP).2.2.2.1 (.cons B.omega (.cons (B.nat ZFSet.omega_zero) .nil)))))

private theorem sup_subset (hp : p ∈ Q.P) (hl : Link P K G H p p') :
    sup (apply A.π p) ⊆ sup (apply D.π p') := by
  have hb := B.decoded A D hP hp hl
  have ha := A.copy.map_mem hp
  have hd := D.copy.map_mem ((B.mem_iff hl hP).mp hp)
  have hs : Link P K G H (sup (apply A.π p)) (sup (apply D.π p')) := by
    rw [eq_mk ha, eq_mk hd] at hb
    exact (B.unpair (B.unpair hb).1).1
  have hsup := (mem_ctbl A.single.fams.points_mem).mp (mem_conds ha).1
  intro z hz
  have hzK := B.left.countable_subset (B.mem_left hs) hsup.2.2 hz
  obtain ⟨ξ, hξ, x, hx, rfl⟩ := ZFSet.mem_prod.mp (A.single.fams.points_sub (hsup.2.1 hz))
  obtain rfl := ZFSet.mem_singleton.mp hξ
  have hx' := (B.fixed A D hP hx (B.left.unpair hzK).2).1
  exact (B.mem_iff (B.pair (B.nat ZFSet.omega_zero) hx') hs).mp hz

/-- The support of a decoded condition is independent of the choice of extension. -/
theorem sup_eq (hp : p ∈ Q.P) (hl : Link P K G H p p') :
    sup (apply A.π p) = sup (apply D.π p') :=
  subset_antisymm (B.sup_subset A D hP hp hl)
    (B.symm.sup_subset D A hP.symm ((B.mem_iff hl hP).mp hp) hl.symm)

end Bridge

end TopologyByExample.Forcing.PointProduct.Single
