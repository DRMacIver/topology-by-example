/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Coins
public import TopologyByExample.Forcing.Capture.Signs.Small.Dense
import all TopologyByExample.Forcing.Capture.Signs.Small.Events
public import TopologyByExample.Forcing.RandomSouslin.Random
public import TopologyByExample.Forcing.Universe.AllLargePower
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.Examples.RandomModel
import all TopologyByExample.Forcing.RandomSouslin.RandomMeasure
import all TopologyByExample.Forcing.RandomSouslin.Compare
import all TopologyByExample.Forcing.RandomSouslin.Random
import all TopologyByExample.Forcing.RandomSouslin.QSet

/-!
# A single random real

The probability representation of random forcing on countably many coordinates has a sequence
of independent coins. Its family of finite unions of finite cylinders is countable in the model
and dense in measure. Indeed each condition is represented by the decreasing intersection of the
events given by successive levels of a tree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel MeasureTheory Filter

open PartitionForcing
open scoped symmDiff Topology

/-- The probability representation for adding a single random real. -/
noncomputable abbrev oneRandom (M : CTM.{u}) :=
  randomMeasureRep (M := M.carrier) omega_mem (fun _ h ↦ h)

private def headSet (i : ZFSet.{u}) : Set (ZFSet.{u} → Bool) :=
  {r | i ∈ ZFSet.omega ∧ r i = true}

private theorem measurableSet_heads (i : ZFSet.{u}) : MeasurableSet (headSet i) := by
  by_cases hi : i ∈ ZFSet.omega
  · simpa only [headSet, hi, true_and] using!
      (measurable_pi_apply (X := fun _ : ZFSet.{u} ↦ Bool) i) (measurableSet_singleton true)
  · simp [headSet, hi]

private theorem isEvent_heads (M : CTM.{u}) : IsEvent (oneRandom M) headSet := by
  let P := randomPoset M.carrier ZFSet.omega omega_mem (fun _ h ↦ h)
  let F (i p : ZFSet.{u}) := i ∈ ZFSet.omega ∧
    ∃ q ∈ P.P, IsCoin M.carrier i q ∧ P.Le p q
  have hP := P.P_mem
  have hl := definable_le P
  have hi := definable2_isCoin (M := M.carrier)
  refine ⟨F, by unfold F; zfdef [hi, hl], ?_, ?_⟩
  · exact fun _ _ p q hqp ⟨hi, r, hr, h, hpr⟩ ↦ ⟨hi, r, hr, h, hqp.trans hpr⟩
  · intro i _
    refine .of_eq ?_
    ext x
    constructor
    · intro hx
      obtain ⟨p, ⟨-, hi, q, hq, h, hpq⟩, hpx⟩ := Set.mem_iUnion₂.mp hx
      have hqx : x ∈ randomSet q := (oneRandom M).mono _ _ hpq hpx
      rw [h.randomSet omega_mem (fun _ h ↦ h) hq] at hqx
      exact ⟨hi, hqx⟩
    · rintro ⟨hi, hx⟩
      obtain ⟨p, hp, h⟩ := exists_isCoin (M := M.carrier) omega_mem (fun _ h ↦ h) hi
      refine Set.mem_iUnion₂.mpr ⟨p, ⟨hp, hi, p, hp, h, .refl hp⟩, ?_⟩
      change x ∈ randomSet p
      rw [h.randomSet omega_mem (fun _ h ↦ h) hp]
      exact hx

private theorem headSet_half {i : ZFSet.{u}} (hi : i ∈ ZFSet.omega) :
    coinMeasure.real (headSet i) = 1 / 2 := by
  have he : headSet i = {x : ZFSet.{u} → Bool | (fun _ : Fin 1 ↦ x i) = fun _ ↦ true} := by
    ext x
    exact ⟨fun h ↦ funext fun _ ↦ h.2, fun h ↦ ⟨hi, congrFun h 0⟩⟩
  rw [he, measureReal_def, coinMeasure_word (a := fun _ : Fin 1 ↦ i)
    (fun _ _ _ ↦ Subsingleton.elim _ _)]
  norm_num

