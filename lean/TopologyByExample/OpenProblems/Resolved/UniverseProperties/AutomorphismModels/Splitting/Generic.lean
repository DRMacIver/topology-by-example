/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Run

/-!
# The killing step with a generic set

The set found in the killing step (`TowerIn.exists_killing`) can moreover be taken generic for the
poset of the tower: all its finite changes meet every dense set of conditions in the smaller model.
This is used to seal the dense sets of the smaller model when the tower is continued.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.FilterMiller

/-- The set `X` and all its finite changes meet the dense sets of conditions in the model `N`. -/
@[expose] def GenericFor (N : Set ZFSet.{u}) (t : ℕ → Cond) (X : Set ℕ) : Prop :=
  ∀ D : Set Idx, Real N D → (∀ i, ∃ i' ∈ D, Extends (cond t i') (cond t i)) →
    ∀ X', (symmDiff X X').Finite → ∃ i ∈ D, Fits (cond t i) X'

variable {N : Set ZFSet.{u}} [TransitiveModel N] {t : ℕ → Cond} {E : Set ℕ}

/-- The members of a generic tuple are generic. -/
theorem TowerIn.genericFor (ht : TowerIn N t) (hE : Real N E)
    (hf : ∀ k, ((t k).1 ∩ E).Finite) {Y : Name} {Z : Fin 4 → Set ℕ}
    (hZ : GenericTuple (range t) E (quadFamilies N t) Y Z) (k : Fin 4) :
    GenericFor N t (Z k) := by
  intro D hD hd X' hX'
  -- the name which decides everything as soon as a condition of `D` is reached
  let Y' : Name := ⟨fun p _ ↦ ∃ i ∈ D, Extends p (cond t i), fun _ _ ↦ False⟩
  have hv : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (Idx × ℕ) (ρ 0)) := .ofDef (.var 0)
  have hY : NameIn N t Y' := by
    refine ⟨STerm.real (.setOf (ex_coded ?_)), STerm.real (.setOf (.prop' False))⟩
    exact .and (Term.mem (.ofDef (.var 0)) (.const hD)) (ht.extends hv.shift.fst (.ofDef (.var 0)))
  have hY' : ∀ j, ∀ p ∈ towerPoset (range t), ∃ q ∈ towerPoset (range t), Extends q p ∧
      (Y'.yes q j ∨ Y'.no q j) := by
    intro j p hp
    obtain ⟨i, rfl⟩ := exists_cond ht.sub hp
    obtain ⟨i', hi, h⟩ := hd i
    exact ⟨_, cond_mem i', h, .inl ⟨i', hi, .refl _⟩⟩
  have h := (ht.groundQuads hE hf hY hY').genericTuple ht.tower
    (by rintro _ ⟨k, rfl⟩; exact hf k) hZ.linked fun D hD hd ↦ hZ.meets D hD hd.1 hd.2
  obtain ⟨p, -, hp, ⟨i, hi, h1⟩ | h1⟩ := h.decided k X' hX' 0
  exacts [⟨i, hi, h1.fits hp⟩, h1.elim]

/-- **The killing step with a generic set.** In `TowerIn.exists_killing` the set `X` can be taken
such that all its finite changes meet the dense sets of conditions in `N`. -/
theorem TowerIn.exists_generic_killing (ht : TowerIn N t) (hE : Real N E)
    (hf : ∀ k, ((t k).1 ∩ E).Finite) {N' : Set ZFSet.{u}} [TransitiveModel N'] (hN : N ⊆ N')
    {x : Set ℕ} (hx : CohenOver N x) (hxN : Real N' x) {Y : Name} (hY : NameIn N t Y)
    (hc : Y.Coherent (towerPoset (range t)))
    (hd : ∀ j, ∀ p ∈ towerPoset (range t), ∃ q ∈ towerPoset (range t), Extends q p ∧
      (Y.yes q j ∨ Y.no q j))
    {Φ : Set ℕ → Set ℕ} (hΦ : PartialAut Φ {A | Real N' A})
    (hm : ∀ A, Real N A → Real N (Φ A)) (hs : ∀ A, Real N A → ∃ B, Real N B ∧ Φ B =* A)
    (hn : ¬ ∃ g : ℕ → Set ℕ, Real N {p : ℕ × ℕ | p.2 ∈ g p.1} ∧ (∀ i, (g i).Finite) ∧
      ∀ Δ, Real N Δ → Δ ⊆ E → addMap g Δ =* Φ Δ) :
    ∃ X, Real N' X ∧ Codes X (range t) ∧ GenericFor N t X ∧
      ∀ ρ : Set ℕ, ρ.Finite →
        ¬ Φ (X ∩ E) =* Y.val (towerPoset (range t)) (symmDiff X ρ) ∩ Φ E := by
  obtain ⟨Z, h1, h2, h3⟩ := ht.exists_linked hE hf hN hx hxN
  obtain ⟨Z', h4, k, h5, h6⟩ := exists_generic_of_linked (ht.ground hE hf hY hc hm hs)
    (ht.groundQuads hE hf hY hd) hΦ (fun _ h ↦ hN h) h1 h2 h3 fun ⟨ρ, hρ, p, hp, m, h7, _, h8⟩ ↦ by
      obtain ⟨i, rfl⟩ := exists_cond ht.sub hp
      exact hn ⟨_, ht.real_follow hE (hm E hE) (hY.shift hρ) i m, h7, h8⟩
  exact ⟨Z' k, h5, h4.codes k, ht.genericFor hE hf h4 k, h6⟩

end TopologyByExample.TrivialAutomorphisms
