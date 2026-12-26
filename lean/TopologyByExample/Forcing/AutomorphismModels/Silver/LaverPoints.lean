/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Assembly
import TopologyByExample.Forcing.StemForcing.Laver.OneStep
import TopologyByExample.Forcing.MeasuredModel.SetsOfNumbers
import TopologyByExample.Forcing.MeasuredQSet.Tests
import TopologyByExample.Forcing.PointKept.System
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.RandomGuess.CodeGeneric
import TopologyByExample.Forcing.RandomGuess.MergeTests
import TopologyByExample.Forcing.MeasuredModel.Transfer
import TopologyByExample.Forcing.RandomGuess.Submodel

/-!
# Laver forcing preserves random points over submodels

Laver forcing has the one-step property for the systems of tests with values, given by a point and a
sequence of sets of natural numbers. If the sets are all equal to `ℕ`, then only the lists of
strings matter. By a translation of the tests we obtain the one-step property for the systems of
tests of the point in which every sequence of relations is caught. The parameter does not depend on
the point.

* `exists_oneStep_laver`: the one-step property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomPoint

open TransitiveModel PartitionTight PPointLimit RandomGuess Encodable MeasuredModel RandomKept
open MeasuredQSet (valueTests Small Bad exists_mergesR)

variable {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V] {y : ℕ → Bool}
  {θ N O J z d : ZFSet.{u}}

/-! ### Lists of parameters -/

/-- The set which codes a list of sets. -/
private noncomputable def pack : List ZFSet.{u} → ZFSet.{u}
  | [] => ∅
  | x :: xs => ZFSet.pair x (pack xs)

private theorem pack_mem {xs : List ZFSet.{u}} (h : ∀ x ∈ xs, x ∈ V) : pack xs ∈ V := by
  induction xs with
  | nil => exact empty_mem V
  | cons x xs ih => exact pair_mem (h x (.head _)) (ih fun y hy ↦ h y (.tail _ hy))

private theorem mem_of_pack (hm : Model V θ N) {xs : List ZFSet.{u}} (h : pack xs ∈ N) :
    ∀ x ∈ xs, x ∈ N := by
  induction xs with
  | nil => exact fun x hx ↦ (List.not_mem_nil hx).elim
  | cons y ys ih =>
    obtain ⟨h1, h2⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · exact h1
    · exact ih h2 x hx

/-! ### Systems of tests without other conditions -/

/-- The tests with values for a point, without any condition on the values. -/
private noncomputable def plainValues (y : ℕ → Bool) : TestSystem.{u} where
  A := natSet {n | ∃ t : Test, encode t = n}
  W := ∅
  bad := natSet {n | ∃ t : Test, encode t = n ∧ Bad y (fun _ ↦ Set.univ) t}
  B := ∅
  U := ∅
  hit := ∅
  X := ∅
  K := ∅

/-- The lists of strings for a point. -/
private noncomputable def plainLists (y : ℕ → Bool) : TestSystem.{u} where
  A := natSet {a | ∃ l : List Str, encode l = a}
  W := ∅
  bad := natSet {a | ∃ s ∈ listSet a, s = seg y s.length}
  B := ∅
  U := ∅
  hit := ∅
  X := ∅
  K := ∅

/-- The pairs of a number `m` and a list of weight at most `2⁻ᵐ`. -/
private noncomputable def light : ZFSet.{u} :=
  ZFSet.pairSep (fun n a ↦ ∃ (m b : ℕ), n = zfNat m ∧ a = zfNat b ∧
    (∃ l : List Str, encode l = b) ∧ weight (listSet b) ≤ 2⁻¹ ^ m) ZFSet.omega ZFSet.omega

private theorem mem_light {m a : ℕ} : ZFSet.pair (zfNat.{u} m) (zfNat a) ∈ light ↔
    (∃ l : List Str, encode l = a) ∧ weight (listSet a) ≤ 2⁻¹ ^ m :=
  mem_testsW (V := Set.univ) (y := fun _ ↦ false) (S := Set.univ) (d := ∅)

