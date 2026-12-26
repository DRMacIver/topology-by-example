/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.TrivialInPowerRows4.Tests
public import TopologyByExample.Forcing.RandomGuess.Submodel
import TopologyByExample.Forcing.RandomGuess.Nonmeagre
import TopologyByExample.Forcing.RandomGuess.RealChoice

/-!
# Good submodels for a fast function

A set of pairs is slim if for some `c` almost all its columns have at most `2 ^ (c j)` elements,
where `j` is the number of the column. A countable elementary submodel is good for the
system of tests of a function `y` if and only if the graph of `y` meets each slim set in the
submodel in a finite set, and if for each function `h` in the submodel there are infinitely many `n`
such that the values of `y` between `n` and `h (y | n)` are at least `h (y | n)`.

* `Slim`, `slim_diagonal`: slim sets and their unions.
* `avoid_of_good`, `catch_of_good`, `good_of`: the characterization.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarPoint

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit RandomGuess Encodable
  MeasuredModel PointKept MeasuredQSet

/-! ### Slim sets -/

/-- Almost all columns of the set have at most `2 ^ (c j)` elements, for some `c`. -/
@[expose] def Slim (Y : Set (ℕ × ℕ)) : Prop :=
  ∃ c J, ∀ j ≥ J, Few (col Y j) 1 (2 ^ (c * j))

variable {Y Z : Set (ℕ × ℕ)} {c m n : ℕ}

theorem Slim.mono (h : Slim Y) (hZ : Z ⊆ Y) : Slim Z :=
  let ⟨c, J, hJ⟩ := h
  ⟨c, J, fun j hj ↦ (hJ j hj).mono (fun _ hk ↦ hZ hk) le_rfl⟩

/-- A union of at most `j + 1` small columns. -/
theorem few_union_succ {F : ℕ → Set ℕ} {j : ℕ} (h : ∀ i < j + 1, Few (F i) 1 (2 ^ (c * j))) :
    Few {k | ∃ i < j + 1, k ∈ F i} 1 (2 ^ ((c + 1) * j)) := by
  refine (few_iUnion (j + 1) h).mono subset_rfl ?_
  rw [add_mul c, one_mul, pow_add, mul_comm]
  exact Nat.mul_le_mul_left _ Nat.lt_two_pow_self

/-- **Diagonal unions.** The union of the parts of `F i` beyond `l i` is slim if all sets `F i` have
columns with at most `2 ^ (c j)` elements beyond `l i`, and if `i ≤ l i`. -/
theorem slim_diagonal {F : ℕ → Set (ℕ × ℕ)} {l : ℕ → ℕ}
    (hl : ∀ i, i ≤ l i ∧ ∀ j ≥ l i, Few (col (F i) j) 1 (2 ^ (c * j))) :
    Slim {p | ∃ i, l i ≤ p.1 ∧ p ∈ F i} := by
  refine ⟨c + 1, 0, fun j _ ↦ (few_union_succ (F := fun i ↦ {k | l i ≤ j ∧ (j, k) ∈ F i})
    fun i _ ↦ ?_).mono (fun k ⟨i, h1, h2⟩ ↦ ⟨i, by have := (hl i).1; omega, h1, h2⟩) le_rfl⟩
  by_cases hi : l i ≤ j
  · exact ((hl i).2 j hi).mono (fun _ h ↦ h.2) le_rfl
  · exact few_empty.mono (fun _ h ↦ hi h.1) le_rfl

/-- The columns of rate `c` with the indices `i ≤ m` form a slim set. -/
theorem slim_double {F : ℕ → ℕ → Set (ℕ × ℕ)} (h : ∀ i m, Thin c m (F i m)) :
    Slim {p | ∃ i m, i ≤ m ∧ p ∈ F i m} := by
  refine ⟨c + 1, 0, fun j _ ↦ (few_union_succ (F := fun i ↦ col (F i j) j)
    fun i _ ↦ (h i j).2).mono ?_ le_rfl⟩
  rintro k ⟨i, m, him, hk⟩
  obtain rfl : j = m := (h i m).1 _ hk
  exact ⟨i, by omega, hk⟩

