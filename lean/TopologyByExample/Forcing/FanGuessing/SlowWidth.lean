/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuessing.Internal
public import TopologyByExample.Forcing.ProperPreservation.Localize
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# Slow widths and small finite sets

For each sequence of functions `f_j` of a transitive model there is a width `c` of the model which
tends to infinity so slowly that `2 ^ 2 ^ c(n) ≤ k` for all large `n` and all `k ≤ n` with
`f_j(k) = n`, for each `j`. If a set has at most `c` elements and `2 ^ 2 ^ c ≤ k`, then the power
set of its power set has an injection into `k`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Capturing

open TransitiveModel PartitionForcing Runs

variable {V : Set ZFSet.{u}} [TransitiveModel V]

private theorem exists_slow (f : ℕ → ℕ → ℕ) : ∃ c : ℕ → ℕ, Grows c ∧ (∀ n, 1 ≤ c n) ∧
    (∀ j, ∃ m, ∀ n, m ≤ n → ∀ k ≤ n, f j k = n → 2 ^ 2 ^ c n ≤ k) ∧ ∀ n m, m = c n ↔
      (m = 1 ∨ m ≠ 0 ∧ m ≤ n ∧ ∀ j ≤ m, ∀ k ≤ n, f j k = n → 2 ^ 2 ^ m ≤ k) ∧
      ∀ i, (i = 1 ∨ i ≠ 0 ∧ i ≤ n ∧ ∀ j ≤ i, ∀ k ≤ n, f j k = n → 2 ^ 2 ^ i ≤ k) → i ≤ m := by
  classical
  let P (n m : ℕ) := m = 1 ∨ m ≠ 0 ∧ m ≤ n ∧ ∀ j ≤ m, ∀ k ≤ n, f j k = n → 2 ^ 2 ^ m ≤ k
  let c (n : ℕ) := Nat.findGreatest (P n) (n + 1)
  have h1 (n : ℕ) : P n (c n) :=
    Nat.findGreatest_spec (P := P n) (m := 1) (by omega) (.inl rfl)
  have h2 {n i : ℕ} (hi : P n i) : i ≤ c n := Nat.le_findGreatest (by
    rcases hi with h | h
    · omega
    · exact h.2.1.trans (Nat.le_succ n)) hi
  have hg : Grows c := fun C ↦ by
    let b := (Finset.range (C + 1) ×ˢ Finset.range (2 ^ 2 ^ C)).sup fun x ↦ f x.1 x.2
    refine ⟨max C (b + 1), fun n hn ↦ ?_⟩
    rcases Nat.eq_zero_or_pos C with rfl | hC
    · exact Nat.zero_le _
    refine h2 (.inr ⟨hC.ne', (le_max_left _ _).trans hn, fun j hj k _ he ↦ ?_⟩)
    by_contra hk
    have := Finset.le_sup (f := fun x : ℕ × ℕ ↦ f x.1 x.2) (Finset.mem_product.mpr
      ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le hj), Finset.mem_range.mpr (not_le.mp hk)⟩ :
        (j, k) ∈ Finset.range (C + 1) ×ˢ Finset.range (2 ^ 2 ^ C))
    have h3 : f j k ≤ b := this
    have := (le_max_right C (b + 1)).trans hn
    omega
  refine ⟨c, hg, fun n ↦ h2 (.inl rfl), fun j ↦ ?_, fun n m ↦ ⟨?_, fun h ↦ ?_⟩⟩
  · obtain ⟨m, hm⟩ := hg (max j 2)
    refine ⟨m, fun n hn k hk he ↦ ?_⟩
    have h := hm n hn
    rcases h1 n with h' | h'
    · omega
    · exact h'.2.2 j (by omega) k hk he
  · rintro rfl
    exact ⟨h1 n, fun i hi ↦ h2 hi⟩
  · exact le_antisymm (h2 h.1) (h.2 _ (h1 n))

