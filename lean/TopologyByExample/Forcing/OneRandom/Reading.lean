/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Uniform
public import TopologyByExample.Forcing.ColumnModels.RandomValues
public import TopologyByExample.Forcing.OneRandom.Lists
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.MeasuredQSet.Codes
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionTight.Strings
import all TopologyByExample.Forcing.ColumnModels.RandomValues
import all TopologyByExample.Forcing.PartitionTight.Strings
import TopologyByExample.Forcing.RandomGuess.Nonmeagre

/-!
# Reading the reals after adding one random real

Let `x` be a sequence of coin tosses which is generic over the model `M` for adding one random real.
Each set of natural numbers in the extension is read continuously from the random real: there are a
function `h` and a relation `C` between numbers and strings, both in `M`, such that `n` belongs to
the set if and only if `C` holds for `n` and the initial segment of length `h n` of the real. By
the results on lists of likely values, almost every real satisfies the statements on eventually
different functions and on splitting for all readings in `M` at the same time.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OneRandom

open TransitiveModel MeasureTheory PartitionTight PartitionForcing CreatureQSet RandomColumns
  Filter Encodable

/-- The random real given by the coin tosses with natural numbers as indices. -/
@[expose] def point (x : ZFSet.{u} → Bool) (i : ℕ) : Bool := x (zfNat i)

private theorem bit_eq (b : Bool) : RandomColumns.bit.{u} b = PartitionTight.bit b := by
  cases b
  · exact rfl
  · exact rfl

private theorem word_eq (y : ℕ → Bool) (n : ℕ) : word.{u} y n = toSet (seg y n) := by
  obtain ⟨t, ht⟩ := exists_toSet (word_mem.{u} y n)
  rw [← ht]
  congr 1
  have key (i : ℕ) (b : Bool) : t[i]? = some b ↔ i < n ∧ b = y i := by
    rw [← pair_mem_toSet.{u}, ht, pair_mem_word]
    constructor
    · rintro ⟨k, hk, h1, h2⟩
      obtain rfl := zfNat_injective h1
      rw [← bit_eq] at h2
      exact ⟨hk, bit_injective h2⟩
    · rintro ⟨h1, rfl⟩
      exact ⟨i, h1, rfl, (bit_eq _).symm⟩
  refine List.ext_getElem? fun i ↦ ?_
  by_cases hi : i < n
  · rw [(key i (y i)).mpr ⟨hi, rfl⟩]
    simp [seg, hi]
  · rw [List.getElem?_eq_none (l := seg y n) (by simpa using hi)]
    refine Option.eq_none_iff_forall_ne_some.mpr fun b hb ↦ hi ((key i b).mp hb).1

section

variable (M : CTM.{u}) {x : ZFSet.{u} → Bool}
  (hx : IsGeneric (randomPoset M.carrier ZFSet.omega omega_mem fun _ h ↦ h)
    (pointFilter M omega_mem (fun _ h ↦ h) x))