private theorem exists_of_mem_light {n a : ZFSet.{u}} (h : ZFSet.pair n a ∈ light) :
    ∃ (m : ℕ) (l : List Str), n = zfNat m ∧ a = zfNat (encode l) ∧
      weight (listSet (encode l)) ≤ 2⁻¹ ^ m := by
  obtain ⟨-, -, m, _, rfl, rfl, ⟨l, rfl⟩, h⟩ := pair_mem_pairSep.mp h
  exact ⟨m, l, rfl, rfl, h⟩

private theorem exists_test {a : ZFSet.{u}} (h : a ∈ (plainValues y).A) :
    ∃ t : Test, a = zfNat (encode t) := by
  change a ∈ natSet _ at h
  obtain ⟨-, _, ⟨t, rfl⟩, rfl⟩ := ZFSet.mem_sep.mp h
  exact ⟨t, rfl⟩

private theorem exists_list {a : ZFSet.{u}} (h : a ∈ (plainLists y).A) :
    ∃ l : List Str, a = zfNat (encode l) := by
  change a ∈ natSet _ at h
  obtain ⟨-, _, ⟨t, rfl⟩, rfl⟩ := ZFSet.mem_sep.mp h
  exact ⟨t, rfl⟩

private theorem mem_valuesBad {t : Test} : zfNat.{u} (encode t) ∈ (plainValues y).bad ↔
    ∃ s ∈ t.1, s = seg y s.length := by
  refine zfNat_mem_natSet.trans ⟨?_, fun h ↦ ⟨t, rfl, .inl h⟩⟩
  rintro ⟨t', h, hb⟩
  obtain rfl := encode_injective h
  rcases hb with hb | ⟨q, s, v, -, -, h⟩
  · exact hb
  · exact (h trivial).elim

private theorem mem_listsBad {l : List Str} : zfNat.{u} (encode l) ∈ (plainLists y).bad ↔
    ∃ s ∈ l, s = seg y s.length := by
  refine zfNat_mem_natSet.trans ?_
  rw [Set.mem_ofPred_eq, listSet_encode]
  rfl

/-- Each list gives a test. -/
private noncomputable def toTest : ZFSet.{u} :=
  triples fun _ a b ↦ ∃ l : List Str, encode l = a ∧ encode ((l, []) : Test) = b

/-- Each test contains a list. -/
private noncomputable def toList : ZFSet.{u} :=
  triples fun _ a b ↦ ∃ t : Test, encode t = a ∧ encode t.1 = b

private theorem mem_toTest {n a b : ZFSet.{u}}
    (h : ZFSet.pair (ZFSet.pair n a) b ∈ toTest) : ∃ l : List Str, a = zfNat (encode l) ∧
      b = zfNat (encode ((l, []) : Test)) := by
  obtain ⟨m, a', b', h, l, rfl, rfl⟩ := mem_triples.mp h
  obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp h
  exact ⟨l, (ZFSet.pair_inj.mp h1).2, rfl⟩

private theorem mem_toList {n a b : ZFSet.{u}}
    (h : ZFSet.pair (ZFSet.pair n a) b ∈ toList) : ∃ t : Test, a = zfNat (encode t) ∧
      b = zfNat (encode t.1) := by
  obtain ⟨m, a', b', h, t, rfl, rfl⟩ := mem_triples.mp h
  obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp h
  exact ⟨t, (ZFSet.pair_inj.mp h1).2, rfl⟩

