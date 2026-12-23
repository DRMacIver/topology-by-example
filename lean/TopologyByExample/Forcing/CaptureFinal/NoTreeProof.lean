/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.NoTreeFinal
import TopologyByExample.Forcing.CaptureHorizontal.Guided
import TopologyByExample.Forcing.CaptureFinal.FinalCutHelpers
import TopologyByExample.Forcing.CaptureFinal.Pane
import TopologyByExample.Forcing.CaptureFinal.Reflect
import TopologyByExample.Forcing.CaptureHull.Formula
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Proof that the final large-power model has no binary Souslin trees

Assembles the helpers from `NoTree*` into `no_binary_souslin_tree_final`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset ZFFormula

variable {M : CTM.{u}}

/-- A product forcing being ccc implies its first factor is ccc. -/
theorem hasCCC_fst_of_prod {V : Set ZFSet.{u}} [TransitiveModel V]
    {P Q : ForcingPoset V} (h : HasCCC V (prodPoset P Q)) : HasCCC V P := by
  intro A hAV hA
  let B := ZFSet.sep (fun z ↦ ∃ p ∈ A, z = ZFSet.pair p Q.one) (ZFSet.prod A {Q.one})
  have h1 := Q.one_mem
  have hBV : B ∈ V := sep_mem_of_definable (by zfdef) (prod_mem hAV (singleton_mem h1))
  have hBanti : (prodPoset P Q).IsAntichain B := by
    refine ⟨fun z hz ↦ ?_, fun z₁ hz₁ z₂ hz₂ hne hc ↦ ?_⟩
    · obtain ⟨-, p, hpA, rfl⟩ := ZFSet.mem_sep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hA.1 hpA, Q.one_mem_P⟩
    · obtain ⟨-, p₁, hp₁, rfl⟩ := ZFSet.mem_sep.mp hz₁
      obtain ⟨-, p₂, hp₂, rfl⟩ := ZFSet.mem_sep.mp hz₂
      have hpne : p₁ ≠ p₂ := fun he ↦ hne (he ▸ rfl)
      obtain ⟨r, hr, h1', h2'⟩ := hc
      obtain ⟨rp, _, rq, _, rfl⟩ := ZFSet.mem_prod.mp hr
      exact hA.2 p₁ hp₁ p₂ hp₂ hpne
        ⟨rp, (prodPoset_le_iff.mp h1').1.mem_left,
          (prodPoset_le_iff.mp h1').1, (prodPoset_le_iff.mp h2').1⟩
  have hinj : HasInjectionIn V A B := by
    let g := ZFSet.pairSep (fun p z ↦ z = ZFSet.pair p Q.one) A B
    refine ⟨g, pairSep_mem (by zfdef) hAV hBV,
      ⟨fun _ hz ↦ by
        obtain ⟨p, hp, z, hz', rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hp, hz'⟩,
       fun p hp ↦ ⟨ZFSet.pair p Q.one,
         Filling.pair_mem_pairSep.mpr ⟨hp,
           ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.mem_singleton.mpr rfl⟩,
             p, hp, rfl⟩, rfl⟩,
         fun _ hz ↦ (Filling.pair_mem_pairSep.mp hz).2.2⟩⟩,
      fun _ _ _ _ _ _ hz₁ hz₂ ↦
        (ZFSet.pair_inj.mp (((Filling.pair_mem_pairSep.mp hz₁).2.2).symm.trans
          (Filling.pair_mem_pairSep.mp hz₂).2.2)).1⟩
  exact hasInjectionIn_trans hAV hBV omega_mem hinj (h B hBV hBanti)

/-- Helper: given an uncountable `X` with bijection onto `R ⊆ cardIn V X`, transfinite recursion
on `aleph1In V` produces a definable function `wfRec step` picking distinct elements of `R`. -/
private theorem exists_wfRec_injective_into_range {V : Set ZFSet.{u}} [TransitiveModel V]
    {X R f : ZFSet.{u}} (hXV : X ∈ V) (hunc : ¬ IsCountableIn V X)
    (hκO : (cardIn V X).IsOrdinal) (hfV : f ∈ V) (hff : ZFSet.IsFunc X (cardIn V X) f)
    (hfinj : ∀ x₁ ∈ X, ∀ x₂ ∈ X, ∀ y ∈ cardIn V X,
      ZFSet.pair x₁ y ∈ f → ZFSet.pair x₂ y ∈ f → x₁ = x₂)
    (hRV : R ∈ V) (hRsub : R ⊆ cardIn V X)
    (hR_ran : ∀ y, y ∈ R ↔ ∃ x, ZFSet.pair x y ∈ f) :
    ∃ g ∈ V, ZFSet.IsFunc (aleph1In V) R g ∧
      ∀ α₁ ∈ aleph1In V, ∀ α₂ ∈ aleph1In V, ∀ r,
        ZFSet.pair α₁ r ∈ g → ZFSet.pair α₂ r ∈ g → α₁ = α₂ := by
  have h1V : aleph1In V ∈ V := aleph1In_mem
  let κ := cardIn V X
  classical
  let step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun _ h ↦
    if hn : ∃ y ∈ R, y ∉ ran h then
      (exists_mem_min_ord hκO (P := fun y ↦ y ∈ R ∧ y ∉ ran h)
        ⟨hn.choose, hRsub hn.choose_spec.1, hn.choose_spec⟩).choose
    else ∅
  have hstep_iff : ∀ a h r : ZFSet.{u}, r = step a h ↔
      ((∃ y ∈ R, y ∉ ran h) ∧ r ∈ R ∧ r ∉ ran h ∧ ∀ z ∈ R, z ∉ ran h → r ⊆ z) ∨
      ((¬ ∃ y ∈ R, y ∉ ran h) ∧ r = ∅) := by
    intro a h r
    unfold step
    by_cases hn : ∃ y ∈ R, y ∉ ran h
    · rw [dite_eq_left hn]
      let m := (exists_mem_min_ord hκO (P := fun y ↦ y ∈ R ∧ y ∉ ran h)
        ⟨hn.choose, hRsub hn.choose_spec.1, hn.choose_spec⟩).choose
      obtain ⟨-, ⟨hmR, hmN⟩, hmmin⟩ := (exists_mem_min_ord hκO (P := fun y ↦ y ∈ R ∧ y ∉ ran h)
        ⟨hn.choose, hRsub hn.choose_spec.1, hn.choose_spec⟩).choose_spec
      have hmin : ∀ z ∈ R, z ∉ ran h → m ⊆ z := fun z hzR hzN ↦
        (ZFSet.IsOrdinal.mem_trichotomous (hκO.mem (hRsub hzR)) (hκO.mem (hRsub hmR))).elim
          (fun hlt ↦ (hmmin z hlt ⟨hzR, hzN⟩).elim)
          (fun he ↦ he.elim (fun heq ↦ heq ▸ subset_rfl)
            (fun hgt ↦ (hκO.mem (hRsub hzR)).subset_of_mem hgt))
      constructor
      · intro he; exact .inl ⟨hn, he ▸ hmR, he ▸ hmN, he ▸ hmin⟩
      · rintro (⟨-, hrR, hrN, hrmin⟩ | ⟨hno, -⟩)
        · exact ZFSet.ext fun w ↦ ⟨fun hw ↦ hrmin m hmR hmN hw, fun hw ↦ hmin r hrR hrN hw⟩
        · exact (hno hn).elim
    · rw [dite_eq_right hn]
      constructor
      · intro he; exact .inr ⟨hn, he⟩
      · rintro (⟨hx, -⟩ | ⟨-, he⟩)
        · exact (hn hx).elim
        · exact he
  have hstep_mem : ∀ a ∈ V, ∀ h ∈ V, step a h ∈ V := by
    intro a _ h _
    unfold step
    split_ifs with hn
    · exact TransitiveModel.trans hRV
        (exists_mem_min_ord hκO (P := fun y ↦ y ∈ R ∧ y ∉ ran h)
          ⟨hn.choose, hRsub hn.choose_spec.1, hn.choose_spec⟩).choose_spec.2.1.1
    · exact empty_mem _
  have hstep_def : Definable3 V (fun a h r ↦ r = step a h) := by
    have hd : Definable3 V (fun _ h r ↦
        ((∃ y ∈ R, ¬ ∃ u ∈ V, ZFSet.pair u y ∈ h) ∧ r ∈ R ∧ (¬ ∃ u ∈ V, ZFSet.pair u r ∈ h) ∧
          ∀ z ∈ R, (¬ ∃ u ∈ V, ZFSet.pair u z ∈ h) → r ⊆ z) ∨
        ((¬ ∃ y ∈ R, ¬ ∃ u ∈ V, ZFSet.pair u y ∈ h) ∧ r = ∅)) := by zfdef
    refine hd.of_iff fun ρ hρ ↦ ?_
    have hmem_ran {h y : ZFSet.{u}} (hhV : h ∈ V) :
        y ∈ ran h ↔ ∃ u ∈ V, ZFSet.pair u y ∈ h := by
      rw [mem_ran]
      exact ⟨fun ⟨u, hu⟩ ↦ ⟨u, TransitiveModel.trans (TransitiveModel.trans
          (TransitiveModel.trans hhV hu) (ZFSet.mem_pair.mpr (.inl rfl)))
          (ZFSet.mem_singleton.mpr rfl), hu⟩,
        fun ⟨u, _, hu⟩ ↦ ⟨u, hu⟩⟩
    have hhV : ρ 1 ∈ V := hρ 1
    simp only [hstep_iff (ρ 0) (ρ 1) (ρ 2), hmem_ran hhV]
  have hwf_mem (α : ZFSet.{u}) (hα : α ∈ V) : wfRec step α ∈ V :=
    wfRec_mem hstep_mem hstep_def hα
  have hwf_def : Definable2 V (fun α r ↦ r = wfRec step α) :=
    wfRec_definable hstep_mem hstep_def
  have hgr_mem (α : ZFSet.{u}) (hα : α ∈ V) : wfRecGraph step α ∈ V := by
    have hd : Definable2 V fun β p ↦ ∃ r ∈ V, r = wfRec step β ∧ p = ZFSet.pair β r := by
      zfdef [hwf_def]
    obtain ⟨S, hSV, hSiff⟩ := replacement_of_definable hd hα
      (fun β hβ ↦ ⟨ZFSet.pair β (wfRec step β),
        ⟨pair_mem (TransitiveModel.trans hα hβ) (hwf_mem β (TransitiveModel.trans hα hβ)),
          wfRec step β, hwf_mem β (TransitiveModel.trans hα hβ), rfl, rfl⟩,
        fun _ ⟨_, _, _, hr, hp⟩ ↦ hp.trans (by rw [hr])⟩)
    have heq : wfRecGraph step α = S := by
      ext p; rw [mem_wfRecGraph, hSiff]; constructor
      · rintro ⟨β, hβ, rfl⟩
        exact ⟨pair_mem (TransitiveModel.trans hα hβ) (hwf_mem β (TransitiveModel.trans hα hβ)),
          β, hβ, wfRec step β, hwf_mem β (TransitiveModel.trans hα hβ), rfl, rfl⟩
      · rintro ⟨-, β, hβ, _, -, rfl, rfl⟩; exact ⟨β, hβ, rfl⟩
    exact heq ▸ hSV
  have hwf_ne : ∀ α ∈ aleph1In V, ∃ y ∈ R, y ∉ ran (wfRecGraph step α) := by
    intro α hα
    have hαV := TransitiveModel.trans h1V hα
    have hαCnt : IsCountableIn V α := hasInjectionIn_of_mem_cardSuccIn omega_mem hα
    by_contra hno; push Not at hno
    let gr := wfRecGraph step α
    have hgrV : gr ∈ V := hgr_mem α hαV
    have hsurj_of_cov : ∀ {γ : ZFSet.{u}}, γ ∈ V → IsCountableIn V γ →
        (∀ δ ∈ γ, wfRec step δ ∈ R) → (∀ r ∈ R, r ∈ ran (wfRecGraph step γ)) → False := by
      intro γ hγV hγCnt hδR hcov
      have hgrγV := hgr_mem γ hγV
      let gγ := ZFSet.sep (fun p ↦ ∃ δ ∈ γ, ∃ r ∈ R,
        p = ZFSet.pair δ r ∧ p ∈ wfRecGraph step γ) (ZFSet.prod γ R)
      have hR_le : HasInjectionIn V R γ :=
        hasInjectionIn_of_hasSurjectionIn hRV hγV
          ⟨gγ, sep_mem_of_definable (by zfdef) (prod_mem hγV hRV),
           ⟨fun _ h ↦ ZFSet.sep_subset h, fun δ hδ ↦ by
             refine ⟨wfRec step δ, ZFSet.mem_sep.mpr
               ⟨ZFSet.pair_mem_prod.mpr ⟨hδ, hδR δ hδ⟩, δ, hδ, _, hδR δ hδ, rfl,
                 mem_wfRecGraph.mpr ⟨δ, hδ, rfl⟩⟩, fun r' hr' ↦ ?_⟩
             obtain ⟨-, _, _, _, _, _, hg'⟩ := ZFSet.mem_sep.mp hr'
             obtain ⟨_, _, he⟩ := mem_wfRecGraph.mp hg'
             obtain ⟨rfl, hr_eq⟩ := ZFSet.pair_inj.mp he
             exact hr_eq⟩,
           fun r hr ↦ by
             obtain ⟨δ, hδr⟩ := mem_ran.mp (hcov r hr)
             obtain ⟨δ', hδ', he⟩ := mem_wfRecGraph.mp hδr
             obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
             exact ⟨δ, hδ', ZFSet.mem_sep.mpr
               ⟨ZFSet.pair_mem_prod.mpr ⟨hδ', hr⟩, δ, hδ', _, hr, rfl, hδr⟩⟩⟩
      exact hunc (hasInjectionIn_trans hXV hRV omega_mem
        ⟨f, hfV, ⟨fun z hz ↦ by
          obtain ⟨x, hx, _, _, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hx, (hR_ran _).mpr ⟨x, hz⟩⟩, hff.2⟩,
          fun x₁ hx₁ x₂ hx₂ y hy ↦ hfinj x₁ hx₁ x₂ hx₂ y (hRsub hy)⟩
        (hasInjectionIn_trans hRV hγV omega_mem hR_le hγCnt))
    by_cases hAll : ∀ β ∈ α, wfRec step β ∈ R
    · exact hsurj_of_cov hαV hαCnt hAll hno
    · push Not at hAll
      obtain ⟨β, hβα, hβnR⟩ := hAll
      have hno' : ¬ ∃ y ∈ R, y ∉ ran (wfRecGraph step β) := by
        rcases (hstep_iff β (wfRecGraph step β) (wfRec step β)).mp (wfRec_eq step β) with
          ⟨-, hrR, -, -⟩ | ⟨hn, -⟩
        · exact (hβnR hrR).elim
        · exact hn
      obtain ⟨γ, hγα, hγno, hγmin⟩ := exists_mem_min_ord (isCardinalIn_aleph1In.1.mem hα)
        (P := fun γ ↦ ¬ ∃ y ∈ R, y ∉ ran (wfRecGraph step γ)) ⟨β, hβα, hno'⟩
      push Not at hγno
      exact hsurj_of_cov (TransitiveModel.trans hαV hγα)
        (hasInjectionIn_of_mem_cardSuccIn omega_mem (isCardinalIn_aleph1In.1.mem_trans hγα hα))
        (fun δ hδ ↦ by
          rcases (hstep_iff δ _ _).mp (wfRec_eq step δ) with ⟨-, h, -⟩ | ⟨hn, -⟩
          · exact h
          · exact (hn (by by_contra hc; exact hγmin δ hδ hc)).elim) hγno
  have hwf_strict : ∀ α ∈ aleph1In V,
      wfRec step α ∈ R ∧ ∀ β ∈ α, wfRec step β ≠ wfRec step α := by
    intro α hα
    rcases (hstep_iff α _ _).mp (wfRec_eq step α) with ⟨-, hrR, hrN, -⟩ | ⟨hno, -⟩
    · refine ⟨hrR, fun β hβ he ↦ hrN (mem_ran.mpr ⟨β, mem_wfRecGraph.mpr ⟨β, hβ, by rw [he]⟩⟩)⟩
    · exact (hno (hwf_ne α hα)).elim
  let g := ZFSet.pairSep (fun α r ↦ r = wfRec step α) (aleph1In V) R
  refine ⟨g, pairSep_mem hwf_def h1V hRV,
    ⟨fun _ hp ↦ by
      obtain ⟨α, hα, r, hr, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hα, hr⟩,
     fun α hα ↦ ⟨_, Filling.pair_mem_pairSep.mpr ⟨hα, (hwf_strict α hα).1, rfl⟩,
       fun _ hr ↦ (Filling.pair_mem_pairSep.mp hr).2.2⟩⟩,
    fun α₁ h₁ α₂ h₂ r hp₁ hp₂ ↦ ?_⟩
  have he₁ := (Filling.pair_mem_pairSep.mp hp₁).2.2
  have he₂ := (Filling.pair_mem_pairSep.mp hp₂).2.2
  rcases ZFSet.IsOrdinal.mem_trichotomous (isCardinalIn_aleph1In.1.mem h₁)
    (isCardinalIn_aleph1In.1.mem h₂) with hlt | heq | hgt
  · exact ((hwf_strict α₂ h₂).2 α₁ hlt (he₁.symm.trans he₂)).elim
  · exact heq
  · exact ((hwf_strict α₁ h₁).2 α₂ hgt (he₂.symm.trans he₁)).elim

/-- Every uncountable set inside a transitive model contains an `ℵ₁`-sized subset. -/
theorem exists_subset_aleph1_of_not_countable {V : Set ZFSet.{u}} [TransitiveModel V]
    {X : ZFSet.{u}} (hXV : X ∈ V) (hunc : ¬ IsCountableIn V X) :
    ∃ Y ∈ V, Y ⊆ X ∧ HasInjectionIn V Y (aleph1In V) ∧ ¬ IsCountableIn V Y := by
  have h1V : aleph1In V ∈ V := aleph1In_mem
  let κ := cardIn V X
  have hκV : κ ∈ V := cardIn_mem hXV
  have hκO : κ.IsOrdinal := isOrdinal_cardIn hXV
  obtain ⟨f, hfV, hff, hfinj⟩ := hasInjectionIn_cardIn hXV
  let R := ran f
  have hRV : R ∈ V := ran_mem hfV
  have hRsub : R ⊆ κ := fun y hy ↦ by
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    obtain ⟨_, _, b, hb, he⟩ := ZFSet.mem_prod.mp (hff.1 hx)
    exact (ZFSet.pair_inj.mp he).2 ▸ hb
  have hR_ran : ∀ y, y ∈ R ↔ ∃ x, ZFSet.pair x y ∈ f := fun _ ↦ mem_ran
  obtain ⟨g, hgV, hgf, hginj⟩ :=
    exists_wfRec_injective_into_range hXV hunc hκO hfV hff hfinj hRV hRsub hR_ran
  let Y := ZFSet.sep (fun x ↦ ∃ α ∈ aleph1In V, ∃ r ∈ R, ZFSet.pair α r ∈ g ∧ ZFSet.pair x r ∈ f) X
  have hYV : Y ∈ V := sep_mem_of_definable (by zfdef) hXV
  have hYsub : Y ⊆ X := ZFSet.sep_subset
  refine ⟨Y, hYV, hYsub, ?_, fun hYcnt ↦ ?_⟩
  · let i := ZFSet.pairSep (fun x α ↦ ∃ r ∈ R, ZFSet.pair α r ∈ g ∧ ZFSet.pair x r ∈ f)
      Y (aleph1In V)
    refine ⟨i, pairSep_mem (by zfdef) hYV h1V,
      ⟨fun _ hz ↦ by
        obtain ⟨x, hx, α, hα, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hx, hα⟩,
       fun x hx ↦ ?_⟩,
      fun x₁ hx₁ x₂ hx₂ α hα hz₁ hz₂ ↦ ?_⟩
    · obtain ⟨-, α, hα, r, hrR, hαr, hxr⟩ := ZFSet.mem_sep.mp hx
      refine ⟨α, Filling.pair_mem_pairSep.mpr ⟨hx, hα, r, hrR, hαr, hxr⟩, fun α' hα' ↦ ?_⟩
      obtain ⟨-, hα'm, r', -, hα'r', hxr'⟩ := Filling.pair_mem_pairSep.mp hα'
      have hrr := (hff.2 x (hYsub hx)).unique hxr' hxr
      exact hginj α' hα'm α hα r (hrr ▸ hα'r') hαr
    · obtain ⟨-, -, r₁, hr₁R, hαr₁, hx₁r₁⟩ := Filling.pair_mem_pairSep.mp hz₁
      obtain ⟨-, -, r₂, -, hαr₂, hx₂r₂⟩ := Filling.pair_mem_pairSep.mp hz₂
      have hrr := (hgf.2 α hα).unique hαr₁ hαr₂
      exact hfinj x₁ (hYsub hx₁) x₂ (hYsub hx₂) r₁ (hRsub hr₁R) hx₁r₁ (hrr ▸ hx₂r₂)
  · have h1Y : HasInjectionIn V (aleph1In V) Y := by
      let j := ZFSet.pairSep (fun α x ↦ ∃ r ∈ R, ZFSet.pair α r ∈ g ∧ ZFSet.pair x r ∈ f)
        (aleph1In V) Y
      refine ⟨j, pairSep_mem (by zfdef) h1V hYV,
        ⟨fun _ hz ↦ by
          obtain ⟨α, hα, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hα, hx⟩,
         fun α hα ↦ ?_⟩,
        fun α₁ hα₁ α₂ hα₂ x hx hz₁ hz₂ ↦ ?_⟩
      · obtain ⟨r, hαr, -⟩ := hgf.2 α hα
        have hrR : r ∈ R := ZFSet.pair_mem_prod.mp (hgf.1 hαr) |>.2 |> fun _ ↦
          by obtain ⟨a, _, b, hb, he⟩ := ZFSet.mem_prod.mp (hgf.1 hαr)
             exact (ZFSet.pair_inj.mp he).2 ▸ hb
        obtain ⟨x, hxr⟩ := mem_ran.mp hrR
        have hxX : x ∈ X := by
          obtain ⟨a, ha, _, _, he⟩ := ZFSet.mem_prod.mp (hff.1 hxr)
          exact (ZFSet.pair_inj.mp he).1 ▸ ha
        have hxY : x ∈ Y := ZFSet.mem_sep.mpr ⟨hxX, α, hα, r, hrR, hαr, hxr⟩
        refine ⟨x, Filling.pair_mem_pairSep.mpr ⟨hα, hxY, r, hrR, hαr, hxr⟩, fun x' hx' ↦ ?_⟩
        obtain ⟨-, hx'Y, r', hr'R, hαr', hx'r'⟩ := Filling.pair_mem_pairSep.mp hx'
        have hrr := (hgf.2 α hα).unique hαr' hαr
        exact hfinj x' (hYsub hx'Y) x hxX r (hRsub hrR) (hrr ▸ hx'r') hxr
      · obtain ⟨-, -, r₁, -, hα₁r₁, hxr₁⟩ := Filling.pair_mem_pairSep.mp hz₁
        obtain ⟨-, -, r₂, -, hα₂r₂, hxr₂⟩ := Filling.pair_mem_pairSep.mp hz₂
        have hrr := (hff.2 x (hYsub hx)).unique hxr₁ hxr₂
        exact hginj α₁ hα₁ α₂ hα₂ r₁ hα₁r₁ (hrr ▸ hα₂r₂)
    exact not_hasInjectionIn_cardSuccIn omega_mem
      (hasInjectionIn_trans h1V hYV omega_mem h1Y hYcnt)

