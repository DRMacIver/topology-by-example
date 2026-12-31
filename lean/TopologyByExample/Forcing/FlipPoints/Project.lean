/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Base
public import TopologyByExample.Forcing.TestSystems.Quotient

/-!
# Projecting dense sets to the order at a free bit stage

A generic filter on the prefix and a generic filter for the current
order combine to give a generic filter on the successor. This allows
us to obtain a dense set of possible last values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FlipPoints

open TransitiveModel PPointLimit NoNewReals

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {c b p K θ δ Y R : ZFSet.{u}} {hc : c ∈ κ} {hb : insert c c ∈ insert κ κ}
  {G H J J₁ J₂ : Set ZFSet.{u}}

/-- Two generics share a point of the submodel in every dense set
belonging to the submodel. -/
structure Together (P : ForcingPoset M.carrier) (K : ZFSet.{u})
    (J₁ J₂ : Set ZFSet.{u}) : Prop where
  left : IsGeneric P J₁
  right : IsGeneric P J₂
  meets : ∀ D ∈ K, D ⊆ P.P → P.IsDense D → ∃ u ∈ D, u ∈ K ∧ u ∈ J₁ ∧ u ∈ J₂

/-- A condition in the joint generic has a value asserting the bit. -/
@[expose] def Hit (Y R : ZFSet.{u}) (J : Set ZFSet.{u}) (δ : ZFSet.{u}) : Prop :=
  ∃ y t, ZFSet.pair y t ∈ Y ∧ t ∈ J ∧ ZFSet.pair y δ ∈ R

open RandomGuess (IsLast join join_isGeneric exists_active)

/-- Hits can be read from the generic filter for the iterand alone. -/
theorem hit_join (hG : IsGeneric (before S hc) G)
    (hH : IsGeneric ((csIterStageQ M S hc).eval hG) H) (hY : IsLast S hc hb Y) :
    Hit (val G Y) R (join S hb G H) δ ↔ ∃ y ∈ H, ZFSet.pair y δ ∈ R := by
  constructor
  · rintro ⟨y, t, ht, htJ, hy⟩
    obtain ⟨-, hd, -, rfl⟩ := (hY.mem_iff hG).mp ht
    exact ⟨_, htJ.2.2 hd, hy⟩
  · rintro ⟨y, hy, hr⟩
    obtain ⟨t, ht, hd, htG, -, rfl⟩ :=
      RandomGuess.exists_realize hb hG hG.one_mem (hH.subset hy)
    exact ⟨_, t, (hY.mem_iff hG).mpr ⟨ht, hd, htG, rfl⟩, ⟨ht, htG, fun _ ↦ hy⟩, hr⟩

/-- The point `x` extends the value at a stronger condition. -/
def Presents (B L Q A Y x r : ZFSet.{u}) : Prop :=
  ∃ t ∈ B, ZFSet.pair t r ∈ L ∧ ∃ y ∈ Q, ZFSet.pair x y ∈ A ∧ ZFSet.pair y t ∈ Y

theorem presents_def (B L Q A Y x r : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Presents (ρ B) (ρ L) (ρ Q) (ρ A) (ρ Y) (ρ x) (ρ r)) :=
  .bex B ((PureDelta0.pair_mem 0 (r + 1) (L + 1)).and (.bex (Q + 1)
    ((PureDelta0.pair_mem (x + 2) 0 (A + 2)).and (PureDelta0.pair_mem 0 1 (Y + 2)))))

/-- Project a dense set to the stage order, allowing further strengthening
of the last value. -/
theorem dense (hG : IsGeneric (before S hc) G) (hY : IsLast S hc hb Y) (hYM : Y ∈ M.carrier)
    {D : ZFSet.{u}} (hD : D ∈ M.carrier) (hd : (csIterPoset M S hb).IsDense D)
    {x : ZFSet.{u}} (hx : x ∈ ((csIterStageQ M S hc).eval hG).P) :
    let Q := (csIterStageQ M S hc).eval hG
    let P := csIterPoset M S hb
    ∃ z, Q.Le z x ∧ ∃ r ∈ D, Presents P.P P.le Q.P Q.le (val G Y) z r := by
  obtain ⟨H, hH, hxH⟩ := exists_generic (M.extend _ hG) _ hx
  have hJ := join_isGeneric hG hH hY hYM
  obtain ⟨r, hr, hrD⟩ := hJ.meets_dense _ hD hd
  obtain ⟨t, ht, htr, htc⟩ := exists_active hG hH hr
  have hy := ht.2.2 htc
  obtain ⟨z, -, hzx, hzy⟩ := hH.directed hxH hy
  exact ⟨z, hzx, r, hrD, t, ht.1, htr, _, hH.subset hy, hzy,
    (hY.mem_iff hG).mpr ⟨ht.1, htc, ht.2.1, rfl⟩⟩

/-- A presentation by any point in the generic filter puts the
presented condition in the joint filter. -/
theorem mem_join (hG : IsGeneric (before S hc) G)
    (hH : IsGeneric ((csIterStageQ M S hc).eval hG) H)
    (hY : IsLast S hc hb Y) (hYM : Y ∈ M.carrier) {x : ZFSet.{u}} (hx : x ∈ H)
    (hp : Presents (csIterPoset M S hb).P (csIterPoset M S hb).le
      ((csIterStageQ M S hc).eval hG).P ((csIterStageQ M S hc).eval hG).le (val G Y) x p) :
    p ∈ join S hb G H := by
  obtain ⟨t, ht, htp, y, hy, hxy, hyt⟩ := hp
  obtain ⟨-, -, htG, he⟩ := (hY.mem_iff hG).mp hyt
  have hle : (csIterPoset M S hb).Le t p := htp
  exact (join_isGeneric hG hH hY hYM).upward
    (show t ∈ join S hb G H from ⟨ht, htG, fun _ ↦ he.symm ▸ hH.upward hx hy hxy⟩)
    hle.mem_right hle

end TopologyByExample.Forcing.FlipPoints
