/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.SplitZero
public import TopologyByExample.Forcing.CaptureBorelStep.Decode
public import TopologyByExample.Forcing.ProperModels.NarrowPoset

/-!
# Borel rectangles of `extraZero c n = J^n`

For every condition `p ∈ (extraZero c n).P = c.forest.power n`, we define
its ground trace rectangle

`rectSet c n p := { t ∈ tuples M.carrier c.X (zfNat n) | On (zfNat n) t p }`

and prove:

1. `rectSet_mem`: `rectSet c n p ∈ M.carrier`.
2. `rectSet_borel`: `rectSet c n p ∈ borel M.carrier c.X (zfNat n)` (every
   tree `T ∈ c.J` is closed in `2^ω`, so `InTreeBody x T ↔ ∀ s ∈ 2^{<ω} \ T,
   ¬ (s ⊆ x)` is a countable intersection of complements of basic cylinders).
3. `rectSet_mono`: `Le p₁ p₂ → rectSet c n p₁ ⊆ rectSet c n p₂`.
4. `ensures_rectSet`, `rectSet_positive`, `rectSet_inter_positive`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart

variable {M : CTM.{u}} {c : Construction M.carrier} {p q : ZFSet.{u}}

/-- The ground set of `n`-tuples lying on the rectangle `p ∈ (extraZero c n).P`. -/
def rectSet (c : Construction M.carrier) (n : ℕ) (p : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ On (zfNat n) t p) (tuples M.carrier c.X (zfNat n))

/-- Membership in `rectSet`. -/
theorem mem_rectSet {n : ℕ} {t : ZFSet.{u}} :
    t ∈ rectSet c n p ↔ t ∈ tuples M.carrier c.X (zfNat n) ∧ On (zfNat n) t p :=
  ZFSet.mem_sep

/-- `rectSet` is a subset of `tuples M.carrier c.X (zfNat n)`. -/
theorem rectSet_sub {n : ℕ} : rectSet c n p ⊆ tuples M.carrier c.X (zfNat n) :=
  ZFSet.sep_subset

/-- `rectSet` belongs to `M.carrier`. -/
theorem rectSet_mem (c : Construction M.carrier) {n : ℕ} (hp : p ∈ M.carrier) :
    rectSet c n p ∈ M.carrier := by
  have hn := TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega n)
  exact sep_mem_of_definable (by zfdef [definable_on]) (tuples_mem _ c.mem_X _ hn)

/-- Monotonicity of `rectSet` under rectangle refinement. -/
theorem rectSet_mono {n : ℕ} (hle : (extraZero c n).Le p q) :
    rectSet c n p ⊆ rectSet c n q := by
  intro t ht
  obtain ⟨htT, hon⟩ := mem_rectSet.mp ht
  exact mem_rectSet.mpr ⟨htT, hon.mono (c.forest.le_iff.mp hle).2.2⟩

/-- Every rectangle `p ∈ (extraZero c n).P` ensures `rectSet c n p`. -/
theorem ensures_rectSet (c : Construction M.carrier) {n : ℕ} :
    Ensures c (zfNat n) p (rectSet c n p) :=
  ⟨∅, omega_subset_aleph1In (zfNat_mem_omega 0), fun _ hlate hon ↦
    mem_rectSet.mpr ⟨hlate.1, hon⟩⟩

/-- Every rectangle `p ∈ (extraZero c n).P` is positive on `c.X^n`. -/
theorem rectSet_positive (c : Construction M.carrier) {n : ℕ}
    (hp : p ∈ (extraZero c n).P) :
    Positive M.carrier c.X (zfNat n) (rectSet c n p) :=
  (ensures_rectSet c).positive (zfNat_mem_omega n) (c.forest.mem_power.mp hp)

/-- Compatible rectangles have positive intersection. -/
theorem rectSet_inter_positive (c : Construction M.carrier) {n : ℕ}
    (hp : p ∈ (extraZero c n).P) (hq : q ∈ (extraZero c n).P)
    (hc : (extraZero c n).Compat p q) :
    Positive M.carrier c.X (zfNat n) (rectSet c n p ∩ rectSet c n q) :=
  extraZero_compat_positive c n hp hq (ensures_rectSet c) (ensures_rectSet c) hc

/-- Countability of `rndBinSeqs` in every `CTM`. -/
private theorem isCountableIn_rndBinSeqs (M : CTM.{u}) :
    IsCountableIn M.carrier rndBinSeqs.{u} :=
  ⟨ProperIteration.binCode M, ProperIteration.binCode_mem M,
    ProperIteration.isInjection_binCode M⟩