private theorem headSet_quarter {i j : ZFSet.{u}} (hi : i ∈ ZFSet.omega)
    (hj : j ∈ ZFSet.omega) (hne : i ≠ j) :
    coinMeasure.real (headSet i ∩ headSet j) = 1 / 4 := by
  let a : Fin 2 → ZFSet.{u} := fun k ↦ if k = 0 then i else j
  have ha : Function.Injective a := by
    intro k l
    fin_cases k <;> fin_cases l <;> simp [a, hne, hne.symm]
  have he : headSet i ∩ headSet j =
      {x : ZFSet.{u} → Bool | (fun k : Fin 2 ↦ x (a k)) = fun _ ↦ true} := by
    ext x
    constructor
    · rintro ⟨⟨-, h⟩, ⟨-, h'⟩⟩
      funext k
      simp only [a]
      split <;> assumption
    · intro h
      exact ⟨⟨hi, congrFun h 0⟩, ⟨hj, congrFun h 1⟩⟩
  rw [he, measureReal_def, coinMeasure_word ha]
  norm_num

/-- The coins of the random real are definable and pairwise independent. -/
theorem oneRandom_coins (M : CTM.{u}) : Nonempty (Coins (oneRandom M)) :=
  ⟨headSet, measurableSet_heads, isEvent_heads M, fun _ ↦ headSet_half,
    fun _ hi _ ↦ headSet_quarter hi⟩

variable {M : CTM.{u}}

private theorem code_of_finite {A : ZFSet.{u}} (hA : A ∈ M.carrier) {s : Set ZFSet.{u}}
    (hs : s.Finite) (hsub : ∀ i ∈ s, i ∈ A) :
    ∃ z ∈ nsvFinSubsetsIn M.carrier A, ∀ i, i ∈ z ↔ i ∈ s := by
  obtain ⟨z, hz, he⟩ := PartitionForcing.finite_mem (V := M.carrier) hs
    (fun i hi ↦ trans hA (hsub i hi))
  have h : {i | i ∈ z} = s := Set.ext he
  have hf : {i | i ∈ z}.Finite := h.symm ▸ hs
  obtain ⟨n, hn⟩ := hf.exists_encard_eq_coe
  have hI : HasInjectionIn M.carrier z (zfNat n) := by
    rw [hasInjectionIn_iff_size hz (trans omega_mem (zfNat_mem_omega n))
      (size_zfNat n ▸ ENat.natCast_ne_top n), size_zfNat]
    exact hn.le
  exact ⟨z, (mem_nsvFinSubsetsIn hA).mpr ⟨hz, fun i hi ↦ hsub _ ((he i).mp hi),
    isFiniteIn_of_hasInjectionIn_zfNat hz hI⟩, he⟩

private noncomputable def wordSpace (M : CTM.{u}) : ZFSet.{u} :=
  nsvFinSubsetsIn M.carrier (ZFSet.prod ZFSet.omega ZFSet.omega)

private theorem wordSpace_mem (M : CTM.{u}) : wordSpace M ∈ M.carrier :=
  nsvFinSubsetsIn_mem (prod_mem omega_mem omega_mem)

private theorem bit_mem (b : Bool) : Covering.bit.{u} b ∈ ZFSet.omega := zfNat_mem_omega _

private theorem bit_inj : Function.Injective Covering.bit.{u} := by
  intro b b' h
  have he := zfNat_injective h
  cases b <;> cases b' <;> simp_all

private def req (b : Bool) (w i : ZFSet.{u}) : Prop :=
  i ∈ ZFSet.omega ∧ ZFSet.pair i (Covering.bit b) ∈ w

private def cylinder (M : CTM.{u}) (w : ZFSet.{u}) : Set (ZFSet.{u} → Bool) :=
  (pull M (fun i ↦ (headSet i)ᶜ) (req true) w)ᶜ ∩ (pull M headSet (req false) w)ᶜ

