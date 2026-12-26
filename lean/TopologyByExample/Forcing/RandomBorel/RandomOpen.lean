/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomBorel.Heavy
public import TopologyByExample.Forcing.RandomBorel.RandomTable
import TopologyByExample.Forcing.FiniteNorm.Decide
import all TopologyByExample.Forcing.RandomSouslin.Random
import all TopologyByExample.Forcing.RandomBorel.RandomTable

/-!
# Open sets of conditions for guesses and tables

The conditions which decide that a guess for a value of a named sequence is correct, and the
conditions which show that a finite table gives this value, form definable open sets of random
conditions. So bounds for the measure of their unions are expressed in the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomTable

open TransitiveModel MeasureTheory Filter FilterMiller CccPrecaliber CoinReading MeasureRep

variable {M : CTM.{u}} {κ : ZFSet.{u}} {hκ : κ ∈ M.carrier} {hω : ZFSet.omega ⊆ κ}
  {E e e' ξ η g p₀ q : ZFSet.{u}} {n k m d : ℕ}

/-- The entry of a table which says that the sequence with index `ξ` has the value `j` at `k`. -/
@[expose] def entry (ξ : ZFSet.{u}) (k j : ℕ) : ZFSet.{u} := ZFSet.pair ξ (ZFSet.pair (en k) (en j))

theorem entry_mem {N : Set ZFSet.{u}} [TransitiveModel N] (hξ : ξ ∈ N) (k j : ℕ) :
    entry ξ k j ∈ N :=
  pair_mem hξ (pair_mem (trans omega_mem (en_mem_omega _)) (trans omega_mem (en_mem_omega _)))

/-- The conditions below `q` which decide that the guess `g` is the value at `k` of the sequence
with the index `ξ`. -/
@[expose] def Agree (P : ForcingPoset M.carrier) (E ξ : ZFSet.{u}) (k : ℕ) (q g r : ZFSet.{u}) :
    Prop :=
  P.Le r q ∧ ∃ j : ℕ, ZFSet.pair r (entry ξ k j) ∈ E ∧ ∃ p ∈ P.P, ZFSet.pair p (en j) ∈ g ∧
    P.Le r p

theorem definable_agree {P : ForcingPoset M.carrier} (hE : E ∈ M.carrier) (hξ : ξ ∈ M.carrier)
    (hq : q ∈ M.carrier) (hg : g ∈ M.carrier) : Definable1 M.carrier (Agree P E ξ k q g) := by
  have hP := P.P_mem
  unfold Agree entry
  tvdef [definable_le P, DefTerm.en]

theorem Agree.down {P : ForcingPoset M.carrier} (hE : IsTable P E) {r s : ZFSet.{u}}
    (hs : P.Le s r) (h : Agree P E ξ k q g r) : Agree P E ξ k q g s := by
  obtain ⟨h1, j, h2, p, hp, h3, h4⟩ := h
  exact ⟨hs.trans h1, j, hE _ _ _ hs h2, p, hp, h3, hs.trans h4⟩

/-- The points of the condition `q` at which the guess `g` is correct. -/
def Correct (P E ξ : ZFSet.{u}) (k : ℕ) (q g : ZFSet.{u}) : Set (ZFSet.{u} → Bool) :=
  {x | x ∈ randomSet q ∧ ∃ j : ℕ, Reads P E (entry ξ k j) x ∧ Reads P g (en j) x}

/-- The points of the conditions with the property `D`. -/
def points (P : ZFSet.{u}) (D : ZFSet.{u} → Prop) : Set (ZFSet.{u} → Bool) :=
  {x | ∃ q ∈ P, D q ∧ x ∈ randomSet q}

/-- The measure of the condition `r` is at least `2⁻ⁿ`. -/
def Large (n : ℕ) (r : ZFSet.{u}) : Prop := (1 : ℝ) ≤ 2 ^ n * coinMeasure.real (randomSet r)

section Points

variable {D : ZFSet.{u} → Prop} {p r : ZFSet.{u}}

private theorem event_eq : (randomMeasureRep hκ hω).event D =
    points (randomPoset M.carrier κ hκ hω).P D := Set.ext fun _ ↦ mem_event _

theorem definable2_large : Definable2 M.carrier (fun r n ↦
    r ∈ (randomPoset M.carrier κ hκ hω).P ∧ Large (de ℕ n) r) :=
  (randomMeasureRep hκ hω).definable2_heavy

theorem exists_large (hD : Definable1 M.carrier D)
    (hd : ∀ p q, (randomPoset M.carrier κ hκ hω).Le q p → D p → D q)
    (hp : p ∈ (randomPoset M.carrier κ hκ hω).P)
    (h : (2 ^ n : ℝ)⁻¹ <
      coinMeasure.real (randomSet p ∩ points (randomPoset M.carrier κ hκ hω).P D)) :
    ∃ r, (randomPoset M.carrier κ hκ hω).Le r p ∧
      DenseIn (randomPoset M.carrier κ hκ hω) D r ∧ Large n r :=
  (randomMeasureRep hκ hω).exists_heavy hD hd hp (event_eq (hκ := hκ) (hω := hω) ▸ h)

theorem large_le (hD : Definable1 M.carrier D)
    (hd : ∀ p q, (randomPoset M.carrier κ hκ hω).Le q p → D p → D q)
    (hr : (randomPoset M.carrier κ hκ hω).Le r p)
    (h : DenseIn (randomPoset M.carrier κ hκ hω) D r) (hn : Large n r) : (2 ^ n : ℝ)⁻¹ ≤
      coinMeasure.real (randomSet p ∩ points (randomPoset M.carrier κ hκ hω).P D) :=
  event_eq (hκ := hκ) (hω := hω) ▸ (randomMeasureRep hκ hω).heavy_le hD hd hr h hn

theorem compl_points_le (hD : Definable1 M.carrier D)
    (hd : ∀ p q, (randomPoset M.carrier κ hκ hω).Le q p → D p → D q)
    (hp : p ∈ (randomPoset M.carrier κ hκ hω).P)
    (h : ∀ r, (randomPoset M.carrier κ hκ hω).Le r p → Large n r →
      ∃ q ∈ (randomPoset M.carrier κ hκ hω).P, (randomPoset M.carrier κ hκ hω).Le q r ∧ D q) :
    coinMeasure.real (randomSet p \ points (randomPoset M.carrier κ hκ hω).P D) ≤
      (2 ^ n : ℝ)⁻¹ :=
  event_eq (hκ := hκ) (hω := hω) ▸ (randomMeasureRep hκ hω).compl_le hD hd hp h

theorem exists_of_compl_points_lt (hD : Definable1 M.carrier D)
    (hd : ∀ p q, (randomPoset M.carrier κ hκ hω).Le q p → D p → D q)
    (h : coinMeasure.real (randomSet p \ points (randomPoset M.carrier κ hκ hω).P D) <
      (2 ^ n : ℝ)⁻¹) (hr : (randomPoset M.carrier κ hκ hω).Le r p) (hn : Large n r) :
    ∃ q ∈ (randomPoset M.carrier κ hκ hω).P, (randomPoset M.carrier κ hκ hω).Le q r ∧ D q :=
  (randomMeasureRep hκ hω).exists_of_compl_lt hD hd (event_eq (hκ := hκ) (hω := hω) ▸ h) hr hn

end Points

theorem ae_points_agree (hE : IsTable (randomPoset M.carrier κ hκ hω) E)
    (hq : q ∈ (randomPoset M.carrier κ hκ hω).P) : ∀ᵐ x ∂coinMeasure.{u},
      x ∈ points (randomPoset M.carrier κ hκ hω).P
          (Agree (randomPoset M.carrier κ hκ hω) E ξ k q g) ↔
        x ∈ Correct (randomPoset M.carrier κ hκ hω).P E ξ k q g := by
  filter_upwards [ae_generic hκ hω] with x hx
  constructor
  · rintro ⟨r, hr, ⟨h1, j, h2, p, hp, h3, h4⟩, hxr⟩
    exact ⟨randomSet_mono hκ hω h1 hxr, j, ⟨r, hr, hxr, h2⟩, p, hp, randomSet_mono hκ hω h4 hxr, h3⟩
  · rintro ⟨hxq, j, ⟨r, hr, hxr, h2⟩, p, hp, hxp, h3⟩
    obtain ⟨s, hs, hsr, hsp⟩ := hx.directed (p := r) (q := p) ⟨hr, hxr⟩ ⟨hp, hxp⟩
    obtain ⟨t, ht, hts, htq⟩ := hx.directed (p := s) (q := q) hs ⟨hq, hxq⟩
    exact ⟨t, ht.1, ⟨htq, j, hE _ _ _ (hts.trans hsr) h2, p, hp, h3, hts.trans hsp⟩, ht.2⟩

/-- The conditions which show that a finite table for the first `m` coins of `e` gives the value at
`k` of the sequence with the index `ξ`. -/
def Given (P : ForcingPoset M.carrier) (E ξ e : ZFSet.{u}) (k m d : ℕ) (r : ZFSet.{u}) : Prop :=
  ∃ s j : ℕ, Nat.pair s j ∈ fs d ∧ Shows P e m s r ∧ ZFSet.pair r (entry ξ k j) ∈ E

section Definability

variable {t s r : (ℕ → ZFSet.{u}) → ZFSet.{u}} {a b c f : (ℕ → ZFSet.{u}) → ℕ}

theorem definable_entry (ht : DefTerm M.carrier t) (ha : FilterMiller.Term M.carrier a)
    (hb : FilterMiller.Term M.carrier b) : DefTerm M.carrier (fun ρ ↦ entry (t ρ) (a ρ) (b ρ)) :=
  .pair ht (.pair (.en ha) (.en hb))

theorem definable_shows {P : ForcingPoset M.carrier} (ht : DefTerm M.carrier t)
    (ha : FilterMiller.Term M.carrier a) (hb : FilterMiller.Term M.carrier b)
    (hs : DefTerm M.carrier s) :
    DefinablePred M.carrier (fun ρ ↦ Shows P (t ρ) (a ρ) (b ρ) (s ρ)) := by
  have h1 : zfNat.{u} 1 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 1)
  unfold Shows
  tvdef [ht, ha, hb, hs, definable_le P, DefTerm.en, DefTerm.dom]

