/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomBorel.RandomTypes
public import TopologyByExample.Forcing.RandomBorel.RandomCodes
import TopologyByExample.Forcing.FiniteNorm.Decide
import all TopologyByExample.Forcing.RandomSouslin.Random
import all TopologyByExample.Forcing.RandomBorel.RandomOpen

/-!
# Sets of types realized by one guess

Let `p₀` force that the names with indices in `w` are functions on `ω` any two of which differ from
some coordinate on. A finite set of types at `k` is realized if some guess is correct with
probability at least `2⁻⁽ⁿ⁺¹⁾` for all names whose type belongs to the set. Many different names
cannot all have types in one realized set at a large coordinate, as the events that the guess is
correct for them are almost disjoint. Conversely, let a guess be correct with probability at least
`2⁻ⁿ` for a name. Then its type belongs to the set of the types realized by the guess.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomTable

open TransitiveModel MeasureTheory Filter FilterMiller CccPrecaliber MeasureRep

variable {M : CTM.{u}} {κ : ZFSet.{u}} {hκ : κ ∈ M.carrier} {hω : ZFSet.omega ⊆ κ}
  {E p₀ ee w a ξ η q g : ZFSet.{u}} {ev : ZFSet.{u} → ZFSet.{u} → ℕ} {n k c : ℕ}

/-- The table `E` names, below `p₀`, a family of functions on `ω` with indices in `w` any two of
which differ from some coordinate on, and `ee` enumerates coins which decide them. -/
structure Names (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ) (E p₀ ee w : ZFSet.{u}) : Prop where
  E_mem : E ∈ M.carrier
  isTable : IsTable (randomPoset M.carrier κ hκ hω) E
  p_mem : p₀ ∈ (randomPoset M.carrier κ hκ hω).P
  functions : NamesFunctions (randomPoset M.carrier κ hκ hω).P w E p₀
  distinct : ∀ᵐ x ∂coinMeasure.{u}, x ∈ randomSet p₀ → ∀ ξ ∈ w, ∀ η ∈ w, ξ ≠ η →
    ∃ l : ℕ, ∀ k ≥ l, ∀ j, Reads (randomPoset M.carrier κ hκ hω).P E (entry ξ k j) x →
      ¬ Reads (randomPoset M.carrier κ hκ hω).P E (entry η k j) x
  w_mem : w ∈ M.carrier
  ee_mem : ee ∈ M.carrier
  enum_mem : ∀ ξ ∈ w, apply ee ξ ∈ funsIn M.carrier ZFSet.omega κ
  injection : ∀ ξ ∈ w, IsInjection ZFSet.omega κ (apply ee ξ)
  omega_subset : ∀ ξ ∈ w, ZFSet.omega ⊆ ran (apply ee ξ)
  supported : ∀ ξ ∈ w, ∀ z ∈ ZFSet.prod ZFSet.omega ZFSet.omega,
    Supported (randomPoset M.carrier κ hκ hω) E (apply ee ξ) (ZFSet.pair ξ z)

/-- The coins of the enumerations which occur in `p` have an index in `a`. -/
@[expose] def Avoids (M : Set ZFSet.{u}) (ee w a p : ZFSet.{u}) : Prop :=
  ∀ y ∈ M, Uses M y p → Old ee w y → Old ee a y

/-- A name for a number, functional below `q`, which only uses old coins of the enumerations. -/
@[expose] def IsGuess (P : ForcingPoset M.carrier) (ee w a q g : ZFSet.{u}) : Prop :=
  q ∈ P.P ∧ Avoids M.carrier ee w a q ∧
    (∀ p ∈ P.P, ∀ j : ℕ, ZFSet.pair p (en j) ∈ g → Avoids M.carrier ee w a p) ∧
    ∀ i j : ℕ, ∀ p ∈ P.P, ∀ p' ∈ P.P, ZFSet.pair p (en i) ∈ g → ZFSet.pair p' (en j) ∈ g →
      i ≠ j → ∀ r ∈ P.P, P.Le r q → P.Le r p → ¬ P.Le r p'