/-- The columns of a slim set are given by tests of one rate, up to finitely many. -/
private theorem exists_pieces {𝒲 : Set (Set ℕ)} (h𝒲 : ArithClosed 𝒲)
    (hY : Ar 𝒲 fun p ↦ p ∈ Y) {J : ℕ} (hs : ∀ j ≥ J, Few (col Y j) 1 (2 ^ (c * j))) :
    ∃ a : ℕ → ℕ, (Ar 𝒲 fun p : ℕ × ℕ ↦ a p.1 = p.2) ∧ (∀ m, Thin c m (pairsOf (a m))) ∧
      ∀ m ≥ J, ∀ k, (m, k) ∈ Y → (m, k) ∈ pairsOf (a m) := by
  obtain ⟨f, hfA, hf⟩ := exists_fun h𝒲 (α := ℕ) (β := List (ℕ × ℕ))
    (R := fun m l ↦ ∀ p : ℕ × ℕ, (p ∈ l → J ≤ m ∧ p.1 = m ∧ p ∈ Y) ∧
      (J ≤ m ∧ p.1 = m ∧ p ∈ Y → p ∈ l)) (by arith h𝒲 [hY]) fun m ↦ by
      by_cases hm : J ≤ m
      · have : {p : ℕ × ℕ | p.1 = m ∧ p ∈ Y}.Finite := by
          refine (((hs m hm).finite one_pos).image (Prod.mk m)).subset ?_
          rintro ⟨j, k⟩ ⟨rfl, h⟩
          exact ⟨k, h, rfl⟩
        exact ⟨this.toFinset.toList, fun p ↦ by simp [hm]⟩
      · exact ⟨[], fun p ↦ by simp [hm]⟩
  refine ⟨fun m ↦ encode (f m), ?_, fun m ↦ ?_, fun m hm k hk ↦ ?_⟩
  · obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ × List (ℕ × ℕ) → Prop, Ar 𝒲 Q ∧
      ∀ i v, f i = v ↔ Q (i, v) := ⟨_, hfA, fun _ _ ↦ Iff.rfl⟩
    have : Ar 𝒲 fun p : ℕ × ℕ ↦ ∃ l : List (ℕ × ℕ), Q (p.1, l) ∧ encode l = p.2 := by
      arith h𝒲 [hQ]
    exact this.of_iff fun p ↦ by simp [← hQ']
  · rw [pairsOf_encode]
    refine ⟨fun p hp ↦ (((hf m p).1 hp).2).1, ?_⟩
    by_cases hm : J ≤ m
    · exact (hs m hm).mono (fun k hk ↦ ((hf m _).1 hk).2.2) le_rfl
    · exact few_empty.mono (fun k hk ↦ hm ((hf m _).1 hk).1) le_rfl
  · rw [pairsOf_encode]
    exact (hf m _).2 ⟨hm, rfl, hk⟩

/-! ### Good submodels -/

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {y : ℕ → ℕ}
  {d θ N : ZFSet.{u}}

/-- **The function avoids the slim sets in a good submodel.** -/
theorem avoid_of_good (hm : ArithModel W θ N) (hT : (far V y d).Mem N)
    (hG : GoodR (far V y d) farRates N) (hY : Ar (reals N) fun p ↦ p ∈ Y)
    (hs : Slim Y) : ∃ J, ∀ j ≥ J, (j, y j) ∉ Y := by
  have hA := hm.arithClosed
  obtain ⟨c, J, hs⟩ := hs
  obtain ⟨a, ha, haw, hap⟩ := exists_pieces hA hY hs
  obtain ⟨g, hg, hgf, hga⟩ := exists_double_mem hm hT.A (fun _ h ↦ h) (a := fun _ m ↦ a m)
    (ha.comp hA (f := fun p : (ℕ × ℕ) × ℕ ↦ (p.1.2, p.2)) (by arith hA))
    fun _ m ↦ zfNat_mem_omega _
  obtain ⟨k, hk⟩ := hG.avoid _ (mem_farRates.mpr ⟨c, rfl⟩) g hg hgf fun i m ↦ by
    rw [hga]
    exact MeasuredModel.pair_mem.mpr (haw m)
  refine ⟨max J k, fun j hj hjY ↦ hk k le_rfl j (by omega) ?_⟩
  rw [hga]
  exact mem_farBad.mpr ⟨j, hap j (by omega) _ hjY⟩

/-- **The function catches the functions in a good submodel.** -/
theorem catch_of_good (hm : ArithModel W θ N) (hT : (far V y d).Mem N)
    (hG : GoodR (far V y d) farRates N)
    {h : ℕ → ℕ} (hh : Ar (reals N) fun p : ℕ × ℕ ↦ h p.1 = p.2) (k : ℕ) :
    ∃ n ≥ k, ∀ j, n ≤ j → j ≤ h (encode (cut y n)) → h (encode (cut y n)) ≤ y j := by
  have hA := hm.arithClosed
  have hn (n : ℕ) : natSet.{u} {i | i < n} = zfNat n := ZFSet.ext fun z ↦ by
    constructor
    · intro hz
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hz)
      exact zfNat_mem_iff.mpr (zfNat_mem_natSet.mp hz)
    · intro hz
      obtain ⟨i, hi, rfl⟩ := mem_zfNat.mp hz
      exact zfNat_mem_natSet.mpr hi
  obtain ⟨t, ht, htf, hta⟩ := exists_single_mem hm hT.B (fun b hb i hi ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hb
      obtain ⟨i, -, rfl⟩ := mem_zfNat.mp hi
      exact zfNat_mem_omega i) (τ := fun l ↦ {i | i < Nat.pair l (h l)}) (by
      obtain ⟨Q, hQ, h'⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals N) Q ∧ ∀ i k, h i = k ↔ Q (i, k) :=
        ⟨_, hh, fun _ _ ↦ Iff.rfl⟩
      have : Ar (reals N) fun p : ℕ × ℕ ↦ ∃ k : ℕ, Q (p.1, k) ∧ p.2 < Nat.pair p.1 k := by
        arith hA [hQ, Primrec₂.natPair]
      exact this.of_iff fun p ↦ by simp [← h']) fun n ↦ by rw [hn]; exact zfNat_mem_omega _
  obtain ⟨n, hn', hit⟩ := hG.catch_ t ht ⟨htf, fun n ↦ by
    rw [hta, hn]
    exact mem_farU.mpr (by simp)⟩ ((Finset.range k).sup fun n ↦ encode (cut y n) + 1)
  rw [hta, hn] at hit
  obtain ⟨w, hw, hs, H⟩ := mem_farHit.mp hit
  simp only [Nat.unpair_pair] at hw H
  have hw' := seg_iff.mp hs
  refine ⟨w.length, ?_, fun j h1 h2 ↦ ?_⟩
  · by_contra! hlt
    have h1 := Finset.le_sup (f := fun n ↦ encode (cut y n) + 1) (Finset.mem_range.mpr hlt)
    rw [← hw'] at h1
    omega
  · rw [← hw', hw] at h2 ⊢
    exact H j h1 h2

/-- **A criterion for good submodels.** -/
theorem good_of (hm : ArithModel W θ N)
    (h1 : ∀ Y : Set (ℕ × ℕ), (Ar (reals N) fun p ↦ p ∈ Y) → Slim Y → ∃ J, ∀ j ≥ J, (j, y j) ∉ Y)
    (h2 : ∀ h : ℕ → ℕ, (Ar (reals N) fun p : ℕ × ℕ ↦ h p.1 = p.2) → ∀ k,
      ∃ n ≥ k, ∀ j, n ≤ j → j ≤ h (encode (cut y n)) → h (encode (cut y n)) ≤ y j)
    (h3 : ∀ x ∈ aleph1In V, x ∈ N ↔ x ∈ d) : GoodR (far V y d) farRates N := by
  have hA := hm.arithClosed
  have hne := hm.nonempty
  refine ⟨fun ρ hρ g hg hD hsm ↦ ?_, fun t ht hS k ↦ ?_, h3⟩
  · obtain ⟨c, rfl⟩ := mem_farRates.mp hρ
    have hval (i m : ℕ) := mem_omega_iff.mp (apply_mem_codomain hD
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩))
    choose a ha using hval
    have hgn := isFunction_of_isFunc hD
    have hgm (i m b : ℕ) : ZFSet.pair (ZFSet.pair (zfNat i) (zfNat m)) (zfNat b) ∈ g ↔
        a i m = b := by
      have hp := pair_apply_mem hgn (a := ZFSet.pair (zfNat i) (zfNat m)) (by
        rw [dom_eq_of_isFunc hD]
        exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩)
      rw [ha] at hp
      exact ⟨fun h ↦ zfNat_injective (hgn.2 _ _ _ hp h), fun h ↦ h ▸ hp⟩
    have hv (p b : ZFSet.{u}) : (∃ v ∈ g, ∃ c ∈ v, ∃ p' ∈ c, v = ZFSet.pair p' b ∧ p' = p) ↔
        ZFSet.pair p b ∈ g := by
      constructor
      · rintro ⟨_, hv, c, -, _, -, rfl, rfl⟩
        exact hv
      · exact fun h ↦ ⟨_, h, {p}, by simp [ZFSet.pair], p, by simp, rfl, rfl⟩
    have h4 := ar_of_bdef hm (R := fun i m b _ _ ↦ ∃ v ∈ g, ∃ c ∈ v, ∃ p ∈ c,
      v = ZFSet.pair p b ∧ p = ZFSet.pair i m) (by bdef hne)
    simp only [hv, hgm] at h4
    obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × ℕ × ℕ × ℕ × ℕ → Prop, Ar (reals N) Q ∧
      ∀ i m b, a i m = b ↔ Q (i, m, b, 0, 0) := ⟨_, h4, fun _ _ _ ↦ Iff.rfl⟩
    obtain ⟨Q', hQ', h'⟩ : ∃ Q : ℕ × (ℕ × ℕ) → Prop, Ar (reals N) Q ∧
      ∀ a p, p ∈ pairsOf a ↔ Q (a, p) := ⟨_, ar_pairsOf hA, fun _ _ ↦ Iff.rfl⟩
    have hth (i m : ℕ) : Thin c m (pairsOf (a i m)) := MeasuredModel.pair_mem.mp (by
      have := hsm i m
      rwa [ha] at this)
    obtain ⟨J, hJ⟩ := h1 {p | ∃ i m, i ≤ m ∧ p ∈ pairsOf (a i m)} (by
      have : Ar (reals N) fun p : ℕ × ℕ ↦ ∃ i m b : ℕ, i ≤ m ∧ Q (i, m, b, 0, 0) ∧ Q' (b, p) := by
        arith hA [hQ, hQ']
      refine this.of_iff fun p ↦ exists₂_congr fun i m ↦ ?_
      simp only [← h, ← h']
      exact ⟨fun ⟨b, h1, h2, h3⟩ ↦ ⟨h1, h2 ▸ h3⟩, fun ⟨h1, h2⟩ ↦ ⟨_, h1, rfl, h2⟩⟩)
      (slim_double hth)
    refine ⟨J, fun i hi m hm hb ↦ ?_⟩
    rw [ha] at hb
    obtain ⟨j, hj⟩ := mem_farBad.mp hb
    obtain rfl : j = m := (hth i m).1 _ hj
    exact hJ j (by omega) ⟨i, j, hm, hj⟩
  · choose b hb using fun n ↦ mem_omega_iff.mp (apply_mem_codomain hS.func (zfNat_mem_omega n))
    have htn := isFunction_of_isFunc hS.func
    have htm (n c : ℕ) : ZFSet.pair (zfNat n) (zfNat c) ∈ t ↔ b n = c := by
      have hp := pair_apply_mem htn (a := zfNat n) (by
        rw [dom_eq_of_isFunc hS.func]
        exact zfNat_mem_omega n)
      rw [hb] at hp
      exact ⟨fun h ↦ zfNat_injective (htn.2 _ _ _ hp h), fun h ↦ h ▸ hp⟩
    have h4 := ar_of_bdef hm (R := fun n b _ _ _ ↦ ZFSet.pair n b ∈ t) (by bdef hne)
    simp only [htm] at h4
    have hbu (n : ℕ) : (b n).unpair.1 = n := (mem_farU (V := V) (y := y) (d := d)).mp (by
      have := hS.small n
      rwa [hb] at this)
    obtain ⟨n, hn, H⟩ := h2 (fun n ↦ (b n).unpair.2) (by
      obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × ℕ × ℕ × ℕ × ℕ → Prop, Ar (reals N) Q ∧
        ∀ i b', b i = b' ↔ Q (i, b', 0, 0, 0) := ⟨_, h4, fun _ _ ↦ Iff.rfl⟩
      have : Ar (reals N) fun p : ℕ × ℕ ↦ ∃ c : ℕ, Q (p.1, c, 0, 0, 0) ∧ c.unpair.2 = p.2 := by
        arith hA [hQ, Primrec.unpair]
      exact this.of_iff fun p ↦ by simp [← h]) k
    refine ⟨encode (cut y n), hn.trans ?_, ?_⟩
    · have := Encodable.length_le_encode (cut y n)
      simpa using this
    · rw [hb]
      refine mem_farHit.mpr ⟨cut y n, (hbu _).symm, seg_cut y n, by simpa using H⟩

end TopologyByExample.Forcing.FarPoint