private theorem translates_toTest : Translates (plainLists.{u} y) {light} (plainValues y)
    MeasuredQSet.rates toTest where
  total m a ha := by
    obtain ⟨l, rfl⟩ := exists_list ha
    exact ⟨_, zfNat_mem_natSet.mpr ⟨(l, []), rfl⟩, triple_mem.mpr ⟨l, rfl, rfl⟩⟩
  unique {x b c} hb hc := by
    obtain ⟨m, a, b, h1, l, rfl, rfl⟩ := mem_triples.mp hb
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨l', h2, rfl⟩ := mem_toTest hc
    rw [encode_injective (zfNat_injective h2)]
  rate ρ hρ := by
    obtain rfl := ZFSet.mem_singleton.mp hρ
    refine ⟨_, MeasuredQSet.mem_rates.mpr ⟨0, rfl⟩, fun m a b ha hb ↦ ?_⟩
    obtain ⟨l, rfl, rfl⟩ := mem_toTest hb
    refine MeasuredQSet.mem_rate.mpr ⟨?_, by simp, fun q _ w ↦ by simp [fib]⟩
    have := (mem_light.mp ha).2
    rwa [listSet_encode] at this
  bad ρ _ m a b _ hb := by
    obtain ⟨l, rfl, rfl⟩ := mem_toTest hb
    exact mem_listsBad.trans (mem_valuesBad (t := (l, []))).symm

private theorem translates_toList : Translates (plainValues.{u} y) MeasuredQSet.rates
    (plainLists y) {light} toList where
  total m a ha := by
    obtain ⟨t, rfl⟩ := exists_test ha
    exact ⟨_, zfNat_mem_natSet.mpr ⟨t.1, rfl⟩, triple_mem.mpr ⟨t, rfl, rfl⟩⟩
  unique {x b c} hb hc := by
    obtain ⟨m, a, b, h1, t, rfl, rfl⟩ := mem_triples.mp hb
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨t', h2, rfl⟩ := mem_toList hc
    rw [encode_injective (zfNat_injective h2)]
  rate ρ hρ := by
    obtain ⟨e, rfl⟩ := MeasuredQSet.mem_rates.mp hρ
    refine ⟨_, ZFSet.mem_singleton.mpr rfl, fun m a b ha hb ↦ ?_⟩
    obtain ⟨t, rfl, rfl⟩ := mem_toList hb
    refine mem_light.mpr ⟨⟨_, rfl⟩, ?_⟩
    rw [listSet_encode]
    exact (MeasuredQSet.mem_rate.mp ha).weight
  bad ρ _ m a b _ hb := by
    obtain ⟨t, rfl, rfl⟩ := mem_toList hb
    exact mem_valuesBad.trans mem_listsBad.symm

/-! ### Laver forcing and tests with values -/

private theorem ar_initial (hy : {i | y i = true} ∈ reals V) :
    Ar (reals V) fun s : Str ↦ s = seg y s.length := by
  have hA := arithClosed_reals (V := V)
  have hy' := ar_mem hy
  have h : Ar (reals V) fun p : ℕ × ℕ ↦ (fun _ : ℕ ↦ y) p.1 p.2 = true :=
    hy'.comp hA (f := Prod.snd) .snd
  exact (RandomGuess.ar_seg hA (z := fun _ ↦ y) h).comp hA (f := fun s : Str ↦ (0, s))
    (.pair (.const _) .id)

private theorem isIn_valueTests (hy : {i | y i = true} ∈ reals V) (hd : d ∈ V) :
    (valueTests V y (fun _ ↦ Set.univ) d).IsIn V := by
  have hA := arithClosed_reals (V := V)
  have h0 := empty_mem V
  obtain ⟨P, hP, hPi⟩ : ∃ P : Str → Prop, Ar (reals V) P ∧ ∀ s, s = seg y s.length ↔ P s :=
    ⟨_, ar_initial hy, fun _ ↦ Iff.rfl⟩
  refine ⟨PointKept.natSet_mem (by simp only [Set.mem_ofPred_eq]; arith hA), TransitiveModel.trans
    (MeasuredQSet.rates_mem V) (MeasuredQSet.mem_rates.mpr ⟨0, rfl⟩),
    PointKept.natSet_mem ?_, h0, h0, h0, aleph1In_mem, hd⟩
  have : Ar (reals V) fun n : ℕ ↦ ∃ t : Test, encode t = n ∧ ∃ s : Str, s ∈ t.1 ∧ P s := by
    arith hA [hP]
  refine this.of_iff fun n ↦ exists_congr fun t ↦ and_congr_right fun _ ↦ ?_
  simp only [Bad, ← hPi, Set.mem_univ, not_true, and_false, exists_false, or_false]

