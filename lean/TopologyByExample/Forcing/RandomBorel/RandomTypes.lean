/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomBorel.RandomOpen
import TopologyByExample.Forcing.FiniteNorm.Decide
import all TopologyByExample.Forcing.RandomSouslin.Random
import all TopologyByExample.Forcing.RandomBorel.RandomTable
import all TopologyByExample.Forcing.RandomBorel.RandomOpen

/-!
# Types of names for numbers

Consider names for numbers below a condition `p₀` in the random extension. Up to a small error such
a name is read off a finite table and finitely many coins. Suppose that two names have the same
table and that their coins are the same or belong to a set `D`. For each guess which does not use
the coins in `D` a permutation of the coins shows that the probabilities that the guess is
correct for the two names are almost the same.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomTable

open TransitiveModel MeasureTheory Filter FilterMiller CccPrecaliber CoinReading MeasureRep

variable {M : CTM.{u}} {κ : ZFSet.{u}} {hκ : κ ∈ M.carrier} {hω : ZFSet.omega ⊆ κ}
  {E e e' ξ η g p₀ q : ZFSet.{u}} {n k m d : ℕ}

/-- Below `p₀` the table `E` names functions on `ω` for the indices in `w`. -/
def NamesFunctions (P w E p₀ : ZFSet.{u}) : Prop :=
  ∀ᵐ x ∂coinMeasure.{u}, x ∈ randomSet p₀ → ∀ ξ ∈ w, ∀ k : ℕ,
    (∃ j, Reads P E (entry ξ k j) x) ∧
      ∀ i j, Reads P E (entry ξ k i) x → Reads P E (entry ξ k j) x → i = j

private theorem definable1_given {P : ForcingPoset M.carrier} (hE : E ∈ M.carrier)
    (hξ : ξ ∈ M.carrier) (he : e ∈ M.carrier) :
    Definable1 M.carrier (Given P E ξ e k m d) :=
  definable_given hE (.const hξ) (.const he) (.const k) (.const m) (.const d) (.var 0)

private theorem Given.down {P : ForcingPoset M.carrier} (hE : IsTable P E) (r s : ZFSet.{u})
    (hs : P.Le s r) (h : Given P E ξ e k m d r) : Given P E ξ e k m d s := by
  obtain ⟨c, j, h1, h2, h3⟩ := h
  exact ⟨c, j, h1, h2.mono hs, hE _ _ _ hs h3⟩

/-- Each name for a number has a finite table with a small error. -/
theorem exists_isApprox {w : ZFSet.{u}} (hE : E ∈ M.carrier)
    (hEt : IsTable (randomPoset M.carrier κ hκ hω) E)
    (hf : NamesFunctions (randomPoset M.carrier κ hκ hω).P w E p₀)
    (hξ : ξ ∈ w) (hξM : ξ ∈ M.carrier)
    (he : e ∈ funsIn M.carrier ZFSet.omega κ) (hi : IsInjection ZFSet.omega κ e)
    (hωe : ZFSet.omega ⊆ ran e)
    (hs : ∀ z ∈ ZFSet.prod ZFSet.omega ZFSet.omega,
      Supported (randomPoset M.carrier κ hκ hω) E e (ZFSet.pair ξ z)) (n k : ℕ) :
    ∃ m d, IsApprox hκ hω E p₀ ξ e n k m d := by
  have heM := ((mem_funsIn omega_mem hκ).mp he).1
  obtain ⟨m, d, hd, hlt⟩ := exists_table (coin e)
    (V := fun j ↦ {x | Reads (randomPoset M.carrier κ hκ hω).P E (entry ξ k j) x})
    (fun j ↦ exists_measurable hκ hω hE hEt heM hi (entry_mem hξM k j)
      (hs _ (ZFSet.pair_mem_prod.mpr ⟨en_mem_omega _, en_mem_omega _⟩)))
    (A := randomSet p₀) (by filter_upwards [hf] with x hx h using (hx h ξ hξ k).1)
    (by filter_upwards [hf] with x hx h using (hx h ξ hξ k).2) (ε := (2 ^ n)⁻¹) (by positivity)
  refine ⟨m, code d, by simpa using hd, fun r hr hrp hn ↦
    exists_of_compl_points_lt (definable1_given hE hξM heM) (Given.down hEt) ?_ hrp hn.2⟩
  refine lt_of_le_of_lt (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)) hlt
  filter_upwards [ae_generic hκ hω] with x hx h
  refine ⟨h.1, fun ⟨j, hj, p, hpP, hxp, hpz⟩ ↦ h.2 ?_⟩
  obtain ⟨q, hq, hxq, hsq⟩ := exists_shows hκ hω he hi hωe m x
  obtain ⟨s, hs, hsp, hsq'⟩ := hx.directed (p := p) (q := q) ⟨hpP, hxp⟩ ⟨hq, hxq⟩
  exact ⟨s, hs.1, ⟨_, j, by simpa using hj, hsq.mono hsq', hEt _ _ _ hsp hpz⟩, hs.2⟩

