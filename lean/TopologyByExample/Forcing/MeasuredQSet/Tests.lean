/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.Narrow
public import TopologyByExample.Forcing.RandomKept.Values
public import TopologyByExample.Forcing.RandomGuess.Merge
public import TopologyByExample.Forcing.RandomGuess.System
import all TopologyByExample.Forcing.RandomGuess.MergeTests
import all TopologyByExample.Forcing.RandomGuess.PureArith
import all TopologyByExample.Forcing.CreatureQSet.Numbers
import TopologyByExample.Forcing.MeasuredQSet.Arith

/-!
# Tests with values and their rates

A test consists of a finite list of binary strings and a finite list of triples `(q, s, v)`. For a
point `a` of the Cantor space and a sequence `S` of sets of natural numbers, the test is bad if `a`
has an initial segment in the first list, or if there is a triple `(q, s, v)` such that `s` is an
initial segment of `a` and `v` does not belong to `S q`. A rate bounds the weight of the first list
and, at almost all levels, the number of the values at one point by a narrow width.

We define the system of these tests and the set of all rates. Finitely many tests can be merged at
the cost of a larger rate.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MeasuredQSet

open TransitiveModel PartitionTight CreatureQSet RandomGuess RandomKept Encodable Filter
open scoped ENNReal

/-! ### The largest narrow width -/

/-- The largest width which is narrow at the place `q` with the exponent `e`. -/
def width (e q : ℕ) : ℕ := 2 ^ Nat.findGreatest (fun L ↦ L ^ (e + 1) ≤ Num.k q ^ e) (Num.k q)

/-- Narrow widths are the numbers up to the largest one. -/
theorem narrowAt_iff {e q c : ℕ} : NarrowAt e q c ↔ c ≤ width e q := by
  have hk := Num.k_pos q
  constructor
  · rintro ⟨L, h1, h2⟩
    refine h1.trans (Nat.pow_le_pow_right two_pos (Nat.le_findGreatest ?_ h2))
    by_contra hc
    have h3 : Num.k q ^ (e + 1) < L ^ (e + 1) := Nat.pow_lt_pow_left (not_le.mp hc) (by omega)
    have h4 : Num.k q ^ e ≤ Num.k q ^ (e + 1) := Nat.pow_le_pow_right hk (by omega)
    omega
  · refine fun h ↦ ⟨_, h, ?_⟩
    exact Nat.findGreatest_spec (P := fun L ↦ L ^ (e + 1) ≤ Num.k q ^ e) (Nat.zero_le _) (by simp)

/-- The largest widths are narrow. -/
theorem narrow_width (e : ℕ) : Narrow (width e) :=
  ⟨e, .of_forall fun _ ↦ narrowAt_iff.mpr le_rfl⟩

/-- Every narrow width is bounded by one of the largest widths. -/
theorem Narrow.exists_le_width {f : ℕ → ℕ} (hf : Narrow f) (e : ℕ) :
    ∃ e' ≥ e, ∀ q ≥ e', f q ≤ width e' q := by
  obtain ⟨e₁, h⟩ := hf
  obtain ⟨n, hn⟩ := eventually_atTop.mp h
  refine ⟨max e (max e₁ n), le_max_left _ _, fun q hq ↦ narrowAt_iff.mp ((hn q ?_).mono ?_)⟩ <;>
    omega

/-! ### Rates -/

/-- The test `t` is small of order `m` for the rate with the number `e`. -/
structure Small (e m : ℕ) (t : Test) : Prop where
  weight : weight {s | s ∈ t.1} ≤ 2⁻¹ ^ m
  level : ∀ q s v, (q, s, v) ∈ t.2 → m ≤ q ∧ v < Num.P q
  width : ∀ q ≥ e, ∀ w, (fib t q w).encard ≤ width e q

/-- The test is bad for the point `a` and the sequence `S` of sets. -/
def Bad (a : ℕ → Bool) (S : ℕ → Set ℕ) (t : Test) : Prop :=
  (∃ s ∈ t.1, s = seg a s.length) ∨ ∃ q s v, (q, s, v) ∈ t.2 ∧ s = seg a s.length ∧ v ∉ S q

/-- The empty test is small of all orders. -/
theorem small_empty (e m : ℕ) : Small e m ([], []) :=
  ⟨by simp [RandomGuess.weight], by simp, fun q _ w ↦ by simp [fib]⟩

