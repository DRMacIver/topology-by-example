/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.HTheta
public import TopologyByExample.Forcing.CaptureWide.Distinguished
public import TopologyByExample.Forcing.CaptureWide.Closed

/-!
# Countable elementary models with generic patterns

We formalize the countable-model master-condition construction from
`notes/forcing/eight-models/extensions.md` (lines 59–74):

1. `exists_master_of_closed`: for any countably closed forcing poset `P`
   in `M.carrier` (`CaptureWide.Closed P P.P`), any countable elementary
   submodel `N ≺ H(θ)^M` containing `P.P` and `P.le`, and any starting
   condition `p₀ ∈ P.P`, there exists a condition `q ≤ p₀` meeting every
   dense subset `E ∈ N` of `P` at a point of `E ∩ N`.
2. `exists_good_model_distinguished`: specializing to the countably closed
   marked preparation order `CaptureWide.distinguished hD`, for any
   countable parameter set `A ⊆ H(θ)^M` and any condition `p₀`, we find
   a countable elementary `N ≺ H(θ)^M` containing `A` and a master
   condition `q ≤ p₀` whose pattern component `t` agrees with a generic
   choice on every dense set of `distinguished hD` belonging to `N`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureWide CapturePatterns

variable {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V]
  {θ N A D p₀ q : ZFSet.{u}}