/-- Basic cylinder `{ t ∈ tuples M c.X n | s ⊆ apply t i }` is Borel. -/
private theorem prefix_sub_borel (c : Construction M.carrier) {n : ℕ}
    {i s : ZFSet.{u}} (hi : i ∈ zfNat n) (hs : s ∈ rndBinSeqs.{u}) :
    ZFSet.sep (fun t ↦ s ⊆ apply t i) (tuples M.carrier c.X (zfNat n)) ∈
      borel M.carrier c.X (zfNat n) := by
  have hX := c.mem_X
  have hn := TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega n)
  have hT := tuples_mem _ hX _ hn
  obtain ⟨m, hm, hsf⟩ := mem_finSeqs.mp hs
  obtain ⟨r, rfl⟩ := mem_omega_iff.mp hm
  have hsm : s ∈ M.carrier := TransitiveModel.trans rndBinSeqs_mem hs
  have him : i ∈ M.carrier := TransitiveModel.trans hn hi
  have heq : ZFSet.sep (fun t ↦ s ⊆ apply t i) (tuples M.carrier c.X (zfNat n)) =
      ZFSet.sep (fun t ↦ ∀ j ∈ zfNat r, apply (apply t i) j = apply s j)
        (tuples M.carrier c.X (zfNat n)) := by
    ext t
    rw [ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun htT ↦ ?_
    have htf := (mem_tuples hX (zfNat_mem_omega n)).mp htT
    have hxi := (mem_cantorRealsIn.mp (c.points (apply_mem_codomain htf hi))).2
    constructor
    · intro hsub j hj
      exact apply_eq_of_mem (isFunction_of_isFunc hxi) (hsub (graph hsf hj))
    · intro hall z hz
      obtain ⟨j, hj, y, -, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hz)
      have hyeq : y = apply s j := (apply_eq_of_mem (isFunction_of_isFunc hsf) hz).symm
      rw [hyeq, ← hall j hj]
      have hjw : j ∈ ZFSet.omega := by
        obtain ⟨a, rfl⟩ := index_cases hj; exact zfNat_mem_omega a.val
      exact graph hxi hjw
  rw [heq]
  have hfin : ∀ a : ℕ, a < r →
      ZFSet.sep (fun t ↦ apply (apply t i) (zfNat a) = apply s (zfNat a))
        (tuples M.carrier c.X (zfNat n)) ∈ borel M.carrier c.X (zfNat n) := by
    intro a ha
    have haw : zfNat.{u} a ∈ ZFSet.omega := zfNat_mem_omega a
    have hba : apply s (zfNat a) ∈ zfNat.{u} 2 := apply_mem_codomain hsf (index_mem ⟨a, ha⟩)
    have hbw : apply s (zfNat a) ∈ ZFSet.omega := by
      obtain ⟨b, hb⟩ := index_cases hba
      rw [hb]; exact zfNat_mem_omega b.val
    have hsep_def : Definable1 M.carrier fun t ↦
        apply (apply t i) (zfNat a) = apply s (zfNat a) := by
      have ham : zfNat.{u} a ∈ M.carrier := TransitiveModel.trans (M := M.carrier) omega_mem haw
      have hbam : apply s (zfNat a) ∈ M.carrier :=
        TransitiveModel.trans (M := M.carrier) omega_mem hbw
      have hdef_pair : Definable1 M.carrier fun t ↦
          ∃ y ∈ M.carrier, y = apply t i ∧ apply y (zfNat a) = apply s (zfNat a) := by
        zfdef [def_app (V := M.carrier), app_mem (V := M.carrier)]
      exact hdef_pair.of_iff fun ρ hρ ↦ by
        constructor
        · rintro ⟨_, -, rfl, he⟩; exact he
        · intro he; exact ⟨apply (ρ 0) i, app_mem (ρ 0) (hρ 0) i him, rfl, he⟩
    exact cylinder_borel hX hn ((mem_cylinders hX hn).mpr
      ⟨sep_mem_of_definable hsep_def hT, ZFSet.sep_subset,
        i, hi, zfNat a, haw, apply s (zfNat a), hbw,
        fun t ht ↦ ZFSet.mem_sep.trans (and_iff_right ht)⟩)
  have hall : ∀ (a : ℕ), a ≤ r →
      ZFSet.sep (fun t ↦ ∀ j ∈ zfNat a, apply (apply t i) j = apply s j)
        (tuples M.carrier c.X (zfNat n)) ∈ borel M.carrier c.X (zfNat n) := by
    intro a ha
    induction a with
    | zero =>
      have : ZFSet.sep (fun t ↦ ∀ j ∈ zfNat.{u} 0, apply (apply t i) j = apply s j)
          (tuples M.carrier c.X (zfNat n)) = tuples M.carrier c.X (zfNat n) := by
        ext t; simp [zfNat]
      rw [this]; exact (borel_closed hX hn).full
    | succ a ih =>
      have h1 := ih (Nat.le_of_succ_le ha)
      have h2 := hfin a ha
      have heqi : ZFSet.sep (fun t ↦ ∀ j ∈ zfNat (a + 1), apply (apply t i) j = apply s j)
            (tuples M.carrier c.X (zfNat n)) =
          ZFSet.sep (fun t ↦ ∀ j ∈ zfNat a, apply (apply t i) j = apply s j)
            (tuples M.carrier c.X (zfNat n)) ∩
          ZFSet.sep (fun t ↦ apply (apply t i) (zfNat a) = apply s (zfNat a))
            (tuples M.carrier c.X (zfNat n)) := by
        ext t
        simp only [ZFSet.mem_sep, ZFSet.mem_inter, zfNat, ZFSet.mem_insert_iff]
        constructor
        · rintro ⟨ht, h⟩
          exact ⟨⟨ht, fun j hj ↦ h j (.inr hj)⟩, ht, h _ (.inl rfl)⟩
        · rintro ⟨⟨ht, h1⟩, -, h2⟩
          exact ⟨ht, fun j hj ↦ hj.elim (fun e ↦ e ▸ h2) (h1 j)⟩
      rw [heqi]; exact borel_inter hX hn h1 h2
  exact hall r le_rfl

