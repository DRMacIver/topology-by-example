/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.NameAut
public import TopologyByExample.Forcing.RandomAutomorphisms.Reading
public import TopologyByExample.Forcing.RandomSouslin.Compare
public import TopologyByExample.Forcing.RandomSouslin.RandomMeasure
public import Mathlib.Probability.ConditionalProbability
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Submodels.HTheta
import all TopologyByExample.Forcing.RandomSouslin.RandomMeasure
import all TopologyByExample.Forcing.RandomExtension.PartitionGeneric
import all TopologyByExample.Forcing.ColumnModels.RandomValues

/-!
# Sequences of clopen sets of coin tosses

Let `N` be a transitive model and `κ` a set in `N`. A sequence of coordinates `a` in `N` gives the
independent events "the coin at `a i` shows one". We consider the sequences of Boolean combinations
of such events which are given by a sequence in `N`. The measure is the measure of independent fair
coins, conditioned on a closed set given by `N`. These sequences form an `EventModel`.

* `cyl a`: the events of a sequence of coordinates;
* `ClosedIn N κ K`: the set `K` is the intersection of a sequence of clopen sets given in `N`;
* `clopenEvents`: the model of events;
* `closedIn_randomSet`: the set of a condition of the random forcing is closed in this sense.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel Forcing.FilterMiller MeasureTheory Filter Topology

/-! ### Boolean combinations of Boolean combinations -/

section Gen

variable {N : Set ZFSet.{u}} [TransitiveModel N] {Ω : Type v} {Y e : ℕ → Set Ω}

private theorem var (i : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ i)) := .ofDef (.var i)

/-- Boolean combinations of generated events are definable from the generators. -/
theorem EvTerm.combo_gen (he : e ∈ gen N Y) {t : (ℕ → ZFSet.{u}) → ℕ × Finset ℕ}
    (ht : Term N t) : EvTerm N Y (fun ρ ↦ RandomAutomorphisms.combo e (t ρ)) := by
  -- the trace is not the set coded by `w`
  have h1 : EvTerm N Y (fun ρ : ℕ → ZFSet.{u} ↦ {ω | ∃ i ∈ Finset.range (t fun n ↦ ρ (n + 1)).1,
      ω ∈ {ω | ω ∈ e i ↔ ω ∈ {_ω : Ω | i ∈ (Coded.dec (de ℕ (ρ 0)) : Finset ℕ)}}ᶜ}) := by
    refine EvTerm.exists_mem (.finset (.of_iff (Term.lt (var 0) ht.shift.shift.fst)
      fun _ _ ↦ Finset.mem_range.symm)) (EvTerm.compl (EvTerm.iff (evTerm_of_gen he (var 0)) ?_))
    exact EvTerm.prop (Term.finMem (var 0) (Term.dec (var 1)))
  have h2 : EvTerm N Y (fun ρ : ℕ → ZFSet.{u} ↦ {ω | ∃ w ∈ codes (t ρ).1 ∩ (t ρ).2,
      ω ∈ {ω | ∃ i ∈ Finset.range (t ρ).1,
        ω ∈ {ω | ω ∈ e i ↔ ω ∈ {_ω : Ω | i ∈ (Coded.dec w : Finset ℕ)}}ᶜ}ᶜ}) := by
    refine EvTerm.exists_mem (.finset (.of_iff (.and (Term.finMem (var 0)
      (Term.codes ht.shift.fst)) (Term.finMem (var 0) ht.shift.snd))
      fun _ _ ↦ Finset.mem_inter.symm)) h1.compl
  refine h2.congr fun ρ ↦ ?_
  ext ω
  simp only [Set.mem_ofPred_eq, Set.mem_compl_iff, not_exists, not_and, not_not, Finset.mem_range,
    Finset.mem_inter, RandomAutomorphisms.combo]
  constructor
  · rintro ⟨w, ⟨hw, hwS⟩, h⟩
    have h3 : trace e (t ρ).1 ω = Coded.dec w := by
      ext i
      rw [mem_trace]
      exact ⟨fun h4 ↦ (h i h4.1).mp h4.2, fun h4 ↦
        ⟨mem_codes.mp hw i h4, (h i (mem_codes.mp hw i h4)).mpr h4⟩⟩
    rwa [h3, Coded.enc_dec]
  · intro h
    refine ⟨_, ⟨trace_mem_codes _ _ _, h⟩, fun i hi ↦ ?_⟩
    rw [Coded.dec_enc, mem_trace, and_iff_right hi]