/-- **A slow width.** -/
theorem exists_slow_width {A : ZFSet.{u}} (hA : A ∈ V) (f : ℕ → ℕ → ℕ)
    (hf : ∀ j k n, Tr A (zfNat j) (zfNat k) (zfNat n) ↔ f j k = n) :
    ∃ c γ, Width V c γ ∧ Grows c ∧ (∀ n, 1 ≤ c n) ∧
      ∀ j, ∃ m, ∀ n, m ≤ n → ∀ k ≤ n, f j k = n → 2 ^ 2 ^ c n ≤ k := by
  obtain ⟨c, hg, h1, hs, hc⟩ := exists_slow f
  obtain ⟨θ, hθ⟩ : ∃ θ : ZFSet.{u}, Width V (fun n ↦ 2 ^ 2 ^ n) θ :=
    CreatureQSet.exists_width_of_primrec (Primrec.nat_iff.mp
      ((Primrec₂.unpaired'.mp Nat.Primrec.pow).comp (.const 2)
        ((Primrec₂.unpaired'.mp Nat.Primrec.pow).comp (.const 2) .id)))
  have hθm := hθ.mem
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have h0 := empty_mem V
  have hone : zfNat.{u} 1 ∈ V := trans hw (zfNat_mem_omega 1)
  let P (x y : ZFSet.{u}) := y = zfNat 1 ∨ y ≠ ∅ ∧ y ⊆ x ∧ ∀ j ∈ ZFSet.omega, j ⊆ y →
    ∀ k ∈ ZFSet.omega, k ⊆ x → ZFSet.pair j (ZFSet.pair k x) ∈ A →
      ∃ τ ∈ ZFSet.omega, ZFSet.pair y τ ∈ θ ∧ τ ⊆ k
  have hP : Definable2 V P := by unfold P; zfdef
  have hPi (n m : ℕ) : P (zfNat n) (zfNat m) ↔
      (m = 1 ∨ m ≠ 0 ∧ m ≤ n ∧ ∀ j ≤ m, ∀ k ≤ n, f j k = n → 2 ^ 2 ^ m ≤ k) := by
    refine or_congr zfNat_injective.eq_iff (and_congr (not_congr ?_) (and_congr zfNat_subset_iff
      ⟨fun h j hj k hk he ↦ ?_, fun h j hj hjm k hk hkn ht ↦ ?_⟩))
    · exact zfNat_injective.eq_iff (b := 0)
    · obtain ⟨τ, -, h1, h2⟩ := h _ (zfNat_mem_omega j) (zfNat_subset_iff.mpr hj) _
        (zfNat_mem_omega k) (zfNat_subset_iff.mpr hk) ((hf j k n).mpr he)
      rw [hθ.eq h1] at h2
      exact zfNat_subset_iff.mp h2
    · obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      exact ⟨_, zfNat_mem_omega _, hθ.val m, zfNat_subset_iff.mpr (h j (zfNat_subset_iff.mp hjm) k
        (zfNat_subset_iff.mp hkn) ((hf j k n).mp ht))⟩
  obtain ⟨γ, hγ⟩ := exists_width (V := V) (c := c)
    (R := fun x y ↦ P x y ∧ ∀ z ∈ ZFSet.omega, P x z → z ⊆ y) (by zfdef [hP]) fun n m ↦ by
      rw [hc, hPi]
      refine and_congr_right fun _ ↦ ⟨fun h i hi ↦ ?_, fun h z hz hi ↦ ?_⟩
      · exact zfNat_subset_iff.mp (h _ (zfNat_mem_omega i) ((hPi n i).mpr hi))
      · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hz
        exact zfNat_subset_iff.mpr (h i ((hPi n i).mp hi))
  exact ⟨c, γ, hγ, hg, h1, hs⟩

/-- The set of subsets in the model of a set with at most `c` elements. -/
private theorem encard_powersetIn {W : ZFSet.{u}} (hW : W ∈ V) {c : ℕ}
    (h : {x | x ∈ W}.encard ≤ c) : {x | x ∈ powersetIn V W}.encard ≤ (2 ^ c : ℕ) := by
  classical
  have hfin : {x | x ∈ W}.Finite := Set.finite_of_encard_le_coe h
  let e (x : ZFSet.{u}) : Finset ZFSet.{u} := hfin.toFinset.filter (· ∈ x)
  have hinj : Set.InjOn e {x | x ∈ powersetIn V W} := fun x hx y hy he ↦ by
    have hx := ((mem_powersetIn hW).mp hx).2
    have hy := ((mem_powersetIn hW).mp hy).2
    ext z
    have := Finset.ext_iff.mp he z
    simp only [e, Finset.mem_filter, Set.Finite.mem_toFinset, Set.mem_ofPred_eq] at this
    exact ⟨fun h ↦ (this.mp ⟨hx h, h⟩).2, fun h ↦ (this.mpr ⟨hy h, h⟩).2⟩
  have hcard : hfin.toFinset.card ≤ c := by
    rw [hfin.encard_eq_coe_toFinset_card] at h
    exact_mod_cast h
  have hle := Set.encard_le_encard_of_injOn (t := (hfin.toFinset.powerset : Set (Finset _)))
    (fun x _ ↦ Finset.mem_coe.mpr (Finset.mem_powerset.mpr (Finset.filter_subset _ _))) hinj
  refine hle.trans ?_
  rw [Set.encard_coe_eq_coe_finsetCard, Finset.card_powerset]
  exact_mod_cast Nat.pow_le_pow_right (by omega) hcard

private theorem hasInjectionIn_of_encard {Y : ZFSet.{u}} (hY : Y ∈ V) {k : ℕ}
    (h : {x | x ∈ Y}.encard ≤ k) : HasInjectionIn V Y (zfNat k) := by
  classical
  have hfin : {x | x ∈ Y}.Finite := Set.finite_of_encard_le_coe h
  have hcard : hfin.toFinset.card ≤ k := by
    rw [hfin.encard_eq_coe_toFinset_card] at h
    exact_mod_cast h
  let i := hfin.toFinset.equivFin
  have hk : zfNat.{u} k ∈ V := trans omega_mem (zfNat_mem_omega k)
  have hlt (x : hfin.toFinset) : zfNat.{u} (i x) ∈ zfNat.{u} k :=
    zfNat_mem_iff.mpr ((i x).isLt.trans_le hcard)
  have hm (x : hfin.toFinset) : x.val ∈ Y := hfin.mem_toFinset.mp x.property
  obtain ⟨g, hg, hgi⟩ := CccPrecaliber.exists_finite_mem (prod_mem hY hk)
    (hfin.toFinset.attach.image fun x ↦ ZFSet.pair x.val (zfNat (i x))) (by
      intro z hz
      obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hm x, hlt x⟩)
  have hgi' {x y : ZFSet.{u}} : ZFSet.pair x y ∈ g ↔ ∃ h : x ∈ hfin.toFinset,
      y = zfNat (i ⟨x, h⟩) := by
    rw [hgi, Finset.mem_image]
    constructor
    · rintro ⟨x', -, he⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨x'.property, rfl⟩
    · rintro ⟨h, rfl⟩
      exact ⟨⟨x, h⟩, Finset.mem_attach _ _, rfl⟩
  have hgV : g ∈ V := trans (b3FinSubsetsIn_mem (prod_mem hY hk)) hg
  refine ⟨g, hgV, ⟨fun z hz ↦ ?_, fun x hx ↦ ?_⟩, fun x _ y _ z _ h1 h2 ↦ ?_⟩
  · obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp ((hgi z).mp hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hm x, hlt x⟩
  · have hx' := hfin.mem_toFinset.mpr hx
    exact ⟨_, hgi'.mpr ⟨hx', rfl⟩, fun y hy ↦ (hgi'.mp hy).2⟩
  · obtain ⟨hx, rfl⟩ := hgi'.mp h1
    obtain ⟨hy, he⟩ := hgi'.mp h2
    exact congrArg Subtype.val (i.injective (Fin.ext (zfNat_injective he)))

/-- **A set of few guesses is small in the sense of the principle.** -/
theorem smallAt_of_encard {T W δ : ZFSet.{u}} {n c k : ℕ} (hW : W ∈ V)
    (hWi : ∀ z, z ∈ W ↔ Tr T δ (zfNat n) z) (h : {z | z ∈ W}.encard ≤ c)
    (hk : 2 ^ 2 ^ c ≤ k) : SmallAt V T δ (zfNat n) (zfNat k) := by
  have hX := powersetIn_mem hW
  refine ⟨W, hW, _, hX, _, powersetIn_mem hX, fun z _ ↦ hWi z, fun x hx ↦
    (mem_powersetIn hW).trans (and_iff_right hx), fun x hx ↦
      (mem_powersetIn hX).trans (and_iff_right hx), hasInjectionIn_of_encard (powersetIn_mem hX) ?_⟩
  exact (encard_powersetIn hX (encard_powersetIn hW h)).trans (by exact_mod_cast hk)

end TopologyByExample.Forcing.Capturing