private theorem oneStepR_plainValues (hy : {i | y i = true} ∈ reals M.carrier)
    (hJ : ∀ d, RandomGuess.MergesR (valueTests M.carrier y (fun _ ↦ Set.univ) d)
      MeasuredQSet.rates O J)
    (hz : ∀ θ N, Model M.carrier θ N → z ∈ N → primSet ∈ N ∧ O ∈ N ∧ J ∈ N ∧
      aleph1In M.carrier ∈ N ∧ MeasuredQSet.rate 0 ∈ N) :
    OneStepR M (plainValues y) MeasuredQSet.rates (laverPoset M.carrier) z := by
  intro θ N Y D r g c n hθ hθr hθ1 hpow hNe hP hl hzN hT hR hG hD hY hTab hRt hr hg hI hfree
  have hm : Model M.carrier θ N := ⟨hθ, hθr, hθ1, hNe⟩
  have hA := arithClosed_reals (V := M.carrier)
  obtain ⟨h1, h2, h3, h4, h5⟩ := hz θ N hm hzN
  let d := ZFSet.sep (fun x ↦ x ∈ N) (aleph1In M.carrier)
  have hNM := hNe.1
  have hd : d ∈ M.carrier := sep_mem_of_definable (by zfdef) aleph1In_mem
  obtain ⟨q, hq, hqN, hqG⟩ := oneStepR_laver (z := z) (isIn_valueTests hy hd)
    (pointCode_mem hA (ar_initial hy) (.prim hA ⟨fun _ ↦ .isTrue trivial, .const true⟩)) (hJ d)
    (fun {θ N} hm hz' ↦ let ⟨h1, h2, h3, _⟩ := hz θ N hm hz'; ⟨h1, h2, h3⟩) hθ hθr hθ1 hpow
    hNe hP hl hzN ⟨hT.A, h5, hT.B, hT.U, h4⟩ hR ⟨hG.avoid, fun t _ ht ↦
      (MeasuredQSet.not_single ht).elim, fun x hx ↦ ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨hx, h⟩,
        fun h ↦ (ZFSet.mem_sep.mp h).2⟩⟩ hD hY hTab hRt hr hg
    ⟨hI.func, hI.below, hI.value, hI.rate, hI.decides⟩ hfree
  refine ⟨q, hq, hqN, fun G hGg hqm ↦ ?_⟩
  obtain ⟨h6, h7⟩ := hqG G hGg hqm
  exact ⟨⟨h6.avoid, fun t _ ht ↦ (ZFSet.notMem_empty _ (ht.small 0)).elim,
    fun x hx ↦ (ZFSet.notMem_empty _ hx).elim⟩, h7⟩

/-! ### The one-step property -/

private theorem single_hit {t : ZFSet.{u}} (ht : (tests V y Set.univ d).Single t) (k : ℕ) :
    apply t (zfNat k) ∈ (tests V y Set.univ d).hit := by
  obtain ⟨hbV, hbω⟩ := (mem_powersetIn omega_mem).mp
    (apply_mem_codomain ht.func (zfNat_mem_omega k))
  obtain ⟨B, hB⟩ := exists_natSet hbω
  rw [← hB]
  exact mem_testsHit.mpr ⟨(congrArg (· ∈ V) hB).mpr hbV, Set.subset_univ _⟩