theorem combo_mem_gen (he : e ∈ gen N Y) {t : ℕ → ℕ × Finset ℕ} (ht : RealFun N t) :
    (fun n ↦ combo e (t n)) ∈ gen N Y :=
  gen_of_evTerm (EvTerm.combo_gen he (Term.app ht (var 0)))

theorem gen_trans {A : ℕ → Set Ω} (he : e ∈ gen N Y) (hA : A ∈ gen N e) : A ∈ gen N Y := by
  obtain ⟨t, ht, rfl⟩ := hA
  exact combo_mem_gen he ht

theorem self_mem_gen : Y ∈ gen N Y := gen_of_evTerm (EvTerm.base (var 0))

end Gen

/-! ### The number of elements of a finite set -/

section Card

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- The number of elements of a definable finite set is definable. -/
theorem Term.card {f : (ℕ → ZFSet.{u}) → Finset ℕ} (hf : Term N f) :
    Term N (fun ρ ↦ (f ρ).card) := by
  classical
  let g (F : Finset ℕ) (n : ℕ) : ℕ :=
    Nat.rec (motive := fun _ ↦ ℕ) 0 (fun k v ↦ if k ∈ F then v + 1 else v) n
  have hg (F : Finset ℕ) (n : ℕ) : g F n = (F.filter (· < n)).card := by
    induction n with
    | zero => simp [g]
    | succ n ih =>
      have h1 : g F (n + 1) = if n ∈ F then g F n + 1 else g F n := rfl
      rw [h1, ih]
      split_ifs with h
      · rw [← Finset.card_insert_of_notMem (a := n) (by simp)]
        congr 1
        ext i
        simp only [Finset.mem_insert, Finset.mem_filter]
        constructor
        · rintro (rfl | ⟨h2, h3⟩)
          · exact ⟨h, Nat.lt_succ_self _⟩
          · exact ⟨h2, h3.trans (Nat.lt_succ_self _)⟩
        · rintro ⟨h2, h3⟩
          exact (Nat.lt_succ_iff_lt_or_eq.mp h3).elim (fun h4 ↦ .inr ⟨h2, h4⟩) .inl
      · congr 1
        ext i
        simp only [Finset.mem_filter]
        refine and_congr_right fun h2 ↦ ⟨fun h3 ↦ h3.trans (Nat.lt_succ_self _), fun h3 ↦ ?_⟩
        exact (Nat.lt_succ_iff_lt_or_eq.mp h3).resolve_right fun h4 ↦ h (h4 ▸ h2)
  have h1 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ∃ n : ℕ,
      (∀ i : ℕ, i ∈ f (fun k ↦ ρ (k + 1)) → i < n) ∧ de ℕ (ρ 0) = g (f fun k ↦ ρ (k + 1)) n) := by
    refine ex_coded (.and (all_coded (.imp (Term.finMem (var 0) hf.shift.shift.shift)
      (Term.lt (var 0) (var 1)))) (Term.eq (var 1) ?_))
    refine Term.natRec (s := fun k v ρ ↦ if k ∈ f (fun k ↦ ρ (k + 2)) then v + 1 else v)
      (.const 0) (Term.ite (Term.finMem (var 0) hf.shift.shift.shift.shift) (var 1).succ (var 1))
      (var 0)
  refine h1.of_iff fun ρ _ ↦ ?_
  constructor
  · rintro ⟨n, hn, h⟩
    rw [h, hg, Finset.filter_true_of_mem hn]
  · intro h
    have h2 : ∀ i ∈ f (fun k ↦ ρ (k + 1)), i < (f fun k ↦ ρ (k + 1)).sup id + 1 :=
      fun i hi ↦ Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
    refine ⟨_, h2, h.trans ?_⟩
    exact ((hg _ _).trans (congrArg Finset.card (Finset.filter_true_of_mem h2))).symm

end Card

/-! ### Coordinates -/

/-- The events "the coin at `a i` shows one". -/
def cyl (a : ℕ → ZFSet.{u}) (i : ℕ) : Set (ZFSet.{u} → Bool) := {x | x (a i) = true}

theorem measurableSet_cyl (a : ℕ → ZFSet.{u}) (i : ℕ) : MeasurableSet (cyl a i) :=
  (measurable_pi_apply (a i) : Measurable fun x : ZFSet.{u} → Bool ↦ x (a i))
    (measurableSet_singleton true)

section Coin

variable {a : ℕ → ZFSet.{u}}

