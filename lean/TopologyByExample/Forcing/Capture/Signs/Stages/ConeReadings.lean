/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.ForcingModel
public import TopologyByExample.Forcing.Boolean.Elementary.Relations
public import TopologyByExample.Forcing.Capture.Signs.Letters.BasisMove
public import TopologyByExample.Forcing.Capture.Signs.Letters.ExamLimit
public import TopologyByExample.Forcing.Capture.Signs.Stages.ModelArithmetic
public import TopologyByExample.Forcing.Capture.Signs.Models.ExpandedCodes
import TopologyByExample.Forcing.Examples.CohenGaps
import TopologyByExample.Forcing.Iteration.Listing

/-!
# Readings of names inside an elementary submodel

A ground test reads a coded assertion about a positive cone if both agree on
some condition of every generic filter. This is a bounded statement about the
test and the code: a condition witnessing one of them has a smaller condition
witnessing the other. So if the codes of an exam and of its variables belong to
an elementary submodel then the reading of the exam, the reading of the
variables and a common ground basis can all be chosen in the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel Elementary CaptureEvents CaptureTraces CaptureFrame CaptureSmall
open CaptureSmall.Germ CaptureSmall.Language Filter
open Capture.Trace (Stored row)

variable {M : CTM.{u}} {X n S T A E F I L e θ N : ZFSet.{u}}

/-- On the parameters in `I`, each condition for the test extends to one for the code, and
conversely. -/
def Matches (P I S E e : ZFSet.{u}) : Prop := ∀ w ∈ I, ∀ y ∈ S,
  (∀ p ∈ P, ZFSet.pair p (ZFSet.pair w y) ∈ E →
    ∃ r ∈ P, r ⊆ p ∧ ∀ z ∈ r, ZFSet.pair (ZFSet.pair w z) y ∈ e) ∧
  ∀ p ∈ P, (∀ z ∈ p, ZFSet.pair (ZFSet.pair w z) y ∈ e) →
    ∃ q ∈ P, q ⊆ p ∧ ZFSet.pair q (ZFSet.pair w y) ∈ E

variable (C : PositiveCone M.carrier X n) (h : Base M.carrier X S) (hs : Sections M.carrier X)

include C h hs in
/-- A numerical column of a test of configurations is a test of tuples. -/
private theorem column_test (he : e ∈ tests M.carrier X S) {w y : ZFSet.{u}} (hw : w ∈ S)
    (hy : y ∈ S) : CaptureTraces.Test M.carrier X n fun z ↦ row e (ZFSet.pair w z) y := by
  have hp : Capture.Trace.Unary S (tests M.carrier X S) fun z ↦ row e (ZFSet.pair w z) y :=
    Capture.Trace.Read.pred (h.algebra hs) he (.pair (.pair (.const hw) (.var 0)) (.const hy))
  exact (h.read_tuples C.arity hp.test).of_iff fun _ hz ↦
    ZFSet.mem_sep.trans (and_iff_right (h.tuples_sub C.arity hz))

include h hs in
/-- The bounded statement expresses that the test reads the code at every generic. -/
theorem matches_iff (hI : I ⊆ S) (hE : Code C.poset S E) (he : e ∈ tests M.carrier X S) :
    Matches C.poset.P I S E e ↔ ∀ w ∈ I, ∀ y ∈ S, ∀ x : C.poset.Generics,
      ∀ᶠ z in C.filter x.property, row e (ZFSet.pair w z) y ↔
        Happens E x.val (ZFSet.pair w y) := by
  have heM := h.test_mem he
  have hEM := hE.mem
  constructor
  · intro hh w hw y hy x
    obtain ⟨h₁, h₂⟩ := hh w hw y hy
    have hwM := trans h.mem_S (hI hw)
    have hyM := trans h.mem_S hy
    have ha : Happens E x.val (ZFSet.pair w y) ↔
        ∀ᶠ z in C.filter x.property, row e (ZFSet.pair w z) y := by
      constructor
      · rintro ⟨p, hp, ha⟩
        obtain ⟨u, hu, hh, -⟩ := x.property.meets_definable_denseBelow hp
          (Q := fun q ↦ ∀ z ∈ q, ZFSet.pair (ZFSet.pair w z) y ∈ e) (by zfdef) fun q hq hle ↦ by
            obtain ⟨r, hr, hs, hh⟩ := h₁ q hq (hE.down hle ha)
            exact ⟨r, hr, (C.le_iff hr hq).mpr hs, hh⟩
        exact ⟨u, hu, hh⟩
      rintro ⟨p, hp, ha⟩
      obtain ⟨u, hu, hh, -⟩ := x.property.meets_definable_denseBelow hp
        (Q := fun q ↦ ZFSet.pair q (ZFSet.pair w y) ∈ E) (by zfdef) fun q hq hle ↦ by
          obtain ⟨r, hr, hs, hh⟩ := h₂ q hq fun z hz ↦ ha z (C.sets.subset hle hz)
          exact ⟨r, hr, (C.le_iff hr hq).mpr hs, hh⟩
      exact ⟨u, hu, hh⟩
    by_cases hv : Happens E x.val (ZFSet.pair w y)
    · exact (ha.mp hv).mono fun _ h ↦ iff_of_true h hv
    exact ((C.eventually_not x.property 
      (column_test C h hs he (hI hw) hy)).mpr (mt ha.mpr hv)).mono
      fun _ h ↦ iff_of_false h hv
  intro hh w hw y hy
  refine ⟨fun p hp ha ↦ ?_, fun p hp ha ↦ ?_⟩ <;>
    obtain ⟨G, hg, hpG⟩ := exists_generic M C.poset hp <;>
    have hv := hh w hw y hy ⟨G, hg⟩
  · obtain ⟨u, hu, hv⟩ := hv.mono fun _ h ↦ h.mpr ⟨p, hpG, ha⟩
    obtain ⟨r, hr, h₁, h₂⟩ := hg.directed hpG hu
    exact ⟨r, hg.subset hr, C.sets.subset h₁, fun z hz ↦ hv z (C.sets.subset h₂ hz)⟩
  have hv' : ∀ᶠ z in C.filter hg, row e (ZFSet.pair w z) y := ⟨p, hpG, ha⟩
  obtain ⟨q, hq, hq'⟩ := (hv'.and hv).exists.elim fun _ h ↦ h.2.mp h.1
  obtain ⟨r, hr, h₁, h₂⟩ := hg.directed hpG hq
  exact ⟨r, hg.subset hr, C.sets.subset h₁, hE.down h₂ hq'⟩