private theorem isEvent_cylinder (M : CTM.{u}) : IsEvent (oneRandom M) (cylinder M) := by
  have hd (b : Bool) : Definable2 M.carrier (req b) := by
    have h := trans (omega_mem (M := M.carrier)) (bit_mem b)
    unfold req
    zfdef
  have h := isEvent_heads M
  exact (h.compl.pull (hd true)).compl.inter (h.pull (hd false)).compl

private theorem measurableSet_cylinder (M : CTM.{u}) (w : ZFSet.{u}) :
    MeasurableSet (cylinder M w) :=
  (measurableSet_pull (fun i ↦ (measurableSet_heads i).compl) w).compl.inter
    (measurableSet_pull measurableSet_heads w).compl

private theorem mem_cylinder {w : ZFSet.{u}} {r : ZFSet.{u} → Bool} :
    r ∈ cylinder M w ↔ ∀ i ∈ ZFSet.omega.{u}, ∀ b : Bool, ZFSet.pair i (Covering.bit b) ∈ w → r i =
    b := by
  constructor
  · intro h i hi b hb
    have hiM : i ∈ M.carrier := trans omega_mem hi
    cases b with
    | false =>
      by_contra! hne
      exact h.2 ⟨i, hiM, ⟨hi, hb⟩, hi, by simpa using hne⟩
    | true =>
      by_contra hne
      exact h.1 ⟨i, hiM, ⟨hi, hb⟩, fun h ↦ hne h.2⟩
  · intro h
    refine ⟨?_, ?_⟩
    · rintro ⟨i, _, ⟨hi, hb⟩, hn⟩
      exact hn ⟨hi, h i hi true hb⟩
    · rintro ⟨i, _, ⟨hi, hb⟩, _, he⟩
      exact Bool.false_ne_true ((h i hi false hb).symm.trans he)

private theorem word_code (M : CTM.{u}) {n : ℕ} {a : Fin n → ZFSet.{u}}
    (h : ∀ i, a i ∈ ZFSet.omega) (v : Fin n → Bool) :
    ∃ w ∈ wordSpace M, cylinder M w = {r | (fun i ↦ r (a i)) = v} := by
  let t (i : Fin n) := ZFSet.pair (a i) (Covering.bit (v i))
  obtain ⟨w, hw, he⟩ := code_of_finite (M := M) (prod_mem omega_mem omega_mem)
    (Set.finite_range t) (by
      rintro _ ⟨i, rfl⟩
      exact ZFSet.pair_mem_prod.mpr ⟨h i, bit_mem _⟩)
  refine ⟨w, hw, ?_⟩
  ext r
  rw [mem_cylinder]
  constructor
  · exact fun hr ↦ funext fun i ↦ hr _ (h i) _ ((he _).mpr ⟨i, rfl⟩)
  · intro hr j hj b hb
    obtain ⟨i, hi⟩ := (he _).mp hb
    obtain ⟨rfl, h'⟩ := ZFSet.pair_inj.mp hi
    obtain rfl := bit_inj h'
    exact congrFun hr i

private def clopenFamily (M : CTM.{u}) : ZFSet.{u} → Set (ZFSet.{u} → Bool) :=
  pull M (cylinder M) fun T w ↦ w ∈ T