private theorem coin_trace (ha : a.Injective) (m : ℕ) {v : Finset ℕ} (hv : v ⊆ Finset.range m) :
    coinMeasure.real {x | trace (cyl a) m x = v} = 1 / 2 ^ m := by
  classical
  have h1 : {x : ZFSet.{u} → Bool | trace (cyl a) m x = v} =
      {x | (fun i : Fin m ↦ x (a i)) = fun i : Fin m ↦ decide (i.val ∈ v)} := by
    ext x
    simp only [Set.mem_ofPred_eq, Finset.ext_iff, mem_trace, funext_iff, cyl]
    constructor
    · intro h i
      have := h i
      rw [and_iff_right i.isLt] at this
      rw [Bool.eq_iff_iff, this, decide_eq_true_iff]
    · intro h i
      constructor
      · rintro ⟨hi, h2⟩
        have := h ⟨i, hi⟩
        rw [h2] at this
        exact decide_eq_true_iff.mp this.symm
      · intro hi
        have hm := Finset.mem_range.mp (hv hi)
        exact ⟨hm, (h ⟨i, hm⟩).trans (decide_eq_true_iff.mpr hi)⟩
  rw [h1, measureReal_def, coinMeasure_word (a := fun i : Fin m ↦ a i)
    fun i j h ↦ Fin.ext (ha h)]
  simp

/-- The measure of a Boolean combination of independent events. -/
theorem coin_combo (ha : a.Injective) (t : ℕ × Finset ℕ) :
    coinMeasure.real (combo (cyl a) t) = (codes t.1 ∩ t.2).card / 2 ^ t.1 := by
  have h1 : combo (cyl a) t =
      ⋃ w ∈ codes t.1 ∩ t.2, {x | trace (cyl a) t.1 x = Coded.dec w} := by
    ext x
    simp only [combo, Set.mem_ofPred_eq, Set.mem_iUnion, Finset.mem_inter]
    constructor
    · exact fun h ↦ ⟨_, ⟨trace_mem_codes _ _ _, h⟩, (Coded.dec_enc _).symm⟩
    · rintro ⟨w, ⟨-, hw⟩, h⟩
      rwa [h, Coded.enc_dec]
  rw [h1, measureReal_biUnion_finset]
  · rw [Finset.sum_congr rfl fun w hw ↦ coin_trace ha t.1 fun i hi ↦
      Finset.mem_range.mpr (mem_codes.mp (Finset.mem_inter.mp hw).1 i hi)]
    rw [Finset.sum_const, nsmul_eq_mul, mul_one_div]
  · intro w _ w' _ hne
    refine Set.disjoint_left.mpr fun x hx hx' ↦ hne ?_
    have h2 : (Coded.dec w : Finset ℕ) = Coded.dec w' := Eq.trans (Eq.symm hx) hx'
    rw [← Coded.enc_dec (α := Finset ℕ) w, h2, Coded.enc_dec]
  · exact fun w _ ↦ measurableSet_trace (measurableSet_cyl a) t.1 (· = Coded.dec w)

end Coin

section Coordinates

variable {N : Set ZFSet.{u}} [TransitiveModel N] {κ : ZFSet.{u}} {a b : ℕ → ZFSet.{u}}

/-- Two sequences of coordinates are contained in one sequence. -/
theorem Coord.exists_cover (hκ : κ ∈ N) (hω : ZFSet.omega ⊆ κ) (ha : Coord N κ a)
    (hb : Coord N κ b) :
    ∃ d, Coord N κ d ∧ Set.range a ⊆ Set.range d ∧ Set.range b ⊆ Set.range d := by
  obtain ⟨e, he, hei, hea⟩ := ha
  obtain ⟨f, hf, hfi, hfb⟩ := hb
  have hr {g : ZFSet.{u}} (hg : ZFSet.IsFunc ZFSet.omega κ g) : ran g ⊆ κ := fun x hx ↦ by
    obtain ⟨i, hi⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hg.1 hi)).2
  obtain ⟨d, hd, hdi, hdr⟩ := rnd_exists_enum_of_isCountableIn
    (U := ZFSet.omega ∪ (ran e ∪ ran f)) hκ
    (union_mem omega_mem (union_mem (ran_mem he) (ran_mem hf)))
    (fun x hx ↦ ZFSet.mem_union.mpr (.inl hx))
    (fun x hx ↦ (ZFSet.mem_union.mp hx).elim (fun h ↦ hω h) fun h ↦
      (ZFSet.mem_union.mp h).elim (fun h ↦ hr hei.1 h) fun h ↦ hr hfi.1 h)
    (isCountableIn_union omega_mem (union_mem (ran_mem he) (ran_mem hf))
      (hasInjectionIn_of_subset omega_mem fun _ h ↦ h)
      (isCountableIn_union (ran_mem he) (ran_mem hf) (isCountableIn_ran_of_isFunc_omega he hei.1)
        (isCountableIn_ran_of_isFunc_omega hf hfi.1)))
  have hdM := ((mem_funsIn omega_mem hκ).mp hd).1
  have hc {g : ZFSet.{u}} {c : ℕ → ZFSet.{u}} (hg : IsInjection ZFSet.omega κ g)
      (hgc : ∀ i, c i = apply g (zfNat i)) (h : ran g ⊆ ran d) :
      Set.range c ⊆ Set.range fun i ↦ apply d (zfNat i) := by
    rintro _ ⟨i, rfl⟩
    obtain ⟨j, hj⟩ := mem_ran.mp (h (mem_ran.mpr ⟨_, pair_place hg i⟩))
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hdi.1.1 hj)).1
    refine ⟨j, ?_⟩
    rw [hgc]
    exact apply_eq_of_mem (isFunction_of_isFunc hdi.1) hj
  refine ⟨_, ⟨d, hdM, hdi, fun _ ↦ rfl⟩, hc hei hea fun x hx ↦ ?_, hc hfi hfb fun x hx ↦ ?_⟩
  · exact hdr ▸ ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl hx)))
  · exact hdr ▸ ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr hx)))

