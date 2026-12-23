/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.HereditaryRandom.Sample
public import TopologyByExample.Forcing.RandomSouslin.Random
import TopologyByExample.Forcing.CohenSymmetry.Bounds
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.PartitionForcing.Definability
import Mathlib.Probability.Independence.InfinitePi
import all TopologyByExample.Forcing.Examples.RandomModel
import all TopologyByExample.Forcing.Layer012
import all TopologyByExample.Forcing.RandomSouslin.RandomMeasure
import all TopologyByExample.Forcing.RandomSouslin.Compare
import all TopologyByExample.Forcing.RandomSouslin.Random
import all TopologyByExample.Forcing.SplittingCompacta.RandomPart

/-!
# Random thresholds from fresh coins

Let `Z` be a set of coordinates of the poset which adds `κ` random reals. The conditions with
supports in `Z` form a part of the poset represented by the same sets. If `ω₁ × ω` can be embedded
into the other coordinates, then the coins at the coordinates `(ξ, n)`, for `n < ω`, are the binary
digits of a random number for each `ξ < ω₁`, and these numbers are independent of each other and of
the conditions with supports in `Z`. The statement that the number for `ξ` lies below a given dyadic
number is described by a set of conditions in the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory ProbabilityTheory

/-! ### Binary digits -/

