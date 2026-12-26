/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TrivialGluing.Separable
public import TopologyByExample.Forcing.RandomSouslin.Random
import all TopologyByExample.Forcing.Examples.RandomModel
import all TopologyByExample.Forcing.RandomSouslin.RandomMeasure
import all TopologyByExample.Forcing.RandomSouslin.Compare
import all TopologyByExample.Forcing.RandomSouslin.Random

/-!
# Random forcing is separable

Random forcing for one real has the separation property of
`TopologyByExample.Forcing.TrivialGluing.Separable`. Relate a condition to a finite binary sequence
`s` if it fills more than nine tenths of the basic open set `[s]`. Each condition is related to some
finite sequence. Two conditions related to `s` have in common more than eight tenths of `[s]`, and
the points of `[s]` with prescribed digits at two further places form one quarter of `[s]`.

* `separable_randomPoset`: the result.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.TrivialGluing

open Forcing Forcing.TransitiveModel Forcing.FilterMiller MeasureTheory

/-- Two finite sequences do not have different digits at one place. -/
private def Cons (s t : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2, ∀ b' ∈ zfNat.{u} 2,
    ZFSet.pair i b ∈ s → ZFSet.pair i b' ∈ t → b = b'

/-- The tree of the finite sequences which are comparable with `s`. -/
private def cylTree (s : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (Cons s) rndBinSeqs

/-- The basic open set of the points with prescribed first digits. -/
private def cyl {n : ℕ} (v : Fin n → Bool) : Set (ZFSet.{u} → Bool) :=
  {x | (fun i : Fin n ↦ x (zfNat i)) = v}

private theorem place_id (i : ℕ) : place (idFunc ZFSet.omega.{u}) i = zfNat i :=
  apply_eq_of_mem (isFunction_of_isFunc (rnd_idFunc_isInjection fun _ h ↦ h).1)
    (pair_mem_idFunc.mpr ⟨zfNat_mem_omega i, rfl⟩)

private theorem digit_mem (b : Bool) : (if b then zfNat.{u} 1 else ∅) ∈ zfNat.{u} 2 := by
  split_ifs
  exacts [zfNat_mem_iff.mpr (by omega), zfNat_mem_iff.mpr (show 0 < 2 by omega)]

private theorem digit_inj {a b : Bool}
    (h : (if a then zfNat.{u} 1 else ∅) = if b then zfNat.{u} 1 else ∅) : a = b := by
  have h1 : zfNat.{u} 1 ≠ ∅ := fun h ↦ absurd (zfNat_injective (a₁ := 1) (a₂ := 0) h) (by omega)
  cases a <;> cases b <;> simp_all [h1.symm]

private theorem cons_iff {n k : ℕ} {v : Fin n → Bool} {w : Fin k → Bool} :
    Cons (rndOfFinBool.{u} v) (rndOfFinBool w) ↔
      ∀ i (h : i < n) (h' : i < k), v ⟨i, h⟩ = w ⟨i, h'⟩ := by
  constructor
  · intro h i hi hi'
    exact digit_inj (h _ (zfNat_mem_omega i) _ (digit_mem _) _ (digit_mem _)
      ((pair_mem_rndOfFinBool_iff _ _ _).mpr ⟨⟨i, hi⟩, rfl, rfl⟩)
      ((pair_mem_rndOfFinBool_iff _ _ _).mpr ⟨⟨i, hi'⟩, rfl, rfl⟩))
  · rintro h i - b - b' - h1 h2
    obtain ⟨j, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff _ _ _).mp h1
    obtain ⟨j', hj, rfl⟩ := (pair_mem_rndOfFinBool_iff _ _ _).mp h2
    have hj := zfNat_injective hj
    have := h j j.isLt (hj ▸ j'.isLt)
    rw [show v j = v ⟨j, j.isLt⟩ from rfl, this]
    congr 3
    exact Fin.ext hj

private theorem exists_word {s : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u}) :
    ∃ (n : ℕ) (v : Fin n → Bool), s = rndOfFinBool v := by
  obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
  exact ⟨n, exists_rndOfFinBool hf⟩

private theorem word_mem {n : ℕ} (v : Fin n → Bool) : rndOfFinBool.{u} v ∈ rndBinSeqs.{u} :=
  mem_finSeqs.mpr ⟨_, zfNat_mem_omega n, rndOfFinBool_isFunc v⟩

private theorem branches_cylTree {n : ℕ} (v : Fin n → Bool) :
    branches (place (idFunc ZFSet.omega.{u})) (cylTree (rndOfFinBool v)) = cyl v := by
  ext x
  simp only [branches, place_id, cylTree, ZFSet.mem_sep, word_mem, true_and, cons_iff, cyl,
    mem_ofPred_eq, funext_iff]
  exact ⟨fun h i ↦ (h n i i.isLt i.isLt).symm, fun h k i hi _ ↦ (h ⟨i, hi⟩).symm⟩

private theorem cylTree_pruned {s : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u}) :
    rndIsPrunedTree (cylTree s) := by
  have h0 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (show 0 < 2 by omega)
  refine ⟨⟨ZFSet.sep_subset, fun t ht m hm hmt ↦ ?_⟩, ZFSet.mem_sep.mpr
    ⟨empty_mem_rndBinSeqs, fun _ _ _ _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩, fun t ht ↦ ?_⟩
  · obtain ⟨htB, hc⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨k, w, rfl⟩ := exists_word htB
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hm
    rw [dom_eq_of_isFunc (rndOfFinBool_isFunc w)] at hmt
    have hjk : j ≤ k := not_lt.mp fun h ↦
      ZFSet.mem_irrefl _ (hmt (zfNat_mem_iff.mpr h))
    refine ZFSet.mem_sep.mpr ⟨rndOfFinBool_restrict hjk w ▸ word_mem _, ?_⟩
    exact fun i hi b hb b' hb' h1 h2 ↦ hc i hi b hb b' hb' h1 (mem_restrict.mp h2).1
  · obtain ⟨htB, hc⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨_, _, hf⟩ := mem_finSeqs.mp hs
    have key {b : ZFSet.{u}} (hb : b ∈ zfNat.{u} 2)
        (h : ∀ b' ∈ zfNat.{u} 2, ZFSet.pair (dom t) b' ∈ s → b' = b) :
        insert (ZFSet.pair (dom t) b) t ∈ cylTree s := by
      refine ZFSet.mem_sep.mpr ⟨snoc_mem_rndBinSeqs htB hb, fun i hi c hc' c' hc'' h1 h2 ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
        exact h c hc' h1
      · exact hc i hi c hc' c' hc'' h1 h2
    by_cases h : ∃ b ∈ zfNat.{u} 2, ZFSet.pair (dom t) b ∈ s
    · obtain ⟨b, hb, h⟩ := h
      exact ⟨b, hb, key hb fun b' _ h' ↦ (isFunction_of_isFunc hf).2 _ _ _ h' h⟩
    · exact ⟨∅, h0, key h0 fun b' hb' h' ↦ (h ⟨b', hb', h'⟩).elim⟩

private theorem measure_cyl {n : ℕ} (v : Fin n → Bool) :
    coinMeasure.real (cyl.{u} v) = 2⁻¹ ^ n := by
  rw [measureReal_def, cyl, coinMeasure_word (fun i j h ↦ Fin.ext (zfNat_injective h))]
  simp

private theorem measurable_cyl {n : ℕ} (v : Fin n → Bool) : MeasurableSet (cyl.{u} v) :=
  measurable_word (fun i : Fin n ↦ zfNat i) (measurableSet_singleton v)

/-- One quarter of a basic open set has prescribed digits at two further places. -/
private theorem measure_digits {n l l' : ℕ} (v : Fin n → Bool) (hl : n ≤ l) (hl' : n ≤ l')
    (hne : l ≠ l') : coinMeasure.real
      {x : ZFSet.{u} → Bool | x ∈ cyl v ∧ x (zfNat l) = true ∧ x (zfNat l') = false} =
        2⁻¹ ^ (n + 2) := by
  have hinj : Function.Injective
      (Fin.snoc (Fin.snoc (fun i : Fin n ↦ zfNat.{u} i) (zfNat l) : Fin (n + 1) → ZFSet.{u})
        (zfNat l') : Fin (n + 2) → ZFSet.{u}) := by
    refine Fin.snoc_injective_of_injective (Fin.snoc_injective_of_injective
      (fun i j h ↦ Fin.ext (zfNat_injective h)) ?_) ?_
    · rintro ⟨i, h⟩
      have := zfNat_injective h
      omega
    · rintro ⟨i, h⟩
      refine Fin.lastCases (fun h ↦ ?_) (fun i h ↦ ?_) i h
      · rw [Fin.snoc_last] at h
        exact hne (zfNat_injective h)
      · rw [Fin.snoc_castSucc] at h
        have := zfNat_injective h
        omega
  have h := coinMeasure_word hinj (Fin.snoc (Fin.snoc v true : Fin (n + 1) → Bool) false)
  have he : {x : ZFSet.{u} → Bool | x ∈ cyl v ∧ x (zfNat l) = true ∧ x (zfNat l') = false} =
      {x | (fun i ↦ x ((Fin.snoc (Fin.snoc (fun i : Fin n ↦ zfNat.{u} i) (zfNat l) :
        Fin (n + 1) → ZFSet.{u}) (zfNat l') : Fin (n + 2) → ZFSet.{u}) i)) =
          (Fin.snoc (Fin.snoc v true : Fin (n + 1) → Bool) false : Fin (n + 2) → Bool)} := by
    ext x
    simp only [cyl, mem_ofPred_eq, funext_iff, Fin.forall_fin_succ', Fin.snoc_castSucc,
      Fin.snoc_last, and_assoc]
  rw [measureReal_def, he, h]
  simp

variable {W : CTM.{u}}

/-- Random forcing for one real. -/
private noncomputable abbrev Rnd (W : CTM.{u}) : ForcingPoset W.carrier :=
  randomPoset W.carrier ZFSet.omega omega_mem fun _ h ↦ h

private theorem rnd_measurable {p : ZFSet.{u}} (hp : p ∈ (Rnd W).P) :
    MeasurableSet (randomSet p) :=
  (randomMeasureRep (M := W.carrier) omega_mem fun _ h ↦ h).meas p hp

private theorem rnd_pos {p : ZFSet.{u}} (hp : p ∈ (Rnd W).P) :
    0 < coinMeasure.real (randomSet p) :=
  (randomMeasureRep (M := W.carrier) omega_mem fun _ h ↦ h).pos p hp

private theorem cylTree_mem {s : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u}) : cylTree s ∈ W.carrier := by
  have hsW : s ∈ W.carrier := trans rndBinSeqs_mem hs
  have h2 : zfNat.{u} 2 ∈ W.carrier := trans omega_mem (zfNat_mem_omega 2)
  exact sep_mem_of_definable (by unfold Cons; zfdef) rndBinSeqs_mem

private theorem randomSet_cond {n : ℕ} (v : Fin n → Bool) :
    randomSet (ZFSet.pair (idFunc ZFSet.omega) (cylTree (rndOfFinBool v))) = cyl.{u} v := by
  rw [randomSet_pair, branches_cylTree]

private theorem cond_mem {s : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u}) :
    ZFSet.pair (idFunc ZFSet.omega) (cylTree s) ∈ (Rnd W).P := by
  have hi : IsInjection ZFSet.omega ZFSet.omega (idFunc ZFSet.omega.{u}) :=
    rnd_idFunc_isInjection fun _ h ↦ h
  have hpr := cylTree_pruned hs
  refine (mem_randomPoset_P _ _).mpr ⟨_, (mem_funsIn omega_mem omega_mem).mpr
    ⟨idFunc_mem omega_mem, hi.1⟩, _, (mem_powersetIn rndBinSeqs_mem).mpr
      ⟨cylTree_mem hs, ZFSet.sep_subset⟩, rfl, hi, fun i h ↦
        mem_ran.mpr ⟨i, pair_mem_idFunc.mpr ⟨h, rfl⟩⟩, hpr, ?_⟩
  obtain ⟨n, v, rfl⟩ := exists_word hs
  rw [← coinMeasure_branches (place_injective hi) hpr.1, branches_cylTree, measure_cyl]
  positivity

/-- Each condition fills most of some basic open set. -/
private theorem exists_most {p : ZFSet.{u}} (hp : p ∈ (Rnd W).P) : ∃ (n : ℕ) (v : Fin n → Bool),
    9 / 10 * 2⁻¹ ^ n < coinMeasure.real (randomSet p ∩ cyl v) := by
  obtain ⟨e, he, T, hT, rfl, hi, -, hTp, hTm⟩ := (mem_randomPoset_P _ _).mp hp
  have hid : IsInjection ZFSet.omega ZFSet.omega (idFunc ZFSet.omega.{u}) :=
    rnd_idFunc_isInjection fun _ h ↦ h
  have hr : ran e ⊆ ran (idFunc ZFSet.omega.{u}) := fun x hx ↦ by
    obtain ⟨i, h⟩ := mem_ran.mp hx
    exact mem_ran.mpr ⟨x, pair_mem_idFunc.mpr ⟨(ZFSet.pair_mem_prod.mp (hi.1.1 h)).2, rfl⟩⟩
  have hB := branches_pullback hi hid hr ((mem_powersetIn rndBinSeqs_mem).mp hT).2
  have hpr := rndPullbackTree_isPrunedTree hi hid hTp
  set S := rndPullbackTree e (idFunc ZFSet.omega) T
  have hm : coinMeasure.real (randomSet (ZFSet.pair e T)) = rndMeas S := by
    rw [randomSet_pair, ← hB, coinMeasure_branches (place_injective hid) hpr.1]
  have h0 : 0 < rndMeas S := hm ▸ rnd_pos hp
  obtain ⟨n, hn⟩ := exists_rndDensity_lt (show rndMeas S < 10 / 9 * rndMeas S by linarith)
  refine ⟨n, ?_⟩
  by_contra! hno
  have hsub : randomSet (ZFSet.pair e T) ⊆
      ⋃ v ∈ rndLevelSet S n, randomSet (ZFSet.pair e T) ∩ cyl v := fun x hx ↦ by
    have hx' := hx
    rw [randomSet_pair, ← hB] at hx'
    have := hx' n
    simp only [place_id] at this
    exact mem_biUnion (mem_rndLevelSet.mpr this) ⟨hx, rfl⟩
  have h1 := (measureReal_mono (μ := coinMeasure) hsub (measure_ne_top _ _)).trans
    (measureReal_biUnion_finset_le _ _)
  have h2 := Finset.sum_le_card_nsmul (rndLevelSet S n) _ _ fun v _ ↦ hno v
  rw [hm] at h1
  rw [nsmul_eq_mul] at h2
  have h3 : ((rndLevelSet S n).card : ℝ) * (9 / 10 * 2⁻¹ ^ n) = 9 / 10 * rndDensity S n := by
    rw [rndDensity, inv_pow, div_eq_mul_inv]
    ring
  linarith

/-- **Random forcing for one real is separable.** -/
theorem separable_randomPoset (W : CTM.{u}) :
    Separable W (randomPoset W.carrier ZFSet.omega omega_mem fun _ h ↦ h) := by
  change Separable W (Rnd W)
  have hωW : ZFSet.omega.{u} ∈ W.carrier := omega_mem
  have hωs : ZFSet.omega.{u} ⊆ ZFSet.omega := fun _ h ↦ h
  have hB : rndBinSeqs.{u} ∈ W.carrier := rndBinSeqs_mem
  have h2W : zfNat.{u} 2 ∈ W.carrier := trans omega_mem (zfNat_mem_omega 2)
  have hP := (Rnd W).P_mem
  have hle := definable_le (Rnd W)
  have hidW : idFunc ZFSet.omega.{u} ∈ W.carrier := idFunc_mem omega_mem
  have hpB := powersetIn_mem hB
  -- the conditions of the finite sequences
  let C := ZFSet.pairSep (fun c s ↦ ∃ T ∈ powersetIn W.carrier rndBinSeqs.{u},
    c = ZFSet.pair (idFunc ZFSet.omega) T ∧ ∀ t ∈ rndBinSeqs.{u}, t ∈ T ↔ Cons s t)
      (Rnd W).P rndBinSeqs.{u}
  have hC : C ∈ W.carrier := pairSep_mem (by unfold Cons; zfdef) hP hB
  have hCm {c s : ZFSet.{u}} : ZFSet.pair c s ∈ C ↔ s ∈ rndBinSeqs.{u} ∧
      c = ZFSet.pair (idFunc ZFSet.omega) (cylTree s) := by
    constructor
    · intro h
      obtain ⟨c', -, s', hs, he, T, hT, h1, h2⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      refine ⟨hs, h1.trans (congrArg _ (ZFSet.ext fun t ↦ ?_))⟩
      rw [cylTree, ZFSet.mem_sep]
      have hTB := ((mem_powersetIn hB).mp hT).2
      exact ⟨fun h ↦ ⟨hTB h, (h2 t (hTB h)).mp h⟩, fun h ↦ (h2 t h.1).mpr h.2⟩
    · rintro ⟨hs, rfl⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, cond_mem hs, s, hs, rfl, _, (mem_powersetIn hB).mpr
        ⟨cylTree_mem hs, ZFSet.sep_subset⟩, rfl, fun t ht ↦ by
          rw [cylTree, ZFSet.mem_sep, and_iff_right ht]⟩
  -- the relation between conditions of which the first fills most of the second
  let A (r c : ZFSet.{u}) : Prop :=
    r ∈ (Rnd W).P ∧ c ∈ (Rnd W).P ∧ 10 * coinMeasure.real (randomSet r) ≤
      9 * coinMeasure.real (randomSet c)
  have hA : Definable2 W.carrier A := by
    have h1 := (randomMeasureRep (M := W.carrier) (κ := ZFSet.omega.{u}) omega_mem hωs).compare 9
    have h2 : DefinablePred W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 = zfNat 10 ∧ ρ 1 = zfNat 1) :=
      by
        have h10 : zfNat.{u} 10 ∈ W.carrier := trans omega_mem (zfNat_mem_omega 10)
        have h1 : zfNat.{u} 1 ∈ W.carrier := trans omega_mem (zfNat_mem_omega 1)
        zfdef
    have h3 := DefinablePred.bex_const trans hωW (.bex_const trans hωW (h2.and (h1.reindex
      (fun | 0 => 2 | 1 => 3 | 2 => 0 | _ => 1))))
    refine h3.of_iff fun ρ _ ↦ ⟨?_, fun ⟨h4, h5, h6⟩ ↦ ⟨zfNat 1, zfNat_mem_omega 1, zfNat 10,
      zfNat_mem_omega 10, ⟨rfl, rfl⟩, h4, h5, 10, 1, rfl, rfl, ?_⟩⟩
    · rintro ⟨_, -, _, -, ⟨rfl, rfl⟩, h4, h5, a, b, h6, h7, h8⟩
      obtain rfl := zfNat_injective (h6 : zfNat 10 = zfNat a)
      obtain rfl := zfNat_injective (h7 : zfNat 1 = zfNat b)
      refine ⟨h4, h5, ?_⟩
      have h8 : ((10 : ℕ) : ℝ) * coinMeasure.real (randomSet (ρ 0)) ≤
        ((9 : ℕ) : ℝ) * ((1 : ℕ) : ℝ) * coinMeasure.real (randomSet (ρ 1)) := h8
      norm_num at h8
      exact h8
    · change ((10 : ℕ) : ℝ) * coinMeasure.real (randomSet (ρ 0)) ≤ ((9 : ℕ) : ℝ) * ((1 : ℕ) : ℝ) *
        coinMeasure.real (randomSet (ρ 1))
      norm_num
      exact h6
  let L := ZFSet.pairSep (fun p s ↦ ∃ c ∈ (Rnd W).P, ZFSet.pair c s ∈ C ∧ ∃ r ∈ (Rnd W).P,
    (Rnd W).Le r p ∧ (Rnd W).Le r c ∧ ¬ A r c) (Rnd W).P rndBinSeqs.{u}
  have hL : L ∈ W.carrier := pairSep_mem (by zfdef [hle, hA]) hP hB
  have hLm {p : ZFSet.{u}} (hp : p ∈ (Rnd W).P) {n : ℕ} {v : Fin n → Bool} :
      ZFSet.pair p (rndOfFinBool v) ∈ L ↔
        9 / 10 * 2⁻¹ ^ n < coinMeasure.real (randomSet p ∩ cyl v) := by
    constructor
    · intro h
      obtain ⟨p', -, s', -, he, c, hc, h1, r, hr, hrp, hrc, h2⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨-, rfl⟩ := hCm.mp h1
      have h3 : ¬ 10 * coinMeasure.real (randomSet r) ≤ 9 * coinMeasure.real (cyl.{u} v) :=
        fun h ↦ h2 ⟨hr, hc, by rwa [randomSet_cond]⟩
      rw [measure_cyl] at h3
      have h4 := measureReal_mono (μ := coinMeasure) (subset_inter (randomSet_mono _ _ hrp)
        (randomSet_cond v ▸ randomSet_mono _ _ hrc)) (measure_ne_top _ _)
      linarith
    · intro h
      have hc := cond_mem (W := W) (word_mem v)
      obtain ⟨r, hrp, hrc, hr⟩ := randomSet_inter omega_mem hωs hp hc (by
        rw [randomSet_cond]
        exact lt_trans (by positivity) h)
      refine ZFSet.mem_pairSep.mpr ⟨p, hp, _, word_mem v, rfl, _, hc, hCm.mpr ⟨word_mem v, rfl⟩,
        r, hrp.mem_left, hrp, hrc, fun h1 ↦ ?_⟩
      have h1 := h1.2.2
      rw [hr, randomSet_cond, measure_cyl] at h1
      linarith
  refine Cylinders.separable (C := C) (L := L) ⟨hC, hL, fun c s h ↦ ?_, fun c s c' s' h h' hc l
    h1 h2 ↦ ?_, fun p hp ↦ ?_, fun s hs p hp q hq h h' l l' hl hl' hne ↦ ?_⟩
  · obtain ⟨hs, rfl⟩ := hCm.mp h
    exact ⟨cond_mem hs, hs⟩
  · obtain ⟨hs, rfl⟩ := hCm.mp h
    obtain ⟨hs', rfl⟩ := hCm.mp h'
    obtain ⟨n, v, rfl⟩ := exists_word hs
    obtain ⟨n', v', rfl⟩ := exists_word hs'
    obtain ⟨r, hr, hrc, hrc'⟩ := hc
    obtain ⟨x, hx⟩ := nonempty_of_measureReal_ne_zero (rnd_pos hr).ne'
    have h3 : x ∈ cyl v := randomSet_cond v ▸ randomSet_mono _ _ hrc hx
    have h4 : x ∈ cyl v' := randomSet_cond v' ▸ randomSet_mono _ _ hrc' hx
    obtain ⟨i, hi, h5⟩ := (pair_mem_rndOfFinBool_iff _ _ _).mp h1
    obtain ⟨j, hj, h6⟩ := (pair_mem_rndOfFinBool_iff _ _ _).mp h2
    have h7 : v i = true := (digit_inj (a := true) (b := v i) (by simpa using h5)).symm
    have h8 : v' j = false := (digit_inj (a := false) (b := v' j) (by simpa using h6)).symm
    have h9 := congrFun h3 i
    have h10 := congrFun h4 j
    beta_reduce at h9 h10
    rw [← hi, h7] at h9
    rw [← hj, h8, h9] at h10
    exact absurd h10 (by simp)
  · obtain ⟨n, v, hv⟩ := exists_most hp
    exact ⟨p, hp, .refl hp, _, word_mem v, (hLm hp).mpr hv⟩
  · obtain ⟨n, v, rfl⟩ := exists_word hs
    rw [hLm hp] at h
    rw [hLm hq] at h'
    have hd := dom_eq_of_isFunc (rndOfFinBool_isFunc.{u} v)
    rw [hd, zfNat_mem_iff, not_lt] at hl hl'
    have hpm := rnd_measurable hp
    have hqm := rnd_measurable hq
    have hvm := measurable_cyl.{u} v
    set D := {x : ZFSet.{u} → Bool | x ∈ cyl v ∧ x (zfNat l) = true ∧ x (zfNat l') = false} with hD
    have hDm := measure_digits.{u} v hl hl' hne
    rw [← hD] at hDm
    -- the common part of the two conditions and of the points with the prescribed digits
    have hpos : 0 < coinMeasure.real (randomSet p ∩ randomSet q ∩ D) := by
      have h1 : D ⊆ (cyl v \ (randomSet p ∩ cyl v)) ∪ ((cyl v \ (randomSet q ∩ cyl v)) ∪
          (randomSet p ∩ randomSet q ∩ D)) := fun x hx ↦ by
        by_cases h1 : x ∈ randomSet p
        · by_cases h2 : x ∈ randomSet q
          · exact .inr (.inr ⟨⟨h1, h2⟩, hx⟩)
          · exact .inr (.inl ⟨hx.1, fun h ↦ h2 h.1⟩)
        · exact .inl ⟨hx.1, fun h ↦ h1 h.1⟩
      have h2 := (measureReal_mono (μ := coinMeasure) h1 (measure_ne_top _ _)).trans
        ((measureReal_union_le _ _).trans (add_le_add_right (measureReal_union_le _ _) _))
      rw [measureReal_sdiff inter_subset_right (hpm.inter hvm),
        measureReal_sdiff inter_subset_right (hqm.inter hvm), measure_cyl, hDm, pow_add] at h2
      have h3 : (0 : ℝ) < 2⁻¹ ^ n := by positivity
      have h4 : (2⁻¹ : ℝ) ^ n * 2⁻¹ ^ 2 = 1 / 4 * 2⁻¹ ^ n := by ring
      rw [h4] at h2
      linarith
    -- a longer sequence with these digits
    obtain ⟨w, hw⟩ : ∃ w : Fin (max l l' + 1) → Bool,
        0 < coinMeasure.real (randomSet p ∩ randomSet q ∩ D ∩ cyl w) := by
      by_contra! hno
      have h1 : randomSet p ∩ randomSet q ∩ D ⊆ ⋃ w ∈ (Finset.univ : Finset
          (Fin (max l l' + 1) → Bool)), randomSet p ∩ randomSet q ∩ D ∩ cyl w := fun x hx ↦
        mem_biUnion (Finset.mem_univ _) ⟨hx, rfl⟩
      have h2 := (measureReal_mono (μ := coinMeasure) h1 (measure_ne_top _ _)).trans
        (measureReal_biUnion_finset_le _ _)
      exact (hpos.trans_le h2).not_ge (Finset.sum_nonpos fun w _ ↦ hno w)
    obtain ⟨x, ⟨⟨-, -, hx1, hx0⟩, hxw⟩⟩ := nonempty_of_measureReal_ne_zero hw.ne'
    obtain ⟨r, hrp, hrq, hr⟩ := randomSet_inter omega_mem hωs hp hq (hw.trans_le
      (measureReal_mono (fun y hy ↦ hy.1.1) (measure_ne_top _ _)))
    obtain ⟨r', hr', hrc, -⟩ := randomSet_inter omega_mem hωs hrp.mem_left
      (cond_mem (W := W) (word_mem w)) (hw.trans_le (measureReal_mono (fun y hy ↦
        ⟨hr ▸ hy.1.1, (randomSet_cond w).symm ▸ hy.2⟩) (measure_ne_top _ _)))
    refine ⟨r', _, _, hr'.trans hrp, hr'.trans hrq, hrc, hCm.mpr ⟨word_mem w, rfl⟩,
      (pair_mem_rndOfFinBool_iff _ _ _).mpr ⟨⟨l, by omega⟩, rfl, ?_⟩,
      (pair_mem_rndOfFinBool_iff _ _ _).mpr ⟨⟨l', by omega⟩, rfl, ?_⟩⟩
    · rw [← congrFun hxw ⟨l, by omega⟩]
      simp [hx1]
    · rw [← congrFun hxw ⟨l', by omega⟩]
      simp [hx0]

end TopologyByExample.TrivialGluing
