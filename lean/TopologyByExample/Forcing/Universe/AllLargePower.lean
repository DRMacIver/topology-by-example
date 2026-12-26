/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
import all TopologyByExample.Forcing.Universe.Borel
import all TopologyByExample.Forcing.RandomExtension.Borel
import all TopologyByExample.Forcing.Examples.RandomModel
import TopologyByExample.Forcing.Examples.DominatingNumberBase
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Layer028
import Mathlib.Data.Fintype.Pi
import TopologyByExample.Forcing.Internal.Naturals

/-!
# A universe with a Souslin tree, large cardinal characteristics and large `2^ℵ₁`

If `𝔟 > ℵ₁`, and for every family of `ℵ₁` functions some function agrees infinitely often with
each of them, then `cov(ℳ) > ℵ₁`. This is a form of a theorem of Bartoszyński.

For a nowhere dense tree `T` and each `m` there is a finite binary string `w` such that no real
which agrees with `w` from `m` onwards is a branch of `T`. Fix a bound `b` which eventually
dominates the numbers of these strings for `ℵ₁` given trees. Choose `ℓ 0 < ℓ 1 < …` such that the
strings with number at most `b (ℓ n)` have length at most `ℓ (n + 1)`. Now predict, for each `n`,
the string for `m = ℓ n`, and use the prediction to define a real on the interval from `ℓ n` to
`ℓ (n + 1)`. This real is not a branch of any of the trees.

The theorem is applied to a finite-support iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Covering

open BorelIn

/-! ### Binary strings -/

/-- The first `L` bits of `x`, as a finite binary sequence. -/
private noncomputable def str (x : ℕ → Bool) (L : ℕ) : ZFSet.{u} :=
  rndOfFinBool fun i : Fin L ↦ x i

/-- The bit `b` as a set. -/
@[expose] noncomputable def bit (b : Bool) : ZFSet.{u} := zfNat (if b then 1 else 0)

private theorem bit_injective {a b : Bool} (h : bit.{u} a = bit b) : a = b := by
  have := zfNat_injective h
  cases a <;> cases b <;> simp_all

private theorem bit_mem (b : Bool) : bit.{u} b ∈ zfNat 2 :=
  zfNat_mem_iff.mpr (by cases b <;> simp)

private theorem pair_mem_str {x : ℕ → Bool} {L i : ℕ} {c : ZFSet.{u}} :
    ZFSet.pair (zfNat i) c ∈ str x L ↔ i < L ∧ c = bit (x i) := by
  have hb (b : Bool) : bit.{u} b = if b then zfNat 1 else ∅ := by cases b <;> rfl
  rw [str, pair_mem_rndOfFinBool_iff, hb]
  constructor
  · rintro ⟨j, h, rfl⟩
    obtain rfl := zfNat_injective h
    exact ⟨j.isLt, rfl⟩
  · rintro ⟨h, rfl⟩
    exact ⟨⟨i, h⟩, rfl, rfl⟩

private theorem str_mem (x : ℕ → Bool) (L : ℕ) : str.{u} x L ∈ rndBinSeqs :=
  mem_finSeqs.mpr ⟨_, zfNat_mem_omega L, rndOfFinBool_isFunc _⟩

private theorem exists_pair_of_mem_str {x : ℕ → Bool} {L : ℕ} {p : ZFSet.{u}}
    (hp : p ∈ str x L) : ∃ i < L, p = ZFSet.pair (zfNat i) (bit (x i)) := by
  obtain ⟨i, hi, c, -, rfl⟩ := ZFSet.mem_prod.mp ((rndOfFinBool_isFunc _).1 hp)
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega L) hi)
  obtain ⟨h, rfl⟩ := pair_mem_str.mp hp
  exact ⟨i, h, rfl⟩