/-- If a code in the submodel has a reading in a set of the submodel, it has one that
belongs to the submodel. -/
theorem exists_matches (hk : ForcingModel C.poset θ N) (hI : I ∈ N) (hS : S ∈ N) (hE : E ∈ N)
    (hL : L ∈ N) (hh : ∃ e ∈ L, Matches C.poset.P I S E e) :
    ∃ e ∈ N, e ∈ L ∧ Matches C.poset.P I S E e := by
  have hP := hk.points
  have hk := hk.toElemModel
  unfold Matches at *
  generalize C.poset.P = P at *
  elem_witness [rnd_pureDelta0_pairPairMem, pair_pair_mem]
  obtain ⟨e, he, hh⟩ := hh
  exact ⟨e, hk.down (hk.member hL) he, he, hh⟩

/-- The set of arrays of configurations belongs to the submodel. -/
theorem _root_.TopologyByExample.Forcing.CaptureSmall.Germ.arraysOn_model {V : Set ZFSet.{u}}
    [TransitiveModel V] {B : ZFSet.{u}} (hk : ElemModel V θ N) (hS : S ∈ N) (hB : B ∈ N) :
    arraysOn S B S ∈ N := by
  have hD := hk.prod_mem hS hS
  unfold arraysOn
  generalize ZFSet.prod S S = D at hD
  change ZFSet.sep (fun f ↦ ZFSet.IsFunc D S f) B ∈ N
  elem_sep_mem

variable (hf : FreshSections M.carrier X) (hc : TraceCCC M.carrier X)
  (ha : Stored M.carrier S (tests M.carrier X S)) (hk : ForcingModel C.poset θ N)
  (hS : S ∈ N) (hB : tests M.carrier X S ∈ N)

include h hs hc hk hS hB in
/-- The exam of a name in the submodel has a reading in the submodel. -/
theorem exists_exam (hF : F ∈ N) (he : Named C.poset S (tests M.carrier X S) F) :
    ∃ e ∈ N, e ∈ tests M.carrier X S ∧ C.ExamReading S F e := by
  have hh {e} (hm : e ∈ tests M.carrier X S) :
      Matches C.poset.P S S F e ↔ C.ExamReading S F e :=
    (matches_iff C h hs (fun _ h ↦ h) he.toCode hm).trans <| forall₂_congr fun t ht ↦
      forall₂_congr fun y hy ↦ forall_congr' fun x ↦ Filter.eventually_congr <|
        .of_forall fun z ↦ iff_congr Iff.rfl
          (ZFSet.mem_sep.trans (and_iff_right (h.domain.pair ht hy))).symm
  obtain ⟨e, he, hr⟩ := C.read_exam h hs hc he
  obtain ⟨e, heN, he, hr⟩ := C.exists_matches hk hS hS hF hB ⟨e, he, (hh he).mpr hr⟩
  exact ⟨e, heN, he, (hh he).mp hr⟩