/-- The events of a sequence of coordinates are among those of a larger sequence. -/
theorem Coord.cyl_mem_gen (hκ : κ ∈ N) (ha : Coord N κ a) (hb : Coord N κ b)
    (h : Set.range a ⊆ Set.range b) : cyl a ∈ gen N (cyl b) := by
  obtain ⟨j, hj, h1⟩ := exists_real_choice (ha.real_eq hκ hb)
  have h2 : ∀ i, cyl b (j i) = cyl a i := fun i ↦ by
    obtain ⟨k, hk⟩ := h ⟨i, rfl⟩
    have : a i = b (j i) := h1 i ⟨k, hk.symm⟩
    rw [cyl, cyl, this]
  exact gen_of_evTerm ((EvTerm.base (Term.app hj (var 0))).congr fun ρ ↦ h2 _)

end Coordinates

/-! ### The model of events -/

section Model

variable {N : Set ZFSet.{u}} [TransitiveModel N] {κ : ZFSet.{u}} {K : Set (ZFSet.{u} → Bool)}

/-- The set `K` is the intersection of a sequence of clopen sets which belongs to `N`. -/
def ClosedIn (N : Set ZFSet.{u}) [TransitiveModel N] (κ : ZFSet.{u})
    (K : Set (ZFSet.{u} → Bool)) : Prop :=
  ∃ b, Coord N κ b ∧ ∃ s ∈ gen N (cyl b), K = ⋂ n, s n

/-- The sequences of clopen sets which belong to `N`. -/
def clopenSeqs (N : Set ZFSet.{u}) [TransitiveModel N] (κ : ZFSet.{u}) :
    Set (ℕ → Set (ZFSet.{u} → Bool)) :=
  {e | ∃ a, Coord N κ a ∧ e ∈ gen N (cyl a)}

omit [TransitiveModel N] in
theorem measurableSet_of_mem_gen {a : ℕ → ZFSet.{u}} {e : ℕ → Set (ZFSet.{u} → Bool)}
    (he : e ∈ gen N (cyl a)) (n : ℕ) : MeasurableSet (e n) := by
  obtain ⟨t, -, rfl⟩ := he
  exact measurableSet_trace (measurableSet_cyl a) _ fun v ↦ Coded.enc v ∈ (t n).2

theorem ClosedIn.measurableSet (hK : ClosedIn N κ K) : MeasurableSet K := by
  obtain ⟨b, -, s, hs, rfl⟩ := hK
  exact .iInter fun n ↦ measurableSet_of_mem_gen hs n

theorem clopenSeqs_closed {e : ℕ → Set (ZFSet.{u} → Bool)} (he : e ∈ clopenSeqs N κ)
    {t : ℕ → ℕ × Finset ℕ} (ht : RealFun N t) : (fun n ↦ combo e (t n)) ∈ clopenSeqs N κ := by
  obtain ⟨a, ha, he⟩ := he
  exact ⟨a, ha, combo_mem_gen he ht⟩