/-- The set of pairs of a number `m` and the code of a test which is small of order `m`. -/
noncomputable def rate (e : ℕ) : ZFSet.{u} := ZFSet.pairSep (fun n a ↦ ∃ (m : ℕ) (t : Test),
  n = zfNat m ∧ a = zfNat (encode t) ∧ Small e m t) ZFSet.omega ZFSet.omega

/-- The set of all rates. -/
noncomputable def rates : ZFSet.{u} :=
  ZFSet.sep (fun y ↦ ∃ e : ℕ, y = rate e) (ZFSet.powerset (ZFSet.prod ZFSet.omega ZFSet.omega))

/-- Codes of small tests. -/
theorem mem_rate {e m : ℕ} {t : Test} :
    ZFSet.pair (zfNat.{u} m) (zfNat (encode t)) ∈ rate e ↔ Small e m t := by
  refine pair_mem_pairSep.trans ⟨?_, fun h ↦ ⟨zfNat_mem_omega _, zfNat_mem_omega _, m, t, rfl, rfl,
    h⟩⟩
  rintro ⟨-, -, m', t', hm, ht, h⟩
  rwa [zfNat_injective hm, encode_injective (zfNat_injective ht)]

/-- Members of a rate are given by tests. -/
theorem exists_of_mem_rate {e : ℕ} {n a : ZFSet.{u}} (h : ZFSet.pair n a ∈ rate e) :
    ∃ (m : ℕ) (t : Test), n = zfNat m ∧ a = zfNat (encode t) ∧ Small e m t :=
  (pair_mem_pairSep.mp h).2.2

/-- The rates. -/
theorem mem_rates {y : ZFSet.{u}} : y ∈ rates ↔ ∃ e : ℕ, y = rate e := by
  refine ZFSet.mem_sep.trans (and_iff_right_of_imp ?_)
  rintro ⟨e, rfl⟩
  refine ZFSet.mem_powerset.mpr fun z hz ↦ ?_
  obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩

/-- **The system of tests with values.** No sequences have to be caught. The set `d` consists of the
countable ordinals in the submodels under consideration. -/
noncomputable def valueTests (V : Set ZFSet.{u}) [TransitiveModel V] (a : ℕ → Bool)
    (S : ℕ → Set ℕ) (d : ZFSet.{u}) : TestSystem.{u} where
  A := natSet {n | ∃ t : Test, encode t = n}
  W := rate 0
  bad := natSet {n | ∃ t : Test, encode t = n ∧ Bad a S t}
  B := ∅
  U := ∅
  hit := ∅
  X := aleph1In V
  K := d

variable {V : Set ZFSet.{u}} [TransitiveModel V] {a : ℕ → Bool} {S : ℕ → Set ℕ} {d : ZFSet.{u}}