/-- The number with the binary digits `y 0, …, y (k - 1)`. -/
private def digits (y : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => 2 * digits y k + y k

private theorem digits_add {y : ℕ → ℕ} (hy : ∀ l, y l < 2) (k n : ℕ) :
    ∃ r < 2 ^ n, digits y (k + n) = digits y k * 2 ^ n + r := by
  induction n with
  | zero => exact ⟨0, by simp, by simp⟩
  | succ n ih =>
    obtain ⟨r, hr, h⟩ := ih
    refine ⟨2 * r + y (k + n), by have := hy (k + n); omega, ?_⟩
    rw [← Nat.add_assoc, digits, h]
    ring

private theorem digits_lt {y : ℕ → ℕ} (hy : ∀ l, y l < 2) (k : ℕ) : digits y k < 2 ^ k := by
  obtain ⟨r, hr, h⟩ := digits_add hy 0 k
  rw [Nat.zero_add] at h
  simpa [h, digits] using hr

/-- A number is determined, modulo `2 ^ k`, by its last `k` digits. -/
private theorem mod_eq_digits_iff {y : ℕ → ℕ} (hy : ∀ l, y l < 2) (k v : ℕ) :
    v % 2 ^ k = digits y k ↔ ∀ l < k, v / 2 ^ (k - 1 - l) % 2 = y l := by
  induction k generalizing v with
  | zero => simp [digits, Nat.mod_one]
  | succ k ih =>
    have h1 : v % 2 ^ (k + 1) = v % 2 + 2 * (v / 2 % 2 ^ k) := by
      rw [Nat.pow_succ', Nat.mod_mul]
    have h2 : (v % 2 ^ (k + 1) = digits y (k + 1)) ↔ v / 2 % 2 ^ k = digits y k ∧ v % 2 = y k := by
      rw [h1, digits]
      have := hy k
      omega
    rw [h2, ih, Nat.forall_lt_succ_right]
    refine and_congr (forall₂_congr fun l hl ↦ ?_) (by simp)
    rw [Nat.div_div_eq_div_mul, ← Nat.pow_succ',
      show (k - 1 - l).succ = k + 1 - 1 - l by omega]

/-- The digits of a number with a given number of digits, and `2` after the last digit. -/
private def digit (u l : ℕ) : ℕ :=
  if l < u.unpair.2 then u.unpair.1 / 2 ^ (u.unpair.2 - 1 - l) % 2 else 2

/-- The number `2 ^ k` for the code of a number less than `i` with `k` digits. -/
private def bound (u i : ℕ) : ℕ := if u.unpair.1 < i then 2 ^ u.unpair.2 else 0

private theorem primrec_two_pow {α : Type*} [Primcodable α] {f : α → ℕ} (h : Primrec f) :
    Primrec fun a ↦ 2 ^ f a :=
  (Primrec₂.unpaired'.mp Nat.Primrec.pow : Primrec₂ fun a b : ℕ ↦ a ^ b).comp (.const 2) h

private theorem primrec_digit : Primrec₂ digit := by
  have h1 : Primrec fun p : ℕ × ℕ ↦ p.1.unpair.1 := Primrec.fst.comp (Primrec.unpair.comp .fst)
  have h2 : Primrec fun p : ℕ × ℕ ↦ p.1.unpair.2 := Primrec.snd.comp (Primrec.unpair.comp .fst)
  exact Primrec.ite (Primrec.nat_lt.comp .snd h2) (Primrec.nat_mod.comp (Primrec.nat_div.comp h1
    (primrec_two_pow (Primrec.nat_sub.comp (Primrec.nat_sub.comp h2 (.const 1)) .snd)))
      (.const 2)) (.const 2)

private theorem primrec_bound : Primrec₂ bound := by
  have h1 : Primrec fun p : ℕ × ℕ ↦ p.1.unpair.1 := Primrec.fst.comp (Primrec.unpair.comp .fst)
  have h2 : Primrec fun p : ℕ × ℕ ↦ p.1.unpair.2 := Primrec.snd.comp (Primrec.unpair.comp .fst)
  exact Primrec.ite (Primrec.nat_lt.comp h1 .snd) (primrec_two_pow h2) (.const 0)

/-! ### Independent coins -/

/-- The `σ`-algebra of the coins in a set. -/
@[instance_reducible] private def coins (S : Set ZFSet.{u}) : MeasurableSpace (ZFSet.{u} → Bool) :=
  ⨆ z ∈ S, MeasurableSpace.comap (fun x ↦ x z) ⊤

private theorem coins_le (S : Set ZFSet.{u}) : coins S ≤ MeasurableSpace.pi :=
  iSup₂_le fun z _ ↦ le_iSup (fun z ↦ MeasurableSpace.comap (fun x : ZFSet.{u} → Bool ↦ x z) ⊤) z

private theorem coins_mono {S T : Set ZFSet.{u}} (h : S ⊆ T) : coins S ≤ coins T :=
  biSup_mono h

private theorem measurable_coin {S : Set ZFSet.{u}} {z : ZFSet.{u}} (hz : z ∈ S) :
    Measurable[coins S] fun x : ZFSet.{u} → Bool ↦ x z :=
  Measurable.mono (comap_measurable _) (le_iSup₂_of_le (f := fun z (_ : z ∈ S) ↦
    MeasurableSpace.comap (fun x : ZFSet.{u} → Bool ↦ x z) ⊤) z hz le_rfl) le_rfl

private theorem indep_coins {S T : Set ZFSet.{u}} (h : Disjoint S T) :
    Indep (coins S) (coins T) coinMeasure.{u} := by
  have h1 : iIndepFun (fun (z : ZFSet.{u}) (x : ZFSet.{u} → Bool) ↦ x z) coinMeasure :=
    iIndepFun_infinitePi (X := fun _ b ↦ b) fun _ ↦ measurable_id
  exact indep_iSup_of_disjoint (fun z ↦ (measurable_pi_apply z).comap_le) h1.iIndep h

private theorem measurableSet_branches_coins {a : ℕ → ZFSet.{u}} {S : Set ZFSet.{u}}
    (ha : ∀ n, a n ∈ S) (T : ZFSet.{u}) : MeasurableSet[coins S] (branches a T) := by
  rw [branches_eq]
  refine MeasurableSet.iInter fun n ↦ ?_
  have : Measurable[coins S] fun (x : ZFSet.{u} → Bool) (i : Fin n) ↦ x (a i) :=
    @Measurable.of_eval _ _ _ (coins S) _ _ fun i ↦ measurable_coin (ha i)
  exact this (rndLevelSet T n).measurableSet

/-- The event that the number with the digits `x (a 0), x (a 1), …` lies below `i / 2 ^ k`. -/
private def below (a : ℕ → ZFSet.{u}) (k i : ℕ) : Set (ZFSet.{u} → Bool) :=
  {x | digits (fun l ↦ (x (a l)).toNat) k < i}

private theorem measurable_digits (a : ℕ → ZFSet.{u}) (k : ℕ) : Measurable[coins (Set.range a)]
    fun x : ZFSet.{u} → Bool ↦ digits (fun l ↦ (x (a l)).toNat) k := by
  induction k with
  | zero => exact measurable_const
  | succ k ih =>
    have h1 : Measurable[coins (Set.range a)] fun x : ZFSet.{u} → Bool ↦ (x (a k)).toNat :=
      (measurable_from_top (f := Bool.toNat)).comp (measurable_coin ⟨k, rfl⟩)
    exact (ih.const_mul 2).add h1

private theorem measurableSet_below (a : ℕ → ZFSet.{u}) (k i : ℕ) :
    MeasurableSet[coins (Set.range a)] (below a k i) :=
  measurable_digits a k (measurableSet_Iio (a := i))

private theorem isScale_below {a : ℕ → ZFSet.{u}} (ha : Function.Injective a)
    {S : Set ZFSet.{u}} (hS : ∀ n, a n ∉ S) :
    Sampling.IsScale coinMeasure (coins S) (below a) := by
  have hy (x : ZFSet.{u} → Bool) (l : ℕ) : (x (a l)).toNat < 2 := Bool.toNat_lt _
  have hm := measurable_digits a
  have hbm := measurableSet_below a
  refine ⟨fun k i ↦ coins_le _ _ (hbm k i), fun k i k' i' h x hx ↦ ?_, fun k i hi C hC ↦ ?_⟩
  · rw [Sampling.dya, Sampling.dya, div_le_div_iff₀ (by positivity) (by positivity)] at h
    norm_cast at h
    change digits _ k < i at hx
    change digits _ k' < i'
    rcases le_total k k' with hk | hk
    · obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le hk
      obtain ⟨r, hr, he⟩ := digits_add (hy x) k n
      rw [he]
      have h1 : (digits (fun l ↦ (x (a l)).toNat) k + 1) * 2 ^ n ≤ i * 2 ^ n :=
        Nat.mul_le_mul_right _ hx
      have h2 : i * 2 ^ n ≤ i' := by
        refine Nat.le_of_mul_le_mul_right (c := 2 ^ k) ?_ (by positivity)
        calc _ = i * 2 ^ (k + n) := by ring
          _ ≤ _ := h
      linarith
    · obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le hk
      obtain ⟨r, hr, he⟩ := digits_add (hy x) k' n
      rw [he] at hx
      have h2 : i ≤ i' * 2 ^ n := by
        refine Nat.le_of_mul_le_mul_right (c := 2 ^ k') ?_ (by positivity)
        calc _ ≤ i' * 2 ^ (k' + n) := h
          _ = _ := by ring
      refine Nat.lt_of_mul_lt_mul_right (a := 2 ^ n) ?_
      omega
  · -- the probability
    have hv (v : ℕ) (hv : v < 2 ^ k) :
        coinMeasure.real {x : ZFSet.{u} → Bool | digits (fun l ↦ (x (a l)).toNat) k = v} =
          (2⁻¹ : ℝ) ^ k := by
      have he : {x : ZFSet.{u} → Bool | digits (fun l ↦ (x (a l)).toNat) k = v} =
          {x | (fun l : Fin k ↦ x (a l)) = fun l : Fin k ↦
            decide (v / 2 ^ (k - 1 - l) % 2 = 1)} := by
        ext x
        rw [Set.mem_ofPred, Set.mem_ofPred, eq_comm]
        conv_lhs => rw [← Nat.mod_eq_of_lt hv]
        rw [mod_eq_digits_iff (hy x), funext_iff]
        constructor
        · intro h l
          rw [h l l.isLt]
          cases x (a l) <;> rfl
        · intro h l hl
          have h1 := h ⟨l, hl⟩
          have h2 : v / 2 ^ (k - 1 - l) % 2 < 2 := Nat.mod_lt _ two_pos
          dsimp only at h1
          rw [h1]
          by_cases h3 : v / 2 ^ (k - 1 - l) % 2 = 1
          · simp [h3]
          · simp only [h3, decide_false, Bool.toNat_false]
            omega
      rw [he, measureReal_def, coinMeasure_word (a := fun l : Fin k ↦ a l)
        fun i j h ↦ Fin.ext (ha h)]
      simp
    have hp : coinMeasure.real (below a k i) = Sampling.dya k i := by
      have he : below a k i = ⋃ v ∈ Finset.range i,
          {x | digits (fun l ↦ (x (a l)).toNat) k = v} := by
        ext x
        simp [below]
      rw [he, measureReal_biUnion_finset]
      · rw [Finset.sum_congr rfl fun v hv' ↦ hv v ((Finset.mem_range.mp hv').trans_le hi)]
        rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, Sampling.dya, inv_pow,
          div_eq_mul_inv]
      · intro v _ w _ hvw
        exact Set.disjoint_left.mpr fun x hx hx' ↦ hvw (Eq.trans (Eq.symm hx) hx')
      · exact fun v _ ↦ coins_le _ _ (hm k (measurableSet_singleton v))
    have h1 := (Indep_iff _ _ _).mp (indep_coins (S := S) (T := Set.range a)
      (Set.disjoint_right.mpr fun z ⟨n, hn⟩ ↦ hn ▸ hS n)) C (below a k i) hC (hbm k i)
    rw [measureReal_def, h1, ENNReal.toReal_mul, ← measureReal_def, ← measureReal_def, hp,
      mul_comm]