private theorem light_mem (V : Set ZFSet.{u}) [TransitiveModel V] : light.{u} ∈ V := by
  have hA := arithClosed_reals (V := V)
  obtain ⟨A, hA', hAi⟩ : ∃ A : List Str × ℕ → Prop, Ar (reals V) A ∧ ∀ l m,
      weight {s | s ∈ l} ≤ 2⁻¹ ^ m ↔ A (l, m) :=
    ⟨_, MeasuredQSet.ar_weight_le hA, fun _ _ ↦ Iff.rfl⟩
  have h := pairs_mem.{u} (V := V) (Q := fun m b ↦ ∃ l : List Str, encode l = b ∧ A (l, m))
    (by arith hA [hA'])
  refine Eq.mp (congrArg (· ∈ V) (ZFSet.ext fun z ↦ ?_)) h
  constructor
  · intro hz
    obtain ⟨m, _, rfl, l, rfl, h⟩ := mem_pairs.mp hz
    exact mem_light.mpr ⟨⟨l, rfl⟩, by rwa [listSet_encode, hAi]⟩
  · intro hz
    obtain ⟨m, hm, a, ha, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    obtain ⟨m, l, rfl, rfl, h⟩ := exists_of_mem_light hz
    rw [listSet_encode, hAi] at h
    exact pair_mem.mpr ⟨l, rfl, h⟩

private theorem toTest_mem (V : Set ZFSet.{u}) [TransitiveModel V] : toTest.{u} ∈ V := by
  have hA := arithClosed_reals (V := V)
  exact triples_mem (by arith hA)

private theorem toList_mem (V : Set ZFSet.{u}) [TransitiveModel V] : toList.{u} ∈ V := by
  have hA := arithClosed_reals (V := V)
  exact triples_mem (by arith hA)

private theorem testCodes_mem (V : Set ZFSet.{u}) [TransitiveModel V] :
    (plainValues.{u} fun _ ↦ false).A ∈ V := by
  have hA := arithClosed_reals (V := V)
  exact PointKept.natSet_mem (by simp only [Set.mem_ofPred_eq]; arith hA)

/-- The weakest condition of Laver forcing belongs to the submodel. -/
private theorem one_mem_submodel (hm : Model M.carrier θ N) (hQN : Has N (laverPoset M.carrier)) :
    (laverPoset M.carrier).one ∈ N := by
  have hP := hQN.carrier
  have hle := hQN.order
  have hne : ∃ a, a ∈ N := ⟨_, hP⟩
  obtain ⟨F, hF, h⟩ := hm.pick (sep_mem_model hm hP (R := fun F ↦ ∀ p ∈ (laverPoset M.carrier).P,
    ZFSet.pair p F ∈ (laverPoset M.carrier).le) (by bdef hne)) ⟨(laverPoset M.carrier).one,
      ZFSet.mem_sep.mpr ⟨(laverPoset M.carrier).one_mem_P, (laverPoset M.carrier).le_one⟩⟩
  obtain ⟨h1, h2⟩ := ZFSet.mem_sep.mp h
  suffices he : (laverPoset M.carrier).one = F from he ▸ hF
  exact subset_antisymm (laverPoset_le_iff.mp (h2 _ (laverPoset M.carrier).one_mem_P)).2.2
    (laverPoset_le_iff.mp ((laverPoset M.carrier).le_one F h1)).2.2

/-- **The one-step property of Laver forcing** for the systems of tests of the points of the
Cantor space in which every sequence of relations is caught. There is one parameter for all points
and for all larger models with the same `ω₁`. -/
theorem exists_oneStep_laver (V : Set ZFSet.{u}) [TransitiveModel V] : ∃ z₁ ∈ V,
    ∀ (N : CTM.{u}), V ⊆ N.carrier → aleph1In N.carrier = aleph1In V → ∀ (y : ℕ → Bool)
      (d z : ZFSet.{u}), {i | y i = true} ∈ reals N.carrier →
      (∀ θ K, Model N.carrier θ K → z ∈ K → z₁ ∈ K) →
        OneStep N (tests V y Set.univ d) (laverPoset N.carrier) z := by
  obtain ⟨O, hO, J, hJ, hOJ⟩ := exists_mergesR V
  have h0 := empty_mem V
  have hRV := MeasuredQSet.rates_mem V
  have hr0 := TransitiveModel.trans hRV (MeasuredQSet.mem_rates.mpr ⟨0, rfl⟩)
  have hlV := light_mem.{u} V
  let xs : List ZFSet.{u} := [primSet, O, J, aleph1In V, MeasuredQSet.rate 0, toTest, toList, ∅,
    MeasuredQSet.rates, (plainValues fun _ ↦ false).A, {light}, ZFSet.omega]
  have hxs : ∀ x ∈ xs, x ∈ V := by
    simp only [xs, List.mem_cons, List.not_mem_nil, or_false]
    rintro x (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    · exact primSet_mem
    · exact hO
    · exact hJ
    · exact aleph1In_mem
    · exact hr0
    · exact toTest_mem V
    · exact toList_mem V
    · exact h0
    · exact hRV
    · exact testCodes_mem V
    · exact singleton_mem hlV
    · exact omega_mem
  refine ⟨pack xs, pack_mem hxs, fun N hVN h1 y d z hy hz ↦ ?_⟩
  have hp : ∀ θ K, Model N.carrier θ K → z ∈ K → ∀ x ∈ xs, x ∈ K :=
    fun θ K hm hzK ↦ mem_of_pack hm (hz θ K hm hzK)
  have hstep : OneStepR N (plainValues y) MeasuredQSet.rates (laverPoset N.carrier) z :=
    oneStepR_plainValues hy (fun d ↦
      ⟨(hOJ y (fun _ ↦ Set.univ) d).up, (hOJ y (fun _ ↦ Set.univ) d).finite,
        (hOJ y (fun _ ↦ Set.univ) d).cover, (hOJ y (fun _ ↦ Set.univ) d).merge⟩)
      fun θ K hm hzK ↦ by
        have h := hp θ K hm hzK
        exact ⟨h _ (by simp [xs]), h _ (by simp [xs]), h _ (by simp [xs]),
          h1 ▸ h _ (by simp [xs]), h _ (by simp [xs])⟩
  have hstep' : OneStepR N (plainLists y) {light} (laverPoset N.carrier) z :=
    hstep.translate laverPoset_isProper translates_toTest translates_toList ⟨rfl, rfl⟩
      ⟨rfl, rfl⟩ fun θ K hm hzK ↦ by
        have h := hp θ K hm hzK
        have h0 : ∅ ∈ K := h _ (by simp [xs])
        exact ⟨hzK, h _ (by simp [xs]), h _ (by simp [xs]),
          ⟨h (plainValues fun _ ↦ false).A (by simp [xs]), h0, h0, h0, h0⟩, h _ (by simp [xs])⟩
  intro θ K D r g c n hθ hθr hθ1 hpow hKe hP hl hzK hT hG hD hTab hr hg hI hfree
  have hm : Model N.carrier θ K := ⟨hθ, hθr, hθ1, hKe⟩
  have h := hp θ K hm hzK
  have h0K : ∅ ∈ K := h _ (by simp [xs])
  have hω : ZFSet.omega.{u} ∈ K := h _ (by simp [xs])
  have hne : ∃ a, a ∈ K := ⟨_, h0K⟩
  have hgr : grid ∈ K := ProperIteration.prod_mem_submodel hm hω hω
  have hgA := ProperIteration.prod_mem_submodel hm hgr hT.A
  have hTA := hT.A
  have hTW := hT.W
  let Y := ZFSet.sep (fun w ↦ ∃ e ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∃ x ∈ grid,
    ∃ a ∈ (tests V y Set.univ d).A, x = ZFSet.pair e m ∧ w = ZFSet.pair x a ∧
      ZFSet.pair m a ∈ (tests V y Set.univ d).W) (ZFSet.prod grid (tests V y Set.univ d).A)
  have hY : Y ∈ K := sep_mem_model hm hgA (by bdef hne)
  have hTab' : Table (laverPoset N.carrier) grid (plainLists y).A Y D := by
    refine ⟨hTab.sub, hTab.down, hTab.unique, fun {p x a} hp ↦ ?_, fun p hp x hx ↦ ?_⟩
    · obtain ⟨-, h2⟩ := ZFSet.pair_mem_prod.mp (hTab.sub hp)
      obtain ⟨hx, ha⟩ := ZFSet.pair_mem_prod.mp h2
      obtain ⟨e, he, m, hm', rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm'
      exact ZFSet.mem_sep.mpr ⟨h2, _, he, _, hm', _, hx, _, ha, rfl, rfl, hTab.small hp⟩
    · obtain ⟨e, he, m, hm', rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm'
      exact hTab.dense p hp e m
  have hR : Rated {light} Y := by
    refine fun e _ ↦ ⟨_, ZFSet.mem_singleton.mpr rfl, fun m a ha ↦ ?_⟩
    obtain ⟨-, e', -, m', -, x, -, a', -, rfl, h2, h3⟩ := ZFSet.mem_sep.mp ha
    obtain ⟨h4, rfl⟩ := ZFSet.pair_inj.mp h2
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp h4
    exact h3
  have havoid : ∀ ρ ∈ ({light} : ZFSet.{u}), ∀ g ∈ K, ZFSet.IsFunc grid (plainLists y).A g →
      (∀ i m : ℕ, ZFSet.pair (zfNat m) (apply g (ZFSet.pair (zfNat i) (zfNat m))) ∈ ρ) →
        ∃ k : ℕ, ∀ i ≥ k, (plainLists y).Free g i i := by
    intro ρ hρ g hg hgf hgρ
    obtain rfl := ZFSet.mem_singleton.mp hρ
    exact hG.avoid g hg ⟨hgf, hgρ⟩
  obtain ⟨q, hq, hqN, hqG⟩ := hstep' hθ hθr hθ1 hpow hKe hP hl hzK ⟨hT.A, h0K, h0K, h0K, h0K⟩
    (h _ (by simp [xs])) ⟨havoid, fun t _ ht ↦
      (ZFSet.notMem_empty _ (ht.small 0)).elim, fun x hx ↦ (ZFSet.notMem_empty _ hx).elim⟩ hD hY
    hTab' hR hr hg ⟨hI.func, hI.below, hI.double.func, fun e ↦ ⟨_, ZFSet.mem_singleton.mpr rfl,
      fun m ↦ hI.double.small e m⟩, hI.decides⟩ hfree
  refine ⟨q, hq, hqN, fun G hGg hqm ↦ ?_⟩
  obtain ⟨h6, h7⟩ := hqG G hGg hqm
  refine ⟨⟨fun g hg hd ↦ h6.avoid _ (ZFSet.mem_singleton.mpr rfl) g hg hd.func
    hd.small, fun t _ ht k ↦ ⟨k, le_rfl, single_hit ht k⟩, fun x hx ↦ ?_⟩, h7⟩
  have hQ : Has K (laverPoset N.carrier) := ⟨hP, hl⟩
  have ho := one_mem_submodel hm hQ
  rw [← hG.trace x hx]
  constructor
  · intro hxN
    obtain ⟨τ, hτ, hn, rfl⟩ := (mem_genericSubmodel_iff _ hGg.one_mem).mp hxN
    exact genericSubmodel_val_mem_ground N _ hm.mem hm.regular hm.omega hpow hm.elem hP hl ho
      hT.X hτ hn hqN hGg hqm hx
  · exact fun hxN ↦ (mem_genericSubmodel_iff _ hGg.one_mem).mpr
      ⟨_, hm.check_mem ho hxN, isName_check (laverPoset N.carrier).one_mem_P _,
        val_check hGg.one_mem x⟩

end TopologyByExample.Forcing.RandomPoint