theorem measurableSet_randomSet {p : ZFSet.{u}} (hp : p ∈ (randomPoset M.carrier κ hκ hω).P) :
    MeasurableSet (randomSet p) := (randomMeasureRep hκ hω).meas p hp

theorem measurableSet_reads (z : ZFSet.{u}) :
    MeasurableSet {x | Reads (randomPoset M.carrier κ hκ hω).P E z x} := by
  have h : {x | Reads (randomPoset M.carrier κ hκ hω).P E z x} =
      ⋃ p ∈ {p | p ∈ (randomPoset M.carrier κ hκ hω).P ∧ ZFSet.pair p z ∈ E}, randomSet p := by
    ext x
    simp only [Set.mem_ofPred, Set.mem_iUnion, exists_prop]
    exact ⟨fun ⟨p, h1, h2, h3⟩ ↦ ⟨p, ⟨h1, h3⟩, h2⟩, fun ⟨p, ⟨h1, h3⟩, h2⟩ ↦ ⟨p, h1, h2, h3⟩⟩
  rw [h]
  exact .biUnion (M.countable.mono fun p hp ↦ trans (ForcingPoset.P_mem _) hp.1) fun p hp ↦
    measurableSet_randomSet hp.1

theorem measurableSet_correct (hq : q ∈ (randomPoset M.carrier κ hκ hω).P) :
    MeasurableSet (Correct (randomPoset M.carrier κ hκ hω).P E ξ k q g) := by
  have h : Correct (randomPoset M.carrier κ hκ hω).P E ξ k q g = randomSet q ∩
      ⋃ j, {x | Reads (randomPoset M.carrier κ hκ hω).P E (entry ξ k j) x} ∩
        {x | Reads (randomPoset M.carrier κ hκ hω).P g (en j) x} := by
    ext x
    simp [Correct]
  rw [h]
  exact (measurableSet_randomSet hq).inter
    (.iUnion fun j ↦ (measurableSet_reads _).inter (measurableSet_reads _))

