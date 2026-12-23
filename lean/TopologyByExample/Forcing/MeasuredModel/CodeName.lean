/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Coded
public import TopologyByExample.Forcing.RandomGuess.Extension
import all TopologyByExample.Forcing.CreatureQSet.Numbers
import TopologyByExample.Forcing.CreatureQSet.Primitive

/-!
# A name for the bad tests

A function on the natural numbers codes a sequence of lengths, by its values at the even places, and
a point of the Cantor space, by its values at the odd places. Let `D` be a table of names for such a
function at an early stage of an iteration. We define a set of pairs of a condition and a test such
that in every generic extension the bad tests of the coded system, for the lengths and the point
coded by the function, are the tests which are bad by a condition of the generic set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.MeasuredModel

open TransitiveModel PPointLimit PartitionForcing PartitionTight CreatureQSet RandomGuess PointKept
open Encodable

/-- The lengths coded by a function. -/
@[expose] def lenF (f : ℕ → ℕ) (m : ℕ) : ℕ := f (2 * m)

/-- The point coded by a function. -/
@[expose] def ptF (f : ℕ → ℕ) (i : ℕ) : Bool := decide (f (2 * i + 1) ≠ 0)

/-- The witness `w` codes a place and a string in the test `a` at this place. -/
private def Wit (w a : ℕ) : Prop :=
  ∃ (m : ℕ) (s : Str) (t : List Str), encode (m, s) = w ∧ encode (m, t) = a ∧ s ∈ t

/-- The values of the function at the place `j` matter for the witness `w`. -/
private def Need (w j : ℕ) : Prop :=
  ∃ (m : ℕ) (s : Str), encode (m, s) = w ∧ (j = 2 * m ∨ ∃ i : ℕ, i < s.length ∧ j = 2 * i + 1)

/-- The value `v` at the place `j` agrees with the witness `w`. -/
private def Fits (w j v : ℕ) : Prop :=
  ∃ (m : ℕ) (s : Str), encode (m, s) = w ∧ ((j = 2 * m ∧ v = s.length) ∨
    ∃ i : ℕ, j = 2 * i + 1 ∧ ((s[i]? = some true → v ≠ 0) ∧ (v ≠ 0 → s[i]? = some true)))

/-- A test is bad if and only if some witness agrees with all relevant values. -/
private theorem hitsAt_iff {f : ℕ → ℕ} {a : ℕ} : HitsAt (lenF f) (ptF f) a ↔
    ∃ w, Wit w a ∧ ∀ j, Need w j → Fits w j (f j) := by
  constructor
  · rintro ⟨⟨m, t⟩, rfl, h⟩
    refine ⟨_, ⟨m, _, t, rfl, rfl, h⟩, ?_⟩
    rintro j ⟨m', s, he, hj⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj (encode_injective he)
    refine ⟨_, _, rfl, ?_⟩
    rcases hj with rfl | ⟨i, hi, rfl⟩
    · exact .inl ⟨rfl, by simp [lenF]⟩
    · refine .inr ⟨i, rfl, ?_⟩
      rw [← iff_def, seg, List.getElem?_map, List.getElem?_range (by simpa using hi)]
      simp [ptF]
  · rintro ⟨w, ⟨m, s, t, rfl, rfl, hs⟩, h⟩
    refine ⟨_, rfl, ?_⟩
    have h1 : lenF f m = s.length := by
      obtain ⟨m', s', he, h2⟩ := h (2 * m) ⟨m, s, rfl, .inl rfl⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj (encode_injective he)
      rcases h2 with h2 | ⟨i, h2, -⟩
      · exact h2.2
      · omega
    suffices h2 : seg (ptF f) (lenF f m) = s by
      dsimp only
      rwa [h2]
    refine List.ext_getElem? fun i ↦ ?_
    rcases Nat.lt_or_ge i s.length with hi | hi
    · obtain ⟨m', s', he, h2⟩ := h (2 * i + 1) ⟨m, s, rfl, .inr ⟨i, hi, rfl⟩⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj (encode_injective he)
      rcases h2 with h2 | ⟨i', h2, h3⟩
      · omega
      obtain rfl : i' = i := by omega
      rw [seg, List.getElem?_map, List.getElem?_range (h1 ▸ hi)]
      rw [List.getElem?_eq_getElem hi] at h3 ⊢
      simp only [Option.map_some, ptF]
      rw [Option.some_inj] at h3 ⊢
      rw [Bool.eq_iff_iff, decide_eq_true_iff]
      simpa using Iff.intro (fun h ↦ by simpa using h3.2 h) (fun h ↦ h3.1 (by simpa using h))
    · rw [List.getElem?_eq_none hi, List.getElem?_eq_none (by simpa [h1] using hi)]