/-- The guess is correct at `k` with probability at least `2⁻⁽ⁿ⁺¹⁾` for the name with the
index `ξ`. -/
@[expose] def Likely (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ) (E p₀ ξ : ZFSet.{u}) (n k : ℕ)
    (q g : ZFSet.{u}) : Prop :=
  ∃ r ∈ (randomPoset M.carrier κ hκ hω).P, (randomPoset M.carrier κ hκ hω).Le r p₀ ∧
    DenseIn (randomPoset M.carrier κ hκ hω) (Agree (randomPoset M.carrier κ hκ hω) E ξ k q g) r ∧
    (r ∈ (randomPoset M.carrier κ hκ hω).P ∧ Large (n + 1) r)

/-- The type of the name with the index `ξ` belongs to the set with the code `c`, and some guess is
likely to be correct for all names whose types belong to this set. -/
@[expose] def Hit (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ) (ev : ZFSet.{u} → ZFSet.{u} → ℕ)
    (E p₀ ee w a : ZFSet.{u}) (n : ℕ) (ξ : ZFSet.{u}) (k c : ℕ) : Prop :=
  typeCode hκ hω ev E p₀ ee a ξ (n + 3) k ∈ fs c ∧ ∃ q ∈ M.carrier, ∃ g ∈ M.carrier,
    IsGuess (randomPoset M.carrier κ hκ hω) ee w a q g ∧
    ∀ η ∈ w, typeCode hκ hω ev E p₀ ee a η (n + 3) k ∈ fs c → Likely hκ hω E p₀ η n k q g

section Definability

variable {t s r v : (ℕ → ZFSet.{u}) → ZFSet.{u}} {b d f : (ℕ → ZFSet.{u}) → ℕ}

theorem definable_avoids (hee : ee ∈ M.carrier) (hw : w ∈ M.carrier) (ht : DefTerm M.carrier t)
    (hs : DefTerm M.carrier s) :
    DefinablePred M.carrier (fun ρ ↦ Avoids M.carrier ee w (t ρ) (s ρ)) := by
  unfold Avoids
  tvdef [ht, hs, definable2_uses, definable_old hee]

theorem definable_isGuess {P : ForcingPoset M.carrier} (hee : ee ∈ M.carrier) (hw : w ∈ M.carrier)
    (ht : DefTerm M.carrier t) (hs : DefTerm M.carrier s) (hr : DefTerm M.carrier r) :
    DefinablePred M.carrier (fun ρ ↦ IsGuess P ee w (t ρ) (s ρ) (r ρ)) := by
  unfold IsGuess
  tvdef [ht, hs, hr, definable_avoids hee hw, definable_le P, DefTerm.en]

private theorem definable_agree' {P : ForcingPoset M.carrier} (hE : E ∈ M.carrier)
    (ht : DefTerm M.carrier t) (hb : FilterMiller.Term M.carrier b) (hs : DefTerm M.carrier s)
    (hr : DefTerm M.carrier r) (hv : DefTerm M.carrier v) :
    DefinablePred M.carrier (fun ρ ↦ Agree P E (t ρ) (b ρ) (s ρ) (r ρ) (v ρ)) := by
  unfold Agree
  tvdef [ht, hb, hs, hr, hv, definable_entry, definable_le P, DefTerm.en]