/-- A `powersetIn` bound in `M` survives into any extension `V` via a single `θ` above
`iterPowProd M B₀ 6`. -/
theorem powerset_mem_space_of_iterPow {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ B₀ X : ZFSet.{u}}
    (hMV : M.carrier ⊆ V)
    (hθV : θ ∈ V) (hθReg : IsRegularCardinalIn V θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hXV : X ∈ V) (hB₀M : B₀ ∈ M.carrier)
    (hX_sub : ∀ x ∈ X, x ∈ space V θ)
    (hX_inj : HasInjectionIn V X (iterPowProd M.carrier B₀ 5))
    (hpow_inj : HasInjectionIn V (powersetIn V X) (iterPowProd M.carrier B₀ 6))
    (hiterH : iterPowProd M.carrier B₀ 6 ∈ space V θ) :
    powersetIn V X ∈ space V θ := by
  have h5_sub_6 : HasInjectionIn V (iterPowProd M.carrier B₀ 5) (iterPowProd M.carrier B₀ 6) :=
    HasInjectionIn.in_larger_model (iterPowProd_step_inj hB₀M 5) hMV
  have h5V : iterPowProd M.carrier B₀ 5 ∈ V := hMV (iterPowProd_mem hB₀M 5)
  have h6V : iterPowProd M.carrier B₀ 6 ∈ V := hMV (iterPowProd_mem hB₀M 6)
  have hPV : powersetIn V X ∈ V := powersetIn_mem hXV
  obtain ⟨μ, hμθ, hμInj⟩ := ((mem_heredCardLtIn hθV hθReg.1).mp hiterH).2
  have hμV : μ ∈ V := TransitiveModel.trans hθV hμθ
  have h6_tc : HasInjectionIn V (iterPowProd M.carrier B₀ 6) (tc (iterPowProd M.carrier B₀ 6)) :=
    hasInjectionIn_of_subset h6V (subset_tc _)
  have hPV_inj : HasInjectionIn V (powersetIn V X) μ :=
    hasInjectionIn_trans hPV h6V hμV hpow_inj
      (hasInjectionIn_trans h6V (tc_mem h6V) hμV h6_tc hμInj)
  have hX_inj_μ : HasInjectionIn V X μ :=
    hasInjectionIn_trans hXV h6V hμV
      (hasInjectionIn_trans hXV h5V h6V hX_inj h5_sub_6)
      (hasInjectionIn_trans h6V (tc_mem h6V) hμV h6_tc hμInj)
  have hXH : X ∈ space V θ :=
    mem_heredCardLtIn_of_subset hθV hθReg hWθ hXV hX_sub ⟨μ, hμθ, hX_inj_μ⟩
  refine mem_heredCardLtIn_of_subset hθV hθReg hWθ hPV (fun S hS ↦ ?_) ⟨μ, hμθ, hPV_inj⟩
  exact subset_mem_heredCardLtIn_of_mem hθV hθReg.1 (TransitiveModel.trans hPV hS) hXH
    ((mem_powersetIn hXV).mp hS).2