private theorem exists_str {s : ZFSet.{u}} (hs : s ∈ rndBinSeqs) :
    ∃ (x : ℕ → Bool) (L : ℕ), s = str x L := by
  obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨L, rfl⟩ := mem_omega_iff.mp hm
  classical
  let x (i : ℕ) : Bool := decide (ZFSet.pair (zfNat.{u} i) (zfNat 1) ∈ s)
  have hx (i : ℕ) (hi : i < L) : ZFSet.pair (zfNat i) (bit (x i)) ∈ s := by
    obtain ⟨c, hc, -⟩ := hf.2 _ (zfNat_mem_iff.mpr hi)
    by_cases h : ZFSet.pair (zfNat.{u} i) (zfNat 1) ∈ s
    · simp [x, h, bit]
    · obtain ⟨c, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)
        (ZFSet.pair_mem_prod.mp (hf.1 hc)).2)
      have hc2 := zfNat_mem_iff.mp (ZFSet.pair_mem_prod.mp (hf.1 hc)).2
      have : c ≠ 1 := fun h' ↦ h (h' ▸ hc)
      obtain rfl : c = 0 := by omega
      simpa [x, h, bit] using hc
  refine ⟨x, L, subset_antisymm (fun p hp ↦ ?_) fun p hp ↦ ?_⟩
  · obtain ⟨i, hi, c, -, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega L) hi)
    have hi := zfNat_mem_iff.mp hi
    exact pair_mem_str.mpr ⟨hi, (isFunction_of_isFunc hf).2 _ _ _ hp (hx i hi)⟩
  · obtain ⟨i, hi, rfl⟩ := exists_pair_of_mem_str hp
    exact hx i hi

private theorem str_subset {x y : ℕ → Bool} {K L : ℕ} (hKL : K ≤ L)
    (h : ∀ i < K, x i = y i) : str.{u} x K ⊆ str y L := fun p hp ↦ by
  obtain ⟨i, hi, rfl⟩ := exists_pair_of_mem_str hp
  exact pair_mem_str.mpr ⟨hi.trans_le hKL, congrArg bit (h i hi)⟩

/-! ### Leaving a nowhere dense tree -/