include h hs hf hc ha hk hS hB in
/-- A joint array of names in the submodel has a reading and a common ground basis in the
submodel. -/
theorem exists_basis (hT : T ∈ N) (hsub : T ⊆ S) (hω : ZFSet.omega ⊆ T) (hA : A ∈ N)
    (hr : ArrayCode C.poset X S T A) :
    ∃ B : C.FixedBasis S T A, B.W ∈ N ∧ B.v ∈ N ∧ B.f ∈ N := by
  obtain ⟨B⟩ := C.fixedBasis h hs hf hc ha (hk.inside hT) hsub hω hr
  have hωN := hk.omega_in
  have hP := hk.points
  have hD := hk.prod_mem hS hωN
  have hDS : ZFSet.prod S ZFSet.omega ⊆ S := fun w hw ↦ by
    obtain ⟨t, ht, i, hi, rfl⟩ := ZFSet.mem_prod.mp hw
    exact h.domain.pair ht (h.domain.nat hi)
  have hval (x : C.poset.Generics) {t} (ht : t ∈ S) (i : ℕ) {y} (hy : y ∈ S) :
      Happens A x.val (ZFSet.pair (joinArg t i) y) ↔ seq (eval S A x.val) t i = y :=
    (ZFSet.mem_sep.trans (and_iff_right (h.domain.pair
      (h.domain.pair ht (h.domain.nat (zfNat_mem_omega i))) hy))).symm.trans
        ((hr.array x).at_iff ht (zfNat_mem_omega i))
  have hread {f} (hm : f ∈ arraysOn S (tests M.carrier X S) S) :
      Matches C.poset.P (ZFSet.prod S ZFSet.omega) S A f ↔ ∀ t ∈ S, ∀ i, ∀ x : C.poset.Generics,
        ∀ᶠ z in C.filter x.property, atLetter f (joinArg t i) z = seq (eval S A x.val) t i := by
    rw [matches_iff C h hs hDS hr.code (ZFSet.mem_sep.mp hm).1]
    constructor
    · intro hh t ht i x
      have hy := (hr.array x).seq_mem ht i
      filter_upwards [C.eventually_tuple x.property, hh _ (ZFSet.pair_mem_prod.mpr
        ⟨ht, zfNat_mem_omega i⟩) _ hy x] with z hz he
      exact (row_atLetter hm (arg_mem (h.algebra hs) ht i) (h.tuples_sub C.arity hz)).mp
        (he.mpr ((hval x ht i hy).mpr rfl))
    intro hh w hw y hy x
    obtain ⟨t, ht, i, hi, rfl⟩ := ZFSet.mem_prod.mp hw
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    filter_upwards [C.eventually_tuple x.property, hh t ht i x] with z hz he
    exact (row_atLetter hm (arg_mem (h.algebra hs) ht i) (h.tuples_sub C.arity hz)).trans
      (by rw [he]; exact (hval x ht i hy).symm)
  obtain ⟨f, hfN, hfL, hread'⟩ := C.exists_matches hk hD hS hA 
    (arraysOn_model hk.toElemModel hS hB)
    ⟨B.f, B.array, (hread B.array).mpr B.reads⟩
  have hlist (v : ZFSet.{u}) (hv : Full S (tests M.carrier X S) v) :
      (∀ t ∈ S, ∀ i, ∀ x : C.poset.Generics, seq (eval S A x.val) t i ∈ Set.range (seq v t)) ↔
        ∀ p ∈ C.poset.P, ∀ t ∈ S, ∀ i ∈ ZFSet.omega, ∀ y ∈ S,
          ZFSet.pair p (ZFSet.pair (ZFSet.pair t i) y) ∈ A →
            ∃ j ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair t j) y ∈ v := by
    constructor
    · intro hh p hp t ht i hi y hy ha
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨G, hg, hpG⟩ := exists_generic M C.poset hp
      obtain ⟨j, hj⟩ := hh t ht i ⟨G, hg⟩
      rw [(hval ⟨G, hg⟩ ht i hy).mp ⟨p, hpG, ha⟩] at hj
      exact ⟨_, zfNat_mem_omega j, (hv.at_iff ht (zfNat_mem_omega j)).mpr hj⟩
    intro hh t ht i x
    obtain ⟨p, hp, ha⟩ := (hval x ht i ((hr.array x).seq_mem ht i)).mpr rfl
    obtain ⟨j, hj, he⟩ := hh p (x.property.subset hp) t ht _ (zfNat_mem_omega i) _
      ((hr.array x).seq_mem ht i) ha
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    exact ⟨j, (hv.at_iff ht hj).mp he⟩
  have hDS' := hk.prod_mem hD hS
  let Good (W v : ZFSet.{u}) := ZFSet.IsFunc (ZFSet.prod S ZFSet.omega) S v ∧
    (∀ t ∈ S, ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ∀ y ∈ S,
      ZFSet.pair (ZFSet.pair t i) y ∈ v → ZFSet.pair (ZFSet.pair t j) y ∈ v → i = j) ∧
    (∀ t ∈ S, ∀ i ∈ ZFSet.omega, ∀ y ∈ S, ZFSet.pair (ZFSet.pair t i) y ∈ v → y ∈ W) ∧
    (∀ t ∈ S, ∀ y ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair t j) y ∈ v) ∧
    ∀ p ∈ C.poset.P, ∀ t ∈ S, ∀ i ∈ ZFSet.omega, ∀ y ∈ S,
      ZFSet.pair p (ZFSet.pair (ZFSet.pair t i) y) ∈ A →
        ∃ j ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair t j) y ∈ v
  have hgood : Good B.W B.v := by
    refine ⟨B.full.func, ?_, ?_, ?_, (hlist _ B.full).mp B.lists⟩
    · intro t ht i hi j hj y _ h₁ h₂
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact congrArg zfNat (B.full.inj ht
        (((B.full.at_iff ht hi).mp h₁).trans ((B.full.at_iff ht hj).mp h₂).symm))
    · intro t ht i hi y _ h'
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      exact (B.basis.at_iff ht hi).mp h' ▸ B.basis.pool ht i
    intro t ht y hy
    obtain ⟨y, rfl⟩ := mem_omega_iff.mp hy
    obtain ⟨j, hj⟩ := B.full.includes t ht y
    exact ⟨_, zfNat_mem_omega j, (B.full.at_iff ht (zfNat_mem_omega j)).mpr hj⟩
  have hex : ∃ W ∈ N, W ∈ tests M.carrier X S ∧ (∀ x ∈ ZFSet.omega, x ∈ W) ∧ (∀ x ∈ W, x ∈ T) ∧
      ∃ v ∈ tests M.carrier X S, Good W v := by
    have hk := hk.toElemModel
    have hw : ∃ W ∈ tests M.carrier X S, (∀ x ∈ ZFSet.omega, x ∈ W) ∧ (∀ x ∈ W, x ∈ T) ∧
        ∃ v ∈ tests M.carrier X S, Good W v :=
      ⟨_, B.pool, B.base, B.sub, _, B.basis.mem, hgood⟩
    unfold Good at *
    generalize ZFSet.prod S ZFSet.omega = D at *
    generalize C.poset.P = P at *
    generalize tests M.carrier X S = K at *
    elem_witness [rnd_pureDelta0_pairPairMem, pure_entry]
    obtain ⟨W, hW, hh⟩ := hw
    exact ⟨W, hk.down (hk.member hB) hW, hW, hh⟩
  obtain ⟨W, hWN, hW, hωW, hWT, hv⟩ := hex
  have hex : ∃ v ∈ N, v ∈ tests M.carrier X S ∧ Good W v := by
    have hk := hk.toElemModel
    unfold Good at *
    generalize ZFSet.prod S ZFSet.omega = D at *
    generalize C.poset.P = P at *
    generalize tests M.carrier X S = K at *
    elem_witness [rnd_pureDelta0_pairPairMem, pure_entry]
    obtain ⟨v, hv, hh⟩ := hv
    exact ⟨v, hk.down (hk.member hB) hv, hv, hh⟩
  obtain ⟨v, hvN, hvB, hfun, hinj, hpool, hnat, hl⟩ := hex
  have hv : Array S (tests M.carrier X S) v := ⟨hvB, hfun⟩
  have hat t (ht : t ∈ S) (i : ℕ) : ZFSet.pair (ZFSet.pair t (zfNat i)) (seq v t i) ∈ v :=
    (hv.at_iff ht (zfNat_mem_omega i)).mpr rfl
  have hinj' ⦃t⦄ (ht : t ∈ S) : Function.Injective (seq v t) := fun i j he ↦
    zfNat_injective (hinj t ht _ (zfNat_mem_omega i) _ (zfNat_mem_omega j) _
      (hv.seq_mem ht i) (hat t ht i) (he ▸ hat t ht j))
  have hfull : Full S (tests M.carrier X S) v := by
    refine ⟨⟨hv, hinj', fun t ht ↦ hv.seq_mem ht⟩, fun t ht n ↦ ?_⟩
    obtain ⟨j, hj, he⟩ := hnat t ht _ (zfNat_mem_omega n)
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    exact ⟨j, (hv.at_iff ht hj).mp he⟩
  exact ⟨⟨W, v, f, hW, hωW, hWT, hfull, ⟨hv, hinj', fun t ht i ↦ hpool t ht _
    (zfNat_mem_omega i) _ (hv.seq_mem ht i) (hat t ht i)⟩, hfL, (hread hfL).mp hread',
    (hlist v hfull).mpr hl⟩, hWN, hvN, hfN⟩

end TopologyByExample.Forcing.PositiveCone