theorem definable_given {P : ForcingPoset M.carrier} (hE : E ∈ M.carrier)
    (ht : DefTerm M.carrier t) (hs : DefTerm M.carrier s) (ha : FilterMiller.Term M.carrier a)
    (hb : FilterMiller.Term M.carrier b) (hc : FilterMiller.Term M.carrier c)
    (hr : DefTerm M.carrier r) :
    DefinablePred M.carrier (fun ρ ↦ Given P E (t ρ) (s ρ) (a ρ) (b ρ) (c ρ) (r ρ)) := by
  unfold Given
  tvdef [ht, hs, ha, hb, hc, hr, definable_shows, definable_entry]

/-- The finite table is correct up to an error less than `2⁻ⁿ`. -/
def IsApprox (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ) (E p₀ ξ e : ZFSet.{u}) (n k m d : ℕ) :
    Prop :=
  (∀ s i j : ℕ, Nat.pair s i ∈ fs d → Nat.pair s j ∈ fs d → i = j) ∧
    ∀ r ∈ (randomPoset M.carrier κ hκ hω).P, (randomPoset M.carrier κ hκ hω).Le r p₀ →
      (r ∈ (randomPoset M.carrier κ hκ hω).P ∧ Large n r) →
      ∃ q ∈ (randomPoset M.carrier κ hκ hω).P, (randomPoset M.carrier κ hκ hω).Le q r ∧
        Given (randomPoset M.carrier κ hκ hω) E ξ e k m d q

theorem definable_large (ht : DefTerm M.carrier t) (ha : FilterMiller.Term M.carrier a) :
    DefinablePred M.carrier (fun ρ ↦ t ρ ∈ (randomPoset M.carrier κ hκ hω).P ∧
      Large (a ρ) (t ρ)) :=
  mixed (Q := fun r n ↦ r ∈ (randomPoset M.carrier κ hκ hω).P ∧ Large n r) definable2_large ht ha

theorem definable_isApprox (hE : E ∈ M.carrier) (hp : p₀ ∈ M.carrier) (ht : DefTerm M.carrier t)
    (hs : DefTerm M.carrier s) (ha : FilterMiller.Term M.carrier a)
    (hb : FilterMiller.Term M.carrier b) (hc : FilterMiller.Term M.carrier c)
    (hf : FilterMiller.Term M.carrier f) : DefinablePred M.carrier (fun ρ ↦
      IsApprox hκ hω E p₀ (t ρ) (s ρ) (a ρ) (b ρ) (c ρ) (f ρ)) := by
  unfold IsApprox
  tvdef [ht, hs, ha, hb, hc, hf, definable_large, definable_given hE, definable_le _]

end Definability

end TopologyByExample.Forcing.RandomTable