/-- Codes of tests. -/
theorem mem_valueTests_A {z : ZFSet.{u}} :
    z ∈ (valueTests V a S d).A ↔ ∃ t : Test, z = zfNat (encode t) := by
  change z ∈ natSet _ ↔ _
  rw [natSet, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, _, ⟨t, rfl⟩, rfl⟩
    exact ⟨t, rfl⟩
  · rintro ⟨t, rfl⟩
    exact ⟨zfNat_mem_omega _, _, ⟨t, rfl⟩, rfl⟩

/-- Codes of bad tests. -/
theorem mem_valueTests_bad {t : Test} :
    zfNat (encode t) ∈ (valueTests V a S d).bad ↔ Bad a S t :=
  zfNat_mem_natSet.trans ⟨fun ⟨_, h, hb⟩ ↦ encode_injective h ▸ hb, fun h ↦ ⟨t, rfl, h⟩⟩

/-- There are no sequences which have to be caught. -/
theorem not_single {t : ZFSet.{u}} : ¬ (valueTests V a S d).Single t := fun h ↦
  ZFSet.notMem_empty _ (h.small 0)

/-! ### The rates belong to the model -/

private theorem finite_fib (t : Test) (q : ℕ) (w : Str) : (fib t q w).Finite := by
  refine (t.2.finite_toSet.image fun p ↦ p.2.2).subset ?_
  rintro v ⟨s, h, -⟩
  exact ⟨_, h, rfl⟩

private theorem primrec_pow₂ : Primrec₂ fun a b : ℕ ↦ a ^ b := Primrec₂.unpaired'.mp Nat.Primrec.pow

/-- The bound for the weight of a list is arithmetical. -/
theorem ar_weight_le {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) :
    Ar 𝒩 fun p : List Str × ℕ ↦ RandomGuess.weight {s | s ∈ p.1} ≤ 2⁻¹ ^ p.2 := by
  have hn : Ar 𝒩 fun L : List Str ↦ L.Nodup := by
    have : Ar 𝒩 fun L : List Str ↦
        ∀ i j : ℕ, i < j → j < L.length → ¬ L[i]? = L[j]? := by arith h𝒩
    exact this.of_iff fun L ↦ List.nodup_iff_getElem?_ne_getElem?.symm
  simp only [← le_iff, Le, Set.mem_ofPred_eq]
  arith h𝒩 [hn, primrec_cost, Primrec.nat_mul, primrec_pow₂]

/-- **Being a small test is arithmetical.** -/
theorem ar_small {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) :
    Ar 𝒩 fun p : ℕ × ℕ × Test ↦ Small p.1 p.2.1 p.2.2 := by
  have hP := Primrec.nat_iff.mpr Num.primrec_P
  have hk : Primrec Num.k := Num.primrec_k'
  obtain ⟨A, hA, hAi⟩ : ∃ A : List Str × ℕ → Prop, Ar 𝒩 A ∧ ∀ l m,
      RandomGuess.weight {s | s ∈ l} ≤ 2⁻¹ ^ m ↔ A (l, m) :=
    ⟨_, ar_weight_le h𝒩, fun _ _ ↦ Iff.rfl⟩
  have h2 : Ar 𝒩 fun p : (Test × ℕ × Str) × ℕ ↦ HasCard (fib p.1.1 p.1.2.1 p.1.2.2) p.2 :=
    ar_hasCard h𝒩 (R := fun (p : (Test × ℕ × Str) × ℕ) v ↦
      ∃ s : Str, (p.1.2.1, s, v) ∈ p.1.1.2 ∧ s <+: p.1.2.2) (by arith h𝒩) (by arith h𝒩)
  obtain ⟨B, hB, hBi⟩ : ∃ B : (Test × ℕ × Str) × ℕ → Prop, Ar 𝒩 B ∧ ∀ t q w c,
      HasCard (fib t q w) c ↔ B ((t, q, w), c) := ⟨_, h2, fun _ _ _ _ ↦ Iff.rfl⟩
  have : Ar 𝒩 fun p : ℕ × ℕ × Test ↦ RandomGuess.weight {s | s ∈ p.2.2.1} ≤ 2⁻¹ ^ p.2.1 ∧
      (∀ (q : ℕ) (s : Str) (v : ℕ), (q, s, v) ∈ p.2.2.2 → p.2.1 ≤ q ∧ v < Num.P q) ∧
      ∀ q : ℕ, p.1 ≤ q → ∀ w : Str, ∃ c L : ℕ, HasCard (fib p.2.2 q w) c ∧ c ≤ 2 ^ L ∧
        L ^ (p.1 + 1) ≤ Num.k q ^ p.1 := by
    simp only [hAi, hBi]
    arith h𝒩 [hA, hB, hP, hk, primrec_pow₂]
  refine this.of_iff fun ⟨e, m, t⟩ ↦ ?_
  have key (q : ℕ) (w : Str) : (∃ c L : ℕ, HasCard (fib t q w) c ∧ c ≤ 2 ^ L ∧
      L ^ (e + 1) ≤ Num.k q ^ e) ↔ (fib t q w).encard ≤ width e q := by
    have hf := finite_fib t q w
    have h3 (c : ℕ) : HasCard (fib t q w) c ↔ hf.toFinset.card = c :=
      hasCard_iff fun x ↦ hf.mem_toFinset
    rw [hf.encard_eq_coe_toFinset_card, Nat.cast_le, ← narrowAt_iff]
    simp only [h3, exists_eq_left', NarrowAt, exists_and_left]
  simp only [key]
  exact ⟨fun ⟨h1, h2, h3⟩ ↦ ⟨h1, h2, h3⟩, fun h ↦ ⟨h.weight, h.level, h.width⟩⟩

/-- The rates are given by one set in the model. -/
theorem exists_rate_rel (V : Set ZFSet.{u}) [TransitiveModel V] : ∃ ρ ∈ V, ∀ e m n : ℕ,
    ZFSet.pair (zfNat.{u} e) (ZFSet.pair (zfNat m) (zfNat n)) ∈ ρ ↔
      ZFSet.pair (zfNat m) (zfNat n) ∈ rate e := by
  have h𝒩 := arithClosed_reals (V := V)
  obtain ⟨A, hA, hAi⟩ : ∃ A : ℕ × ℕ × Test → Prop, Ar (reals V) A ∧ ∀ e m t,
      Small e m t ↔ A (e, m, t) := ⟨_, ar_small h𝒩, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨ρ, hρ, h⟩ := exists_rel (M := V) (R := fun e m n ↦ ∃ t : Test, encode t = n ∧
    Small e m t) (by simp only [hAi]; arith h𝒩 [hA])
  refine ⟨ρ, hρ, fun e m n ↦ (h e m n).trans ⟨?_, fun h ↦ ?_⟩⟩
  · rintro ⟨t, rfl, h⟩
    exact mem_rate.mpr h
  · obtain ⟨m', t, hm, ht, h⟩ := exists_of_mem_rate h
    exact ⟨t, (zfNat_injective ht).symm, zfNat_injective hm ▸ h⟩

/-- **The set of all rates belongs to every transitive model.** -/
theorem rates_mem (V : Set ZFSet.{u}) [TransitiveModel V] : rates ∈ V := by
  obtain ⟨ρ, hρ, h⟩ := exists_rate_rel V
  have hω := omega_mem (M := V)
  have hp := powersetIn_mem (prod_mem hω hω)
  have hr (e : ℕ) : rate e ∈ V := by
    have h1 := pairSep_mem (P := fun m n ↦ ZFSet.pair (zfNat e) (ZFSet.pair m n) ∈ ρ) (M := V)
      (by have he : zfNat e ∈ V := nat_mem e; zfdef) hω hω
    refine Eq.mp (congrArg (· ∈ V) (ZFSet.ext fun z ↦ ?_)) h1
    rw [rate, ZFSet.mem_pairSep, ZFSet.mem_pairSep]
    refine exists_congr fun m ↦ and_congr_right fun hm ↦ exists_congr fun n ↦
      and_congr_right fun hn ↦ and_congr_right fun _ ↦ ?_
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact (h e m n).trans (pair_mem_pairSep.trans ((and_iff_right hm).trans (and_iff_right hn)))
  have h1 := sep_mem_of_definable (M := V) (P := fun y ↦ ∃ e ∈ ZFSet.omega.{u},
    ∀ m ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u},
      ZFSet.pair m n ∈ y ↔ ZFSet.pair e (ZFSet.pair m n) ∈ ρ) (by zfdef) hp
  refine Eq.mp (congrArg (· ∈ V) (ZFSet.ext fun y ↦ ?_)) h1
  rw [ZFSet.mem_sep, mem_rates, mem_powersetIn (prod_mem hω hω)]
  have hsub (e : ℕ) : rate e ⊆ ZFSet.prod ZFSet.omega ZFSet.omega :=
    ZFSet.mem_powerset.mp (ZFSet.mem_sep.mp (mem_rates.mpr ⟨e, rfl⟩)).1
  constructor
  · rintro ⟨⟨-, hy⟩, e, he, h2⟩
    obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
    refine ⟨e, ZFSet.ext fun z ↦ ?_⟩
    by_cases hz : z ∈ ZFSet.prod ZFSet.omega ZFSet.omega
    · obtain ⟨m, hm, n, hn, rfl⟩ := ZFSet.mem_prod.mp hz
      rw [h2 m hm n hn]
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact h e m n
    · exact iff_of_false (fun h ↦ hz (hy h)) fun h ↦ hz (hsub e h)
  · rintro ⟨e, rfl⟩
    refine ⟨⟨hr e, hsub e⟩, _, zfNat_mem_omega e, fun m hm n hn ↦ ?_⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact (h e m n).symm

/-! ### Merging -/

private theorem encard_flatMap_le {α : Type*} {f : α → List (ℕ × Str × ℕ)} {q : ℕ} {w : Str} {c : ℕ}
    (l : List α) (h : ∀ x ∈ l, (fib ([], f x) q w).encard ≤ c) :
    (fib ([], l.flatMap f) q w).encard ≤ (l.length * c : ℕ) := by
  induction l with
  | nil => simp [fib]
  | cons x l ih =>
    have h1 : fib ([], (x :: l).flatMap f) q w = fib ([], f x) q w ∪ fib ([], l.flatMap f) q w := by
      ext v
      simp only [fib, List.flatMap_cons, List.mem_append, Set.mem_union, Set.mem_ofPred_eq,
        or_and_right, exists_or]
    rw [h1]
    refine (Set.encard_union_le _ _).trans ((add_le_add (h x (.head _))
      (ih fun y hy ↦ h y (.tail _ hy))).trans_eq ?_)
    rw [List.length_cons]
    push_cast
    ring

/-- **Tests with values can be merged.** The sets do not depend on the system. -/
theorem exists_mergesR (V : Set ZFSet.{u}) [TransitiveModel V] : ∃ O ∈ V, ∃ J ∈ V,
    ∀ (a : ℕ → Bool) (S : ℕ → Set ℕ) (d : ZFSet.{u}),
      MergesR (valueTests V a S d) rates O J := by
  classical
  have h𝒩 := arithClosed_reals (V := V)
  obtain ⟨O', hO', h⟩ := exists_rel (M := V) (R := fun a b _ ↦ ∃ t t' : Test, encode t = a ∧
    encode t' = b ∧ (∀ s : Str, s ∈ t.1 → s ∈ t'.1) ∧
      ∀ s : ℕ × Str × ℕ, s ∈ t.2 → s ∈ t'.2) (by arith h𝒩)
  obtain ⟨J, hJ, h'⟩ := exists_rel (M := V) (R := InSection) (by
    simp only [InSection]
    arith h𝒩 [Primrec.nat_mul])
  have hω := omega_mem (M := V)
  have h0 : ∅ ∈ V := empty_mem V
  have hOi (a b : ZFSet.{u}) : ZFSet.pair a b ∈ ZFSet.pairSep
      (fun a b ↦ ZFSet.pair a (ZFSet.pair b ∅) ∈ O') ZFSet.omega ZFSet.omega ↔ ∃ t t' : Test,
        a = zfNat (encode t) ∧ b = zfNat (encode t') ∧ (∀ s ∈ t.1, s ∈ t'.1) ∧
          ∀ s ∈ t.2, s ∈ t'.2 := by
    refine pair_mem_pairSep.trans ⟨?_, ?_⟩
    · rintro ⟨ha, hb, h1⟩
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
      obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
      obtain ⟨t, t', rfl, rfl, h2⟩ := (h a b 0).mp h1
      exact ⟨t, t', rfl, rfl, h2⟩
    · rintro ⟨t, t', rfl, rfl, h2⟩
      exact ⟨zfNat_mem_omega _, zfNat_mem_omega _, (h _ _ 0).mpr ⟨t, t', rfl, rfl, h2⟩⟩
  refine ⟨_, pairSep_mem (P := fun a b ↦ ZFSet.pair a (ZFSet.pair b ∅) ∈ O') (by zfdef) hω hω,
    J, hJ, fun a S d ↦ ⟨fun x y hxy hy hx ↦ ?_, fun m ↦
    ⟨2 * m + 6, fun i n h ↦ ?_⟩, fun j ↦ ⟨2 * j + 4, fun n hn i hi ↦ ⟨(n - 4) / 2, by omega,
      (h' _ _ _).mpr ⟨hi, by omega, by omega⟩⟩⟩, ?_⟩⟩
  · obtain ⟨t, t', rfl, rfl, h1, h2⟩ := (hOi _ _).mp hxy
    refine hy (mem_valueTests_bad.mpr ?_)
    rcases mem_valueTests_bad.mp hx with ⟨s, hs, he⟩ | ⟨q, s, v, hs, he⟩
    · exact .inl ⟨s, h1 s hs, he⟩
    · exact .inr ⟨q, s, v, h2 _ hs, he⟩
  · obtain ⟨h1, h2, h3⟩ := (h' _ _ _).mp h
    omega
  rintro ρ hρ
  obtain ⟨e, rfl⟩ := mem_rates.mp hρ
  obtain ⟨e', hee, he'⟩ := Narrow.exists_le_width ((narrow_two_pow 1).mul (narrow_width e)) e
  refine ⟨_, mem_rates.mpr ⟨e', rfl⟩, fun m g hg ↦ ?_⟩
  have key (p : ℕ × ℕ) : ∃ t : Test, p ∈ pairs m → g p.1 p.2 = zfNat (encode t) ∧
      Small e p.2 t := by
    by_cases hp : p ∈ pairs m
    · obtain ⟨h1, h2⟩ := hg p.1 p.2 ((h' _ _ _).mpr (mem_pairs.mp hp))
      obtain ⟨t, ht⟩ := mem_valueTests_A.mp h1
      exact ⟨t, fun _ ↦ ⟨ht, mem_rate.mp (ht ▸ h2)⟩⟩
    · exact ⟨([], []), fun h ↦ (hp h).elim⟩
  choose t ht using key
  have hpm {p : ℕ × ℕ} (hp : p ∈ pairs m) : 2 * m + 4 ≤ p.2 := (mem_pairs.mp hp).2.1
  have hlen : (pairs m).length ≤ 2 ^ (m + 4) := by
    refine le_trans (le_of_eq ?_) (length_le m)
    simp only [pairs, List.length_append, List.length_map, List.length_range]
    ring
  let b : Test := ((pairs m).flatMap fun p ↦ (t p).1, (pairs m).flatMap fun p ↦ (t p).2)
  have hlev : ∀ q s v, (q, s, v) ∈ b.2 → 2 * m + 4 ≤ q ∧ v < Num.P q := by
    intro q s v h1
    obtain ⟨p, hp, h2⟩ := List.mem_flatMap.mp h1
    have h3 := (ht p hp).2.level q s v h2
    exact ⟨(hpm hp).trans h3.1, h3.2⟩
  refine ⟨zfNat (encode b), mem_valueTests_A.mpr ⟨b, rfl⟩, mem_rate.mpr ⟨?_, fun q s v h1 ↦
    ⟨by have := (hlev q s v h1).1; omega, (hlev q s v h1).2⟩, fun q hq w ↦ ?_⟩, fun i n hin ↦ ?_⟩
  · refine (weight_flatMap_le (fun p ↦ (t p).1) (pairs m) fun p hp ↦ ((ht p hp).2.weight.trans
      (pow_le_pow_of_le_one zero_le (by simp) (hpm hp)))).trans ?_
    have h1 : ((pairs m).length : ℝ≥0∞) ≤ 2 ^ (m + 4) := by exact_mod_cast hlen
    refine (mul_le_mul_left h1 _).trans_eq ?_
    rw [show 2 * m + 4 = (m + 4) + m by ring, pow_add 2⁻¹ (m + 4) m, ← mul_assoc, ← mul_pow,
      ENNReal.mul_inv_cancel (by simp) (by simp), one_pow, one_mul]
  · rcases Nat.lt_or_ge q (2 * m + 4) with hqm | hqm
    · have : fib b q w = ∅ := Set.eq_empty_iff_forall_notMem.mpr fun v ⟨s, hs, _⟩ ↦ by
        have := (hlev q s v hs).1
        omega
      simp [this]
    · refine (encard_flatMap_le (f := fun p ↦ (t p).2) (c := width e q) (pairs m) fun p hp ↦
        (ht p hp).2.width q (hee.trans hq) w).trans ?_
      refine Nat.cast_le.mpr (le_trans (Nat.mul_le_mul_right _ (hlen.trans ?_)) (he' q hq))
      exact Nat.pow_le_pow_right two_pos (by rw [pow_one]; omega)
  · have hp := mem_pairs.mpr ((h' _ _ _).mp hin)
    refine (hOi _ _).mpr ⟨_, b, (ht _ hp).1, rfl, fun s hs ↦ ?_, fun s hs ↦ ?_⟩
    · exact List.mem_flatMap.mpr ⟨_, hp, hs⟩
    · exact List.mem_flatMap.mpr ⟨_, hp, hs⟩

end TopologyByExample.Forcing.MeasuredQSet
