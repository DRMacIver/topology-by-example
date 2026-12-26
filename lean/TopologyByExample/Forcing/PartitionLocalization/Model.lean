/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionLocalization.Poset
public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
public import TopologyByExample.Forcing.PartitionForcing.Different.Bounding
public import TopologyByExample.Forcing.ProperIteration.Pic
import all TopologyByExample.Forcing.PartitionTight.Fusion
import TopologyByExample.Forcing.PartitionForcing.Slalom
import TopologyByExample.Forcing.FilterMiller.Param
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.Internal.DependentChoice
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Finset.Nat

/-!
# The poset of fat trees is proper and bounding

A fusion with one requirement for each natural number gives generic conditions over countable
elementary submodels and conditions whose nodes of late levels decide the values of a given
function. Hence the poset of fat trees is proper, its extensions are bounding, and it satisfies the
isomorphism condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionLocalization

open TransitiveModel PPointLimit PartitionForcing PartitionForcing.Different CreatureQSet
open CreatureQSet.Params PartitionTight ProperIteration

section

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {A R X E p q s t : ZFSet.{u}} {k n : ℕ}

/-- **Fusion with requirements.** If trees in `A` can be shrunk within `A` for all orders so that
the requirement with a given number is satisfied, then some tree is below trees in `A` satisfying
all requirements. -/
theorem exists_fusion (hMV : M ⊆ V) (hA : A ∈ V) (hAf : ∀ S ∈ A, IsFat D V S) (hR : R ∈ V)
    (hp : p ∈ A) (k : ℕ) (h : ∀ n : ℕ, ∀ S ∈ A, ∀ m, ∃ S' ∈ A, Fuses D m S' S ∧
      ZFSet.pair (zfNat n) S' ∈ R) :
    ∃ q, IsFat D V q ∧ Fuses D k q p ∧ ∀ n : ℕ, ∃ S ∈ A, q ⊆ S ∧ ZFSet.pair (zfNat n) S ∈ R := by
  have hL := orders_mem (D := D) hMV
  have hkV : zfNat.{u} k ∈ V := nat_mem k
  obtain ⟨f, hf, hff, hf0, hfs⟩ := exists_sequence_of_definable (M := V) (A := A) (a := p)
    (R := fun n x y ↦ ZFSet.pair n y ∈ R ∧
      (n ∈ zfNat k → ZFSet.pair (zfNat k) (ZFSet.pair y x) ∈ orders D hMV) ∧
      (zfNat k ⊆ n → ZFSet.pair n (ZFSet.pair y x) ∈ orders D hMV)) hA hp (by zfdef)
    fun n hn S hS ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨S', hS', h1, h2⟩ := h n S hS (max n k)
      have h3 (m : ℕ) (hm : m ≤ max n k) :
          ZFSet.pair (zfNat m) (ZFSet.pair S' S) ∈ orders D hMV :=
        (mem_orders hMV).mpr ⟨hAf S' hS', hAf S hS, h1.mono (hAf S hS) hm⟩
      exact ⟨S', hS', h2, fun _ ↦ h3 k (le_max_right _ _), fun _ ↦ h3 n (le_max_left _ _)⟩
  let a (n : ℕ) := apply f (zfNat n)
  have haA (n : ℕ) : a n ∈ A := apply_mem_codomain hff (zfNat_mem_omega n)
  have haf (n : ℕ) : IsFat D V (a n) := hAf _ (haA n)
  have ha (n : ℕ) : ZFSet.pair (zfNat n) (a (n + 1)) ∈ R ∧ Fuses D (max n k) (a (n + 1)) (a n) := by
    obtain ⟨h1, h2, h3⟩ := hfs _ (zfNat_mem_omega n)
    refine ⟨h1, ?_⟩
    rcases le_total k n with hkn | hkn
    · rw [max_eq_left hkn]
      exact ((mem_orders hMV).mp (h3 (zfNat_subset_iff.mpr hkn))).2.2
    · rw [max_eq_right hkn]
      rcases hkn.lt_or_eq with hlt | rfl
      · exact ((mem_orders hMV).mp (h2 (zfNat_mem_iff.mpr hlt))).2.2
      · exact ((mem_orders hMV).mp (h3 fun _ h ↦ h)).2.2
  have hfA : ZFSet.IsFunc ZFSet.omega (fatPoset D hMV).P f :=
    isFunc_mono hff fun S hS ↦ (mem_fats hMV).mpr (hAf S hS)
  obtain ⟨q, hq, hqa⟩ := exists_fuse_model hMV hf hfA fun n ↦
    (ha n).2.mono (haf n) (le_max_left _ _)
  have h0 : a 0 = p := hf0
  have hk (n : ℕ) : Fuses D k (a n) p := by
    induction n with
    | zero => exact h0 ▸ .refl (haf 0) k
    | succ n ih =>
      exact ((ha n).2.mono (haf n) (le_max_right _ _)).trans ih (haf n) (hAf p hp)
  exact ⟨q, hq, (hqa k).trans (hk k) (haf k) (hAf p hp), fun n ↦
    ⟨a (n + 1), haA _, (hqa (n + 1)).sub, (ha n).1⟩⟩

/-! ### Properness -/

/-- For every finite list of members of the model there is a parameter such that the submodels
containing the parameter contain the members of the list. -/
theorem exists_param {xs : List ZFSet.{u}} (h : ∀ x ∈ xs, x ∈ V) :
    ∃ z ∈ V, ∀ θ N, Model V θ N → z ∈ N → ∀ x ∈ xs, x ∈ N := by
  induction xs with
  | nil => exact ⟨∅, empty_mem V, fun _ _ _ _ x hx ↦ (List.not_mem_nil hx).elim⟩
  | cons y ys ih =>
    obtain ⟨z, hz, hk⟩ := ih fun x hx ↦ h x (.tail _ hx)
    refine ⟨ZFSet.pair y z, pair_mem (h y (.head _)) hz, fun θ N hm hN x hx ↦ ?_⟩
    obtain ⟨h₁, h₂⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hN
    cases hx with
    | head => exact h₁
    | tail _ hx => exact hk θ N hm h₂ x hx

/-- **Generic conditions.** Submodels with the parameters have generic conditions. -/
theorem exists_generic_cond (hMV : M ⊆ V) {θ N : ZFSet.{u}} (hN : ArithModel V θ N)
    (hP : (fatPoset D hMV).P ∈ N) (hl : (fatPoset D hMV).le ∈ N) (hπ : HasParams D N)
    (hp : p ∈ (fatPoset D hMV).P) (hpN : p ∈ N) :
    ∃ q ∈ (fatPoset D hMV).P, (fatPoset D hMV).Le q p ∧ IsNGenericIn V (fatPoset D hMV) N q := by
  let Q := fatPoset D hMV
  have h := fusing (D := D) hMV
  obtain ⟨hL, hK, hI, hIN⟩ := mem_submodel hMV hN hP hl hπ
  have hm := hN.model
  have hne := hN.nonempty
  have hNV : N ∈ V := hm.elem.1
  have hPV := Q.P_mem
  have hlV := Q.le_mem
  have hKV := hm.trans hK
  have hIV := hm.trans hI
  let C := ZFSet.sep (fun d ↦ d ⊆ Q.P ∧ ∀ r ∈ Q.P, ∃ a ∈ d, ZFSet.pair a r ∈ Q.le) N
  have hC : C ∈ V := sep_mem_of_definable (by zfdef) hNV
  have hPC : Q.P ∈ C :=
    ZFSet.mem_sep.mpr ⟨hP, fun _ h ↦ h, fun r hr ↦ ⟨r, hr, Q.le_refl r hr⟩⟩
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hC omega_mem hPC
    (isCountableIn_of_subset hC hNV ZFSet.sep_subset hm.elem.2.1)
  let Θ := ZFSet.pairSep (fun d c ↦ ∀ r ∈ Q.P, ZFSet.pair r c ∈ Q.le → ∃ t ∈ D.full, ∃ a ∈ Q.P,
    ZFSet.pair t (ZFSet.pair a c) ∈ cones D hMV ∧ (∃ x ∈ d, ZFSet.pair a x ∈ Q.le) ∧
      ∃ r' ∈ Q.P, ZFSet.pair r' r ∈ Q.le ∧ ZFSet.pair r' a ∈ Q.le) C Q.P
  have hΘ : Θ ∈ V := pairSep_mem (by zfdef) hC hPV
  have hΘi {d c : ZFSet.{u}} (hd : d ∈ C) :
      ZFSet.pair d c ∈ Θ ↔ c ∈ pieceSet Q (cones D hMV) D.full d := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun h ↦ ⟨d, hd, c, (ZFSet.mem_sep.mp h).1, rfl,
      (ZFSet.mem_sep.mp h).2⟩⟩
    rintro ⟨_, -, _, h1, he, h2⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ZFSet.mem_sep.mpr ⟨h1, h2⟩
  let R := ZFSet.pairSep (fun n c ↦ ∀ d ∈ C, ZFSet.pair n d ∈ e → ZFSet.pair d c ∈ Θ)
    ZFSet.omega Q.P
  have hR : R ∈ V := pairSep_mem (by zfdef) omega_mem hPV
  have hA : Q.P ∩ N ∈ V := inter_mem hPV hNV
  obtain ⟨q, hq, hqp, hqR⟩ := exists_fusion (p := p) hMV hA
    (fun S hS ↦ (mem_fats hMV).mp (ZFSet.mem_inter.mp hS).1) hR
    (ZFSet.mem_inter.mpr ⟨hp, hpN⟩) 0 fun n S hS m ↦ by
      obtain ⟨hSP, hSN⟩ := ZFSet.mem_inter.mp hS
      obtain ⟨d, hd⟩ := mem_dom.mp ((dom_eq_of_isFunc hef).symm ▸ zfNat_mem_omega n)
      have hdC := (ZFSet.pair_mem_prod.mp (hef.1 hd)).2
      obtain ⟨hdN, hds, hdd⟩ := ZFSet.mem_sep.mp hdC
      obtain ⟨c, hc, hcL⟩ := exists_pieceSet h (hm.trans hdN) hdd m hSP
      have hE : pieceSet Q (cones D hMV) D.full d ∈ N := sep_mem_model hm hP (by bdef hne)
      have hmN := hN.nat m
      obtain ⟨c', hc'N, hc'⟩ := hm.pick (sep_mem_model hm hE (R := fun c ↦
        ZFSet.pair (zfNat m) (ZFSet.pair c S) ∈ orders D hMV) (by bdef hne))
        ⟨c, ZFSet.mem_sep.mpr ⟨hc, hcL⟩⟩
      obtain ⟨hc', hcL'⟩ := ZFSet.mem_sep.mp hc'
      have hcP := (ZFSet.mem_sep.mp hc').1
      refine ⟨c', ZFSet.mem_inter.mpr ⟨hcP, hc'N⟩, ((mem_orders hMV).mp hcL').2.2,
        ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, c', hcP, rfl, fun d' _ hd' ↦ ?_⟩⟩
      obtain rfl := (isFunction_of_isFunc hef).2 _ _ _ hd hd'
      exact (hΘi hdC).mpr hc'
  have hqP : q ∈ Q.P := (mem_fats hMV).mpr hq
  refine ⟨q, hqP, (fatPoset_le hMV).mpr ⟨hq, (mem_fats hMV).mp hp, hqp.sub⟩, hqP,
    fun d hdN hds hdd v hv ↦ ?_⟩
  have hdC : d ∈ C := ZFSet.mem_sep.mpr ⟨hdN, hds, hdd⟩
  obtain ⟨n, hn, hnd⟩ := hes d hdC
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨c, hcA, hqc, hcR⟩ := hqR n
  obtain ⟨hcP, hcN⟩ := ZFSet.mem_inter.mp hcA
  have hc : c ∈ pieceSet Q (cones D hMV) D.full d := by
    obtain ⟨_, -, _, -, he, h1⟩ := ZFSet.mem_pairSep.mp hcR
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (hΘi hdC).mp (h1 d hdC hnd)
  have hqc' : Q.Le q c := (fatPoset_le hMV).mpr ⟨hq, (mem_fats hMV).mp hcP, hqc⟩
  obtain ⟨t, ht, a, haP, ha, had, r, -, hrv, hra⟩ :=
    (ZFSet.mem_sep.mp hc).2 v hv.mem_left (hv.trans hqc')
  have htN := hIN t ht
  obtain ⟨a', ha'N, ha'⟩ := hm.pick (sep_mem_model hm hP (R := fun a ↦
    ZFSet.pair t (ZFSet.pair a c) ∈ cones D hMV) (by bdef hne)) ⟨a, ZFSet.mem_sep.mpr ⟨haP, ha⟩⟩
  obtain rfl := h.func _ _ _ _ ha (ZFSet.mem_sep.mp ha').2
  obtain ⟨x, hxN, hx⟩ := hm.pick (sep_mem_model hm hdN (R := fun x ↦ ZFSet.pair a x ∈ Q.le)
    (by bdef hne)) (by
      obtain ⟨x, hx, h1⟩ := had
      exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, h1⟩⟩)
  obtain ⟨hxd, hx⟩ := ZFSet.mem_sep.mp hx
  have hx : Q.Le a x := hx
  have hra : Q.Le r a := hra
  exact ⟨x, ZFSet.mem_inter.mpr ⟨hxd, hxN⟩, r, hra.mem_left, hrv, hra.trans hx⟩

/-- The poset is proper. -/
theorem fatPoset_isProper (hMV : M ⊆ V) : IsProperIn V (fatPoset D hMV) := by
  obtain ⟨π, hπV, hπ⟩ := exists_param (V := V)
    (xs := [primSet, D.full, lenSet D, famSet D, bigSet D]) (by
      simp [primSet_mem, hMV D.full_mem, hMV (lenSet_mem D), hMV (famSet_mem D),
        hMV (bigSet_mem D)])
  refine FilterMiller.isProperIn_of_param hπV fun θ N hN hPN hlN hπN p hp hpN ↦ ?_
  have h := hπ θ N hN hπN
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at h
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  exact exists_generic_cond hMV ⟨hN, h1⟩ hPN hlN ⟨h2, h3, h4, h5⟩ hp hpN

/-- The poset satisfies the isomorphism condition. -/
theorem fatPoset_isPicIn (hMV : M ⊆ V) : IsPicIn V (fatPoset D hMV) :=
  isPicIn_of_finSeqs (fatPoset_isProper hMV) fun _ hp _ h ↦ ((mem_fats hMV).mp hp).tree.seq h

/-! ### Deciding values -/

/-- Below a condition there is one all of whose late nodes decide a given value of a function with a
given table. The condition is smaller for the order with number `k`. -/
theorem exists_levels (hMV : M ⊆ V) (hE : Table (fatPoset D hMV) p X E) (hp : IsFat D V p)
    (k : ℕ) : ∃ q, IsFat D V q ∧ Fuses D k q p ∧ ∀ n : ℕ, ∃ L : ℕ, ∀ v ∈ q, L ≤ lh v →
      ∃ x ∈ X, ZFSet.pair (cone q v) (ZFSet.pair (zfNat n) x) ∈ E := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hEV := hE.mem
  have hX := hE.set
  have hpV := hp.mem
  have hPV := fats_mem (D := D) hMV
  let A := ZFSet.sep (fun S ↦ S ⊆ p) (fats D V)
  have hA : A ∈ V := sep_mem_of_definable (by zfdef) hPV
  let R := ZFSet.pairSep (fun n S ↦ ∃ l ∈ ZFSet.omega.{u}, ∀ t ∈ S, l ⊆ dom t →
    ∃ x ∈ X, ZFSet.pair (cone S t) (ZFSet.pair n x) ∈ E) ZFSet.omega A
  have hR : R ∈ V := by
    refine pairSep_mem ?_ hω hA
    zfdef
    exact .cone (.var _) (.var _)
  obtain ⟨q, hq, hqp, h⟩ := exists_fusion (D := D) hMV hA
    (fun S hS ↦ (mem_fats hMV).mp (ZFSet.mem_sep.mp hS).1) hR
    (ZFSet.mem_sep.mpr ⟨(mem_fats hMV).mpr hp, fun _ h ↦ h⟩) k fun n S hS m ↦ by
      obtain ⟨hSP, hSp⟩ := ZFSet.mem_sep.mp hS
      have hSf := (mem_fats hMV).mp hSP
      let 𝒟 := ZFSet.sep (fun a ↦ ∃ x ∈ X, ZFSet.pair a (ZFSet.pair (zfNat n) x) ∈ E) (fats D V)
      have hnV : zfNat.{u} n ∈ V := nat_mem n
      have h𝒟 : 𝒟 ∈ V := sep_mem_of_definable (by zfdef) hPV
      obtain ⟨S', hS', h1, l, h2⟩ := exists_cones hMV h𝒟 ZFSet.sep_subset (fun d hd r hr ↦ by
          obtain ⟨-, x, hx, h⟩ := ZFSet.mem_sep.mp hd
          exact ZFSet.mem_sep.mpr ⟨hr.mem_left, x, hx, hE.down _ _ _ _ h hr⟩) hSf
        (fun r hr ↦ by
          obtain ⟨t, htr, x, hx⟩ := hE.dense _ (zfNat_mem_omega n) r
            (hr.trans ((fatPoset_le hMV).mpr ⟨hSf, hp, hSp⟩))
          exact ⟨t, ZFSet.mem_sep.mpr ⟨htr.mem_left, x, (hE.sub _ _ _ hx).2.2, hx⟩, htr⟩) m
      have hS'A : S' ∈ A := ZFSet.mem_sep.mpr ⟨(mem_fats hMV).mpr hS', fun _ h ↦ hSp (h1.sub h)⟩
      refine ⟨S', hS'A, h1, ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, S', hS'A, rfl, _,
        zfNat_mem_omega l, fun t ht hl ↦ ?_⟩⟩
      exact (ZFSet.mem_sep.mp (h2 t ht ((le_lh (hS'.seq ht)).mp hl))).2
  refine ⟨q, hq, hqp, fun n ↦ ?_⟩
  obtain ⟨S, hS, hqS, hSR⟩ := h n
  have hSf := (mem_fats hMV).mp (ZFSet.mem_sep.mp hS).1
  obtain ⟨_, -, _, -, he, l, hl, h⟩ := ZFSet.mem_pairSep.mp hSR
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
  refine ⟨l, fun v hv hvl ↦ ?_⟩
  obtain ⟨x, hx, h1⟩ := h v (hqS hv) ((le_lh (hq.seq hv)).mpr hvl)
  exact ⟨x, hx, hE.down _ _ _ _ h1 ((fatPoset_le hMV).mpr
    ⟨hq.cone hv, hSf.cone (hqS hv), cone_mono hqS⟩)⟩

/-- Names of functions are captured by sequences of finite sets below some conditions. -/
private theorem exists_fat (hMV : M ⊆ V) (hE : Table (fatPoset D hMV) p X E)
    (hp : p ∈ (fatPoset D hMV).P) : ∃ q, (fatPoset D hMV).Le q p ∧ ∃ S, Fat V X S ∧
      ∀ n ∈ ZFSet.omega, Hit (fatPoset D hMV) E q S n := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hEV := hE.mem
  have hX := hE.set
  have hpf := (mem_fats hMV).mp hp
  obtain ⟨q, hq, hqp, hlev⟩ := exists_levels hMV hE hpf 0
  have hqV := hq.mem
  have hqt := hq.tree
  let S := ZFSet.pairSep (fun i x ↦ ∃ v ∈ q, ZFSet.pair (cone q v) (ZFSet.pair i x) ∈ E ∧
    ∀ w ∈ q, w ⊆ v → w ≠ v → ∀ x' ∈ X, ZFSet.pair (cone q w) (ZFSet.pair i x') ∉ E) ZFSet.omega X
  have hS : S ∈ V := by
    refine pairSep_mem ?_ hω hX
    zfdef
    all_goals exact .cone (.const hqV) (.var _)
  refine ⟨q, (fatPoset_le hMV).mpr ⟨hq, hpf, hqp.sub⟩, S, ⟨hS, fun z hz ↦ ?_, fun n ↦ ?_⟩,
    fun n hn s hs ↦ ?_⟩
  · obtain ⟨i, hi, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩
  · obtain ⟨L, hL⟩ := hlev n
    have hfin : (⋃ j ∈ Set.Iic L, {t | t ∈ D.full ∧ lh t = j}).Finite :=
      (Set.finite_Iic L).biUnion fun j _ ↦ D.finite_level j
    have key : ∀ x ∈ slice S n, ∃ v ∈ ⋃ j ∈ Set.Iic L, {t | t ∈ D.full ∧ lh t = j},
        ZFSet.pair (cone q v) (ZFSet.pair (zfNat n) x) ∈ E := by
      intro x hx
      obtain ⟨_, -, _, -, he, v, hvq, hvE, hmin⟩ := ZFSet.mem_pairSep.mp hx
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      refine ⟨v, Set.mem_iUnion₂.mpr ⟨lh v, ?_, hqt.sub hvq, rfl⟩, hvE⟩
      by_contra hvl
      obtain ⟨w, hw, hwv, hwl⟩ := exists_cut (n := L) (hqt.seq hvq)
        (by have := Set.mem_Iic.not.mp hvl; omega)
      have hwq := hqt.down v hvq w hw hwv
      obtain ⟨x', hx', hxE⟩ := hL w hwq hwl.ge
      exact hmin w hwq hwv (by rintro rfl; exact hvl (Set.mem_Iic.mpr hwl.le)) x' hx' hxE
    choose! g hg hgE using key
    exact Set.Finite.of_injOn (f := g) (fun x hx ↦ hg x hx) (fun x hx y hy he ↦
      hE.uniq _ _ _ _ (hgE x hx) (he ▸ hgE y hy)) hfin
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨hsf, -, hsq⟩ := (fatPoset_le hMV).mp hs
    obtain ⟨L, hL⟩ := hlev n
    obtain ⟨v, hvs, -, hvl⟩ := hsf.tree.exists_above hsf.tree.ne (n := L) (by rw [lh_empty]; omega)
    -- The shortest initial segment which decides the value.
    classical
    have hex : ∃ m, ∃ w ∈ q, w ⊆ v ∧ lh w = m ∧
        ∃ x ∈ X, ZFSet.pair (cone q w) (ZFSet.pair (zfNat n) x) ∈ E :=
      ⟨L, v, hsq hvs, fun _ h ↦ h, hvl, hL v (hsq hvs) hvl.ge⟩
    obtain ⟨w, hwq, hwv, hwl, x, hx, hxE⟩ := Nat.find_spec hex
    have hws := hsf.tree.down v hvs w (hqt.seq hwq) hwv
    refine ⟨cone s w, (fatPoset_le hMV).mpr ⟨hsf.cone hws, hsf, fun _ h ↦ cone_sub h⟩, x,
      hE.down _ _ _ _ hxE ((fatPoset_le hMV).mpr ⟨hsf.cone hws, hq.cone hwq, cone_mono hsq⟩),
      ZFSet.mem_pairSep.mpr ⟨_, hn, x, hx, rfl, w, hwq, hxE, fun w' hw' hww hne x' hx' hxE' ↦ ?_⟩⟩
    refine Nat.find_min hex (m := lh w') ?_ ⟨w', hw', fun _ h ↦ hwv (hww h), rfl, x', hx', hxE'⟩
    have hle := lh_mono (hqt.seq hw') (hqt.seq hwq) hww
    rcases hle.lt_or_eq with h | h
    · omega
    · exact (hne (eq_of_lh (hqt.seq hw') (hqt.seq hwq) hww h.ge)).elim

end

/-- The poset gives bounding extensions. -/
theorem fatPoset_bounding {M N : CTM.{u}} {D : Params M.carrier}
    (hMN : M.carrier ⊆ N.carrier) : GivesBounding N (fatPoset D hMN) := fun _ hH ↦
  bounding_of_hit hH fun _ _ _ hE hp ↦ exists_fat hMN hE hp

end TopologyByExample.Forcing.PartitionLocalization