theorem definable_likely (hE : E ∈ M.carrier) (hp : p₀ ∈ M.carrier) (ht : DefTerm M.carrier t)
    (hb : FilterMiller.Term M.carrier b) (hd : FilterMiller.Term M.carrier d)
    (hs : DefTerm M.carrier s) (hr : DefTerm M.carrier r) :
    DefinablePred M.carrier (fun ρ ↦ Likely hκ hω E p₀ (t ρ) (b ρ) (d ρ) (s ρ) (r ρ)) := by
  unfold Likely DenseIn
  tvdef [ht, hb, hd, hs, hr, definable_agree' hE, definable_le _, definable_large]

theorem definable_hit (hE : E ∈ M.carrier) (hp : p₀ ∈ M.carrier) (hee : ee ∈ M.carrier)
    (hw : w ∈ M.carrier) (hev : Definable3 M.carrier (fun n x y ↦ de ℕ n = ev x y))
    (ht : DefTerm M.carrier t) (hb : FilterMiller.Term M.carrier b) (hs : DefTerm M.carrier s)
    (hd : FilterMiller.Term M.carrier d) (hf : FilterMiller.Term M.carrier f) :
    DefinablePred M.carrier
      (fun ρ ↦ Hit hκ hω ev E p₀ ee w (t ρ) (b ρ) (s ρ) (d ρ) (f ρ)) := by
  unfold Hit
  tvdef [ht, hb, hs, hd, hf, definable_isGuess hee hw, definable_likely hE hp,
    term_typeCode hE hp hee hev]

end Definability

private theorem definable1_agree {P : ForcingPoset M.carrier} (hE : E ∈ M.carrier)
    (hξ : ξ ∈ M.carrier) (hq : q ∈ M.carrier) (hg : g ∈ M.carrier) :
    Definable1 M.carrier (Agree P E ξ k q g) :=
  definable_agree' hE (.const hξ) (.const k) (.const hq) (.const hg) (.var 0)

/-- A guess has at most one value at almost every point of its condition. -/
theorem IsGuess.ae_unique (h : IsGuess (randomPoset M.carrier κ hκ hω) ee w a q g) :
    ∀ᵐ x ∂coinMeasure.{u}, x ∈ randomSet q → ∀ i j : ℕ,
      Reads (randomPoset M.carrier κ hκ hω).P g (en i) x →
      Reads (randomPoset M.carrier κ hκ hω).P g (en j) x → i = j := by
  filter_upwards [ae_generic hκ hω] with x hx hxq i j ⟨p, hp, hxp, hi⟩ ⟨p', hp', hxp', hj⟩
  by_contra hij
  obtain ⟨s, hs, hsp, hsp'⟩ := hx.directed (p := p) (q := p') ⟨hp, hxp⟩ ⟨hp', hxp'⟩
  obtain ⟨r, hr, hrs, hrq⟩ := hx.directed (p := s) (q := q) hs ⟨h.1, hxq⟩
  exact h.2.2.2 i j p hp p' hp' hi hj hij r hr.1 hrq (hrs.trans hsp) (hrs.trans hsp')

private theorem measure_points_agree (hE : IsTable (randomPoset M.carrier κ hκ hω) E)
    (hq : q ∈ (randomPoset M.carrier κ hκ hω).P) :
    coinMeasure.real (randomSet p₀ ∩ points (randomPoset M.carrier κ hκ hω).P
        (Agree (randomPoset M.carrier κ hκ hω) E ξ k q g)) =
      coinMeasure.real (randomSet p₀ ∩ Correct (randomPoset M.carrier κ hκ hω).P E ξ k q g) := by
  refine measureReal_congr ?_
  filter_upwards [ae_points_agree (ξ := ξ) (k := k) (g := g) hE hq] with x hx
  exact and_congr_right fun _ ↦ hx

private theorem Likely.le (H : Names hκ hω E p₀ ee w) (hξ : ξ ∈ w)
    (hq : q ∈ (randomPoset M.carrier κ hκ hω).P) (hg : g ∈ M.carrier)
    (h : Likely hκ hω E p₀ ξ n k q g) : (2 ^ (n + 1) : ℝ)⁻¹ ≤
      coinMeasure.real (randomSet p₀ ∩ Correct (randomPoset M.carrier κ hκ hω).P E ξ k q g) := by
  obtain ⟨r, hr, hrp, hd, hl⟩ := h
  rw [← measure_points_agree H.isTable hq]
  exact large_le (definable1_agree H.E_mem (trans H.w_mem hξ) (trans (ForcingPoset.P_mem _) hq) hg)
    (fun _ _ h h' ↦ h'.down H.isTable h) hrp hd hl.2

/-- **Realized sets of types are sparse.** From some coordinate on, more than `2ⁿ⁺²` names do not
have all their types in one realized set. -/
theorem exists_not_hit (H : Names hκ hω E p₀ ee w) (a : ZFSet.{u}) (n : ℕ) (F : Finset ZFSet.{u})
    (hF : ∀ ξ ∈ F, ξ ∈ w) (hc : 2 ^ (n + 2) < F.card) :
    ∃ N, ∀ k ≥ N, ∀ c, ∃ ξ ∈ F, ¬ Hit hκ hω ev E p₀ ee w a n ξ k c := by
  let P := randomPoset M.carrier κ hκ hω
  let B (k : ℕ) : Set (ZFSet.{u} → Bool) := randomSet p₀ ∩ ⋃ ξ ∈ F, ⋃ η ∈ F, ⋃ _ : ξ ≠ η, ⋃ j,
    {x | Reads P.P E (entry ξ k j) x} ∩ {x | Reads P.P E (entry η k j) x}
  have hBm (k : ℕ) : MeasurableSet (B k) := (measurableSet_randomSet H.p_mem).inter
    (Finset.measurableSet_biUnion _ fun ξ _ ↦ Finset.measurableSet_biUnion _ fun η _ ↦
      .iUnion fun _ ↦ .iUnion fun j ↦ (measurableSet_reads _).inter (measurableSet_reads _))
  let D (N : ℕ) : Set (ZFSet.{u} → Bool) := ⋃ k ≥ N, B k
  have hDm (N : ℕ) : MeasurableSet (D N) := .iUnion fun k ↦ .iUnion fun _ ↦ hBm k
  have hanti : Antitone D := fun i j hij x hx ↦ by
    obtain ⟨k, hk, hx⟩ := Set.mem_iUnion₂.mp hx
    exact Set.mem_iUnion₂.mpr ⟨k, hij.trans hk, hx⟩
  have hnull : coinMeasure (⋂ N, D N) = 0 := by
    refine measure_eq_zero_iff_ae_notMem.mpr ?_
    filter_upwards [H.distinct] with x hx hxD
    have hxp : x ∈ randomSet p₀ := by
      obtain ⟨k, -, h⟩ := Set.mem_iUnion₂.mp (Set.mem_iInter.mp hxD 0)
      exact h.1
    have hl (ξ η : ZFSet.{u}) : ∃ l : ℕ, ξ ∈ F → η ∈ F → ξ ≠ η → ∀ k ≥ l, ∀ j,
        Reads P.P E (entry ξ k j) x → ¬ Reads P.P E (entry η k j) x := by
      by_cases h : ξ ∈ F ∧ η ∈ F ∧ ξ ≠ η
      · obtain ⟨l, hl⟩ := hx hxp ξ (hF ξ h.1) η (hF η h.2.1) h.2.2
        exact ⟨l, fun _ _ _ ↦ hl⟩
      · exact ⟨0, fun h1 h2 h3 ↦ (h ⟨h1, h2, h3⟩).elim⟩
    choose l hl using hl
    obtain ⟨k, hk, -, h⟩ := Set.mem_iUnion₂.mp
      (Set.mem_iInter.mp hxD (F.sup fun ξ ↦ F.sup fun η ↦ l ξ η))
    simp only [Set.mem_iUnion] at h
    obtain ⟨ξ, hξ, η, hη, hne, j, h1, h2⟩ := h
    refine hl ξ η hξ hη hne k (le_trans ?_ hk) j h1 h2
    exact (Finset.le_sup (f := fun η ↦ l ξ η) hη).trans
      (Finset.le_sup (f := fun ξ ↦ F.sup fun η ↦ l ξ η) hξ)
  obtain ⟨N, hN⟩ : ∃ N, coinMeasure.real (D N) < (2 ^ (n + 2) : ℝ)⁻¹ := by
    have h := tendsto_measure_iInter_atTop (μ := coinMeasure.{u})
      (fun J ↦ (hDm J).nullMeasurableSet) hanti ⟨0, measure_ne_top _ _⟩
    rw [hnull] at h
    have h := (ENNReal.tendsto_toReal ENNReal.zero_ne_top).comp h
    exact ((tendsto_order.mp h).2 _ (by simp)).exists
  refine ⟨N, fun k hk c ↦ ?_⟩
  by_contra! hall
  obtain ⟨ξ₀, hξ₀⟩ := Finset.card_pos.mp ((Nat.zero_le _).trans_lt hc)
  obtain ⟨-, q, hqM, g, hg, hG, hl⟩ := hall ξ₀ hξ₀
  have hB : coinMeasure.real (B k) < (2 ^ (n + 2) : ℝ)⁻¹ :=
    (measureReal_mono (Set.subset_iUnion₂_of_subset k hk subset_rfl)).trans_lt hN
  let A (ξ : ZFSet.{u}) := (randomSet p₀ ∩ Correct P.P E ξ k q g) \ B k
  have hAm (ξ : ZFSet.{u}) : MeasurableSet (A ξ) :=
    ((measurableSet_randomSet H.p_mem).inter (measurableSet_correct hG.1)).diff (hBm k)
  have hA (ξ : ZFSet.{u}) (hξ : ξ ∈ F) : (2 ^ (n + 2) : ℝ)⁻¹ ≤ coinMeasure.real (A ξ) := by
    have h1 := (hl ξ (hF ξ hξ) (hall ξ hξ).1).le H (hF ξ hξ) hG.1 hg
    have h3 : coinMeasure.real (randomSet p₀ ∩ Correct P.P E ξ k q g) ≤
        coinMeasure.real (A ξ) + coinMeasure.real (B k) :=
      (measureReal_mono fun x hx ↦ by
        by_cases h : x ∈ B k
        exacts [.inr h, .inl ⟨hx, h⟩]).trans (measureReal_union_le _ _)
    have h4 : (2 ^ (n + 1) : ℝ)⁻¹ = (2 ^ (n + 2))⁻¹ + (2 ^ (n + 2))⁻¹ := by
      rw [pow_succ _ (n + 1), mul_inv]
      ring
    linarith
  have hd : Set.Pairwise (F : Set ZFSet.{u}) (Function.onFun (AEDisjoint coinMeasure) A) := by
    intro ξ hξ η hη hne
    refine measure_eq_zero_iff_ae_notMem.mpr ?_
    filter_upwards [hG.ae_unique] with x hx ⟨⟨⟨h1, h2, i, h3, h4⟩, h5⟩, ⟨⟨_, _, j, h6, h7⟩, _⟩⟩
    obtain rfl := hx h2 i j h4 h7
    refine h5 ⟨h1, ?_⟩
    simp only [Set.mem_iUnion]
    exact ⟨ξ, hξ, η, hη, hne, i, h3, h6⟩
  have h5 : (F.card : ℝ) * (2 ^ (n + 2))⁻¹ ≤ 1 := by
    calc (F.card : ℝ) * (2 ^ (n + 2))⁻¹ = ∑ _ξ ∈ F, (2 ^ (n + 2) : ℝ)⁻¹ := by simp
      _ ≤ ∑ ξ ∈ F, coinMeasure.real (A ξ) := Finset.sum_le_sum hA
      _ = coinMeasure.real (⋃ ξ ∈ F, A ξ) :=
        (measureReal_biUnion_finset₀ hd fun ξ _ ↦ (hAm ξ).nullMeasurableSet).symm
      _ ≤ 1 := measureReal_le_one
  rw [mul_inv_le_iff₀ (by positivity), one_mul] at h5
  exact hc.not_ge (by exact_mod_cast h5)

/-- Each name has finite tables. -/
theorem Names.exists_isApprox (H : Names hκ hω E p₀ ee w) (hξ : ξ ∈ w) (n k : ℕ) :
    ∃ m d, IsApprox hκ hω E p₀ ξ (apply ee ξ) n k m d :=
  RandomTable.exists_isApprox H.E_mem H.isTable H.functions hξ (trans H.w_mem hξ)
    (H.enum_mem ξ hξ) (H.injection ξ hξ) (H.omega_subset ξ hξ) (H.supported ξ hξ) n k

/-- If a guess is correct for a name with probability at least `2⁻ⁿ`, then it is likely to be
correct for all names of the same type. -/
theorem likely_of_typeCode_eq (H : Names hκ hω E p₀ ee w) (ha : Avoids M.carrier ee w a p₀)
    (hinj : ∀ ζ ∈ a, ∀ ζ' ∈ a, ev a ζ = ev a ζ' → ζ = ζ')
    (hG : IsGuess (randomPoset M.carrier κ hκ hω) ee w a q g) (hg : g ∈ M.carrier)
    (hξ : ξ ∈ w) (hη : η ∈ w)
    (h : typeCode hκ hω ev E p₀ ee a ξ (n + 3) k = typeCode hκ hω ev E p₀ ee a η (n + 3) k)
    (hn : (2 ^ n : ℝ)⁻¹ ≤ coinMeasure.real
      (randomSet p₀ ∩ Correct (randomPoset M.carrier κ hκ hω).P E ξ k q g)) :
    Likely hκ hω E p₀ η n k q g := by
  obtain ⟨m, d, h1, h2, h3⟩ := typeCode_eq hinj (H.exists_isApprox hξ (n + 3) k)
    (H.exists_isApprox hη (n + 3) k) h
  have hM {ξ : ZFSet.{u}} (hξ : ξ ∈ w) : ξ ∈ M.carrier := trans H.w_mem hξ
  have hav {p : ZFSet.{u}} (hp : Avoids M.carrier ee w a p) (y : ZFSet.{u}) (hy : y ∈ M.carrier)
      (hu : Uses M.carrier y p) : ¬ (Old ee w y ∧ ¬ Old ee a y) := fun h ↦ h.2 (hp y hy hu h.1)
  have hle := measure_correct_le (g := g) H.E_mem H.isTable H.functions H.p_mem hG.1 hξ (hM hξ)
    (hM hη) (apply_mem H.ee_mem (hM hξ)) (H.injection ξ hξ) (apply_mem H.ee_mem (hM hη))
    (H.injection η hη) h1 h2 (D := fun y ↦ Old ee w y ∧ ¬ Old ee a y)
    (fun i hi ↦ (h3 i hi).imp id fun h ↦
      ⟨⟨⟨ξ, hξ, i, rfl⟩, h.1⟩, ⟨⟨η, hη, i, rfl⟩, h.2⟩⟩)
    (hav ha) (hav hG.2.1) fun p hp j hj ↦ hav (hG.2.2.1 p hp j hj)
  rw [← measure_points_agree (ξ := η) H.isTable hG.1] at hle
  have h4 : 2 * (2 ^ (n + 3) : ℝ)⁻¹ = (2 ^ n)⁻¹ / 4 := by
    rw [pow_add, mul_inv]
    ring
  have h5 : (2 ^ (n + 1) : ℝ)⁻¹ = (2 ^ n)⁻¹ / 2 := by
    rw [pow_succ, mul_inv]
    ring
  have h6 : (0 : ℝ) < (2 ^ n)⁻¹ := by positivity
  rw [h4] at hle
  have h7 : (2 ^ (n + 1) : ℝ)⁻¹ < coinMeasure.real (randomSet p₀ ∩ points
      (randomPoset M.carrier κ hκ hω).P
        (Agree (randomPoset M.carrier κ hκ hω) E η k q g)) := by
    rw [h5]
    generalize (2 ^ n : ℝ)⁻¹ = y at *
    linarith
  obtain ⟨r, hrp, hr, hl⟩ := exists_large (n := n + 1)
    (definable1_agree H.E_mem (hM hη) (trans (ForcingPoset.P_mem _) hG.1) hg)
    (fun _ _ h h' ↦ h'.down H.isTable h) H.p_mem h7
  exact ⟨r, hrp.mem_left, hrp, hr, hrp.mem_left, hl⟩

end TopologyByExample.Forcing.RandomTable