/-- **Continuous reading.** Each set of natural numbers in the extension is read from the random
real by a function and a relation of the ground model. -/
theorem exists_hit {S : Set ℕ}
    (hS : S ∈ reals (model M omega_mem (fun _ h ↦ h) hx).carrier) :
    ∃ (h : ℕ → ℕ) (C : ℕ → Str → Prop), (Ar (reals M.carrier) fun p : ℕ × ℕ ↦ h p.1 = p.2) ∧
      (Ar (reals M.carrier) fun p : ℕ × Str ↦ C p.1 p.2) ∧ ∀ n, n ∈ S ↔ Hit h C n (point x) := by
  have h𝒱 := arithClosed_reals (V := M.carrier)
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  obtain ⟨e, he, hei, c, hc, hcl, hcS⟩ := exists_value M omega_mem (fun _ h ↦ h) hx hS
  have hef := isFunction_of_isFunc hei.1
  have hex (i : ℕ) : ∃ j : ℕ, apply e (zfNat i) = zfNat j :=
    mem_omega_iff.mp (apply_mem_codomain hei.1 (zfNat_mem_omega i))
  choose ε hε using hex
  have hpe (i j : ℕ) : ZFSet.pair (zfNat i) (zfNat j) ∈ e ↔ ε i = j := by
    constructor
    · intro h
      exact zfNat_injective ((hε i).symm.trans (apply_eq_of_mem hef h))
    · rintro rfl
      exact hε i ▸ pair_along hei i
  obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := M.carrier) (f := Nat.pair) Primrec₂.natPair
  obtain ⟨K, hK, hKs⟩ := exists_coding (W := M.carrier)
  have hE : Ar (reals M.carrier) fun p : ℕ × ℕ ↦ ε p.1 = p.2 := by
    have h1 : {k : ℕ | ε k.unpair.1 = k.unpair.2} ∈ reals M.carrier := by
      refine mem_reals (P := fun k ↦ ∃ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair i j) k ∈ φ ∧ ZFSet.pair i j ∈ e) (by zfdef) fun k ↦ ?_
      simp only [exists_nat, hp, hpe, Set.mem_ofPred_eq]
      exact ⟨by rintro ⟨i, j, rfl, h⟩; simpa using h, fun h ↦ ⟨_, _, (Nat.pair_unpair k).symm, h⟩⟩
    refine ((MeasuredQSet.ar_mem h1).comp h𝒱 (f := fun p : ℕ × ℕ ↦ Nat.pair p.1 p.2)
      (by arith h𝒱 [Primrec₂.natPair])).of_iff fun p ↦ by simp
  let D (n : ℕ) (t : Str) : Prop := ZFSet.pair (zfNat n) (toSet t) ∈ c
  have hD : Ar (reals M.carrier) fun p : ℕ × Str ↦ D p.1 p.2 := by
    have h1 : {k : ℕ | ∃ t : Str, encode t = k.unpair.2 ∧ D k.unpair.1 t} ∈ reals M.carrier := by
      refine mem_reals (P := fun k ↦ ∃ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair i j) k ∈ φ ∧ ∃ t ∈ rndBinSeqs.{u}, ZFSet.pair t j ∈ K ∧
          ZFSet.pair i t ∈ c) (by zfdef) fun k ↦ ?_
      simp only [exists_nat, hp, Set.mem_ofPred_eq]
      constructor
      · rintro ⟨i, j, rfl, _, ht, htj, htc⟩
        obtain ⟨t, rfl⟩ := exists_toSet ht
        exact ⟨t, by simpa using (hKs t j).mp htj, by simpa [D] using htc⟩
      · rintro ⟨t, ht, htc⟩
        exact ⟨_, _, (Nat.pair_unpair k).symm, _, toSet_mem t, (hKs t _).mpr ht, htc⟩
    refine ((MeasuredQSet.ar_mem h1).comp h𝒱 (f := fun p : ℕ × Str ↦ Nat.pair p.1 (encode p.2))
      (by arith h𝒱 [Primrec₂.natPair])).of_iff fun p ↦ by simp
  obtain ⟨A, hA, hA'⟩ : ∃ A : ℕ × ℕ → Prop, Ar (reals M.carrier) A ∧ ∀ i v, ε i = v ↔ A (i, v) :=
    ⟨_, hE, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨B, hB', hBD⟩ : ∃ B : ℕ × Str → Prop, Ar (reals M.carrier) B ∧ ∀ n t, D n t ↔ B (n, t) :=
    ⟨_, hD, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨h, hh, hhA⟩ := RandomGuess.exists_choice h𝒱 (R := fun n m : ℕ ↦ ∀ (t : Str) (i j : ℕ),
      D n t → i < t.length → ε i = j → j < m) (by
        simp only [hA', hBD]
        arith h𝒱 [hA, hB']) fun n ↦ by
    obtain ⟨d, -, hd⟩ := hcl.2 _ (zfNat_mem_omega n)
    by_cases h : ∃ t₀ : Str, D n t₀
    · obtain ⟨t₀, ht₀⟩ := h
      refine ⟨(Finset.range t₀.length).sup ε + 1, fun t i j ht hi hj ↦ ?_⟩
      have h1 : t.length = t₀.length := by
        have hl (s : Str) : dom (toSet.{u} s) = zfNat s.length := by
          have h2 : s = seg (fun i ↦ s.getD i false) s.length := by
            refine List.ext_getElem (by simp) fun i h1 h2 ↦ ?_
            simp [seg, h1]
          rw [congrArg toSet h2, ← word_eq, dom_word]
        refine zfNat_injective.{u} ?_
        rw [← hl, ← hl, hd _ (toSet_mem t) ht, hd _ (toSet_mem t₀) ht₀]
      subst hj
      exact Nat.lt_succ_of_le (Finset.le_sup (Finset.mem_range.mpr (h1 ▸ hi)))
    · exact ⟨0, fun t _ _ ht ↦ (h ⟨t, ht⟩).elim⟩
  refine ⟨h, fun n s ↦ ∃ t : Str, D n t ∧ ∀ (i : ℕ) (b : Bool), t[i]? = some b →
    ∃ j : ℕ, ε i = j ∧ s[j]? = some b, hhA, by
      simp only [hA', hBD]
      arith h𝒱 [hA, hB'], fun n ↦ ?_⟩
  refine zfNat_mem_natSet.symm.trans ((hcS n).trans ?_)
  have hal (i : ℕ) : along x e i = point x (ε i) := by rw [along, hε, point]
  constructor
  · rintro ⟨l, hl⟩
    rw [word_eq] at hl
    refine ⟨_, hl, fun i b hb ↦ ⟨_, rfl, ?_⟩⟩
    obtain ⟨hi, hb⟩ := List.getElem?_eq_some_iff.mp hb
    have hj := hh n _ i _ hl hi rfl
    simp [seg, hj, ← hb, hal]
  · rintro ⟨t, ht, h1⟩
    refine ⟨t.length, ?_⟩
    rw [word_eq]
    convert ht using 3
    refine List.ext_getElem (by simp) fun i hi hi' ↦ ?_
    obtain ⟨j, rfl, hj⟩ := h1 i _ (List.getElem?_eq_getElem hi')
    obtain ⟨hj1, hj⟩ := List.getElem?_eq_some_iff.mp hj
    rw [← hj]
    simp [seg, hal]

/-- The set of natural numbers which is read from the point with the set of ones `Y` by the set of
pairs of a number and a string with codes in `A`. -/
def readOff (A Y : Set ℕ) : Set ℕ :=
  {n | ∃ s : Str, encode (n, s) ∈ A ∧ ∀ (i : ℕ) (b : Bool), s[i]? = some b → (i ∈ Y ↔ b = true)}

/-- The reading is arithmetical, uniformly in both sets. -/
theorem uar_readOff {V : Set ZFSet.{u}} [TransitiveModel V] :
    UAr V fun A Y (n : ℕ) ↦ n ∈ readOff A Y := by
  simp only [readOff, Set.mem_ofPred_eq]
  uarith

/-- Each set of natural numbers in the extension is read from the random real by a set of natural
numbers in the ground model. -/
theorem exists_readOff {S : Set ℕ}
    (hS : S ∈ reals (model M omega_mem (fun _ h ↦ h) hx).carrier) :
    ∃ A ∈ reals M.carrier, S = readOff A {i | point x i = true} := by
  have h𝒱 := arithClosed_reals (V := M.carrier)
  obtain ⟨h, C, hh, hC, hSC⟩ := exists_hit M hx hS
  obtain ⟨H, hH, hH'⟩ : ∃ A : ℕ × ℕ → Prop, Ar (reals M.carrier) A ∧ ∀ i v, h i = v ↔ A (i, v) :=
    ⟨_, hh, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨B, hB, hB'⟩ : ∃ B : ℕ × Str → Prop, Ar (reals M.carrier) B ∧ ∀ n t, C n t ↔ B (n, t) :=
    ⟨_, hC, fun _ _ ↦ Iff.rfl⟩
  have hA : Ar (reals M.carrier) fun k : ℕ ↦ ∃ p : ℕ × Str, encode p = k ∧ H (p.1, p.2.length) ∧
      B p := by arith h𝒱 [hH, hB]
  refine ⟨{k | ∃ p : ℕ × Str, encode p = k ∧ H (p.1, p.2.length) ∧ B p},
    by unfold Ar at hA; simpa using hA, Set.ext fun n ↦ (hSC n).trans ?_⟩
  have hs (s : Str) : (∀ (i : ℕ) (b : Bool), s[i]? = some b → (point x i = true ↔ b = true)) ↔
      seg (point x) s.length = s := by
    constructor
    · refine fun hs ↦ List.ext_getElem (by simp) fun i h1 h2 ↦ ?_
      simpa [seg] using Bool.eq_iff_iff.mpr (hs i _ (List.getElem?_eq_getElem h2))
    · intro hs i b hb
      rw [← hs] at hb
      obtain ⟨hi, hb⟩ := List.getElem?_eq_some_iff.mp hb
      rw [← hb]
      simp [seg]
  have hm (s : Str) : (∃ p : ℕ × Str, encode p = encode (n, s) ∧ H (p.1, p.2.length) ∧ B p) ↔
      H (n, s.length) ∧ B (n, s) := by
    constructor
    · rintro ⟨p, he, h⟩
      obtain rfl := encode_injective he
      exact h
    · exact fun h ↦ ⟨_, rfl, h⟩
  simp only [readOff, Set.mem_ofPred_eq, hs, hm]
  constructor
  · intro hh
    exact ⟨seg (point x) (h n), ⟨(hH' _ _).mp (length_seg _ _).symm, (hB' _ _).mp hh⟩, by simp⟩
  · rintro ⟨s, ⟨h1, h2⟩, h3⟩
    rw [← hH'] at h1
    unfold Hit
    rw [h1, h3]
    exact (hB' _ _).mpr h2

end

/-! ### Almost every real -/

/-- The point satisfies the statements on eventually different functions and on splitting for all
readings in the family. -/
structure Typical (𝒱 : Set (Set ℕ)) (y : ℕ → Bool) : Prop where
  /-- Functions which avoid small lists are eventually different from the function read at `y`. -/
  different : ∀ (h : ℕ → ℕ) (C : ℕ → Str → Prop), (Ar 𝒱 fun p : ℕ × ℕ ↦ h p.1 = p.2) →
    (Ar 𝒱 fun p : ℕ × Str ↦ C p.1 p.2) →
    ∃ S ∈ 𝒱, (∀ n : ℕ, {i | Nat.pair n i ∈ S}.encard ≤ ((n + 1) ^ 2 : ℕ)) ∧
      ∀ f : ℕ → ℕ, (Ar 𝒱 fun p : ℕ × ℕ ↦ f p.1 = p.2) → (∀ᶠ n in atTop, Nat.pair n (f n) ∉ S) →
        ∀ w : ℕ → ℕ, (∀ n i, Hit h C (Nat.pair n i) y ↔ w n = i) → ∀ᶠ n in atTop, w n ≠ f n
  /-- Functions which avoid small lists give sets which split the infinite set read at `y`. -/
  split : ∀ (h : ℕ → ℕ) (C : ℕ → Str → Prop), (Ar 𝒱 fun p : ℕ × ℕ ↦ h p.1 = p.2) →
    (Ar 𝒱 fun p : ℕ × Str ↦ C p.1 p.2) →
    ∃ S ∈ 𝒱, (∀ n : ℕ, {i | Nat.pair n i ∈ S}.encard ≤ (8 * (n + 1) ^ 4 : ℕ)) ∧
      ∀ f : ℕ → ℕ, (Ar 𝒱 fun p : ℕ × ℕ ↦ f p.1 = p.2) → (∀ᶠ n in atTop, Nat.pair n (f n) ∉ S) →
        {n | Hit h C n y}.Infinite → ∀ b : Bool,
          {n | Hit h C n y ∧ y (Nat.pair n (f n)) = b}.Infinite

private theorem countable_ar {α : Type*} [Primcodable α] {𝒱 : Set (Set ℕ)} (hc : 𝒱.Countable) :
    {R : α → Prop | Ar 𝒱 R}.Countable := by
  refine Set.MapsTo.countable_of_injOn (f := fun R ↦ {n | ∃ a, decode n = some a ∧ R a})
    (fun R hR ↦ hR) (fun R _ R' _ h ↦ funext fun a ↦ propext ?_) hc
  have := Set.ext_iff.mp h (encode a)
  simpa using this

private theorem countable_fun {𝒱 : Set (Set ℕ)} (hc : 𝒱.Countable) :
    {f : ℕ → ℕ | Ar 𝒱 fun p : ℕ × ℕ ↦ f p.1 = p.2}.Countable := by
  refine Set.MapsTo.countable_of_injOn (t := {R : ℕ × ℕ → Prop | Ar 𝒱 R})
    (f := fun f p ↦ f p.1 = p.2) (fun R hR ↦ hR) (fun f _ g _ h ↦ funext fun n ↦ ?_)
      (countable_ar hc)
  exact ((congrFun h (n, f n)).mp rfl).symm

/-- **Almost every point is typical** for a countable family. -/
theorem ae_typical {𝒱 : Set (Set ℕ)} (h𝒱 : ArithClosed 𝒱) (hc : 𝒱.Countable) :
    ∀ᵐ y ∂bits, Typical 𝒱 y := by
  have hf := countable_fun hc
  have hC : {C : ℕ → Str → Prop | Ar 𝒱 fun p : ℕ × Str ↦ C p.1 p.2}.Countable := by
    refine Set.MapsTo.countable_of_injOn (t := {R : ℕ × Str → Prop | Ar 𝒱 R})
      (f := fun C p ↦ C p.1 p.2) (fun R hR ↦ hR) (fun C _ C' _ h ↦ ?_) (countable_ar hc)
    funext n s
    exact congrFun h (n, s)
  have h1 : ∀ᵐ y ∂bits, ∀ h ∈ {f : ℕ → ℕ | Ar 𝒱 fun p : ℕ × ℕ ↦ f p.1 = p.2},
      ∀ C ∈ {C : ℕ → Str → Prop | Ar 𝒱 fun p : ℕ × Str ↦ C p.1 p.2},
      ∃ S ∈ 𝒱, (∀ n : ℕ, {i | Nat.pair n i ∈ S}.encard ≤ ((n + 1) ^ 2 : ℕ)) ∧
        ∀ f : ℕ → ℕ, (Ar 𝒱 fun p : ℕ × ℕ ↦ f p.1 = p.2) → (∀ᶠ n in atTop, Nat.pair n (f n) ∉ S) →
        ∀ w : ℕ → ℕ, (∀ n i, Hit h C (Nat.pair n i) y ↔ w n = i) → ∀ᶠ n in atTop, w n ≠ f n := by
    refine (ae_ball_iff hf).mpr fun h hh ↦ (ae_ball_iff hC).mpr fun C hC ↦ ?_
    obtain ⟨S, hS, hSc, hSf⟩ := exists_lists_different h𝒱 hh hC
    have : ∀ᵐ y ∂bits, ∀ f ∈ {f : ℕ → ℕ | Ar 𝒱 fun p : ℕ × ℕ ↦ f p.1 = p.2},
        (∀ᶠ n in atTop, Nat.pair n (f n) ∉ S) →
        ∀ w : ℕ → ℕ, (∀ n i, Hit h C (Nat.pair n i) y ↔ w n = i) → ∀ᶠ n in atTop, w n ≠ f n :=
      (ae_ball_iff hf).mpr fun f _ ↦ by
        by_cases hfS : ∀ᶠ n in atTop, Nat.pair n (f n) ∉ S
        · filter_upwards [hSf f hfS] with y hy _ using hy
        · exact .of_forall fun _ h ↦ (hfS h).elim
    filter_upwards [this] with y hy using ⟨S, hS, hSc, hy⟩
  have h2 : ∀ᵐ y ∂bits, ∀ h ∈ {f : ℕ → ℕ | Ar 𝒱 fun p : ℕ × ℕ ↦ f p.1 = p.2},
      ∀ C ∈ {C : ℕ → Str → Prop | Ar 𝒱 fun p : ℕ × Str ↦ C p.1 p.2},
      ∃ S ∈ 𝒱, (∀ n : ℕ, {i | Nat.pair n i ∈ S}.encard ≤ (8 * (n + 1) ^ 4 : ℕ)) ∧
        ∀ f : ℕ → ℕ, (Ar 𝒱 fun p : ℕ × ℕ ↦ f p.1 = p.2) → (∀ᶠ n in atTop, Nat.pair n (f n) ∉ S) →
          {n | Hit h C n y}.Infinite → ∀ b : Bool,
            {n | Hit h C n y ∧ y (Nat.pair n (f n)) = b}.Infinite := by
    refine (ae_ball_iff hf).mpr fun h hh ↦ (ae_ball_iff hC).mpr fun C hC ↦ ?_
    obtain ⟨S, hS, hSc, hSf⟩ := exists_lists_split h𝒱 hh hC
    have : ∀ᵐ y ∂bits, ∀ f ∈ {f : ℕ → ℕ | Ar 𝒱 fun p : ℕ × ℕ ↦ f p.1 = p.2},
        (∀ᶠ n in atTop, Nat.pair n (f n) ∉ S) → {n | Hit h C n y}.Infinite → ∀ b : Bool,
          {n | Hit h C n y ∧ y (Nat.pair n (f n)) = b}.Infinite :=
      (ae_ball_iff hf).mpr fun f _ ↦ by
        by_cases hfS : ∀ᶠ n in atTop, Nat.pair n (f n) ∉ S
        · filter_upwards [hSf f hfS] with y hy _ using hy
        · exact .of_forall fun _ h ↦ (hfS h).elim
    filter_upwards [this] with y hy using ⟨S, hS, hSc, hy⟩
  filter_upwards [h1, h2] with y h1 h2
  exact ⟨fun h C hh hC ↦ h1 h hh C hC, fun h C hh hC ↦ h2 h hh C hC⟩

/-- The sets of natural numbers in a countable model form a countable family. -/
theorem countable_reals (M : CTM.{u}) : (reals M.carrier).Countable := by
  refine Set.MapsTo.countable_of_injOn (t := M.carrier) (f := natSet) (fun _ h ↦ h)
    (fun S _ T _ h ↦ Set.ext fun n ↦ ?_) M.countable
  rw [← zfNat_mem_natSet.{u}, h, zfNat_mem_natSet]

/-- **Almost every sequence of coin tosses** is generic for adding one random real, and the random
real is typical for the ground model. -/
theorem ae_generic_typical (M : CTM.{u}) : ∀ᵐ x ∂coinMeasure,
    IsGeneric (randomPoset M.carrier ZFSet.omega omega_mem fun _ h ↦ h)
      (pointFilter M omega_mem (fun _ h ↦ h) x) ∧ Typical (reals M.carrier) (point x) := by
  have hm : Measurable (point.{u}) := measurable_pi_iff.mpr fun i ↦ measurable_pi_apply _
  have h1 : ∀ᵐ x ∂coinMeasure.{u}, Typical (reals M.carrier) (point x) := by
    refine ae_of_ae_map (f := point) hm.aemeasurable ?_
    rw [show coinMeasure.{u}.map point = bits from map_coinMeasure]
    exact ae_typical arithClosed_reals (countable_reals M)
  exact (ae_isGeneric M omega_mem fun _ h ↦ h).and h1

end TopologyByExample.Forcing.OneRandom