/-- Every rectangle `rectSet c n p` is Borel on `c.X^n`. -/
theorem rectSet_borel (c : Construction M.carrier) {n : ℕ}
    (hp : p ∈ (extraZero c n).P) :
    rectSet c n p ∈ borel M.carrier c.X (zfNat n) := by
  have hX := c.mem_X
  have hn := TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega n)
  have hT := tuples_mem _ hX _ hn
  have hpf := c.forest.mem_power.mp hp
  have hcoord : ∀ (i : ZFSet.{u}), i ∈ zfNat n →
      ZFSet.sep (fun t ↦ InTreeBody (apply t i) (apply p i))
        (tuples M.carrier c.X (zfNat n)) ∈ borel M.carrier c.X (zfNat n) := by
    intro i hi
    have hTi := apply_mem_codomain hpf hi
    have hTim : apply p i ∈ M.carrier := TransitiveModel.trans c.forest.mem hTi
    have him : i ∈ M.carrier := TransitiveModel.trans hn hi
    let Bad := rndBinSeqs.{u} \ apply p i
    have hBadM : Bad ∈ M.carrier := sdiff_mem rndBinSeqs_mem hTim
    have hBadC : IsCountableIn M.carrier Bad :=
      isCountableIn_of_subset hBadM rndBinSeqs_mem (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1)
        (isCountableIn_rndBinSeqs M)
    let badCyl (s : ZFSet.{u}) :=
      ZFSet.sep (fun t ↦ s ⊆ apply t i) (tuples M.carrier c.X (zfNat n))
    have hbc_borel : ∀ s ∈ Bad, badCyl s ∈ borel M.carrier c.X (zfNat n) :=
      fun s hs ↦ prefix_sub_borel c hi (ZFSet.mem_sdiff.mp hs).1
    let F := ZFSet.pairSep (fun s A ↦ A = badCyl s) Bad (borel M.carrier c.X (zfNat n))
    have hFm : F ∈ M.carrier := by
      have hrel : Definable2 M.carrier fun s A ↦ A = badCyl s := by
        have hBm := borel_mem _ hX _ hn
        have hdef : Definable2 M.carrier fun s A ↦
            ∀ t ∈ M.carrier, t ∈ A ↔ t ∈ tuples M.carrier c.X (zfNat n) ∧ s ⊆ apply t i := by
          zfdef [def_app, app_mem]
        exact hdef.of_iff fun ρ hρ ↦ by
          dsimp only
          have hbcm : badCyl (ρ 0) ∈ M.carrier := by
            have hs0 := hρ 0
            have hdef_sub : Definable1 M.carrier fun t ↦
                ∃ y ∈ M.carrier, y = apply t i ∧ ρ 0 ⊆ y := by
              zfdef [def_app (V := M.carrier), app_mem (V := M.carrier)]
            exact sep_mem_of_definable (hdef_sub.of_iff fun ρ' hρ' ↦
              ⟨fun ⟨_, _, rfl, h⟩ ↦ h,
               fun h ↦ ⟨apply (ρ' 0) i, app_mem (ρ' 0) (hρ' 0) i him, rfl, h⟩⟩) hT
          constructor
          · intro hall
            exact ZFSet.ext fun t ↦
              ⟨fun ht ↦ ZFSet.mem_sep.mpr
                ((hall t (TransitiveModel.trans (M := M.carrier) (hρ 1) ht)).mp ht),
               fun ht ↦ (hall t (TransitiveModel.trans (M := M.carrier) hbcm ht)).mpr
                (ZFSet.mem_sep.mp ht)⟩
          · intro heq t _
            rw [heq]; exact ZFSet.mem_sep
      exact pairSep_mem hrel hBadM (borel_mem _ hX _ hn)
    have hFf : ZFSet.IsFunc Bad (borel M.carrier c.X (zfNat n)) F := by
      refine ⟨Filling.pairSep_subset, fun s hs ↦ ?_⟩
      exact ⟨badCyl s, Filling.pair_mem_pairSep.mpr ⟨hs, hbc_borel s hs, rfl⟩,
        fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩
    have hun := (borel_closed hX hn).join (ran F) (ran_mem hFm)
      (fun A hA ↦ by
        obtain ⟨s, hs⟩ := mem_ran.mp hA
        exact (ZFSet.pair_mem_prod.mp (hFf.1 hs)).2)
      (countable_range hBadM hBadC hFm hFf)
    have hcomp := (borel_closed hX hn).compl _ hun
    have heq : ZFSet.sep (fun t ↦ InTreeBody (apply t i) (apply p i))
          (tuples M.carrier c.X (zfNat n)) =
        neg (tuples M.carrier c.X (zfNat n)) (ZFSet.sUnion (ran F)) := by
      ext t
      rw [ZFSet.mem_sep, mem_neg, ZFSet.mem_sUnion]
      refine and_congr_right fun htT ↦ ?_
      constructor
      · rintro hbody ⟨A, hA, htA⟩
        obtain ⟨s, hs⟩ := mem_ran.mp hA
        obtain ⟨hsB, -, rfl⟩ := Filling.pair_mem_pairSep.mp hs
        obtain ⟨hsR, hsN⟩ := ZFSet.mem_sdiff.mp hsB
        exact hsN (hbody s hsR (ZFSet.mem_sep.mp htA).2)
      · intro hno s hsR hsub
        by_contra hsN
        exact hno ⟨badCyl s,
          mem_ran.mpr ⟨s, Filling.pair_mem_pairSep.mpr
            ⟨ZFSet.mem_sdiff.mpr ⟨hsR, hsN⟩,
              hbc_borel s (ZFSet.mem_sdiff.mpr ⟨hsR, hsN⟩), rfl⟩⟩,
          ZFSet.mem_sep.mpr ⟨htT, hsub⟩⟩
    rw [heq]; exact hcomp
  have hall : ∀ (a : ℕ), a ≤ n →
      ZFSet.sep (fun t ↦ ∀ i ∈ zfNat a, InTreeBody (apply t i) (apply p i))
        (tuples M.carrier c.X (zfNat n)) ∈ borel M.carrier c.X (zfNat n) := by
    intro a ha
    induction a with
    | zero =>
      have : ZFSet.sep (fun t ↦ ∀ i ∈ zfNat.{u} 0, InTreeBody (apply t i) (apply p i))
          (tuples M.carrier c.X (zfNat n)) = tuples M.carrier c.X (zfNat n) := by
        ext t; simp [zfNat]
      rw [this]; exact (borel_closed hX hn).full
    | succ a ih =>
      have h1 := ih (Nat.le_of_succ_le ha)
      have h2 := hcoord (zfNat a) (index_mem ⟨a, ha⟩)
      have heqi : ZFSet.sep (fun t ↦ ∀ i ∈ zfNat (a + 1), InTreeBody (apply t i) (apply p i))
            (tuples M.carrier c.X (zfNat n)) =
          ZFSet.sep (fun t ↦ ∀ i ∈ zfNat a, InTreeBody (apply t i) (apply p i))
            (tuples M.carrier c.X (zfNat n)) ∩
          ZFSet.sep (fun t ↦ InTreeBody (apply t (zfNat a)) (apply p (zfNat a)))
            (tuples M.carrier c.X (zfNat n)) := by
        ext t
        simp only [ZFSet.mem_sep, ZFSet.mem_inter, zfNat, ZFSet.mem_insert_iff]
        constructor
        · rintro ⟨ht, h⟩
          exact ⟨⟨ht, fun j hj ↦ h j (.inr hj)⟩, ht, h _ (.inl rfl)⟩
        · rintro ⟨⟨ht, h1⟩, -, h2⟩
          exact ⟨ht, fun j hj ↦ hj.elim (fun e ↦ e ▸ h2) (h1 j)⟩
      rw [heqi]; exact borel_inter hX hn h1 h2
  exact hall n le_rfl

end TopologyByExample.Forcing.CaptureTheta