private theorem level_code (M : CTM.{u}) {n : ℕ} {a : Fin n → ZFSet.{u}}
    (h : ∀ i, a i ∈ ZFSet.omega) (S : Finset (Fin n → Bool)) :
    ∃ T ∈ nsvFinSubsetsIn M.carrier (wordSpace M),
      clopenFamily M T = {r | (fun i ↦ r (a i)) ∈ S} := by
  choose w hw hw' using word_code M h
  obtain ⟨T, hT, he⟩ := code_of_finite (wordSpace_mem M) (S.finite_toSet.image w)
    (by rintro _ ⟨v, -, rfl⟩; exact hw v)
  refine ⟨T, hT, ?_⟩
  ext r
  constructor
  · rintro ⟨i, _, hi, hr⟩
    obtain ⟨v, hv, rfl⟩ := (he _).mp hi
    rw [hw'] at hr
    change (fun i ↦ r (a i)) ∈ S
    exact (show (fun i ↦ r (a i)) = v from hr).symm ▸ hv
  · intro hr
    let v (i : Fin n) := r (a i)
    exact ⟨w v, trans (wordSpace_mem M) (hw v), (he _).mpr ⟨v, hr, rfl⟩, by rw [hw']; exact rfl⟩

private theorem level_approx {e T : ZFSet.{u}} (hT : rndIsTree T) {ε : ℝ} (hε : 0 < ε) :
    ∃ n : ℕ, coinMeasure.real (randomSet (ZFSet.pair e T) ∆
      {x | (fun i : Fin n ↦ x (place e i)) ∈ rndLevelSet T n}) < ε := by
  let L (n : ℕ) := {x : ZFSet.{u} → Bool | (fun i : Fin n ↦ x (place e i)) ∈ rndLevelSet T n}
  have hm (n : ℕ) : MeasurableSet (L n) := measurableSet_level _ _ _
  have ha : Antitone L := fun m n hmn x hx ↦ mem_rndLevelSet.mpr
    (hT.word_mem (y := fun i ↦ x (place e i)) hmn (mem_rndLevelSet.mp hx))
  have h := tendsto_measure_iInter_atTop (μ := coinMeasure.{u})
    (fun n ↦ (hm n).nullMeasurableSet) ha ⟨0, measure_ne_top _ _⟩
  have ht := (ENNReal.tendsto_toReal (measure_ne_top _ _)).comp h
  have h' : Tendsto (fun n ↦ coinMeasure.real (L n)) atTop
      (𝓝 (coinMeasure.real (⋂ n, L n))) := ht
  obtain ⟨n, hn⟩ := (h'.eventually (gt_mem_nhds (lt_add_of_pos_right _ hε))).exists
  have he : randomSet (ZFSet.pair e T) = ⋂ n, L n := (randomSet_pair _ _).trans (branches_eq _ _)
  refine ⟨n, ?_⟩
  rw [he, symmDiff_of_le (Set.iInter_subset L n), measureReal_sdiff (Set.iInter_subset L n)
    (MeasurableSet.iInter hm)]
  exact sub_lt_iff_lt_add'.mpr hn

/-- The clopen events are a countable definable family dense in measure. -/
theorem oneRandom_dense (M : CTM.{u}) : Nonempty (DenseEvents (oneRandom M)) := by
  have hW := wordSpace_mem M
  have hw : IsCountableIn M.carrier (wordSpace M) :=
    isCountableIn_nsvFinSubsetsIn (prod_mem omega_mem omega_mem) hasInjectionIn_omega_prod_omega
  refine ⟨nsvFinSubsetsIn M.carrier (wordSpace M), nsvFinSubsetsIn_mem hW,
    isCountableIn_nsvFinSubsetsIn hW hw, clopenFamily M,
    measurableSet_pull (M := M) (R := fun T w ↦ w ∈ T) (measurableSet_cylinder M),
    (isEvent_cylinder M).pull (R := fun T w ↦ w ∈ T) (by zfdef), ?_, ?_⟩
  · obtain ⟨T, hT, he⟩ := level_code M (n := 0) (a := fun _ ↦ ∅) (fun _ ↦ ZFSet.omega_zero) ∅
    exact ⟨T, hT, by rw [he]; simp; rfl⟩
  · intro p hp ε hε
    obtain ⟨e, -, T, -, rfl, hi, -, hT, -⟩ :=
      (mem_randomPoset_P (M := M.carrier) omega_mem (fun _ h ↦ h)).mp hp
    obtain ⟨n, hn⟩ := level_approx (e := e) hT.1 hε
    obtain ⟨C, hC, he⟩ := level_code M (a := fun i : Fin n ↦ place e i)
      (fun i ↦ apply_mem_codomain hi.1 (zfNat_mem_omega i)) (rndLevelSet T n)
    refine ⟨C, hC, ?_⟩
    rw [he]
    exact hn

end TopologyByExample.Forcing.CaptureSmall