/-- A string which agrees with `w` from `m` onwards, and is at least as long, leaves `T`. -/
private def Avoids (T m w : ZFSet.{u}) : Prop :=
  ∀ v ∈ rndBinSeqs.{u}, (∀ i ∈ ZFSet.omega, ∀ c ∈ zfNat 2, ZFSet.pair i c ∈ w →
    ∃ c' ∈ zfNat 2, ZFSet.pair i c' ∈ v ∧ (m ⊆ i → c' = c)) →
      ∃ t ∈ rndBinSeqs.{u}, t ⊆ v ∧ t ∉ T

private theorem pureDelta0_avoids (T m w B o l : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ∀ v ∈ ρ B, (∀ i ∈ ρ o, ∀ c ∈ ρ l, ZFSet.pair i c ∈ ρ w →
      ∃ c' ∈ ρ l, ZFSet.pair i c' ∈ v ∧ (ρ m ⊆ i → c' = c)) → ∃ t ∈ ρ B, t ⊆ v ∧ t ∉ ρ T) :=
  PureDelta0.ball B ((PureDelta0.ball (o + 1) (PureDelta0.ball (l + 2)
    ((PureDelta0.pair_mem 1 0 (w + 3)).imp (PureDelta0.bex (l + 3)
      ((PureDelta0.pair_mem 2 0 3).and ((PureDelta0.subset (m + 4) 2).imp
        (PureDelta0.eq 0 1))))))).imp
          (PureDelta0.bex (B + 1) ((PureDelta0.subset 0 1).and (PureDelta0.mem 0 (T + 2)).not)))

private theorem exists_avoids {T : ZFSet.{u}} (hT : IsNowhereDenseTree T) (m : ℕ) :
    ∃ w ∈ rndBinSeqs.{u}, Avoids T (zfNat m) w := by
  have key (S : Finset (Fin m → Bool)) : ∃ (x : ℕ → Bool) (L : ℕ), m ≤ L ∧ ∀ p ∈ S,
      ∀ y : ℕ → Bool, (∀ i : Fin m, y i = p i) → (∀ i, m ≤ i → i < L → y i = x i) →
        ∃ K ≤ L, str.{u} y K ∉ T := by
    classical
    induction S using Finset.induction_on with
    | empty => exact ⟨fun _ ↦ false, m, le_rfl, by simp⟩
    | insert p S _ ih =>
      obtain ⟨x, L, hmL, hx⟩ := ih
      let y₀ (i : ℕ) : Bool := if h : i < m then p ⟨i, h⟩ else x i
      obtain ⟨t, ht, hst, htT⟩ := hT.2 _ (str_mem y₀ L)
      obtain ⟨z, K, rfl⟩ := exists_str ht
      have hz (i : ℕ) (hi : i < L) : i < K ∧ z i = y₀ i := by
        obtain ⟨h, h'⟩ := pair_mem_str.mp (hst (pair_mem_str.mpr ⟨hi, rfl⟩))
        exact ⟨h, (bit_injective h').symm⟩
      have hLK : L ≤ K := by
        by_contra! h
        exact (hz K h).1.false
      refine ⟨z, K, hmL.trans hLK, fun q hq y hy hyz ↦ ?_⟩
      rcases Finset.mem_insert.mp hq with rfl | hq
      · refine ⟨K, le_rfl, fun h ↦ htT ?_⟩
        have : str.{u} y K = str z K := by
          have h (i : ℕ) (hi : i < K) : y i = z i := by
            by_cases him : i < m
            · rw [(hz i (him.trans_le hmL)).2]
              simp only [y₀, him, dite_true]
              exact hy ⟨i, him⟩
            · exact hyz i (not_lt.mp him) hi
          exact subset_antisymm (str_subset le_rfl h) (str_subset le_rfl fun i hi ↦ (h i hi).symm)
        exact this ▸ h
      · obtain ⟨J, hJ, h⟩ := hx q hq y hy fun i hi hiL ↦ by
          rw [hyz i hi (hiL.trans_le hLK), (hz i hiL).2]
          simp [y₀, hi.not_gt]
        exact ⟨J, hJ.trans hLK, h⟩
  obtain ⟨x, L, -, h⟩ := key Finset.univ
  refine ⟨_, str_mem x L, fun v hv hvw ↦ ?_⟩
  obtain ⟨y, N, rfl⟩ := exists_str hv
  have hy (i : ℕ) (hi : i < L) : i < N ∧ (m ≤ i → y i = x i) := by
    obtain ⟨c, -, hc, hc'⟩ := hvw _ (zfNat_mem_omega i) _ (bit_mem (x i))
      (pair_mem_str.mpr ⟨hi, rfl⟩)
    obtain ⟨hN, rfl⟩ := pair_mem_str.mp hc
    exact ⟨hN, fun hm ↦ bit_injective (hc' (zfNat_subset_iff.mpr hm))⟩
  obtain ⟨K, hK, hKT⟩ := h _ (Finset.mem_univ fun i : Fin m ↦ y i) y (fun _ ↦ rfl)
    fun i hm hi ↦ (hy i hi).2 hm
  have hLN : L ≤ N := by
    by_contra! h
    exact (hy N h).1.false
  exact ⟨_, str_mem y K, str_subset (hK.trans hLN) fun _ _ ↦ rfl, hKT⟩

/-! ### The real given by a prediction -/

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The iterates of a function of the model form a function of the model. -/
private theorem code_iterate {B : ℕ → ℕ} (hB : BorelIn.code.{u} B ∈ M) :
    BorelIn.code.{u} (fun n ↦ B^[n] 0) ∈ M := by
  let ℓ (n : ℕ) := B^[n] 0
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hP : Definable2 M (fun n k ↦ ∃ s ∈ finSeqs ZFSet.omega,
      ZFSet.pair (zfNat 0) (zfNat 0) ∈ s ∧ ZFSet.pair n k ∈ s ∧ ∀ i ∈ n, ∀ j ∈ ZFSet.omega,
        ZFSet.pair i j ∈ s →
        ∃ i' ∈ ZFSet.omega, i' = insert i i ∧ ∃ j' ∈ ZFSet.omega,
          ZFSet.pair j j' ∈ code B ∧ ZFSet.pair i' j' ∈ s) := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ s ∈ ρ 2, ZFSet.pair (ρ 3) (ρ 3) ∈ s ∧
        ZFSet.pair (ρ 0) (ρ 1) ∈ s ∧ ∀ i ∈ ρ 0, ∀ j ∈ ρ 4, ZFSet.pair i j ∈ s →
          ∃ i' ∈ ρ 4, i' = insert i i ∧ ∃ j' ∈ ρ 4,
            ZFSet.pair j j' ∈ ρ 5 ∧ ZFSet.pair i' j' ∈ s) :=
      PureDelta0.bex 2 ((PureDelta0.pair_mem 4 4 0).and ((PureDelta0.pair_mem 1 2 0).and
        (PureDelta0.ball 1 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 2).imp
          (PureDelta0.bex 7 ((PureDelta0.isSucc 2 0).and (PureDelta0.bex 8
            ((PureDelta0.pair_mem 2 0 10).and (PureDelta0.pair_mem 1 0 4))))))))))
    exact (h.toDefinable2 (M := M) [finSeqs ZFSet.omega, zfNat 0, ZFSet.omega, code B]
      (by simp [finSeqs_mem_of_mem hW, hW, hB,
        TransitiveModel.trans hW (zfNat_mem_omega 0)])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨f, hf, hfs⟩ := choose_fun hP fun n ↦ by
    refine ⟨ℓ n, seg ℓ (n + 1), seg_mem ℓ _, pair_mem_seg.mpr ⟨rfl, n.succ_pos⟩,
      pair_mem_seg.mpr ⟨rfl, n.lt_succ_self⟩, fun i hi j hj hij ↦ ?_⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi)
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨rfl, -⟩ := pair_mem_seg.mp hij
    exact ⟨_, zfNat_mem_omega (i + 1), rfl, _, zfNat_mem_omega (ℓ (i + 1)),
      pair_code.mpr (Function.iterate_succ_apply' B i 0).symm,
      pair_mem_seg.mpr ⟨rfl, Nat.succ_lt_succ (zfNat_mem_iff.mp hi)⟩⟩
  have : f = ℓ := funext fun n ↦ by
    obtain ⟨s, hs, h0, hn, h⟩ := hfs n
    obtain ⟨m, -, hsf⟩ := mem_finSeqs.mp hs
    have key (i : ℕ) (hi : i ≤ n) : ZFSet.pair (zfNat i) (zfNat (ℓ i)) ∈ s := by
      induction i with
      | zero => exact h0
      | succ i ih =>
        obtain ⟨-, -, rfl, j, hj, hBj, hij⟩ := h _ (zfNat_mem_iff.mpr hi) _
          (zfNat_mem_omega (ℓ i)) (ih (Nat.le_of_succ_le hi))
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
        obtain rfl := pair_code.mp hBj
        rw [show ℓ (i + 1) = B (ℓ i) from Function.iterate_succ_apply' B i 0]
        exact hij
    exact zfNat_injective.{u} ((isFunction_of_isFunc hsf).2 _ _ _ hn (key n le_rfl))
  change BorelIn.code ℓ ∈ M
  exact this ▸ hf

/-- If `𝔟 > ℵ₁` and every family of `ℵ₁` functions is predicted along every function, then
`cov(ℳ) > ℵ₁`. -/
private theorem not_meagreCoveringEqAleph1In_of_exists_predicts
    (hb : ¬ BoundingNumberEqAleph1In M)
    (hp : ∀ X ∈ M, X ⊆ omegaFunsIn M → HasInjectionIn M X (aleph1In M) →
      ∀ f : ℕ → ℕ, BorelIn.code.{u} f ∈ M → ∃ g : ℕ → ℕ, BorelIn.code.{u} g ∈ M ∧ Predicts X f g) :
    ¬ MeagreCoveringEqAleph1In M := by
  rintro ⟨F, hF, hFc, hFn, hFcov⟩
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h0 : zfNat.{u} 0 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 0)
  have h1 : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  obtain ⟨e, he, hei⟩ := isCountableIn_rndBinSeqs (M := M)
  obtain ⟨r, hr, hri⟩ := exists_index hei
  -- the numbers of the strings which leave the trees
  have hP : Definable2 M (fun T x ↦ ∀ m ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ZFSet.pair m k ∈ x →
      ∃ w ∈ rndBinSeqs.{u}, ZFSet.pair w k ∈ e ∧ Avoids T m w) := by
    have h := PureDelta0.ball.{u} 2 (PureDelta0.ball 3 ((PureDelta0.pair_mem 1 0 3).imp
      (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 1 7).and (pureDelta0_avoids 3 2 0 6 5 8)))))
    exact (h.toDefinable2 (M := M) [ZFSet.omega, rndBinSeqs, e, zfNat 2]
      (by simp [hW, hB, he, h2])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨S, hS, hSf, hSs⟩ := exists_selector_of_definable hF (omegaFunsIn_mem (M := M)) hP
    fun T hT ↦ by
      have hD : Definable2 M (fun m k ↦ ∃ w ∈ rndBinSeqs.{u}, ZFSet.pair w k ∈ e ∧
          Avoids T m w) :=
        ((PureDelta0.bex 2 ((PureDelta0.pair_mem 0 2 4).and
          (pureDelta0_avoids 7 1 0 3 5 6))).toDefinable2 (M := M) [rndBinSeqs, e, ZFSet.omega,
            zfNat 2, T] (by simp [hB, he, hW, h2, TransitiveModel.trans hF hT])).of_iff
              fun _ _ ↦ Iff.rfl
      obtain ⟨a, ha, has⟩ := choose_fun hD fun m ↦
        let ⟨w, hw, h⟩ := exists_avoids (hFn T hT) m
        ⟨r w, w, hw, (hr w hw _).mpr rfl, h⟩
      refine ⟨_, code_mem_iff.mpr ha, forall_mem_omega.mpr fun m ↦ forall_mem_omega.mpr fun k hk ↦
        ?_⟩
      exact pair_code.mp hk ▸ has m
  have hX : ran S ∈ M := ran_mem hS
  have hXs : ran S ⊆ omegaFunsIn M := fun x hx ↦
    let ⟨_, hT⟩ := mem_ran.mp hx
    (ZFSet.pair_mem_prod.mp (hSf.1 hT)).2
  have hXc : HasInjectionIn M (ran S) (aleph1In M) :=
    hasInjectionIn_trans hX hF aleph1In_mem (hasInjectionIn_ran_of_func hF hS hSf) hFc
  -- a bound for the numbers
  obtain ⟨b, hbM, hbs⟩ : ∃ b : ℕ → ℕ, BorelIn.code.{u} b ∈ M ∧
      ∀ a, BorelIn.code a ∈ ran S → Dominated a b := by
    by_contra! hno
    refine hb ⟨ran S, hX, hXc, hXs, fun g hg ↦ ?_⟩
    obtain ⟨b, rfl, hbM⟩ := exists_code_in hg
    obtain ⟨a, ha, h⟩ := hno b hbM
    exact ⟨_, ha, fun h' ↦ h (eventuallyLe_code.mp h')⟩
  -- a bound for the lengths
  have hlen (N : ℕ) : ∃ k, ∀ w ∈ rndBinSeqs.{u}, r w ≤ N → ∀ i c, ZFSet.pair (zfNat i) c ∈ w →
      i < k := by
    have h1 (j : ℕ) : ∃ k, ∀ w ∈ rndBinSeqs.{u}, r w = j → ∀ i c,
        ZFSet.pair (zfNat i) c ∈ w → i < k := by
      by_cases h : ∃ w ∈ rndBinSeqs.{u}, r w = j
      · obtain ⟨w, hw, rfl⟩ := h
        obtain ⟨x, L, rfl⟩ := exists_str hw
        exact ⟨L, fun w' hw' h i c hi ↦ (pair_mem_str.mp (hri _ hw' _ hw h ▸ hi)).1⟩
      · exact ⟨0, fun w hw h' ↦ (h ⟨w, hw, h'⟩).elim⟩
    choose K hK using h1
    exact ⟨(Finset.range (N + 1)).sup K, fun w hw hN i c hi ↦ (hK _ w hw rfl i c hi).trans_le
      (Finset.le_sup (Finset.mem_range.mpr (Nat.lt_succ_of_le hN)))⟩
  have hL : Definable2 M (fun m k ↦ m ∈ k ∧ ∀ w ∈ rndBinSeqs.{u}, ∀ j ∈ ZFSet.omega,
      ∀ l ∈ ZFSet.omega, ZFSet.pair w j ∈ e → ZFSet.pair m l ∈ code b → j ⊆ l →
        ∀ i ∈ ZFSet.omega, ∀ c ∈ zfNat 2, ZFSet.pair i c ∈ w → i ∈ k) := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 ∈ ρ 1 ∧ ∀ w ∈ ρ 2, ∀ j ∈ ρ 3, ∀ l ∈ ρ 3,
        ZFSet.pair w j ∈ ρ 4 → ZFSet.pair (ρ 0) l ∈ ρ 5 → j ⊆ l →
          ∀ i ∈ ρ 3, ∀ c ∈ ρ 6, ZFSet.pair i c ∈ w → i ∈ ρ 1) :=
      (PureDelta0.mem 0 1).and (PureDelta0.ball 2 (PureDelta0.ball 4 (PureDelta0.ball 5
        ((PureDelta0.pair_mem 2 1 7).imp ((PureDelta0.pair_mem 3 0 8).imp
          ((PureDelta0.subset 1 0).imp (PureDelta0.ball 6 (PureDelta0.ball 10
            ((PureDelta0.pair_mem 1 0 4).imp (PureDelta0.mem 1 6))))))))))
    exact (h.toDefinable2 (M := M) [rndBinSeqs, ZFSet.omega, e, code b, zfNat 2]
      (by simp [hB, hW, he, hbM, h2])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨B, hBM, hBs⟩ := choose_fun hL fun m ↦ by
    obtain ⟨k, hk⟩ := hlen (b m)
    refine ⟨max k (m + 1), zfNat_mem_iff.mpr (by omega), fun w hw ↦ ?_⟩
    simp only [forall_mem_omega, pair_code, zfNat_subset_iff, zfNat_mem_iff, hr w hw]
    rintro j l rfl rfl hjl i c - hi
    exact (hk w hw hjl i c hi).trans_le (le_max_left _ _)
  have hBlt (m : ℕ) : m < B m := zfNat_mem_iff.mp (hBs m).1
  have hBlen (m : ℕ) (w) (hw : w ∈ rndBinSeqs.{u}) (hm : r w ≤ b m) (i : ℕ) (c : Bool)
      (hi : ZFSet.pair (zfNat i) (bit c) ∈ w) : i < B m :=
    zfNat_mem_iff.mp ((hBs m).2 w hw _ (zfNat_mem_omega _) _ (zfNat_mem_omega _)
      ((hr w hw _).mpr rfl) (pair_code.mpr rfl) (zfNat_subset_iff.mpr hm) _ (zfNat_mem_omega i) _
        (bit_mem c) hi)
  let ℓ (n : ℕ) := B^[n] 0
  have hℓM : BorelIn.code.{u} ℓ ∈ M := code_iterate hBM
  have hℓs (n : ℕ) : ℓ (n + 1) = B (ℓ n) := Function.iterate_succ_apply' B n 0
  have hℓ : StrictMono ℓ := strictMono_nat_of_lt_succ fun n ↦ hℓs n ▸ hBlt _
  obtain ⟨g, hg, hgp⟩ := hp _ hX hXs hXc ℓ hℓM
  -- the real
  let R (i : ZFSet.{u}) := ∃ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega,
    ∃ l ∈ ZFSet.omega, ∃ w ∈ rndBinSeqs.{u}, ZFSet.pair n m ∈ code ℓ ∧ ZFSet.pair n j ∈ code g ∧
      ZFSet.pair m l ∈ code b ∧ ZFSet.pair w j ∈ e ∧ j ⊆ l ∧ m ⊆ i ∧ ZFSet.pair i (zfNat 1) ∈ w
  have hR (i : ℕ) : R (zfNat i) ↔ ∃ n, ∃ w ∈ rndBinSeqs.{u}, r w = g n ∧ g n ≤ b (ℓ n) ∧
      ℓ n ≤ i ∧ ZFSet.pair (zfNat i) (bit true) ∈ w := by
    simp only [R, exists_mem_omega, pair_code, zfNat_subset_iff]
    constructor
    · rintro ⟨n, _, _, _, w, hw, rfl, rfl, rfl, hwj, hjl, hmi, hi⟩
      exact ⟨n, w, hw, (hr w hw _).mp hwj, hjl, hmi, hi⟩
    · rintro ⟨n, w, hw, hwj, hjl, hmi, hi⟩
      exact ⟨n, _, _, _, w, hw, rfl, rfl, rfl, (hr w hw _).mpr hwj, hjl, hmi, hi⟩
  have hZ : Definable2 M (fun i c ↦ (R i ∧ c = zfNat 1) ∨ (¬ R i ∧ c = zfNat 0)) := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ n ∈ ρ 2, ∃ m ∈ ρ 2, ∃ j ∈ ρ 2, ∃ l ∈ ρ 2,
        ∃ w ∈ ρ 3, ZFSet.pair n m ∈ ρ 4 ∧ ZFSet.pair n j ∈ ρ 5 ∧ ZFSet.pair m l ∈ ρ 6 ∧
          ZFSet.pair w j ∈ ρ 7 ∧ j ⊆ l ∧ m ⊆ ρ 0 ∧ ZFSet.pair (ρ 0) (ρ 8) ∈ w) :=
      PureDelta0.bex 2 (PureDelta0.bex 3 (PureDelta0.bex 4 (PureDelta0.bex 5 (PureDelta0.bex 7
        ((PureDelta0.pair_mem 4 3 9).and ((PureDelta0.pair_mem 4 2 10).and
          ((PureDelta0.pair_mem 3 1 11).and ((PureDelta0.pair_mem 0 2 12).and
            ((PureDelta0.subset 2 1).and ((PureDelta0.subset 3 5).and
              (PureDelta0.pair_mem 5 13 0)))))))))))
    exact (((h.and (PureDelta0.eq 1 8)).or (h.not.and (PureDelta0.eq 1 9))).toDefinable2 (M := M)
      [ZFSet.omega, rndBinSeqs, code ℓ, code g, code b, e, zfNat 1, zfNat 0]
      (by simp [hW, hB, hℓM, hg, hbM, he, h1, h0])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨z, hz, hzs⟩ := choose_fun hZ fun i ↦ by
    by_cases h : R (zfNat i)
    · exact ⟨1, Or.inl ⟨h, rfl⟩⟩
    · exact ⟨0, Or.inr ⟨h, rfl⟩⟩
  classical
  let y (i : ℕ) : Bool := decide (R (zfNat i))
  have hzy (i : ℕ) : zfNat.{u} (z i) = bit (y i) := by
    rcases hzs i with ⟨h, h'⟩ | ⟨h, h'⟩ <;> simpa [y, h, bit] using h'
  have hzC : code z ∈ cantorRealsIn M := by
    refine mem_cantorRealsIn.mpr ⟨hz, fun q hq ↦ ?_, (isFunc_code z).2⟩
    obtain ⟨i, hi, c, hc, rfl⟩ := ZFSet.mem_prod.mp ((isFunc_code z).1 hq)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
    exact ZFSet.pair_mem_prod.mpr ⟨hi, pair_code.mp hq ▸ hzy i ▸ bit_mem _⟩
  obtain ⟨T, hT, hTz⟩ := hFcov _ hzC
  have hTS : ZFSet.pair T (apply S T) ∈ S :=
    pair_apply_mem (isFunction_of_isFunc hSf) ((dom_eq_of_isFunc hSf).symm ▸ hT)
  obtain ⟨a, ha, -⟩ := exists_code_in (apply_mem_codomain hSf hT)
  have haX : code a ∈ ran S := mem_ran.mpr ⟨T, ha ▸ hTS⟩
  obtain ⟨N, hN⟩ := hbs a haX
  obtain ⟨n, hn, hag⟩ := hgp a haX N
  have hle : g n ≤ b (ℓ n) := hag ▸ hN _ (hn.trans hℓ.le_apply)
  obtain ⟨w, hw, hwg, hwT⟩ := hSs T hT _ (zfNat_mem_omega (ℓ n)) _ (zfNat_mem_omega (g n))
    (ha ▸ pair_code.mpr hag)
  have hwr := (hr w hw _).mp hwg
  obtain ⟨x, L, rfl⟩ := exists_str hw
  have hxy (i : ℕ) (hi : i < L) (hin : ℓ n ≤ i) : y i = x i := by
    have hiB (m : ℕ) (v) (hv : v ∈ rndBinSeqs.{u}) (hvm : r v = g m) (hm : g m ≤ b (ℓ m))
        (c : Bool) (hc : ZFSet.pair (zfNat i) (bit c) ∈ v) : i < ℓ (m + 1) :=
      hℓs m ▸ hBlen _ v hv (hvm ▸ hm) i c hc
    have h1 := hiB n _ hw hwr hle _ (pair_mem_str.mpr ⟨hi, rfl⟩)
    rw [Bool.eq_iff_iff, decide_eq_true_iff, hR]
    constructor
    · rintro ⟨m, v, hv, hvm, hm, hmi, hiv⟩
      have h2 := hiB m v hv hvm hm _ hiv
      have hmn : m = n := le_antisymm
        (Nat.lt_succ_iff.mp (hℓ.lt_iff_lt.mp (hmi.trans_lt h1)))
        (Nat.lt_succ_iff.mp (hℓ.lt_iff_lt.mp (hin.trans_lt h2)))
      subst hmn
      exact (bit_injective (pair_mem_str.mp (hri _ hv _ hw (hvm.trans hwr.symm) ▸ hiv)).2).symm
    · intro h
      exact ⟨n, _, hw, hwr, hle, hin, pair_mem_str.mpr ⟨hi, h ▸ rfl⟩⟩
  obtain ⟨t, ht, hty, htT⟩ := hwT _ (str_mem y L) (forall_mem_omega.mpr fun i c _ hc ↦ by
    obtain ⟨hi, rfl⟩ := pair_mem_str.mp hc
    exact ⟨_, bit_mem _, pair_mem_str.mpr ⟨hi, rfl⟩, fun h ↦
      congrArg bit (hxy i hi (zfNat_subset_iff.mp h))⟩)
  refine htT (hTz t ht (hty.trans fun q hq ↦ ?_))
  obtain ⟨i, -, rfl⟩ := exists_pair_of_mem_str hq
  exact hzy i ▸ pair_code.mpr rfl

end Covering

/-- A model with a Souslin tree in which `𝔰, 𝔟, cov(ℳ) > ℵ₁` and `𝔠 = ℵ₂ < 2^ℵ₁`. -/
theorem exists_ctm_all_large_power :
    ∃ N : CTM.{u}, ExistsBinarySouslinTreeIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      ¬ PowerAleph1EqContinuumIn N.carrier ∧ ¬ SplittingNumberEqAleph1In N.carrier ∧
      ¬ BoundingNumberEqAleph1In N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier := by
  obtain ⟨N, hT, hs, hb, hc, hp, hX⟩ := exists_ctm_model7b_predicts.{u}
  exact ⟨N, hT, hc, hp, hs, hb, Covering.not_meagreCoveringEqAleph1In_of_exists_predicts hb hX⟩

namespace UniverseProfile

/-- `𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `2^ℵ₁ > 𝔠`. -/
theorem realised_all_large_power :
    (withTree true false true true true true false false).Realised.{u} := by
  obtain ⟨M, hT, hc, hp, hs, hb, hcov⟩ := exists_ctm_all_large_power.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hcov
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine realised_of_power M ?_ hT
  constructor <;> simp [withTree, *]

end UniverseProfile

end TopologyByExample.Forcing