theorem clopenSeqs_merge (hκ : κ ∈ N) (hω : ZFSet.omega ⊆ κ) {e e' : ℕ → Set (ZFSet.{u} → Bool)}
    (he : e ∈ clopenSeqs N κ) (he' : e' ∈ clopenSeqs N κ) :
    ∃ d ∈ clopenSeqs N κ, (∀ n, d (2 * n) = e n) ∧ ∀ n, d (2 * n + 1) = e' n := by
  classical
  obtain ⟨a, ha, he⟩ := he
  obtain ⟨b, hb, he'⟩ := he'
  obtain ⟨c, hc, hac, hbc⟩ := ha.exists_cover hκ hω hb
  obtain ⟨t, ht, rfl⟩ := gen_trans (ha.cyl_mem_gen hκ hc hac) he
  obtain ⟨t', ht', rfl⟩ := gen_trans (hb.cyl_mem_gen hκ hc hbc) he'
  have h1 : Real N {p : ℕ × ℕ × Finset ℕ |
      ∃ n, p.1 = 2 * n ∧ p.2 = t n ∨ p.1 = 2 * n + 1 ∧ p.2 = t' n} := by
    have x : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ × Finset ℕ) (ρ 1)) := .ofDef (.var 1)
    exact STerm.real (.setOf (ex_coded (.or
      (.and (Term.eq x.fst (.mul (.const 2) (var 0))) (Term.eq x.snd (Term.app ht (var 0))))
      (.and (Term.eq x.fst (.succ (.mul (.const 2) (var 0))))
        (Term.eq x.snd (Term.app ht' (var 0)))))))
  obtain ⟨r, hr, h2⟩ := exists_real_choice h1
  refine ⟨_, ⟨c, hc, r, hr, rfl⟩, fun n ↦ ?_, fun n ↦ ?_⟩
  · obtain ⟨n', h3 | h3⟩ := h2 (2 * n) ⟨t n, n, .inl ⟨rfl, rfl⟩⟩
    · obtain rfl : n = n' := by have := h3.1; dsimp only at this; omega
      exact congrArg _ h3.2
    · have := h3.1
      dsimp only at this
      omega
  · obtain ⟨n', h3 | h3⟩ := h2 (2 * n + 1) ⟨t' n, n, .inr ⟨rfl, rfl⟩⟩
    · have := h3.1
      dsimp only at this
      omega
    · obtain rfl : n = n' := by have := h3.1; dsimp only at this; omega
      exact congrArg _ h3.2

/-- A strict inequality between limits has a gap. -/
private theorem lt_iff_gap {x y : ℕ → ℝ} {x₀ y₀ : ℝ} (hx : Tendsto x atTop (𝓝 x₀))
    (hy : Tendsto y atTop (𝓝 y₀)) :
    x₀ < y₀ ↔ ∃ k n₀ : ℕ, ∀ n, n₀ ≤ n → x n + 1 / (k + 1) ≤ y n := by
  constructor
  · intro h
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt (sub_pos.mpr h)
    have h1 : ∀ᶠ n in atTop, 1 / ((k : ℝ) + 1) < y n - x n :=
      (hy.sub hx).eventually (lt_mem_nhds hk)
    obtain ⟨n₀, hn₀⟩ := eventually_atTop.mp h1
    exact ⟨k, n₀, fun n hn ↦ by linarith [hn₀ n hn]⟩
  · rintro ⟨k, n₀, h⟩
    have h1 : x₀ + 1 / ((k : ℝ) + 1) ≤ y₀ := le_of_tendsto_of_tendsto (hx.add_const _) hy
      (eventually_atTop.mpr ⟨n₀, h⟩)
    have : 0 < 1 / ((k : ℝ) + 1) := by positivity
    linarith

private theorem gap_iff {p q k c c' m m' : ℕ} :
    (p : ℝ) * (c / 2 ^ m) + 1 / (k + 1) ≤ q * (c' / 2 ^ m') ↔
      p * c * 2 ^ m' * (k + 1) + 2 ^ m * 2 ^ m' ≤ q * c' * 2 ^ m * (k + 1) := by
  have h1 : (p : ℝ) * (c / 2 ^ m) + 1 / (k + 1) =
      (p * c * 2 ^ m' * (k + 1) + 2 ^ m * 2 ^ m') / (2 ^ m * 2 ^ m' * (k + 1)) := by
    field_simp
  have h2 : (q : ℝ) * (c' / 2 ^ m') =
      (q * c' * 2 ^ m * (k + 1)) / (2 ^ m * 2 ^ m' * (k + 1)) := by
    field_simp
  rw [h1, h2, div_le_div_iff_of_pos_right (by positivity)]
  exact_mod_cast Iff.rfl

/-- The comparisons of the measures of Boolean combinations with rational numbers belong to `N`. -/
theorem clopenSeqs_table (hκ : κ ∈ N) (hω : ZFSet.omega ⊆ κ) (hK : ClosedIn N κ K)
    (hpos : coinMeasure K ≠ 0) {e : ℕ → Set (ZFSet.{u} → Bool)} (he : e ∈ clopenSeqs N κ) :
    Real N {t : (ℕ × Finset ℕ) × ℕ × ℕ | (t.2.1 : ℝ) <
      t.2.2 * (ProbabilityTheory.cond coinMeasure K).real (combo e t.1)} := by
  have hKm := hK.measurableSet
  obtain ⟨a, ha, he⟩ := he
  obtain ⟨b, hb, s, hs, hKs⟩ := hK
  obtain ⟨d, hd, had, hbd⟩ := ha.exists_cover hκ hω hb
  replace he := gen_trans (ha.cyl_mem_gen hκ hd had) he
  replace hs := gen_trans (hb.cyl_mem_gen hκ hd hbd) hs
  -- the clopen approximations
  let D (n : ℕ) : Set (ZFSet.{u} → Bool) := {x | ∃ i ∈ Finset.range n, x ∈ (s i)ᶜ}ᶜ
  have hD : ∀ n x, x ∈ D n ↔ ∀ i < n, x ∈ s i := fun n x ↦ by
    simp [D]
  have hDK : K = ⋂ n, D n := by
    rw [hKs]
    ext x
    simp only [Set.mem_iInter, hD]
    exact ⟨fun h _ i _ ↦ h i, fun h i ↦ h (i + 1) i i.lt_succ_self⟩
  have hDt {n : (ℕ → ZFSet.{u}) → ℕ} (hn : Term N n) : EvTerm N (cyl d) (fun ρ ↦ D (n ρ)) :=
    (EvTerm.exists_mem (.finset (.of_iff (Term.lt (var 0) hn.shift)
      fun _ _ ↦ Finset.mem_range.symm)) (evTerm_of_gen hs (var 0)).compl).compl
  have hDg : D ∈ gen N (cyl d) := gen_of_evTerm (hDt (var 0))
  have hC : (fun c ↦ D (Coded.dec c : (ℕ × Finset ℕ) × ℕ).2 ∩
      combo e (Coded.dec c : (ℕ × Finset ℕ) × ℕ).1) ∈ gen N (cyl d) := by
    have h1 : Term N (fun ρ : ℕ → ZFSet.{u} ↦
      (Coded.dec (de ℕ (ρ 0)) : (ℕ × Finset ℕ) × ℕ)) := Term.dec (var 0)
    exact gen_of_evTerm ((hDt h1.snd).inter (EvTerm.combo_gen he h1.fst))
  have hDm : ∀ n, MeasurableSet (D n) := measurableSet_of_mem_gen hDg
  have hem : ∀ t, MeasurableSet (combo e t) := fun t ↦
    measurableSet_trace (measurableSet_of_mem_gen he) _ fun v ↦ Coded.enc v ∈ t.2
  have hanti : Antitone D := fun m n hmn x hx ↦
    (hD m x).mpr fun i hi ↦ (hD n x).mp hx i (hi.trans_le hmn)
  have hlim (t : ℕ × Finset ℕ) : Tendsto (fun n ↦ coinMeasure.real (D n ∩ combo e t)) atTop
      (𝓝 (coinMeasure.real (K ∩ combo e t))) := by
    have h1 := tendsto_measure_iInter_atTop (μ := coinMeasure.{u}) (s := fun n ↦ D n ∩ combo e t)
      (fun n ↦ ((hDm n).inter (hem t)).nullMeasurableSet)
      (fun m n hmn ↦ Set.inter_subset_inter_left _ (hanti hmn)) ⟨0, measure_ne_top _ _⟩
    rw [← Set.iInter_inter, ← hDK] at h1
    exact (ENNReal.tendsto_toReal (measure_ne_top _ _)).comp h1
  have hlimK : Tendsto (fun n ↦ coinMeasure.real (D n)) atTop (𝓝 (coinMeasure.real K)) := by
    have h1 := tendsto_measure_iInter_atTop (μ := coinMeasure.{u})
      (fun n ↦ (hDm n).nullMeasurableSet) hanti ⟨0, measure_ne_top _ _⟩
    rw [← hDK] at h1
    exact (ENNReal.tendsto_toReal (measure_ne_top _ _)).comp h1
  obtain ⟨g, hg, hgD⟩ := hDg
  obtain ⟨g', hg', hgC⟩ := hC
  have hposr : 0 < coinMeasure.real K := ENNReal.toReal_pos hpos (measure_ne_top _ _)
  have hcard {r : (ℕ → ZFSet.{u}) → ℕ × Finset ℕ} (hr : Term N r) :
      Term N (fun ρ ↦ (codes (r ρ).1 ∩ (r ρ).2).card) :=
    Term.card (.finset (.of_iff (.and (Term.finMem (var 0) (Term.codes hr.shift.fst))
      (Term.finMem (var 0) hr.shift.snd)) fun _ _ ↦ Finset.mem_inter.symm))
  have key : Real N {t : (ℕ × Finset ℕ) × ℕ × ℕ | ∃ k n₀ : ℕ, ∀ n, n₀ ≤ n →
      t.2.1 * (codes (g n).1 ∩ (g n).2).card * 2 ^ (g' (Coded.enc (t.1, n))).1 * (k + 1) +
        2 ^ (g n).1 * 2 ^ (g' (Coded.enc (t.1, n))).1 ≤
      t.2.2 * (codes (g' (Coded.enc (t.1, n))).1 ∩ (g' (Coded.enc (t.1, n))).2).card *
        2 ^ (g n).1 * (k + 1)} := by
    refine STerm.real (.setOf (ex_coded (ex_coded (all_coded (.imp (Term.le (var 1) (var 0))
      ?_)))))
    have x : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ((ℕ × Finset ℕ) × ℕ × ℕ) (ρ 3)) :=
      .ofDef (.var 3)
    have y : Term N (fun ρ : ℕ → ZFSet.{u} ↦ g (de ℕ (ρ 0))) := Term.app hg (var 0)
    have z : Term N (fun ρ : ℕ → ZFSet.{u} ↦
        g' (Coded.enc ((de ((ℕ × Finset ℕ) × ℕ × ℕ) (ρ 3)).1, de ℕ (ρ 0)))) :=
      Term.app hg' (Term.enc (.prodMk x.fst (var 0)))
    have two : Term N (fun _ : ℕ → ZFSet.{u} ↦ 2) := .const 2
    exact Term.le (.add (.mul (.mul (.mul x.snd.fst (hcard y)) (.pow two z.fst)) (var 2).succ)
      (.mul (.pow two y.fst) (.pow two z.fst)))
      (.mul (.mul (.mul x.snd.snd (hcard z)) (.pow two y.fst)) (var 2).succ)
  refine (congrArg (Real N) (Set.ext fun t ↦ ?_)).mp key
  rw [Set.mem_ofPred_eq, Set.mem_ofPred_eq, Iff.comm]
  have hcond : (ProbabilityTheory.cond coinMeasure K).real (combo e t.1) =
      (coinMeasure.real K)⁻¹ * coinMeasure.real (K ∩ combo e t.1) := by
    rw [measureReal_def, ProbabilityTheory.cond_apply hKm, ENNReal.toReal_mul,
      ENNReal.toReal_inv]
    rfl
  rw [hcond, ← mul_assoc, mul_comm _ (coinMeasure.real K)⁻¹,
    mul_assoc, lt_inv_mul_iff₀ hposr, mul_comm (coinMeasure.real K),
    lt_iff_gap (hlimK.const_mul (t.2.1 : ℝ)) ((hlim t.1).const_mul (t.2.2 : ℝ))]
  refine exists_congr fun k ↦ exists_congr fun n₀ ↦ forall_congr' fun n ↦
    imp_congr_right fun _ ↦ ?_
  have h1 : D n = combo (cyl d) (g n) := congrFun hgD n
  have h2 : D n ∩ combo e t.1 = combo (cyl d) (g' (Coded.enc (t.1, n))) := by
    have := congrFun hgC (Coded.enc (t.1, n))
    rwa [Coded.dec_enc] at this
  rw [h2, h1, coin_combo hd.injective, coin_combo hd.injective]
  exact gap_iff

/-- **The model of clopen events.** The sequences of clopen sets in a transitive model, with the
measure of coin tosses conditioned on a closed set given by the model. -/
def clopenEvents (hκ : κ ∈ N) (hω : ZFSet.omega ⊆ κ) (hK : ClosedIn N κ K)
    (hpos : coinMeasure K ≠ 0) : EventModel N (ProbabilityTheory.cond coinMeasure K) where
  seqs := clopenSeqs N κ
  meas _ he n := by
    obtain ⟨_, -, he⟩ := he
    exact measurableSet_of_mem_gen he n
  table _ he := clopenSeqs_table hκ hω hK hpos he
  merge _ he _ he' := clopenSeqs_merge hκ hω he he'
  closed _ he _ ht := clopenSeqs_closed he ht

end Model

/-! ### The sets of the conditions -/

section Condition

open RandomColumns

variable {N : Set ZFSet.{u}} [TransitiveModel N] {κ e T : ZFSet.{u}}

/-- The digits with the positions in `v` form a string of length `n` in `T`. -/
private def InTree (T : ZFSet.{u}) (n : ℕ) (v : Finset ℕ) : Prop :=
  ∃ m ∈ (ZFSet.omega : ZFSet.{u}), de ℕ m = n ∧ ∃ t ∈ T, dom t = m ∧
    ∀ i ∈ m, ZFSet.pair i (zfNat 1) ∈ t ↔ de ℕ i ∈ v

private theorem inTree_iff (hT : T ⊆ rndBinSeqs) (y : ℕ → Bool) {n : ℕ} {v : Finset ℕ}
    (hv : ∀ i, i ∈ v ↔ i < n ∧ y i = true) : InTree T n v ↔ word y n ∈ T := by
  have hde (n : ℕ) : de ℕ (zfNat.{u} n) = n := de_en.{u} (α := ℕ) n
  have h1 (z : ℕ → Bool) {k : ℕ} (hk : k < n) :
      ZFSet.pair (zfNat.{u} k) (zfNat 1) ∈ word z n ↔ z k = true := by
    rw [pair_mem_word]
    constructor
    · rintro ⟨k', -, h2, h3⟩
      obtain rfl := zfNat_injective h2
      have h4 : bit.{u} true = bit (z k) := by rw [← h3]; rfl
      exact (bit_injective h4).symm
    · exact fun h ↦ ⟨k, hk, rfl, by rw [h]; rfl⟩
  constructor
  · rintro ⟨m, hm, rfl, t, ht, hd, h⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
    rw [hde] at hv h1 ⊢
    obtain ⟨z, k, rfl⟩ := exists_word (hT ht)
    rw [dom_word] at hd
    obtain rfl := zfNat_injective hd
    have h2 : word.{u} y k = word z k := word_eq_iff.mpr fun i hi ↦ by
      have h3 := h _ (zfNat_mem_iff.mpr hi)
      rw [h1 z hi, hde, hv, and_iff_right hi] at h3
      rw [Bool.eq_iff_iff, h3]
    exact h2 ▸ ht
  · intro h
    refine ⟨_, zfNat_mem_omega n, hde n, _, h, dom_word y n, fun i hi ↦ ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi)
    have hk := zfNat_mem_iff.mp hi
    rw [h1 y hk, hde, hv, and_iff_right hk]

/-- The set of a condition in `N` is the intersection of a sequence of clopen sets in `N`. -/
theorem closedIn_randomSet (he : e ∈ N) (hei : IsInjection ZFSet.omega κ e) (hTN : T ∈ N)
    (hT : T ⊆ rndBinSeqs) : ClosedIn N κ (randomSet (ZFSet.pair e T)) := by
  let a (i : ℕ) : ZFSet.{u} := apply e (zfNat i)
  have h1 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦
      InTree T (de ℕ (ρ 1)) (de (Finset ℕ) (ρ 0))) := by
    have h2 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 0) ∈ de (Finset ℕ) (ρ 3)) :=
      Term.finMem (var 0) (.ofDef (.var 3))
    have h3 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.pair (ρ 0) (zfNat 1) ∈ ρ 1) := by
      have h : zfNat.{u} 1 ∈ N := trans omega_mem (zfNat_mem_omega 1)
      zfdef [h]
    exact .bex' (.const omega_mem) (.and (Term.eq (var 0) (var 2)) (.bex' (.const hTN)
      (.and (rnd_pureDelta0_domEq 0 1).toDefinablePred (.ball' (.var 1) (h3.iff h2)))))
  refine ⟨a, ⟨e, he, hei, fun _ ↦ rfl⟩, fun n ↦ {x | word (along x e) n ∈ T}, ?_, ?_⟩
  · refine gen_of_evTerm ((EvTerm.of_trace (P := fun v ρ ↦ InTree T (de ℕ (ρ 0)) v) (var 0)
      h1).congr fun ρ ↦ ?_)
    ext x
    exact inTree_iff hT (along x e) fun i ↦ mem_trace
  · ext x
    simp only [randomSet, Set.mem_ofPred_eq, Set.mem_iInter]
    constructor
    · rintro ⟨e', T', h, hx⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact hx
    · exact fun h ↦ ⟨e, T, rfl, h⟩

end Condition

end TopologyByExample.RandomAutomorphisms