section Sets

variable {V : Set ZFSet.{u}} [TransitiveModel V]

private theorem wit_mem : pairs.{u} Wit ∈ V := by
  have hA := arithClosed_reals (V := V)
  exact pairs_mem (by unfold Wit; arith hA)

private theorem need_mem : pairs.{u} Need ∈ V := by
  have hA := arithClosed_reals (V := V)
  have h2 : Primrec fun m : ℕ ↦ 2 * m := Primrec.nat_mul.comp (.const 2) .id
  exact pairs_mem (by unfold Need; arith hA [h2])

private theorem fits_mem : triples.{u} Fits ∈ V := by
  have hA := arithClosed_reals (V := V)
  have h2 : Primrec fun m : ℕ ↦ 2 * m := Primrec.nat_mul.comp (.const 2) .id
  exact triples_mem (by unfold Fits; arith hA [h2])

end Sets

/-! ### The name -/

section Name

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V} {D t p : ZFSet.{u}}
  {K : Set ZFSet.{u}} {f : ℕ → ℕ} {a : ℕ}

/-- The condition decides all relevant values for the witness `w`, and they agree with it. -/
private def Decides (D t w : ZFSet.{u}) : Prop := ∀ j ∈ ZFSet.omega, ZFSet.pair w j ∈ pairs Need →
  ∃ v ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair w j) v ∈ triples Fits ∧
    ZFSet.pair t (ZFSet.pair j v) ∈ D

/-- The pairs of a condition and a test for which the condition decides that the test is bad for the
function with the table `D`. -/
def badName (C D : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun t a ↦ ∃ w ∈ ZFSet.omega, ZFSet.pair w a ∈ pairs Wit ∧ Decides D t w)
    C ZFSet.omega

private theorem mem_badName {C a : ZFSet.{u}} : ZFSet.pair t a ∈ badName C D ↔
    t ∈ C ∧ a ∈ ZFSet.omega ∧ ∃ w ∈ ZFSet.omega, ZFSet.pair w a ∈ pairs Wit ∧ Decides D t w :=
  pair_mem_pairSep

private theorem badName_mem {C : ZFSet.{u}} (hC : C ∈ V) (hD : D ∈ V) : badName C D ∈ V := by
  have h1 := wit_mem.{u} (V := V)
  have h2 := need_mem.{u} (V := V)
  have h3 := fits_mem.{u} (V := V)
  have hω := omega_mem (M := V)
  exact pairSep_mem (by unfold Decides; zfdef) hC hω