/-! ### The conditions for the coins -/

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ : ZFSet.{u}}

/-- The condition `p` says that the coin at `γ` is `y`. -/
private def IsBit (M : Set ZFSet.{u}) (γ y p : ZFSet.{u}) : Prop :=
  ∃ e ∈ M, ∃ T ∈ M, p = ZFSet.pair e T ∧ ∃ i ∈ ZFSet.omega, ZFSet.pair i γ ∈ e ∧
    ∀ t ∈ rndBinSeqs, t ∈ T ↔ (i ∈ dom t → ZFSet.pair i y ∈ t)

private theorem definable3_isBit : Definable3 M (IsBit M) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.pair (ρ 0) (ρ 6) ∈ ρ 5 ∧
      ∀ t ∈ ρ 1, t ∈ ρ 4 ↔ (ρ 0 ∈ dom t → ZFSet.pair (ρ 0) (ρ 2) ∈ t)) :=
    (PureDelta0.pair_mem 0 6 5).and (PureDelta0.ball 1 ((PureDelta0.mem 0 5).iff
      ((PureDelta0.mem_dom 1 0).imp (PureDelta0.pair_mem 1 3 0))))
  have h' : DefinablePred M (fun ρ ↦ ZFSet.pair (ρ 0) (ρ 3) ∈ ρ 2 ∧
      ∀ t ∈ rndBinSeqs, t ∈ ρ 1 ↔ (ρ 0 ∈ dom t → ZFSet.pair (ρ 0) (ρ 4) ∈ t)) := by
    have h2 := (h.toDefinablePred (M := M)).reindex
      (fun | 0 => 1 | 1 => 0 | 2 => 5 | 3 => 0 | 4 => 2 | 5 => 3 | _ => 4)
    exact (h2.spec rndBinSeqs_mem).of_iff fun _ _ ↦ Iff.rfl
  exact DefinablePred.ex (DefinablePred.ex ((PureDelta0.isPair 1 0 4).toDefinablePred.and
    (DefinablePred.bex_const trans omega_mem h')))

/-- The set for a value of a coin. -/
private def bit (b : Bool) : ZFSet.{u} := zfNat b.toNat

private theorem bit_eq (b : Bool) : bit.{u} b = if b then zfNat 1 else ∅ := by
  cases b <;> rfl

private theorem bit_injective : Function.Injective bit.{u} := fun b c h ↦ by
  have := zfNat_injective h
  cases b <;> cases c <;> simp_all

private theorem branches_bit {e T γ : ZFSet.{u}} {k : ℕ} (hk : place e k = γ) {b : Bool}
    (h : ∀ t ∈ rndBinSeqs, t ∈ T ↔ (zfNat k ∈ dom t → ZFSet.pair (zfNat k) (bit b) ∈ t)) :
    branches (place e) T = {x | x γ = b} := by
  have hw (x : ZFSet.{u} → Bool) (n : ℕ) :
      rndOfFinBool (fun i : Fin n ↦ x (place e i)) ∈ rndBinSeqs.{u} :=
    mem_finSeqs.mpr ⟨_, zfNat_mem_omega n, rndOfFinBool_isFunc _⟩
  ext x
  constructor
  · intro hx
    have h1 := (h _ (hw x _)).mp (hx (k + 1)) (by
      rw [dom_eq_of_isFunc (rndOfFinBool_isFunc _)]
      exact zfNat_mem_iff.mpr (Nat.lt_succ_self k))
    obtain ⟨j, hj, hb⟩ := (pair_mem_rndOfFinBool_iff _ _ _).mp h1
    rw [← zfNat_injective hj, hk, ← bit_eq] at hb
    exact (bit_injective hb).symm
  · intro hx n
    refine (h _ (hw x n)).mpr fun hd ↦ ?_
    rw [dom_eq_of_isFunc (rndOfFinBool_isFunc _)] at hd
    refine (pair_mem_rndOfFinBool_iff _ _ _).mpr ⟨⟨k, zfNat_mem_iff.mp hd⟩, rfl, ?_⟩
    simp only [hk]
    rw [← bit_eq]
    exact congrArg bit (Eq.symm hx)

private theorem IsBit.randomSet (hκ : κ ∈ M) (hω : ZFSet.omega ⊆ κ) {γ p : ZFSet.{u}} {b : Bool}
    (hp : p ∈ (randomPoset M κ hκ hω).P) (h : IsBit M γ (bit b) p) :
    randomSet p = {x | x γ = b} := by
  obtain ⟨_, -, _, -, rfl, hi, -⟩ := (mem_randomPoset_P hκ hω).mp hp
  obtain ⟨e, -, T, -, he, i, hiω, hiγ, h⟩ := h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hiω
  exact (randomSet_pair _ _).trans
    (branches_bit (apply_eq_of_mem (isFunction_of_isFunc hi.1) hiγ) h)

private theorem bit_mem_two (b : Bool) : bit.{u} b ∈ zfNat.{u} 2 :=
  zfNat_mem_iff.mpr (Bool.toNat_lt b)

private theorem exists_isBit (hκ : κ ∈ M) (hω : ZFSet.omega ⊆ κ) {γ : ZFSet.{u}} (hγ : γ ∈ κ)
    (b : Bool) : ∃ p ∈ (randomPoset M κ hκ hω).P, IsBit M γ (bit b) p := by
  have hγM := trans hκ hγ
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  obtain ⟨e, he, hi, hr⟩ := rnd_exists_enum_of_isCountableIn hκ (insert_mem hγM omega_mem)
    (fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
    (fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (fun h ↦ h ▸ hγ) fun h ↦ hω h)
    (isCountableIn_insert hγM omega_mem isCountableIn_omega)
  have heM := ((mem_funsIn omega_mem hκ).mp he).1
  obtain ⟨i, hiγ⟩ := mem_ran.mp (hr.symm ▸ ZFSet.mem_insert γ _)
  have hiω := (ZFSet.pair_mem_prod.mp (hi.1.1 hiγ)).1
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hiω
  have hbM : bit.{u} b ∈ M := trans omega_mem (zfNat_mem_omega _)
  let T := ZFSet.sep (fun t ↦ zfNat k ∈ dom t → ZFSet.pair (zfNat k) (bit b) ∈ t) rndBinSeqs
  have hT : T ∈ M := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 1 ∈ dom (ρ 0) →
        ZFSet.pair (ρ 1) (ρ 2) ∈ ρ 0) := (PureDelta0.mem_dom 1 0).imp (PureDelta0.pair_mem 1 2 0)
    exact sep_mem_of_definable ((h.toDefinable1 (M := M) [zfNat k, bit b]
      (by simp [hbM, trans omega_mem hiω])).of_iff fun _ _ ↦ Iff.rfl) hB
  have hTi (t : ZFSet.{u}) (ht : t ∈ rndBinSeqs) :
      t ∈ T ↔ (zfNat k ∈ dom t → ZFSet.pair (zfNat k) (bit b) ∈ t) := by
    rw [ZFSet.mem_sep, and_iff_right ht]
  have hTt : rndIsTree T := by
    refine ⟨ZFSet.sep_subset, fun s hs l hl hd ↦ ?_⟩
    obtain ⟨hs, h⟩ := ZFSet.mem_sep.mp hs
    refine ZFSet.mem_sep.mpr ⟨rndBinSeqs_isPrunedTree.1.2 s hs l hl hd, fun hk ↦ ?_⟩
    obtain ⟨b, hb⟩ := mem_dom.mp hk
    obtain ⟨hbs, j, hj, y, hjy⟩ := mem_restrict.mp hb
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hjy
    exact mem_restrict.mpr ⟨h (mem_dom.mpr ⟨_, hbs⟩), _, hj, _, rfl⟩
  have hTp : rndIsPrunedTree T := by
    refine ⟨hTt, ZFSet.mem_sep.mpr ⟨rndBinSeqs_isPrunedTree.2.1, fun h ↦ ?_⟩, fun s hs ↦ ?_⟩
    · obtain ⟨b, hb⟩ := mem_dom.mp h
      exact (ZFSet.notMem_empty _ hb).elim
    · obtain ⟨hs, h⟩ := ZFSet.mem_sep.mp hs
      obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp hs
      have h12 := bit_mem_two.{u} b
      rw [dom_eq_of_isFunc hf] at h ⊢
      have hf' := insert_bin_isFunc (isOrdinal_omega.mem hn) hf h12
      refine ⟨_, h12, ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨_, ZFSet.omega_succ hn, hf'⟩,
        fun hk ↦ ?_⟩⟩
      rw [dom_eq_of_isFunc hf'] at hk
      rcases ZFSet.mem_insert_iff.mp hk with hk | hk
      · exact ZFSet.mem_insert_iff.mpr (.inl (hk ▸ rfl))
      · exact ZFSet.mem_insert_iff.mpr (.inr (h hk))
  have hpos : 0 < rndMeas T := by
    have hk : place e k = γ := apply_eq_of_mem (isFunction_of_isFunc hi.1) hiγ
    rw [← coinMeasure_branches (place_injective hi) hTt, branches_bit hk hTi]
    have he : {x : ZFSet.{u} → Bool | x γ = b} =
        {x | (fun _ : Fin 1 ↦ x γ) = fun _ ↦ b} := by
      ext x
      simp [funext_iff]
    rw [he, measureReal_def, coinMeasure_word (a := fun _ : Fin 1 ↦ γ)
      (Function.injective_of_subsingleton _)]
    norm_num
  exact ⟨_, (mem_randomPoset_P hκ hω).mpr ⟨e, he, T, (mem_powersetIn hB).mpr
    ⟨hT, ZFSet.sep_subset⟩, rfl, hi, fun x hx ↦ hr.symm ▸ ZFSet.mem_insert_of_mem _ hx, hTp, hpos⟩,
    e, heM, T, hT, rfl, _, hiω, hiγ, hTi⟩

/-! ### The threshold -/

/-- The conditions with supports in `Z` are represented by the same sets as all conditions. -/
theorem isSubRep_randomPoset {Z : ZFSet.{u}} (hκ : κ ∈ M) (hω : ZFSet.omega ⊆ κ) (hZ : Z ∈ M)
    (hωZ : ZFSet.omega ⊆ Z) (hZκ : Z ⊆ κ) :
    IsSubRep (randomMeasureRep hκ hω) (randomPoset M Z hZ hωZ) where
  subset _ hp := ((SplittingCompacta.mem_sub_iff hκ hω hZ hωZ hZκ).mp hp).1
  le_iff _ hp _ hq := SplittingCompacta.le_sub_iff hκ hω hZ hωZ hZκ hp hq
  inter := (randomMeasureRep hZ hωZ).inter
  union := (randomMeasureRep hZ hωZ).union
  exhaust := (randomMeasureRep hZ hωZ).exhaust

/-- The condition `p` decides enough digits of the number for `ξ` to show that it lies below a
dyadic number. -/
private def Shows (M : Set ZFSet.{u}) [TransitiveModel M] (P le κ j φ ψ p z : ZFSet.{u}) : Prop :=
  ∃ ξ ∈ aleph1In M, ∃ a ∈ ZFSet.omega, ∃ b ∈ ZFSet.omega, z = ZFSet.pair ξ (ZFSet.pair a b) ∧
    b ≠ ∅ ∧ ∃ u ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair u a) b ∈ ψ ∧
      ∀ i ∈ ZFSet.omega, ∀ y ∈ zfNat 2, ZFSet.pair (ZFSet.pair u i) y ∈ φ →
        ∃ c ∈ P, ∃ γ ∈ κ, ZFSet.pair (ZFSet.pair ξ i) γ ∈ j ∧ IsBit M γ y c ∧ ZFSet.pair p c ∈ le

/-- There is a condition for the values of finitely many coins at a given point. -/
private theorem exists_cylinder (hκ : κ ∈ M) (hω : ZFSet.omega ⊆ κ) {a : ℕ → ZFSet.{u}}
    (haκ : ∀ n, a n ∈ κ) (ha : Function.Injective a) (x : ZFSet.{u} → Bool) {c : ℕ → ZFSet.{u}}
    (hc : ∀ l, c l ∈ (randomPoset M κ hκ hω).P) (hcb : ∀ l, IsBit M (a l) (bit (x (a l))) (c l))
    (n : ℕ) : ∃ p ∈ (randomPoset M κ hκ hω).P, (∀ l < n, (randomPoset M κ hκ hω).Le p (c l)) ∧
      randomSet p = {x' | ∀ l < n, x' (a l) = x (a l)} := by
  induction n with
  | zero =>
    obtain ⟨p, hp, hpu⟩ := (randomMeasureRep hκ hω).union (c 0) (hc 0) _ (exists_isBit hκ hω (haκ 0)
      (!(x (a 0)))).choose_spec.1
    refine ⟨p, hp, fun l hl ↦ (Nat.not_lt_zero _ hl).elim, ?_⟩
    change randomSet p = randomSet _ ∪ randomSet _ at hpu
    rw [hpu, (hcb 0).randomSet hκ hω (hc 0), IsBit.randomSet hκ hω
      (exists_isBit hκ hω (haκ 0) (!(x (a 0)))).choose_spec.1
      (exists_isBit hκ hω (haκ 0) (!(x (a 0)))).choose_spec.2]
    ext x'
    simp only [Set.mem_union, Set.mem_ofPred, Nat.not_lt_zero, false_imp_iff, forall_const,
      iff_true]
    cases x' (a 0) <;> cases x (a 0) <;> simp
  | succ n ih =>
    obtain ⟨p, hp, hpl, hps⟩ := ih
    have he : randomSet p ∩ randomSet (c n) =
        {x' | ∀ l < n + 1, x' (a l) = x (a l)} := by
      rw [hps, (hcb n).randomSet hκ hω (hc n)]
      ext x'
      exact Nat.forall_lt_succ_right.symm
    have hpos : 0 < coinMeasure.real (randomSet p ∩ randomSet (c n)) := by
      have he' : {x' : ZFSet.{u} → Bool | ∀ l < n + 1, x' (a l) = x (a l)} =
          {x' | (fun l : Fin (n + 1) ↦ x' (a l)) = fun l : Fin (n + 1) ↦ x (a l)} := by
        ext x'
        simp only [Set.mem_ofPred, funext_iff]
        exact ⟨fun h l ↦ h l l.isLt, fun h l hl ↦ h ⟨l, hl⟩⟩
      rw [he, he', measureReal_def, coinMeasure_word (a := fun l : Fin (n + 1) ↦ a l)
        fun i j h ↦ Fin.ext (ha h)]
      simp
    obtain ⟨r, hrp, hrc, hr⟩ := randomSet_inter hκ hω hp (hc n) hpos
    refine ⟨r, hrp.mem_left, fun l hl ↦ ?_, hr.trans he⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hl with hl | rfl
    · exact hrp.trans (hpl l hl)
    · exact hrc

/-- **Thresholds from fresh coins.** An embedding of `ω₁ × ω` into the coordinates outside `Z` gives
random thresholds which are independent of the conditions with supports in `Z`. -/
theorem exists_isThreshold {M : CTM.{u}} {κ Z j : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (hω : ZFSet.omega ⊆ κ) (hZ : Z ∈ M.carrier) (hωZ : ZFSet.omega ⊆ Z) (hZκ : Z ⊆ κ)
    (hj : j ∈ M.carrier) (hi : IsInjection (ZFSet.prod (aleph1In M.carrier) ZFSet.omega) κ j)
    (hjZ : ∀ a ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega, apply j (ZFSet.pair a n) ∉ Z) :
    ∃ D, IsThreshold (randomMeasureRep hκ hω) (isSubRep_randomPoset hκ hω hZ hωZ hZκ) D := by
  classical
  set P := randomPoset M.carrier κ hκ hω
  set m := randomMeasureRep hκ hω with hm
  obtain ⟨φ, hφ, hφi⟩ := CreatureQSet.exists_graph_of_primrec (V := M.carrier) primrec_digit
  obtain ⟨ψ, hψ, hψi⟩ := CreatureQSet.exists_graph_of_primrec (V := M.carrier) primrec_bound
  have hW : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hωM : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hPM := P.P_mem
  have hle := P.le_mem
  have h2M : zfNat.{u} 2 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 2)
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have hB : Definable3 M.carrier (IsBit M.carrier) := definable3_isBit
  have hS : Definable2 M.carrier (Shows M.carrier P.P P.le κ j φ ψ) := by
    unfold Shows
    zfdef [hB]
  let D := ZFSet.pairSep (Shows M.carrier P.P P.le κ j φ ψ) P.P
    (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hD : D ∈ M.carrier := pairSep_mem hS hPM (prod_mem hW (prod_mem hωM hωM))
  have hDS {p z : ZFSet.{u}} (h : ZFSet.pair p z ∈ D) : p ∈ P.P ∧
      Shows M.carrier P.P P.le κ j φ ψ p z := by
    obtain ⟨p', hp, z', -, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hp, h⟩
  have hψ' {u i : ℕ} {b : ZFSet.{u}} (hb : b ∈ ZFSet.omega) (hb0 : b ≠ ∅)
      (h : ZFSet.pair (ZFSet.pair (zfNat u) (zfNat i)) b ∈ ψ) :
      u.unpair.1 < i ∧ b = zfNat (2 ^ u.unpair.2) := by
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
    have h1 := (hψi _ _ _).mp h
    rw [bound] at h1
    split_ifs at h1 with h2
    · exact ⟨h2, by rw [h1]⟩
    · exact (hb0 (by rw [h1]; rfl)).elim
  -- the coordinates
  let a (ξ : Idx M.carrier) (n : ℕ) : ZFSet.{u} := apply j (ZFSet.pair ξ.val (zfNat n))
  have hpm (ξ : Idx M.carrier) (n : ℕ) : ZFSet.pair ξ.val (zfNat n) ∈
      ZFSet.prod (aleph1In M.carrier) ZFSet.omega :=
    ZFSet.pair_mem_prod.mpr ⟨ξ.property, zfNat_mem_omega n⟩
  have haκ (ξ : Idx M.carrier) (n : ℕ) : a ξ n ∈ κ := apply_mem_codomain hi.1 (hpm ξ n)
  have hainj {ξ ζ : Idx M.carrier} {n l : ℕ} (h : a ξ n = a ζ l) : ξ = ζ ∧ n = l := by
    have h1 := CohenSymmetry.graph hi.1 (hpm ξ n)
    have h2 := CohenSymmetry.graph hi.1 (hpm ζ l)
    change ZFSet.pair _ (a ξ n) ∈ j at h1
    change ZFSet.pair _ (a ζ l) ∈ j at h2
    rw [← h] at h2
    obtain ⟨h3, h4⟩ := ZFSet.pair_inj.mp (hi.2 _ (hpm ξ n) _ (hpm ζ l) _ (haκ ξ n) h1 h2)
    exact ⟨Subtype.ext h3, zfNat_injective h4⟩
  -- the events
  have hev (ξ : Idx M.carrier) (k i : ℕ) : thrEvent m D ξ k i = below (a ξ) k i := by
    ext x
    have hy (l : ℕ) : (x (a ξ l)).toNat < 2 := Bool.toNat_lt _
    rw [thrEvent, mem_event_iff]
    constructor
    · rintro ⟨p, hp, hpD⟩
      obtain ⟨-, ξ', -, a', ha', b', hb', he, hb0, u, hu, hub, h⟩ := hDS hpD
      obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      obtain ⟨u, rfl⟩ := mem_omega_iff.mp hu
      obtain ⟨hlt, hk⟩ := hψ' hb' hb0 hub
      have hk := Nat.pow_right_injective le_rfl (zfNat_injective hk)
      have h1 : u.unpair.1 % 2 ^ k = digits (fun l ↦ (x (a ξ l)).toNat) k := by
        refine (mod_eq_digits_iff hy k _).mpr fun l hl ↦ ?_
        have hd : digit u l = u.unpair.1 / 2 ^ (k - 1 - l) % 2 := by
          rw [digit, ← hk, ite_eq_left hl]
        have hd2 : digit u l < 2 := hd ▸ Nat.mod_lt _ two_pos
        obtain ⟨c, hc, γ, -, hγ, hbit, hpc⟩ := h _ (zfNat_mem_omega l) _
          (zfNat_mem_iff.mpr hd2) ((hφi u l _).mpr rfl)
        have hγ : a ξ l = γ := apply_eq_of_mem (isFunction_of_isFunc hi.1) hγ
        have h3 : zfNat.{u} (digit u l) = bit (decide (digit u l = 1)) := by
          rw [bit]
          congr 1
          by_cases h4 : digit u l = 1
          · simp [h4]
          · simp only [h4, decide_false, Bool.toNat_false]
            omega
        rw [h3] at hbit
        have h4 := m.mono _ _ hpc hp.2
        change x ∈ randomSet c at h4
        rw [hbit.randomSet hκ hω hc, ← hγ] at h4
        rw [show x (a ξ l) = decide (digit u l = 1) from h4, ← hd]
        by_cases h5 : digit u l = 1
        · simp [h5]
        · simp only [h5, decide_false, Bool.toNat_false]
          omega
      exact (h1 ▸ Nat.mod_le _ _).trans_lt hlt
    · intro hx
      -- a condition for the first `n` coins
      choose c hc hcb using fun l ↦ exists_isBit hκ hω (haκ ξ l) (x (a ξ l))
      obtain ⟨p, hp, hpl, hps⟩ := exists_cylinder hκ hω (haκ ξ)
        (fun n l h ↦ (hainj h).2) x hc hcb k
      let v := digits (fun l ↦ (x (a ξ l)).toNat) k
      have hv : v < 2 ^ k := digits_lt hy k
      have hvd := (mod_eq_digits_iff hy k v).mp (Nat.mod_eq_of_lt hv)
      refine ⟨p, ⟨hp, (Set.ext_iff.mp hps x).mpr fun _ _ ↦ rfl⟩, ZFSet.mem_pairSep.mpr ⟨p, hp, _,
        ZFSet.pair_mem_prod.mpr ⟨ξ.property, ZFSet.pair_mem_prod.mpr
          ⟨zfNat_mem_omega i, zfNat_mem_omega (2 ^ k)⟩⟩, rfl, ξ.val, ξ.property, _,
        zfNat_mem_omega i, _, zfNat_mem_omega (2 ^ k), rfl, fun h ↦ ?_,
        zfNat (Nat.pair v k), zfNat_mem_omega _, (hψi _ _ _).mpr ?_, fun l hl y hy2 hyφ ↦ ?_⟩⟩
      · exact (pow_pos two_pos k).ne' (zfNat_injective (h.trans (rfl : _ = zfNat.{u} 0)))
      · rw [bound, Nat.unpair_pair]
        exact (ite_eq_left (c := v < i) hx).symm
      · obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
        obtain ⟨y, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _
          (zfNat_mem_omega 2) hy2)
        have hy3 := zfNat_mem_iff.mp hy2
        have h1 := (hφi _ _ _).mp hyφ
        rw [digit, Nat.unpair_pair] at h1
        split_ifs at h1 with hlk
        · refine ⟨c l, hc l, a ξ l, haκ ξ l, CohenSymmetry.graph hi.1 (hpm ξ l), ?_, hpl l hlk⟩
          rw [h1, hvd l hlk]
          exact hcb l
        · omega
  -- the past does not mention the coordinates for `ξ`
  have hbm (ζ : Idx M.carrier) (k i : ℕ) :
      MeasurableSet[coins (Set.range (a ζ))] (below (a ζ) k i) :=
    measurableSet_below (a ζ) k i
  refine ⟨D, hD, fun p ξ a' b' h ↦ ?_, fun ξ ↦ ?_⟩
  · obtain ⟨-, ξ', -, a', ha', b', hb', he, hb0, u, hu, hub, -⟩ := hDS h
    obtain ⟨-, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    obtain ⟨u, rfl⟩ := mem_omega_iff.mp hu
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp ha'
    exact ⟨_, i, rfl, (hψ' hb' hb0 hub).2⟩
  · have hsc := isScale_below (a := a ξ) (fun n l h ↦ (hainj h).2) (S := (Set.range (a ξ))ᶜ)
      fun n h ↦ h ⟨n, rfl⟩
    have hpast : past m (isSubRep_randomPoset hκ hω hZ hωZ hZκ) D ξ ≤
        coins (Set.range (a ξ))ᶜ := by
      refine sup_le (MeasurableSpace.generateFrom_le ?_) (iSup₂_le fun ζ hζ ↦
        MeasurableSpace.generateFrom_le ?_)
      · rintro _ ⟨p, hp, rfl⟩
        obtain ⟨e, -, T, -, rfl, hie, -⟩ := (mem_randomPoset_P hZ hωZ).mp hp
        change @MeasurableSet _ (coins (Set.range (a ξ))ᶜ) (randomSet _)
        rw [randomSet_pair]
        refine measurableSet_branches_coins (fun n ↦ ?_) T
        rintro ⟨l, hl⟩
        refine hjZ ξ.val ξ.property _ (zfNat_mem_omega l) ?_
        change a ξ l ∈ Z
        rw [hl]
        exact (ZFSet.pair_mem_prod.mp (hie.1.1 (pair_place hie n))).2
      · rintro _ ⟨⟨k, i⟩, rfl⟩
        dsimp only
        rw [hev]
        refine coins_mono ?_ _ (hbm ζ k i)
        rintro _ ⟨n, rfl⟩ ⟨l, hl⟩
        exact ZFSet.mem_irrefl _ ((hainj hl).1 ▸ hζ)
    have he : thrEvent m D ξ = below (a ξ) := by
      ext1 k
      ext1 i
      exact hev ξ k i
    rw [he]
    exact ⟨hsc.meas, hsc.mono, fun k i hki C hC ↦ hsc.indep k i hki C (hpast C hC)⟩

end TopologyByExample.Forcing