/-- **Comparison of types.** Two names with the same finite table, for coins which are the same or
belong to `D`, have almost the same probability of being guessed by `g`, if `g` does not use the
coins in `D`. -/
theorem measure_correct_le {w : ZFSet.{u}} (hE : E ∈ M.carrier)
    (hEt : IsTable (randomPoset M.carrier κ hκ hω) E)
    (hf : NamesFunctions (randomPoset M.carrier κ hκ hω).P w E p₀)
    (hp : p₀ ∈ (randomPoset M.carrier κ hκ hω).P) (hq : q ∈ (randomPoset M.carrier κ hκ hω).P)
    (hξ : ξ ∈ w) (hξM : ξ ∈ M.carrier) (hηM : η ∈ M.carrier)
    (he : e ∈ M.carrier) (hi : IsInjection ZFSet.omega κ e)
    (he' : e' ∈ M.carrier) (hi' : IsInjection ZFSet.omega κ e')
    (h1 : IsApprox hκ hω E p₀ ξ e n k m d) (h2 : IsApprox hκ hω E p₀ η e' n k m d)
    {D : ZFSet.{u} → Prop}
    (hD : ∀ i < m, coin e i = coin e' i ∨ (D (coin e i) ∧ D (coin e' i)))
    (hDp : ∀ y ∈ M.carrier, Uses M.carrier y p₀ → ¬ D y)
    (hDq : ∀ y ∈ M.carrier, Uses M.carrier y q → ¬ D y)
    (hDg : ∀ p ∈ (randomPoset M.carrier κ hκ hω).P, ∀ j : ℕ, ZFSet.pair p (en j) ∈ g →
      ∀ y ∈ M.carrier, Uses M.carrier y p → ¬ D y) :
    coinMeasure.real (randomSet p₀ ∩ Correct (randomPoset M.carrier κ hκ hω).P E ξ k q g) ≤
      coinMeasure.real (randomSet p₀ ∩ Correct (randomPoset M.carrier κ hκ hω).P E η k q g) +
        2 * (2 ^ n : ℝ)⁻¹ := by
  let P := randomPoset M.carrier κ hκ hω
  let Q (e : ZFSet.{u}) : Set (ZFSet.{u} → Bool) := {x | x ∈ randomSet p₀ ∧ x ∈ randomSet q ∧
    ∃ s j : ℕ, Nat.pair s j ∈ fs d ∧ word m (fun i ↦ x (coin e i)) = fs s ∧ Reads P.P g (en j) x}
  have hQm (e : ZFSet.{u}) : MeasurableSet (Q e) := by
    have h : Q e = randomSet p₀ ∩ (randomSet q ∩ ⋃ s, ⋃ j, ⋃ _ : Nat.pair s j ∈ fs d,
        {x | word m (fun i ↦ x (coin e i)) = fs s} ∩ {x | Reads P.P g (en j) x}) := by
      ext x
      simp only [Q, Set.mem_ofPred, Set.mem_inter_iff, Set.mem_iUnion, exists_prop]
    rw [h]
    refine (measurableSet_randomSet hp).inter ((measurableSet_randomSet hq).inter
      (.iUnion fun s ↦ .iUnion fun j ↦ .iUnion fun _ ↦ .inter ?_ (measurableSet_reads _)))
    exact (Measurable.of_eval fun i ↦ measurable_pi_apply (coin e i) :
      Measurable fun (x : ZFSet.{u} → Bool) i ↦ x (coin e i)) (CoinReading.measurable_word m {fs s})
  obtain ⟨π, hπ, hπD⟩ := exists_perm (coin_injective hi) (coin_injective hi') m
  have hπD (y : ZFSet.{u}) (hy : ¬ D y) : π y = y := by
    by_contra h
    obtain ⟨i, him, rfl | rfl⟩ := hπD y h
    · rcases hD i him with h' | h'
      · exact h ((hπ i him).trans h'.symm)
      · exact hy h'.1
    · rcases hD i him with h' | h'
      · exact h ((h' ▸ hπ i him : π (coin e' i) = coin e' i))
      · exact hy h'.2
  have hQQ : coinMeasure.real (Q e) = coinMeasure.real (Q e') := by
    have h := (measurePreserving_perm π).measureReal_preimage (hQm e).nullMeasurableSet
    rw [← h]
    congr 1
    ext x
    have hx {p : ZFSet.{u}} (hp : p ∈ P.P) (h : ∀ y ∈ M.carrier, Uses M.carrier y p → ¬ D y) :
        (fun z ↦ x (π z)) ∈ randomSet p ↔ x ∈ randomSet p :=
      perm_mem_randomSet hκ hω hp (fun y hy hy' ↦ hπD y (h y hy hy')) x
    simp only [Q, Set.mem_preimage, Set.mem_ofPred]
    refine and_congr (hx hp hDp) (and_congr (hx hq hDq) (exists₂_congr fun s j ↦
      and_congr_right fun _ ↦ and_congr ?_ ?_))
    · rw [word_congr (y := fun i ↦ x (π (coin e i))) (z := fun i ↦ x (coin e' i))
        fun i hi ↦ by rw [hπ i hi]]
    · exact exists_congr fun p ↦ and_congr_right fun hp ↦
        ⟨fun h ↦ ⟨(hx hp (hDg p hp j h.2)).mp h.1, h.2⟩,
          fun h ↦ ⟨(hx hp (hDg p hp j h.2)).mpr h.1, h.2⟩⟩
  have key {ζ c : ZFSet.{u}} (hζ : ζ ∈ M.carrier) (hc : c ∈ M.carrier)
      (h : IsApprox hκ hω E p₀ ζ c n k m d) :
      coinMeasure.real (randomSet p₀ \ points P.P (Given P E ζ c k m d)) ≤ (2 ^ n : ℝ)⁻¹ :=
    compl_points_le (definable1_given hE hζ hc) (Given.down hEt) hp
      fun r hr hn ↦ h.2 r hr.mem_left hr ⟨hr.mem_left, hn⟩
  have hgiven {ζ c : ZFSet.{u}} {x : ZFSet.{u} → Bool} (h : x ∈ points P.P (Given P E ζ c k m d)) :
      ∃ s j : ℕ, Nat.pair s j ∈ fs d ∧ word m (fun i ↦ x (coin c i)) = fs s ∧
        Reads P.P E (entry ζ k j) x := by
    obtain ⟨r, hr, ⟨s, j, h1, h2, h3⟩, hx⟩ := h
    exact ⟨s, j, h1, h2.word_eq hx, r, hr, hx, h3⟩
  have hl : coinMeasure.real (randomSet p₀ ∩ Correct P.P E ξ k q g) ≤
      coinMeasure.real (Q e) + (2 ^ n : ℝ)⁻¹ := by
    refine le_trans ?_ (add_le_add_right (key hξM he h1) _)
    refine le_trans (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_))
      (measureReal_union_le _ _)
    filter_upwards [hf] with x hx ⟨hxp, hxq, j, hj, hg⟩
    by_cases hG : x ∈ points P.P (Given P E ξ e k m d)
    · obtain ⟨s, i, h1, h2, h3⟩ := hgiven hG
      obtain rfl := (hx hxp ξ hξ k).2 i j h3 hj
      exact .inl ⟨hxp, hxq, s, i, h1, h2, hg⟩
    · exact .inr ⟨hxp, hG⟩
  have hr : coinMeasure.real (Q e') ≤ coinMeasure.real (randomSet p₀ ∩ Correct P.P E η k q g) +
      (2 ^ n : ℝ)⁻¹ := by
    refine le_trans ?_ (add_le_add_right (key hηM he' h2) _)
    refine le_trans (measureReal_mono ?_) (measureReal_union_le _ _)
    rintro x ⟨hxp, hxq, s, j, h3, h4, hg⟩
    by_cases hG : x ∈ points P.P (Given P E η e' k m d)
    · obtain ⟨s', i, h5, h6, h7⟩ := hgiven hG
      obtain rfl := fs_injective (h4.symm.trans h6)
      obtain rfl := h1.1 s i j h5 h3
      exact .inl ⟨hxp, hxq, i, h7, hg⟩
    · exact .inr ⟨hxp, hG⟩
  linarith

end TopologyByExample.Forcing.RandomTable