/-- The values of the function in a generic extension. -/
theorem exists_values {C W : ZFSet.{u}} (hK : IsGeneric P K) (hC : C ⊆ ZFSet.omega) (hDV : D ∈ V)
    (hD : Table P ZFSet.omega C W D) : ∃ f : ℕ → ℕ, ∀ j v : ℕ,
      (∃ t ∈ K, ZFSet.pair t (ZFSet.pair (zfNat j) (zfNat v)) ∈ D) ↔ f j = v := by
  have hω := omega_mem (M := V)
  have h (j : ℕ) : ∃ v : ℕ, ∃ t ∈ K, ZFSet.pair t (ZFSet.pair (zfNat j) (zfNat v)) ∈ D := by
    have hj : zfNat.{u} j ∈ V := trans hω (zfNat_mem_omega j)
    have hP := P.P_mem
    let E := ZFSet.sep (fun t ↦ ∃ v ∈ ZFSet.omega, ZFSet.pair t (ZFSet.pair (zfNat j) v) ∈ D) P.P
    have hE : E ∈ V := sep_mem_of_definable (by zfdef) hP
    obtain ⟨t, ht, htE⟩ := hK.meets_dense E hE fun p hp ↦ by
      obtain ⟨q, v, hq, hv⟩ := hD.dense p hp _ (zfNat_mem_omega j)
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq.mem_left, v, hC (hD.mem hv).2.2, hv⟩, hq⟩
    obtain ⟨-, v, hv, h⟩ := ZFSet.mem_sep.mp htE
    obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
    exact ⟨v, t, ht, h⟩
  choose f hf using h
  refine ⟨f, fun j v ↦ ⟨fun ⟨t, ht, h⟩ ↦ ?_, fun h ↦ h ▸ hf j⟩⟩
  obtain ⟨t', ht', h'⟩ := hf j
  obtain ⟨r, -, h1, h2⟩ := hK.directed ht ht'
  exact zfNat_injective (hD.unique (hD.down h2 h') (hD.down h1 h))

private theorem exists_common {W : ZFSet.{u}} (hK : IsGeneric P K)
    (hD : Table P ZFSet.omega ZFSet.omega W D)
    (hf : ∀ j v : ℕ, (∃ t ∈ K, ZFSet.pair t (ZFSet.pair (zfNat j) (zfNat v)) ∈ D) ↔ f j = v)
    (n : ℕ) : ∃ t ∈ K, ∀ j < n, ZFSet.pair t (ZFSet.pair (zfNat j) (zfNat (f j))) ∈ D := by
  induction n with
  | zero => exact ⟨_, hK.one_mem, fun j hj ↦ (Nat.not_lt_zero _ hj).elim⟩
  | succ n ih =>
    obtain ⟨t, ht, h⟩ := ih
    obtain ⟨t', ht', h'⟩ := (hf n _).mpr rfl
    obtain ⟨r, hr, h1, h2⟩ := hK.directed ht ht'
    refine ⟨r, hr, fun j hj ↦ ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
    · exact hD.down h1 (h j hj)
    · exact hD.down h2 h'

/-- **The bad tests in a generic extension.** -/
theorem exists_badName_iff {W : ZFSet.{u}} (hK : IsGeneric P K)
    (hD : Table P ZFSet.omega ZFSet.omega W D)
    (hf : ∀ j v : ℕ, (∃ t ∈ K, ZFSet.pair t (ZFSet.pair (zfNat j) (zfNat v)) ∈ D) ↔ f j = v)
    {b : ZFSet.{u}} : (∃ t ∈ K, ZFSet.pair t b ∈ badName P.P D) ↔
      b ∈ (codedSystem.{u} (lenF f) (ptF f)).bad := by
  constructor
  · rintro ⟨t, ht, h⟩
    obtain ⟨-, hb, w, hw, h1, h2⟩ := mem_badName.mp h
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
    obtain ⟨w, rfl⟩ := mem_omega_iff.mp hw
    refine mem_bad_coded.mpr (hitsAt_iff.mpr ⟨w, pair_mem.mp h1, fun j hj ↦ ?_⟩)
    obtain ⟨v, hv, h3, h4⟩ := h2 _ (zfNat_mem_omega j) (pair_mem.mpr hj)
    obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
    obtain rfl := (hf j v).mp ⟨t, ht, h4⟩
    exact triple_mem.mp h3
  · intro h
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp (natSet_subset _ h)
    obtain ⟨w, hw, h⟩ := hitsAt_iff.mp (mem_bad_coded.mp h)
    obtain ⟨n, hn⟩ : ∃ n, ∀ j, Need w j → j < n := by
      obtain ⟨m, s, -, rfl, -, -⟩ := id hw
      refine ⟨2 * m + 2 * s.length + 2, ?_⟩
      rintro j ⟨m', s', he, hj⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj (encode_injective he)
      rcases hj with rfl | ⟨i, hi, rfl⟩ <;> omega
    obtain ⟨t, ht, h1⟩ := exists_common hK hD hf n
    refine ⟨t, ht, mem_badName.mpr ⟨hK.subset ht, zfNat_mem_omega b, _, zfNat_mem_omega w,
      pair_mem.mpr hw, fun j hj hj' ↦ ?_⟩⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    have hj' := pair_mem.mp hj'
    exact ⟨_, zfNat_mem_omega (f j), triple_mem.mpr (h j hj'), h1 j (hn j hj')⟩

end Name

/-! ### The name in an iteration -/

section Iteration

variable {M : CTM.{u}} {κ β₀ γ D W : ZFSet.{u}} {S : CSIterSpec M κ} {h₀ : β₀ ∈ insert κ κ}
  {K : Set ZFSet.{u}} {l : ℕ → ℕ} {x : ℕ → Bool}

/-- The name satisfies the conditions for the iteration theorem. -/
theorem badName_isBadName (hDM : D ∈ M.carrier)
    (hD : Table (P S h₀) ZFSet.omega ZFSet.omega W D) :
    BadName S h₀ codedInclusions (badName (P S h₀).P D) where
  mem := badName_mem (P S h₀).P_mem hDM
  down t t' a hle h := by
    obtain ⟨-, ha, w, hw, h1, h2⟩ := mem_badName.mp h
    refine mem_badName.mpr ⟨hle.mem_left, ha, w, hw, h1, fun j hj hj' ↦ ?_⟩
    obtain ⟨v, hv, h3, h4⟩ := h2 j hj hj'
    exact ⟨v, hv, h3, hD.down hle h4⟩
  up t a b h h' := by
    obtain ⟨i, j, he, m, t₁, t₂, rfl, rfl, ht⟩ := mem_pairs.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨htP, ha, w, hw, h1, h2⟩ := mem_badName.mp h'
    obtain ⟨w, rfl⟩ := mem_omega_iff.mp hw
    obtain ⟨m', s, t', rfl, h3, hs⟩ := pair_mem.mp h1
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj (encode_injective h3)
    exact mem_badName.mpr ⟨htP, zfNat_mem_omega _, _, hw,
      pair_mem.mpr ⟨_, s, t₂, rfl, rfl, ht hs⟩, h2⟩

/-- **The system in the extension at a later stage** is the coded system for the lengths and the
point coded by the function. -/
theorem systemAt_badName (hγ : γ ∈ insert κ κ) (hβγ : β₀ ⊆ γ) (hK : IsGeneric (P S hγ) K)
    (hD : Table (P S h₀) ZFSet.omega ZFSet.omega W D) {f : ℕ → ℕ}
    (hf : ∀ j v : ℕ, (∃ t ∈ K, ZFSet.pair t (ZFSet.pair (zfNat j) (zfNat v)) ∈ D) ↔ f j = v) :
    systemAt (codedSystem.{u} l x) β₀ (badName (P S h₀).P D) K =
      codedSystem (lenF f) (ptF f) := by
  have hK₀ := csIter_generic_restrict S h₀ hγ hβγ hK
  have hf₀ (j v : ℕ) : (∃ t ∈ {p | p ∈ (P S h₀).P ∧ p ∈ K},
      ZFSet.pair t (ZFSet.pair (zfNat j) (zfNat v)) ∈ D) ↔ f j = v := by
    rw [← hf]
    exact ⟨fun ⟨t, ht, h⟩ ↦ ⟨t, ht.2, h⟩, fun ⟨t, ht, h⟩ ↦ ⟨t, ⟨(hD.mem h).1, ht⟩, h⟩⟩
  have hb : (systemAt (codedSystem.{u} l x) β₀ (badName (P S h₀).P D) K).bad =
      (codedSystem.{u} (lenF f) (ptF f)).bad := by
    ext a
    rw [mem_systemAt_bad, ← exists_badName_iff hK₀ hD hf₀]
    constructor
    · rintro ⟨t, ht, h⟩
      have htP := hK.subset ht
      have h1 := res_mem h₀ htP
      exact ⟨_, ⟨h1, hK.upward ht (csIterP_mono S (csIter_mem_M S h₀) (csIter_mem_M S hγ) hβγ h1)
        (csIter_le_restrict_self S h₀ hγ hβγ htP)⟩, h⟩
    · rintro ⟨t, ⟨htP, ht⟩, h⟩
      refine ⟨t, ht, ?_⟩
      unfold BadAt
      rwa [res_self htP]
  exact congrArg (fun b ↦ { codedSystem.{u} l x with bad := b }) hb

end Iteration

end TopologyByExample.Forcing.MeasuredModel