/-- Lifting a `CaptureHull.Pane M.carrier θ K₀` identity bridge across `symPrep` when `G` and `G'`
agree on every condition `p ∈ R.P ∩ K₀` (implied by `apply D p ⊆ a`). -/
theorem lift_identity_bridge {hP : PowerBase M} (sd : SourceData hP)
    {G G' : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    (hg' : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G')
    {θ K₀ a D : ZFSet.{u}}
    (hPane : Pane M.carrier θ K₀)
    (hR : Fits (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) θ)
    (hRP : (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).P ∈ K₀)
    (hRle : (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).le ∈ K₀)
    (hR1 : (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).one ∈ K₀)
    (hDK : D ∈ K₀)
    (ha_eq : a = K₀ ∩ aleph2In M.carrier)
    (hD_sz : ∀ p ∈ (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).P,
      apply D p ⊆ aleph2In M.carrier ∧
      HasInjectionIn M.carrier (apply D p) (aleph1In M.carrier))
    (hagree : ∀ p ∈ (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).P,
      apply D p ⊆ a → (p ∈ G ↔ p ∈ G')) :
    let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
    ∃ b₁ : Bridge (M.extend R hg).carrier (M.extend R hg').carrier θ (hullGen R K₀ G),
      (∀ τ ∈ K₀, IsName R.P τ → b₁.map (val G τ) = val G' τ) ∧
      (∀ x ∈ K₀, b₁.map x = x) := by
  let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
  have hagree_K : ∀ p ∈ R.P, p ∈ K₀ → (p ∈ G ↔ (Bridge.refl hPane).map p ∈ G') := by
    intro p hp hpK
    change p ∈ G ↔ p ∈ G'
    apply hagree p hp
    intro x hx
    rw [ha_eq]
    exact ZFSet.mem_inter.mpr ⟨hPane.small (hPane.lookup hDK hpK) (hD_sz p hp).2 hx,
      (hD_sz p hp).1 hx⟩
  exact lift_bridge (Bridge.refl hPane) hR hRP hRle hR1
    sd.toSource.cc hR rfl rfl rfl
    hg hg' hagree_K (sd.toSource.first hg) (sd.toSource.first hg')

end TopologyByExample.Forcing.CaptureFinal