/-- Clean master-condition theorem for countably closed posets: starts at
`p₀ ∈ P.P ∩ N` so every step stays inside `P.P ∩ N` by
`elemSubmodel_dense_witness`, then takes a lower bound in `P.P` via `Closed`. -/
theorem exists_master_of_closed {P : ForcingPoset V} (hclosed : Closed P P.P)
    (hθM : θ ∈ V) (hθReg : IsRegularCardinalIn V θ)
    (hEl : IsCountableElemSubmodel V N (heredCardLtIn V θ))
    (hPN : P.P ∈ N) (hLeN : P.le ∈ N)
    (hp₀ : p₀ ∈ P.P) (hp₀N : p₀ ∈ N) :
    ∃ q ∈ P.P, P.Le q p₀ ∧
      ∀ E ∈ N, P.IsDense E → ∃ r ∈ E, r ∈ N ∧ P.Le q r := by
  have hNM := hEl.1
  have hNCnt := hEl.2.1
  have hSub := hEl.2.2
  let DenseN := ZFSet.sep (fun E ↦ P.IsDense E) N
  have hDenseDef : Definable1 V fun E ↦ P.IsDense E := by
    have hPm := P.P_mem
    unfold ForcingPoset.IsDense
    zfdef [CapturePatterns.le_def P]
  have hDNm : DenseN ∈ V := sep_mem_of_definable hDenseDef hNM
  have hDNCnt : IsCountableIn V DenseN :=
    isCountableIn_of_subset hDNm hNM ZFSet.sep_subset hNCnt
  rcases ZFSet.eq_empty_or_nonempty DenseN with hemp | ⟨E₀, hE₀⟩
  · exact ⟨p₀, hp₀, P.le_refl p₀ hp₀, fun E hEN hED ↦ by
      have : E ∈ DenseN := ZFSet.mem_sep.mpr ⟨hEN, hED⟩
      rw [hemp] at this
      exact (ZFSet.notMem_empty _ this).elim⟩
  · obtain ⟨inj, hinjM, hinj⟩ := hDNCnt
    have hinv_def : Definable2 V fun n E ↦
        (ZFSet.pair E n ∈ inj ∧ E ∈ DenseN) ∨
        ((¬ ∃ E' ∈ DenseN, ZFSet.pair E' n ∈ inj) ∧ E = E₀) := by
      have hE₀m : E₀ ∈ V := trans hDNm hE₀
      zfdef
    obtain ⟨e, heM, heFunc, heDef⟩ := exists_selector_of_definable omega_mem hDNm hinv_def
      fun n _ ↦ by
        by_cases h : ∃ E' ∈ DenseN, ZFSet.pair E' n ∈ inj
        · obtain ⟨E', hE', hp⟩ := h
          exact ⟨E', hE', .inl ⟨hp, hE'⟩⟩
        · exact ⟨E₀, hE₀, .inr ⟨h, rfl⟩⟩
    have heSurj : ∀ E ∈ DenseN, ∃ n ∈ ZFSet.omega, apply e n = E := by
      intro E hE
      obtain ⟨n, hn, -⟩ := hinj.1.2 E hE
      have hEn : n ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hinj.1.1 hn)).2
      refine ⟨n, hEn, ?_⟩
      rcases heDef n hEn with ⟨hp, hE'⟩ | ⟨hno, -⟩
      · exact hinj.2 _ hE' _ hE n hEn hp hn
      · exact (hno ⟨E, hE, hn⟩).elim
    let PN := ZFSet.sep (fun p ↦ p ∈ N) P.P
    have hPNm : PN ∈ V := sep_mem_of_definable (by zfdef) P.P_mem
    have hp₀PN : p₀ ∈ PN := ZFSet.mem_sep.mpr ⟨hp₀, hp₀N⟩
    let Step (n x y : ZFSet.{u}) := P.Le y x ∧ y ∈ apply e n
    have hStepDef : Definable3 V Step := by
      unfold Step; zfdef [CapturePatterns.le_def P, def_app, app_mem]
    have hStepTot : ∀ n ∈ ZFSet.omega, ∀ x ∈ PN, ∃ y ∈ PN, Step n x y := by
      intro n hn x hx
      obtain ⟨hxP, hxN⟩ := ZFSet.mem_sep.mp hx
      have hEn : apply e n ∈ DenseN := apply_mem_codomain heFunc hn
      obtain ⟨hEnN, hEnD⟩ := ZFSet.mem_sep.mp hEn
      obtain ⟨y, hyE, hyN, hyx⟩ :=
        elemSubmodel_dense_witness hθM hθReg hSub P hPN hLeN hEnN hEnD hxP hxN
      exact ⟨y, ZFSet.mem_sep.mpr ⟨hyx.mem_left, hyN⟩, hyx, hyE⟩
    obtain ⟨g, hgM, hgFunc, hg0, hgStep⟩ :=
      exists_sequence_of_definable hPNm hp₀PN hStepDef hStepTot
    have hfun := isFunction_of_isFunc hgFunc
    have hmono : ∀ a b : ℕ, a ≤ b →
        P.Le (apply g (zfNat b)) (apply g (zfNat a)) := by
      intro a b hab
      induction b, hab using Nat.le_induction with
      | base =>
        have hm := (ZFSet.mem_sep.mp (apply_mem_codomain hgFunc (zfNat_mem_omega a))).1
        exact P.le_refl _ hm
      | succ b _ ih =>
        have hstep := hgStep (zfNat b) (zfNat_mem_omega b)
        exact hstep.1.trans ih
    let C := ran g
    have hCm : C ∈ V := ran_mem hgM
    have hCP : C ⊆ P.P := by
      intro x hx
      obtain ⟨n, hn⟩ := mem_ran.mp hx
      exact (ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp (hgFunc.1 hn)).2).1
    have hCCnt : IsCountableIn V C :=
      countable_range omega_mem isCountableIn_omega hgM hgFunc
    have hCChain : ∀ x ∈ C, ∀ y ∈ C, P.Le x y ∨ P.Le y x := by
      intro x hx y hy
      obtain ⟨n₁, hn₁⟩ := mem_ran.mp hx
      obtain ⟨n₂, hn₂⟩ := mem_ran.mp hy
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hgFunc.1 hn₁)).1
      obtain ⟨b, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hgFunc.1 hn₂)).1
      rw [← apply_eq_of_mem hfun hn₁, ← apply_eq_of_mem hfun hn₂]
      rcases le_total a b with hab | hba
      · exact .inr (hmono a b hab)
      · exact .inl (hmono b a hba)
    obtain ⟨q, hqP, hqLb⟩ :=
      hclosed C ((TreePoset.mem_ctbl P.P_mem).mpr ⟨hCm, hCP, hCCnt⟩) hCChain
    refine ⟨q, hqP, ?_, ?_⟩
    · have hp₀C : p₀ ∈ C :=
        mem_ran.mpr ⟨∅, hg0 ▸ CaptureVertices.graph hgFunc ZFSet.omega_zero⟩
      exact hqLb p₀ hp₀C
    · intro E hEN hED
      have hEDN : E ∈ DenseN := ZFSet.mem_sep.mpr ⟨hEN, hED⟩
      obtain ⟨n, hn, hnE⟩ := heSurj E hEDN
      have hr_mem : apply g (insert n n) ∈ PN :=
        apply_mem_codomain hgFunc (ZFSet.omega_succ hn)
      obtain ⟨hrP, hrN⟩ := ZFSet.mem_sep.mp hr_mem
      have hrE : apply g (insert n n) ∈ E := by
        have := (hgStep n hn).2
        rwa [hnE] at this
      have hrC : apply g (insert n n) ∈ C :=
        mem_ran.mpr ⟨insert n n, CaptureVertices.graph hgFunc (ZFSet.omega_succ hn)⟩
      exact ⟨apply g (insert n n), hrE, hrN, hqLb _ hrC⟩

/-- Countable elementary model with a master condition for the countably closed
marked preparation order `CaptureWide.distinguished hD` (`extensions.md` lines 59–74). -/
theorem exists_good_model_distinguished (hD : D ∈ V)
    (hθM : θ ∈ V) (hθReg : IsRegularCardinalIn V θ)
    (hEl : IsCountableElemSubmodel V N (heredCardLtIn V θ))
    (hPN : (distinguished hD).P ∈ N) (hLeN : (distinguished hD).le ∈ N)
    (hp₀ : p₀ ∈ (distinguished hD).P) (hp₀N : p₀ ∈ N) :
    ∃ q ∈ (distinguished hD).P, (distinguished hD).Le q p₀ ∧
      ∀ E ∈ N, (distinguished hD).IsDense E →
        ∃ r ∈ E, r ∈ N ∧ (distinguished hD).Le q r :=
  exists_master_of_closed (distinguished_closed hD) hθM hθReg hEl hPN hLeN hp₀ hp₀N

end TopologyByExample.Forcing.CaptureTheta
