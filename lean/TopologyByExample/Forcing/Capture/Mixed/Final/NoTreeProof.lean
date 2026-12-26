/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Final.TreeNames
import TopologyByExample.Forcing.Capture.Mixed.Horizontal.Guided
import TopologyByExample.Forcing.Capture.Mixed.Marks.Destruction
import TopologyByExample.Forcing.Capture.Mixed.Transition.Marking
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Final Souslin-tree elimination helpers

Consolidates:
- `hasCCC_fst_of_prod`, `exists_subset_aleph1_of_not_countable`, `lift_identity_bridge`,
- `exists_unbounded_tree_forcing`, `exists_hor_forcing_unbounded`,
  `forcesInHTheta_psiHor_of_unbounded`,
- `exists_tree_name_below_cut`, `case_marked_destroys`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel Elementary CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset FormulaMeta

variable {M : CTM.{u}}

/-- A product forcing being ccc implies its first factor is ccc. -/
theorem hasCCC_fst_of_prod {V : Set ZFSet.{u}} [TransitiveModel V]
    {P Q : ForcingPoset V} (h : HasCCC V (prodPoset P Q)) : HasCCC V P := by
  intro A hAV hA
  let B := ZFSet.sep (fun z ↦ ∃ p ∈ A, z = ZFSet.pair p Q.one) (ZFSet.prod A {Q.one})
  have hBV : B ∈ V := sep_mem_of_definable (by have := Q.one_mem; zfdef)
    (prod_mem hAV (singleton_mem Q.one_mem))
  have hBanti : (prodPoset P Q).IsAntichain B :=
    ⟨fun _ hz ↦ let ⟨_, p, hpA, he⟩ := ZFSet.mem_sep.mp hz
        he ▸ ZFSet.pair_mem_prod.mpr ⟨hA.1 hpA, Q.one_mem_P⟩,
     fun _ hz₁ _ hz₂ hne ⟨r, hr, h1', h2'⟩ ↦ by
        obtain ⟨_, p₁, hp₁, rfl⟩ := ZFSet.mem_sep.mp hz₁
        obtain ⟨_, p₂, hp₂, rfl⟩ := ZFSet.mem_sep.mp hz₂
        obtain ⟨rp, _, _, _, rfl⟩ := ZFSet.mem_prod.mp hr
        exact hA.2 p₁ hp₁ p₂ hp₂ (fun he ↦ hne (he ▸ rfl))
          ⟨rp, (prodPoset_le_iff.mp h1').1.mem_left,
            (prodPoset_le_iff.mp h1').1, (prodPoset_le_iff.mp h2').1⟩⟩
  exact hasInjectionIn_trans hAV hBV omega_mem
    ⟨ZFSet.pairSep (fun p z ↦ z = ZFSet.pair p Q.one) A B,
      pairSep_mem (by have := Q.one_mem; zfdef) hAV hBV,
      ⟨Filling.pairSep_subset, fun p hp ↦ ⟨ZFSet.pair p Q.one,
        Filling.pair_mem_pairSep.mpr ⟨hp, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.mem_singleton.mpr rfl⟩, p, hp, rfl⟩, rfl⟩,
        fun _ hz ↦ (Filling.pair_mem_pairSep.mp hz).2.2⟩⟩,
      fun _ _ _ _ _ _ h1 h2 ↦ (ZFSet.pair_inj.mp
        ((Filling.pair_mem_pairSep.mp h1).2.2.symm.trans (Filling.pair_mem_pairSep.mp h2).2.2)).1⟩
    (h B hBV hBanti)

/-- Every uncountable set inside a transitive model contains an `ℵ₁`-sized subset. -/
theorem exists_subset_aleph1_of_not_countable {V : Set ZFSet.{u}} [TransitiveModel V]
    {X : ZFSet.{u}} (hXV : X ∈ V) (hunc : ¬ IsCountableIn V X) :
    ∃ Y ∈ V, Y ⊆ X ∧ HasInjectionIn V Y (aleph1In V) ∧ ¬ IsCountableIn V Y := by
  have h1V : aleph1In V ∈ V := aleph1In_mem
  let κ := cardIn V X; have hκO := isOrdinal_cardIn hXV
  obtain ⟨f, hfV, hff, hfinj⟩ := hasInjectionIn_cardIn hXV
  let R := ran f; have hRV := ran_mem hfV
  have hRsub : R ⊆ κ := fun _ hy ↦ let ⟨_, hx⟩ := mem_ran.mp hy
    (ZFSet.pair_mem_prod.mp (hff.1 hx)).2
  classical
  let step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun _ h ↦
    if hn : ∃ y ∈ R, y ∉ ran h then
      (exists_mem_min_ord hκO (P := fun y ↦ y ∈ R ∧ y ∉ ran h)
        ⟨hn.choose, hRsub hn.choose_spec.1, hn.choose_spec⟩).choose else ∅
  have hstep_iff (a h r : ZFSet.{u}) : r = step a h ↔
      ((∃ y ∈ R, y ∉ ran h) ∧ r ∈ R ∧ r ∉ ran h ∧ ∀ z ∈ R, z ∉ ran h → r ⊆ z) ∨
      ((¬ ∃ y ∈ R, y ∉ ran h) ∧ r = ∅) := by
    unfold step; by_cases hn : ∃ y ∈ R, y ∉ ran h
    · rw [dite_eq_left hn]
      obtain ⟨-, ⟨hmR, hmN⟩, hmmin⟩ := (exists_mem_min_ord hκO (P := fun y ↦ y ∈ R ∧ y ∉ ran h)
        ⟨hn.choose, hRsub hn.choose_spec.1, hn.choose_spec⟩).choose_spec
      have hmin : ∀ z ∈ R, z ∉ ran h → _ ⊆ z := fun z hzR hzN ↦
        (ZFSet.IsOrdinal.mem_trichotomous (hκO.mem (hRsub hzR)) (hκO.mem (hRsub hmR))).elim
          (fun hlt ↦ (hmmin z hlt ⟨hzR, hzN⟩).elim)
          (fun he ↦ he.elim (fun heq ↦ heq ▸ subset_rfl)
            (fun hgt ↦ (hκO.mem (hRsub hzR)).subset_of_mem hgt))
      exact ⟨fun he ↦ .inl ⟨hn, he ▸ hmR, he ▸ hmN, he ▸ hmin⟩,
        fun h ↦ h.elim (fun ⟨_, hrR, hrN, hrmin⟩ ↦ ZFSet.ext fun w ↦
          ⟨fun hw ↦ hrmin _ hmR hmN hw, fun hw ↦ hmin r hrR hrN hw⟩) (fun ⟨hno, _⟩ ↦ (hno hn).elim)⟩
    · rw [dite_eq_right hn]
      exact ⟨fun he ↦ .inr ⟨hn, he⟩, fun h ↦ h.elim (fun ⟨hx, _⟩ ↦ (hn hx).elim) And.right⟩
  have hstep_mem : ∀ a ∈ V, ∀ h ∈ V, step a h ∈ V := fun _ _ h _ ↦ by
    unfold step; split_ifs with hn
    · exact TransitiveModel.trans hRV (exists_mem_min_ord hκO (P := fun y ↦ y ∈ R ∧ y ∉ ran h)
        ⟨hn.choose, hRsub hn.choose_spec.1, hn.choose_spec⟩).choose_spec.2.1.1
    · exact empty_mem V
  have hstep_def : Definable3 V (fun a h r ↦ r = step a h) :=
    (by zfdef : Definable3 V fun _ h r ↦
      ((∃ y ∈ R, ¬ ∃ u ∈ V, ZFSet.pair u y ∈ h) ∧ r ∈ R ∧ (¬ ∃ u ∈ V, ZFSet.pair u r ∈ h) ∧
        ∀ z ∈ R, (¬ ∃ u ∈ V, ZFSet.pair u z ∈ h) → r ⊆ z) ∨
      ((¬ ∃ y ∈ R, ¬ ∃ u ∈ V, ZFSet.pair u y ∈ h) ∧ r = ∅)).of_iff fun ρ hρ ↦ by
      have hm {y : ZFSet.{u}} : y ∈ ran (ρ 1) ↔ ∃ u ∈ V, ZFSet.pair u y ∈ ρ 1 :=
        mem_ran.trans ⟨fun ⟨u, hu⟩ ↦ ⟨u, TransitiveModel.trans (TransitiveModel.trans
            (TransitiveModel.trans (hρ 1) hu) (ZFSet.mem_pair.mpr (.inl rfl)))
            (ZFSet.mem_singleton.mpr rfl), hu⟩, fun ⟨u, _, hu⟩ ↦ ⟨u, hu⟩⟩
      simp only [hstep_iff (ρ 0) (ρ 1) (ρ 2), hm]
  have hwf_mem (α : ZFSet.{u}) (hα : α ∈ V) := wfRec_mem hstep_mem hstep_def hα
  have hwf_def := wfRec_definable hstep_mem hstep_def
  have hgr_mem (α : ZFSet.{u}) (hα : α ∈ V) : wfRecGraph step α ∈ V := by
    obtain ⟨S, hSV, hSiff⟩ := replacement_of_definable
      (by zfdef [hwf_def] : Definable2 V fun β p ↦ ∃ r ∈ V, r = wfRec step β ∧ p = ZFSet.pair β r)
      hα fun β hβ ↦ ⟨ZFSet.pair β (wfRec step β),
        ⟨pair_mem (TransitiveModel.trans hα hβ) (hwf_mem β (TransitiveModel.trans hα hβ)),
          _, hwf_mem β (TransitiveModel.trans hα hβ), rfl, rfl⟩,
        fun _ ⟨_, _, _, hr, hp⟩ ↦ hp.trans (by rw [hr])⟩
    have hgeq : S = wfRecGraph step α := ZFSet.ext fun p ↦ by
      rw [hSiff, mem_wfRecGraph]
      exact ⟨fun ⟨_, β, hβ, _, _, hr, hp⟩ ↦ ⟨β, hβ, hp.trans (by rw [hr])⟩,
        fun ⟨β, hβ, hp⟩ ↦ ⟨hp ▸ pair_mem (TransitiveModel.trans hα hβ)
          (hwf_mem β (TransitiveModel.trans hα hβ)), β, hβ, _,
          hwf_mem β (TransitiveModel.trans hα hβ), rfl, hp⟩⟩
    exact hgeq ▸ hSV
  have hsurj_absurd {γ : ZFSet.{u}} (hγV : γ ∈ V) (hγCnt : IsCountableIn V γ)
      (hδR : ∀ δ ∈ γ, wfRec step δ ∈ R) (hcov : ∀ r ∈ R, r ∈ ran (wfRecGraph step γ)) : False := by
    have _ := hgr_mem γ hγV
    exact hunc (hasInjectionIn_trans hXV hRV omega_mem
      ⟨f, hfV, ⟨fun _ hz ↦ by
          obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩, hff.2⟩,
        fun x₁ hx₁ x₂ hx₂ y hy ↦ hfinj x₁ hx₁ x₂ hx₂ y (hRsub hy)⟩
      (hasInjectionIn_trans hRV hγV omega_mem
        (hasInjectionIn_of_hasSurjectionIn hRV hγV
          ⟨ZFSet.sep (fun p ↦ ∃ δ ∈ γ, ∃ r ∈ R, p = ZFSet.pair δ r ∧ p ∈ wfRecGraph step γ)
              (ZFSet.prod γ R), sep_mem_of_definable (by zfdef) (prod_mem hγV hRV),
            ⟨fun _ h ↦ ZFSet.sep_subset h, fun δ hδ ↦ ⟨wfRec step δ, ZFSet.mem_sep.mpr
                ⟨ZFSet.pair_mem_prod.mpr ⟨hδ, hδR δ hδ⟩, δ, hδ, _, hδR δ hδ, rfl,
                  mem_wfRecGraph.mpr ⟨δ, hδ, rfl⟩⟩,
              fun _ hr' ↦ by
                obtain ⟨_, _, _, _, he, hgr⟩ := (ZFSet.mem_sep.mp hr').2
                obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
                obtain ⟨_, _, he'⟩ := mem_wfRecGraph.mp hgr
                obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'; rfl⟩⟩,
            fun r hr ↦ by
              obtain ⟨δ, hδr⟩ := mem_ran.mp (hcov r hr)
              obtain ⟨δ', hδ', he⟩ := mem_wfRecGraph.mp hδr
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
              exact ⟨δ, hδ', ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hδ', hr⟩,
                δ, hδ', _, hr, rfl, hδr⟩⟩⟩) hγCnt))
  have hwf_ne : ∀ α ∈ aleph1In V, ∃ y ∈ R, y ∉ ran (wfRecGraph step α) := fun α hα ↦ by
    by_contra hno; push Not at hno
    by_cases hAll : ∀ β ∈ α, wfRec step β ∈ R
    · exact hsurj_absurd (TransitiveModel.trans h1V hα)
        (hasInjectionIn_of_mem_cardSuccIn omega_mem hα) hAll (fun r hr ↦ hno r hr)
    · push Not at hAll; obtain ⟨β, hβα, hβnR⟩ := hAll
      obtain ⟨γ, hγα, hγno, hγmin⟩ := exists_mem_min_ord (isCardinalIn_aleph1In.1.mem hα)
        (P := fun γ ↦ ¬ ∃ y ∈ R, y ∉ ran (wfRecGraph step γ))
        ⟨β, hβα, ((hstep_iff β _ _).mp (wfRec_eq step β)).elim
          (fun ⟨_, h, _⟩ ↦ (hβnR h).elim) And.left⟩
      push Not at hγno
      exact hsurj_absurd (TransitiveModel.trans (TransitiveModel.trans h1V hα) hγα)
        (hasInjectionIn_of_mem_cardSuccIn omega_mem (isCardinalIn_aleph1In.1.mem_trans hγα hα))
        (fun δ hδ ↦ ((hstep_iff δ _ _).mp (wfRec_eq step δ)).elim
          (fun h ↦ h.2.1) (fun ⟨hn, _⟩ ↦ (hn (by by_contra hc; exact hγmin δ hδ hc)).elim))
        (fun r hr ↦ hγno r hr)
  have hwf_strict : ∀ α ∈ aleph1In V, wfRec step α ∈ R ∧ ∀ β ∈ α, wfRec step β ≠ wfRec step α :=
    fun α hα ↦ ((hstep_iff α _ _).mp (wfRec_eq step α)).elim
      (fun ⟨_, hrR, hrN, _⟩ ↦ ⟨hrR, fun β hβ he ↦
        hrN (mem_ran.mpr ⟨β, mem_wfRecGraph.mpr ⟨β, hβ, by rw [he]⟩⟩)⟩)
      (fun ⟨hno, _⟩ ↦ (hno (hwf_ne α hα)).elim)
  let g := ZFSet.pairSep (fun α r ↦ r = wfRec step α) (aleph1In V) R
  have hgV : g ∈ V := pairSep_mem hwf_def h1V hRV
  have hgf : ZFSet.IsFunc (aleph1In V) R g :=
    ⟨Filling.pairSep_subset, fun α hα ↦ ⟨_, Filling.pair_mem_pairSep.mpr
      ⟨hα, (hwf_strict α hα).1, rfl⟩, fun _ hr ↦ (Filling.pair_mem_pairSep.mp hr).2.2⟩⟩
  have hginj : ∀ α₁ ∈ aleph1In V, ∀ α₂ ∈ aleph1In V, ∀ r,
      ZFSet.pair α₁ r ∈ g → ZFSet.pair α₂ r ∈ g → α₁ = α₂ := fun α₁ h₁ α₂ h₂ _ hp₁ hp₂ ↦ by
    have he₁ := (Filling.pair_mem_pairSep.mp hp₁).2.2
    have he₂ := (Filling.pair_mem_pairSep.mp hp₂).2.2
    rcases ZFSet.IsOrdinal.mem_trichotomous (isCardinalIn_aleph1In.1.mem h₁)
      (isCardinalIn_aleph1In.1.mem h₂) with hlt | heq | hgt
    · exact ((hwf_strict α₂ h₂).2 α₁ hlt (he₁.symm.trans he₂)).elim
    · exact heq
    · exact ((hwf_strict α₁ h₁).2 α₂ hgt (he₂.symm.trans he₁)).elim
  let Y := ZFSet.sep (fun x ↦ ∃ α ∈ aleph1In V, ∃ r ∈ R, ZFSet.pair α r ∈ g ∧ ZFSet.pair x r ∈ f) X
  have hYV : Y ∈ V := sep_mem_of_definable (by zfdef) hXV
  exact ⟨Y, hYV, ZFSet.sep_subset,
    ⟨ZFSet.pairSep (fun x α ↦ ∃ r ∈ R, ZFSet.pair α r ∈ g ∧ ZFSet.pair x r ∈ f) Y (aleph1In V),
      pairSep_mem (by zfdef) hYV h1V, ⟨Filling.pairSep_subset, fun x hx ↦ by
        obtain ⟨_, α, hα, r, hrR, hαr, hxr⟩ := ZFSet.mem_sep.mp hx
        exact ⟨α, Filling.pair_mem_pairSep.mpr ⟨hx, hα, r, hrR, hαr, hxr⟩, fun _ hα' ↦ by
          obtain ⟨_, hα'm, r', _, hα'r', hxr'⟩ := Filling.pair_mem_pairSep.mp hα'
          exact hginj _ hα'm α hα r
            (((hff.2 x (ZFSet.sep_subset hx)).unique hxr' hxr) ▸ hα'r') hαr⟩⟩,
      fun x₁ hx₁ x₂ hx₂ α hα h1 h2 ↦ by
        obtain ⟨_, _, r₁, hr₁R, hαr₁, hx₁r₁⟩ := Filling.pair_mem_pairSep.mp h1
        obtain ⟨_, _, r₂, _, hαr₂, hx₂r₂⟩ := Filling.pair_mem_pairSep.mp h2
        exact hfinj x₁ (ZFSet.sep_subset hx₁) x₂ (ZFSet.sep_subset hx₂) r₁ (hRsub hr₁R) hx₁r₁
          (((hgf.2 α hα).unique hαr₁ hαr₂) ▸ hx₂r₂)⟩,
    fun hYcnt ↦ not_hasInjectionIn_cardSuccIn omega_mem
      (hasInjectionIn_trans h1V hYV omega_mem
        ⟨ZFSet.pairSep (fun α x ↦ ∃ r ∈ R, ZFSet.pair α r ∈ g ∧ ZFSet.pair x r ∈ f)
            (aleph1In V) Y,
          pairSep_mem (by zfdef) h1V hYV, ⟨⟨Filling.pairSep_subset, fun α hα ↦ by
            obtain ⟨r, hαr, -⟩ := hgf.2 α hα
            have hrR := (ZFSet.pair_mem_prod.mp (hgf.1 hαr)).2
            obtain ⟨x, hxr⟩ := mem_ran.mp hrR
            have hxX := (ZFSet.pair_mem_prod.mp (hff.1 hxr)).1
            have hxY : x ∈ Y := ZFSet.mem_sep.mpr ⟨hxX, α, hα, r, hrR, hαr, hxr⟩
            exact ⟨x, Filling.pair_mem_pairSep.mpr ⟨hα, hxY, r, hrR, hαr, hxr⟩, fun _ hx' ↦ by
              obtain ⟨_, hx'Y, r', _, hαr', hx'r'⟩ := Filling.pair_mem_pairSep.mp hx'
              exact hfinj _ (ZFSet.sep_subset hx'Y) x hxX r (hRsub hrR)
                (((hgf.2 α hα).unique hαr' hαr) ▸ hx'r') hxr⟩⟩,
          fun α₁ hα₁ α₂ hα₂ x hx h1 h2 ↦ by
            obtain ⟨_, _, r₁, _, hα₁r₁, hxr₁⟩ := Filling.pair_mem_pairSep.mp h1
            obtain ⟨_, _, r₂, _, hα₂r₂, hxr₂⟩ := Filling.pair_mem_pairSep.mp h2
            exact hginj α₁ hα₁ α₂ hα₂ r₁ hα₁r₁
              (((hff.2 x (ZFSet.sep_subset hx)).unique hxr₁ hxr₂) ▸ hα₂r₂)⟩⟩ hYcnt)⟩

/-- Lift a `Pane M.carrier θ K₀` identity bridge across `symPrep`. -/
theorem lift_identity_bridge {hP : PowerBase M} (sd : SourceData hP) {G G' : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    (hg' : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G')
    {θ K₀ a D : ZFSet.{u}} (hPane : Pane M.carrier θ K₀)
    (hR : Fits (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) θ)
    (hRP : (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).P ∈ K₀)
    (hRle : (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).le ∈ K₀)
    (hR1 : (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).one ∈ K₀)
    (hDK : D ∈ K₀) (ha_eq : a = K₀ ∩ aleph2In M.carrier)
    (hD_sz : ∀ p ∈ (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).P,
      apply D p ⊆ aleph2In M.carrier ∧ HasInjectionIn M.carrier (apply D p) (aleph1In M.carrier))
    (hagree : ∀ p ∈ (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).P,
      apply D p ⊆ a → (p ∈ G ↔ p ∈ G')) :
    let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
    ∃ b₁ : PaneBridge (M.extend R hg).carrier (M.extend R hg').carrier θ (genericSubmodel R K₀ G),
      (∀ τ ∈ K₀, IsName R.P τ → b₁.map (val G τ) = val G' τ) ∧ (∀ x ∈ K₀, b₁.map x = x) :=
  lift_bridge (PaneBridge.refl hPane) hR hRP hRle hR1 sd.toSource.cc hR rfl rfl rfl hg hg'
    (fun p hp hpK ↦ hagree p hp fun _ hx ↦ ha_eq ▸
      ZFSet.mem_inter.mpr ⟨hPane.small (hPane.lookup hDK hpK) (hD_sz p hp).2 hx, (hD_sz p hp).1 hx⟩)
    (sd.toSource.first hg) (sd.toSource.first hg')

/-- Derive unbounded forcing of `phiTree` from a generic Souslin tree `T`. -/
theorem exists_unbounded_tree_forcing {hP : PowerBase M} (sd : SourceData hP) {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {X₁ : ZFSet.{u}} (hX₁ : (sd.toSource.layout hg).Guided X₁) {H_κ : Set ZFSet.{u}}
    (hH_κ : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H_κ)
    {J_κ : Set ZFSet.{u}} (hJ_κ : IsGeneric ((sd.toSource.layout hg).order hH_κ) J_κ)
    {τ_T T : ZFSet.{u}} (hτW : τ_T ∈ ((sd.toSource.layout hg).world hH_κ).carrier)
    (hτN : IsName ((sd.toSource.layout hg).order hH_κ).P τ_T) (hτVal : val J_κ τ_T = T)
    (hT : IsBinarySouslinTreeIn (((sd.toSource.layout hg).world hH_κ).extend _ hJ_κ).carrier T) :
    ∃ r₀ ∈ J_κ, Forces ((sd.toSource.layout hg).order hH_κ) phiTree.{u} r₀
      (envOfList [check (∅ : ZFSet.{u}) ZFSet.omega.{u},
        check (∅ : ZFSet.{u}) (aleph1In M.carrier),
        check (∅ : ZFSet.{u}) (zfNat.{u} 2), τ_T]) := by
  let L₁ := sd.toSource.layout hg; let hκδ := sd.toSource.last hg
  let O := L₁.order hH_κ; let W_κ := L₁.world hH_κ; let U := W_κ.extend O hJ_κ
  let : TransitiveModel (M.extend _ hg).carrier := (M.extend _ hg).model
  let : TransitiveModel W_κ.carrier := W_κ.model; let : TransitiveModel U.carrier := U.model
  have h1U := ((omegaCovers_of_noNew_aleph2CC _ _ (noNew_of_quiet ((hX₁.preserved hκδ).quiet hH_κ))
    (layout_order_aleph2CC sd hg hX₁ hκδ (by rw [sd.toSource.second hg]) hH_κ) hJ_κ).aleph1.trans
    ((ccc_preserves_aleph1 _ ((sd.chainAt hg).hor_ccc hκδ) hH_κ).trans (sd.toSource.first hg)))
  have hO1 : O.one = ∅ := (L₁.live hH_κ).top
  let : TransitiveModel (genericExtension M.carrier
    (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).P G) := (M.extend _ hg).model
  let : TransitiveModel (genericExtension W_κ.carrier O.P J_κ) := U.model
  have hsub := (subset_genericExtension _ hg.one_mem).trans (subset_genericExtension _ hH_κ.one_mem)
  have hcM : ∀ x ∈ M.carrier, check (∅ : ZFSet.{u}) x ∈ M.carrier :=
    fun _ hx ↦ check_mem (empty_mem M.carrier) hx
  refine (truth_lemma hJ_κ phiTree.{u}
    (fun i ↦ by rcases i with _ | _ | _ | _ | _
                exacts [hsub (hcM _ omega_mem), hsub (hcM _ aleph1In_mem),
                  hsub (hcM _ (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))),
                  hτW, empty_mem _])
    (fun i ↦ by have h1 : (∅ : ZFSet.{u}) ∈ O.P := hO1 ▸ O.one_mem_P
                rcases i with _ | _ | _ | _ | _
                exacts [isName_check h1 _, isName_check h1 _, isName_check h1 _,
                  hτN, isName_empty _])).mp ?_
  rw [show val J_κ ∘ envOfList [check (∅ : ZFSet.{u}) ZFSet.omega.{u},
        check (∅ : ZFSet.{u}) (aleph1In M.carrier),
        check (∅ : ZFSet.{u}) (zfNat.{u} 2), τ_T] =
      envOfList [ZFSet.omega.{u}, aleph1In U.carrier, zfNat.{u} 2, T] from funext fun i ↦ by
    have h1J : (∅ : ZFSet.{u}) ∈ J_κ := hO1 ▸ hJ_κ.one_mem
    rcases i with _ | _ | _ | _ | _
    · simp only [Function.comp_apply, envOfList, List.getD, List.getElem?_cons_zero,
        Option.getD_some]; exact val_check h1J _
    · simp only [Function.comp_apply, envOfList, List.getD, List.getElem?_cons_succ,
        List.getElem?_cons_zero, Option.getD_some]; rw [val_check h1J, h1U]
    · simp only [Function.comp_apply, envOfList, List.getD, List.getElem?_cons_succ,
        List.getElem?_cons_zero, Option.getD_some]; exact val_check h1J _
    · simp only [Function.comp_apply, envOfList, List.getD, List.getElem?_cons_succ,
        List.getElem?_cons_zero, Option.getD_some]; exact hτVal
    · simp only [Function.comp_apply, envOfList, List.getD, List.getElem?_cons_succ,
        List.getElem?_nil, Option.getD_none]; exact val_empty J_κ]
  exact (realize_phiTree_iff (show T ∈ U.carrier from ⟨τ_T, hτW, hτN, hτVal⟩)).mpr hT

/-- Extract `p₀ ∈ H_κ` forcing `exists_unbounded_psiHor` unboundedly in `L₁.hor hκδ`. -/
theorem exists_hor_forcing_unbounded {hP : PowerBase M} (sd : SourceData hP) {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {H_κ : Set ZFSet.{u}}
    (hH_κ : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H_κ)
    {r₀ η_r₀ η_T τ_T : ZFSet.{u}}
    (hηr_N : η_r₀ ∈ (M.extend _ hg).carrier) (hηT_N : η_T ∈ (M.extend _ hg).carrier)
    (hηr_name : IsName ((sd.toSource.layout hg).hor (sd.toSource.last hg)).P η_r₀)
    (hηT_name : IsName ((sd.toSource.layout hg).hor (sd.toSource.last hg)).P η_T)
    (hηr_val : val H_κ η_r₀ = r₀) (hηT_val : val H_κ η_T = τ_T)
    (hτ_isN : IsName ((sd.toSource.layout hg).order hH_κ).P τ_T)
    (hFr₀ : Forces ((sd.toSource.layout hg).order hH_κ) phiTree.{u} r₀
      (envOfList [check (∅ : ZFSet.{u}) ZFSet.omega.{u},
        check (∅ : ZFSet.{u}) (aleph1In M.carrier),
        check (∅ : ZFSet.{u}) (zfNat.{u} 2), τ_T])) :
    let L₁ := sd.toSource.layout hg
    let c₀ := check (∅ : ZFSet.{u}) ZFSet.omega.{u}
    let c₁ := check (∅ : ZFSet.{u}) (aleph1In M.carrier)
    let c₂ := check (∅ : ZFSet.{u}) (zfNat.{u} 2)
    ∃ p₀ ∈ H_κ, Forces (L₁.hor (sd.toSource.last hg)) exists_unbounded_psiHor.{u}.choose p₀
      (envOfList [L₁.code (aleph2In M.carrier), η_r₀,
        check (∅ : ZFSet.{u}) c₀, check (∅ : ZFSet.{u}) c₁, check (∅ : ZFSet.{u}) c₂, η_T]) := by
  let L₁ := sd.toSource.layout hg; let hκδ := sd.toSource.last hg
  let Q := L₁.hor hκδ; let O := L₁.order hH_κ
  let : TransitiveModel (L₁.world hH_κ).carrier := (L₁.world hH_κ).model
  have hQ1 : Q.one = ∅ := (sd.chainAt hg).hor_top hκδ
  have hsub := subset_genericExtension _ hg.one_mem
  have hcM : ∀ x ∈ M.carrier, check (∅ : ZFSet.{u}) x ∈ M.carrier :=
    fun _ hx ↦ check_mem (empty_mem M.carrier) hx
  have h1H : (∅ : ZFSet.{u}) ∈ H_κ := hQ1 ▸ hH_κ.one_mem
  refine (truth_lemma hH_κ exists_unbounded_psiHor.{u}.choose
    (fun i ↦ by rcases i with _ | _ | _ | _ | _ | _ | _
                exacts [L₁.code_mem hκδ, hηr_N, hsub (hcM _ (hcM _ omega_mem)),
                  hsub (hcM _ (hcM _ aleph1In_mem)),
                  hsub (hcM _ (hcM _ (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)))),
                  hηT_N, empty_mem _])
    (fun i ↦ by have h1 : (∅ : ZFSet.{u}) ∈ Q.P := hQ1 ▸ Q.one_mem_P
                rcases i with _ | _ | _ | _ | _ | _ | _
                exacts [(L₁.name hκδ).isName, hηr_name, isName_check h1 _, isName_check h1 _,
                  isName_check h1 _, hηT_name, isName_empty _])).mp ?_
  rw [show val H_κ ∘ envOfList [L₁.code (aleph2In M.carrier), η_r₀,
        check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) ZFSet.omega.{u}),
        check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (aleph1In M.carrier)),
        check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (zfNat.{u} 2)), η_T] =
      envOfList [record O, r₀, check (∅ : ZFSet.{u}) ZFSet.omega.{u},
        check (∅ : ZFSet.{u}) (aleph1In M.carrier),
        check (∅ : ZFSet.{u}) (zfNat.{u} 2), τ_T] from funext fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _ | _
    · exact (L₁.live hH_κ).code
    · exact hηr_val
    · exact val_check h1H _
    · exact val_check h1H _
    · exact val_check h1H _
    · exact hηT_val
    · exact val_empty H_κ]
  exact (exists_unbounded_psiHor.{u}.choose_spec O ⟨η_r₀, hηr_N, hηr_name, hηr_val⟩
    (subset_genericExtension _ hH_κ.one_mem (hsub (hcM _ omega_mem)))
    (subset_genericExtension _ hH_κ.one_mem (hsub (hcM _ aleph1In_mem)))
    (subset_genericExtension _ hH_κ.one_mem (hsub (hcM _
      (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)))))
    ⟨η_T, hηT_N, hηT_name, hηT_val⟩).mpr ⟨hτ_isN, hFr₀⟩

/-- Upgrade unbounded forcing of `phiTree` at `(p₀, r₀)` to
`ForcesInHTheta (L₁.hor hκδ) θ psiHor p₀ [...]`. -/
theorem forcesInHTheta_psiHor_of_unbounded {hP : PowerBase M} (sd : SourceData hP)
    {G : Set ZFSet.{u}} (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {X₁ : ZFSet.{u}} (hX₁ : (sd.toSource.layout hg).Guided X₁) {θ p₀ η_r₀ η_T : ZFSet.{u}}
    (hθN : HThetaSize (M.extend _ hg).carrier θ)
    (hhor_fits : Fits ((sd.toSource.layout hg).hor (sd.toSource.last hg)) θ)
    (hWκ_ok : ∀ H (hH : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H),
      let L₁ := sd.toSource.layout hg; let W := L₁.world hH
      HThetaSize W.carrier θ ∧ Fits (L₁.order hH) θ ∧ ∀ J (hJ : IsGeneric (L₁.order hH) J),
        let U := W.extend (L₁.order hH) hJ; letI : TransitiveModel U.carrier := U.model
        HThetaSize U.carrier θ ∧
        powersetIn U.carrier (binPairs U.carrier) ∈ HThetaSpace U.carrier θ ∧
        powersetIn U.carrier (ZFSet.prod (binPairs U.carrier) ZFSet.omega) ∈
          HThetaSpace U.carrier θ)
    (hp₀P : p₀ ∈ ((sd.toSource.layout hg).hor (sd.toSource.last hg)).P)
    (hcode_H : (sd.toSource.layout hg).code (aleph2In M.carrier) ∈
      HThetaSpace (M.extend _ hg).carrier θ)
    (hηr_H : η_r₀ ∈ HThetaSpace (M.extend _ hg).carrier θ)
    (hηT_H : η_T ∈ HThetaSpace (M.extend _ hg).carrier θ)
    (hηr_name : IsName ((sd.toSource.layout hg).hor (sd.toSource.last hg)).P η_r₀)
    (hηT_name : IsName ((sd.toSource.layout hg).hor (sd.toSource.last hg)).P η_T)
    (hc₀_H : check (∅ : ZFSet.{u}) ZFSet.omega.{u} ∈ HThetaSpace (M.extend _ hg).carrier θ)
    (hc₁_H : check (∅ : ZFSet.{u}) (aleph1In M.carrier) ∈ HThetaSpace (M.extend _ hg).carrier θ)
    (hc₂_H : check (∅ : ZFSet.{u}) (zfNat.{u} 2) ∈ HThetaSpace (M.extend _ hg).carrier θ)
    (hcc₀_H : check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) ZFSet.omega.{u}) ∈
      HThetaSpace (M.extend _ hg).carrier θ)
    (hcc₁_H : check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (aleph1In M.carrier)) ∈
      HThetaSpace (M.extend _ hg).carrier θ)
    (hcc₂_H : check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (zfNat.{u} 2)) ∈
      HThetaSpace (M.extend _ hg).carrier θ)
    (hF_unb : Forces ((sd.toSource.layout hg).hor (sd.toSource.last hg))
      exists_unbounded_psiHor.{u}.choose p₀
      (envOfList [(sd.toSource.layout hg).code (aleph2In M.carrier), η_r₀,
        check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) ZFSet.omega.{u}),
        check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (aleph1In M.carrier)),
        check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (zfNat.{u} 2)), η_T])) :
    let L₁ := sd.toSource.layout hg; let Q := L₁.hor (sd.toSource.last hg)
    let c₀ := check (∅ : ZFSet.{u}) ZFSet.omega.{u}
    let c₁ := check (∅ : ZFSet.{u}) (aleph1In M.carrier)
    let c₂ := check (∅ : ZFSet.{u}) (zfNat.{u} 2)
    ForcesInHTheta Q θ exists_psiHor.{u}.choose p₀
      (envOfList [check (∅ : ZFSet.{u}) c₀, check (∅ : ZFSet.{u}) c₁,
        check (∅ : ZFSet.{u}) c₂, L₁.code (aleph2In M.carrier), η_r₀, η_T]) := by
  let L₁ := sd.toSource.layout hg; let N₁ := M.extend _ hg; let κ := aleph2In M.carrier
  let hκδ := sd.toSource.last hg; let Q := L₁.hor hκδ
  let c₀ := check (∅ : ZFSet.{u}) ZFSet.omega.{u}
  let c₁ := check (∅ : ZFSet.{u}) (aleph1In M.carrier)
  let c₂ := check (∅ : ZFSet.{u}) (zfNat.{u} 2)
  let cc₀ := check (∅ : ZFSet.{u}) c₀; let cc₁ := check (∅ : ZFSet.{u}) c₁
  let cc₂ := check (∅ : ZFSet.{u}) c₂
  have hQ1 : Q.one = ∅ := (sd.chainAt hg).hor_top hκδ
  have hρ_name (i : ℕ) : IsName Q.P (envOfList [cc₀, cc₁, cc₂, L₁.code κ, η_r₀, η_T] i) := by
    have h1 : (∅ : ZFSet.{u}) ∈ Q.P := hQ1 ▸ Q.one_mem_P
    rcases i with _ | _ | _ | _ | _ | _ | _
    exacts [isName_check h1 _, isName_check h1 _, isName_check h1 _, (L₁.name hκδ).isName,
      hηr_name, hηT_name, isName_empty _]
  have hρ_H (i : ℕ) : envOfList [cc₀, cc₁, cc₂, L₁.code κ, η_r₀, η_T] i ∈
      HThetaSpace N₁.carrier θ := by
    rcases i with _ | _ | _ | _ | _ | _ | _
    exacts [hcc₀_H, hcc₁_H, hcc₂_H, hcode_H, hηr_H, hηT_H,
      hθN.down (ordinal_mem_heredCardLtIn hθN.mem hθN.regular.1 hθN.omega) ZFSet.omega_zero]
  refine ForcesInHTheta.of_dense hp₀P fun q hqP hqp ↦ ?_
  obtain ⟨H, hH, hqH⟩ := exists_generic N₁ Q hqP
  have hp₀H := hH.upward hqH hp₀P hqp
  let W := L₁.world hH; let O := L₁.order hH; let : TransitiveModel W.carrier := W.model
  have hO1 : O.one = ∅ := (L₁.live hH).top; have h1H : (∅ : ZFSet.{u}) ∈ H := hQ1 ▸ hH.one_mem
  obtain ⟨hθW, hO_fits, hU_ok⟩ := hWκ_ok H hH
  have h1W := (ccc_preserves_aleph1 _ ((sd.chainAt hg).hor_ccc hκδ) hH).trans (sd.toSource.first hg)
  have hord_cc := layout_order_aleph2CC sd hg hX₁ hκδ (by rw [sd.toSource.second hg]) hH
  have hord_nn := noNew_of_quiet ((hX₁.preserved hκδ).quiet hH)
  have hRW_unb := (truth_lemma hH exists_unbounded_psiHor.{u}.choose
    (fun i ↦ by rcases i with _ | _ | _ | _ | _ | _ | _
                exacts [hθN.sub hcode_H, hθN.sub hηr_H, hθN.sub hcc₀_H, hθN.sub hcc₁_H,
                  hθN.sub hcc₂_H, hθN.sub hηT_H, empty_mem _])
    (fun i ↦ by have h1 : (∅ : ZFSet.{u}) ∈ Q.P := hQ1 ▸ Q.one_mem_P
                rcases i with _ | _ | _ | _ | _ | _ | _
                exacts [(L₁.name hκδ).isName, hηr_name, isName_check h1 _, isName_check h1 _,
                  isName_check h1 _, hηT_name, isName_empty _])).mpr ⟨p₀, hp₀H, hF_unb⟩
  rw [show val H ∘ envOfList [L₁.code κ, η_r₀, cc₀, cc₁, cc₂, η_T] =
      envOfList [record O, val H η_r₀, c₀, c₁, c₂, val H η_T] from funext fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _ | _
    exacts [(L₁.live hH).code, rfl, val_check h1H _, val_check h1H _, val_check h1H _, rfl,
      val_empty H]] at hRW_unb
  obtain ⟨hτN_O, hFO⟩ := (exists_unbounded_psiHor.{u}.choose_spec O
    ⟨η_r₀, hθN.sub hηr_H, hηr_name, rfl⟩
    (subset_genericExtension _ hH.one_mem (hθN.sub hc₀_H))
    (subset_genericExtension _ hH.one_mem (hθN.sub hc₁_H))
    (subset_genericExtension _ hH.one_mem (hθN.sub hc₂_H))
    ⟨η_T, hθN.sub hηT_H, hηT_name, rfl⟩).mp hRW_unb
  have hup {x : ZFSet.{u}} (hx : x ∈ HThetaSpace N₁.carrier θ) : x ∈ HThetaSpace W.carrier θ := by
    obtain ⟨hxN, μ, hμθ, hμi⟩ := (mem_heredCardLtIn hθN.mem hθN.regular.1).mp hx
    exact (mem_heredCardLtIn hθW.mem hθW.regular.1).mpr
      ⟨subset_genericExtension _ hH.one_mem hxN, μ, hμθ,
        HasInjectionIn.in_larger_model hμi (subset_genericExtension _ hH.one_mem)⟩
  have hval_sp {τ : ZFSet.{u}} (hτH : τ ∈ HThetaSpace N₁.carrier θ) (hτN : IsName Q.P τ) :=
    val_mem_heredCardLtIn N₁ Q hθN.mem hθN.regular hθN.omega hhor_fits.points hH hτH hτN
  have hRW : Realize (HThetaSpace W.carrier θ) exists_psiHor.{u}.choose
      (val H ∘ envOfList [cc₀, cc₁, cc₂, L₁.code κ, η_r₀, η_T]) := by
    rw [show val H ∘ envOfList [cc₀, cc₁, cc₂, L₁.code κ, η_r₀, η_T] =
        envOfList [c₀, c₁, c₂, record O, val H η_r₀, val H η_T] from funext fun i ↦ by
      rcases i with _ | _ | _ | _ | _ | _ | _
      exacts [val_check h1H _, val_check h1H _, val_check h1H _, (L₁.live hH).code, rfl, rfl,
        val_empty H]]
    refine (exists_psiHor.{u}.choose_spec hθW O (val H η_r₀) c₀ c₁ c₂ (val H η_T) hO_fits
      (hval_sp hηr_H hηr_name) (hup hc₀_H) (hup hc₁_H) (hup hc₂_H) (hval_sp hηT_H hηT_name)).mpr
      (ForcesInHTheta.of_dense hFO.mem_P fun r hrP hrr ↦ ?_)
    obtain ⟨J, hJ, hrJ⟩ := exists_generic W O hrP
    let U := W.extend O hJ; let : TransitiveModel U.carrier := U.model
    obtain ⟨hθU, hPT, hPf⟩ := hU_ok J hJ
    have h1U := (omegaCovers_of_noNew_aleph2CC _ _ hord_nn hord_cc hJ).aleph1.trans h1W
    have hρO_H (i : ℕ) : envOfList [c₀, c₁, c₂, val H η_T] i ∈ HThetaSpace W.carrier θ := by
      rcases i with _ | _ | _ | _ | _
      exacts [hup hc₀_H, hup hc₁_H, hup hc₂_H, hval_sp hηT_H hηT_name,
        hθW.down (ordinal_mem_heredCardLtIn hθW.mem hθW.regular.1 hθW.omega) ZFSet.omega_zero]
    have hρO_name (i : ℕ) : IsName O.P (envOfList [c₀, c₁, c₂, val H η_T] i) := by
      have h1 : (∅ : ZFSet.{u}) ∈ O.P := hO1 ▸ O.one_mem_P
      rcases i with _ | _ | _ | _ | _
      exacts [isName_check h1 _, isName_check h1 _, isName_check h1 _, hτN_O, isName_empty _]
    have hρO_val : val J ∘ envOfList [c₀, c₁, c₂, val H η_T] =
        envOfList [ZFSet.omega.{u}, aleph1In U.carrier, zfNat.{u} 2, val J (val H η_T)] :=
      funext fun i ↦ by
        have h1J : (∅ : ZFSet.{u}) ∈ J := hO1 ▸ hJ.one_mem
        rcases i with _ | _ | _ | _ | _
        · simp only [Function.comp_apply, envOfList, List.getD, List.getElem?_cons_zero,
            Option.getD_some]; exact val_check h1J _
        · simp only [Function.comp_apply, envOfList, List.getD, List.getElem?_cons_succ,
            List.getElem?_cons_zero, Option.getD_some]; rw [val_check h1J, h1U]
        · simp only [Function.comp_apply, envOfList, List.getD, List.getElem?_cons_succ,
            List.getElem?_cons_zero, Option.getD_some]; exact val_check h1J _
        · simp only [Function.comp_apply, envOfList, List.getD, List.getElem?_cons_succ,
            List.getElem?_cons_zero, Option.getD_some]
        · simp only [Function.comp_apply, envOfList, List.getD, List.getElem?_cons_succ,
            List.getElem?_nil, Option.getD_none]; exact val_empty J
    have hTU : val J (val H η_T) ∈ U.carrier := ⟨_, hθW.sub (hval_sp hηT_H hηT_name), hτN_O, rfl⟩
    have hT_bst := (realize_phiTree_iff hTU).mp (hρO_val ▸
      (truth_lemma hJ phiTree.{u} (fun i ↦ hθW.sub (hρO_H i)) hρO_name).mpr
        ⟨val H η_r₀, hJ.upward hrJ hFO.mem_P hrr, hFO⟩)
    obtain ⟨r', hr'J, hFr'⟩ := (truth_lemma_heredCardLtIn W O hθW.mem hθW.regular hθW.omega
      hO_fits.power hJ phiTree.{u} hρO_H hρO_name).mp (by
        rw [hρO_val]
        exact (realize_phiTree_space_iff hθU (h1U ▸ sd.toSource.first hg ▸ hθN.large) hPT hPf
          (val_mem_heredCardLtIn W O hθW.mem hθW.regular hθW.omega hO_fits.points hJ
            (hval_sp hηT_H hηT_name) hτN_O)
          fun x hx ↦ by
            have hPV : ZFSet.prod (aleph1In W.carrier) (zfNat.{u} 2) ∈ W.carrier :=
              prod_mem (M := W.carrier) aleph1In_mem
                (TransitiveModel.trans (M := W.carrier) omega_mem (zfNat_mem_omega 2))
            obtain ⟨hxm, hxs⟩ := (mem_powersetIn hPV).mp
              (souslin_subset_binPairs_ground hord_nn hJ (h1U.trans h1W.symm) hTU hT_bst hx)
            have hPU : ZFSet.prod (aleph1In U.carrier) (zfNat.{u} 2) ∈ U.carrier :=
              prod_mem (M := U.carrier) aleph1In_mem
                (TransitiveModel.trans (M := U.carrier) omega_mem (zfNat_mem_omega 2))
            exact (mem_powersetIn hPU).mpr
              ⟨subset_genericExtension _ hJ.one_mem hxm,
               (h1U.trans h1W.symm).symm ▸ hxs⟩).mpr hT_bst)
    obtain ⟨r'', hr''J, hle1, hle2⟩ := hJ.directed hrJ hr'J
    exact ⟨r'', hJ.subset hr''J, hle1, hFr'.mono hle2⟩
  obtain ⟨p', hp'H, hFp'⟩ := (truth_lemma_heredCardLtIn N₁ Q hθN.mem hθN.regular hθN.omega
    hhor_fits.power hH exists_psiHor.{u}.choose hρ_H hρ_name).mp hRW
  obtain ⟨p'', hp''H, hle1, hle2⟩ := hH.directed hqH hp'H
  exact ⟨p'', hH.subset hp''H, hle1, hFp'.mono hle2⟩

/-- Bound a putative final binary Souslin tree `T` below a proper cut `i_* < κ`. -/
theorem exists_tree_name_below_cut {hP : PowerBase M} (sd : SourceData hP) {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {X₁ : ZFSet.{u}} (hX₁ : (sd.toSource.layout hg).Guided X₁) {H_κ : Set ZFSet.{u}}
    (hH_κ : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H_κ)
    {J_κ : Set ZFSet.{u}} (hJ_κ : IsGeneric ((sd.toSource.layout hg).order hH_κ) J_κ)
    {T r₀_raw p₀_raw : ZFSet.{u}}
    (hTU : T ∈ (((sd.toSource.layout hg).world hH_κ).extend _ hJ_κ).carrier)
    (hT : IsBinarySouslinTreeIn (((sd.toSource.layout hg).world hH_κ).extend _ hJ_κ).carrier T)
    (hr₀_in : r₀_raw ∈ ((sd.toSource.layout hg).order hH_κ).P)
    (hp₀_in : p₀_raw ∈ ((sd.toSource.layout hg).hor (sd.toSource.last hg)).P) :
    let L₁ := sd.toSource.layout hg; let κ := aleph2In M.carrier; let hκδ := sd.toSource.last hg
    ∃ i_star, ∃ hi_star : i_star ∈ κ, ∃ hi_star_δ : i_star ∈ L₁.δ,
      let hH_i := (L₁.cut hi_star_δ hκδ (isOrdinal_aleph2In.subset_of_mem hi_star)).generic hH_κ
      ∃ τ_T ∈ (L₁.world hH_i).carrier, IsName (L₁.order hH_i).P τ_T ∧
        IsName (L₁.order hH_κ).P τ_T ∧ val J_κ τ_T = T ∧
        r₀_raw ∈ (L₁.order hH_i).P ∧ p₀_raw ∈ (L₁.hor hi_star_δ).P := by
  let L₁ := sd.toSource.layout hg; let N₁ := M.extend _ hg; let κ := aleph2In M.carrier
  let hκδ := sd.toSource.last hg; let W_κ := (L₁.world hH_κ).carrier
  let : TransitiveModel N₁.carrier := N₁.model; let : TransitiveModel W_κ := (L₁.world hH_κ).model
  have h2_N : aleph2In N₁.carrier = κ := sd.toSource.second hg
  have hhor_ccc := (sd.chainAt hg).hor_ccc hκδ
  have h1_W := ccc_preserves_aleph1 _ hhor_ccc hH_κ
  have h2_W := aleph2In_eq_of_aleph2CC _ (hasAleph2CC_of_hasCCC hhor_ccc) hH_κ h1_W
  have hκ_N : aleph2In N₁.carrier ∈ L₁.δ := h2_N.symm ▸ hκδ
  have hord_cc := layout_order_aleph2CC sd hg hX₁ hκδ (h2_N ▸ subset_rfl) hH_κ
  have hord_nn := noNew_of_quiet ((hX₁.preserved hκδ).quiet hH_κ)
  have h1_U := (omegaCovers_of_noNew_aleph2CC _ _ hord_nn hord_cc hJ_κ).aleph1
  obtain ⟨S, hSW, hSbp, hSsz, τ_T, hτW, hτN, hτVal, hτPairs, hτsz⟩ :=
    exists_nice_name_of_small_subset (L₁.world hH_κ) (L₁.order hH_κ) hord_cc hJ_κ h1_U
      binPairs_mem hTU (souslin_subset_binPairs_ground hord_nn hJ_κ h1_U hTU hT)
      (souslin_tree_size_aleph1 hT hTU)
  obtain ⟨hranW, hranSub, hranSz⟩ := ran_name_small hτW hτN hτsz
  have hκ_lim : Limit (aleph2In N₁.carrier) := h2_N.symm ▸
    ⟨(ZFSet.isOrdinal_empty.subset_iff_eq_or_mem isLimitOrdinal_aleph2In.1).mp
        (ZFSet.empty_subset _) |>.resolve_left (Ne.symm isLimitOrdinal_aleph2In.2.1),
     fun h ↦ ZFSet.mem_irrefl _ (ZFSet.mem_sUnion.mpr
       ⟨_, isLimitOrdinal_aleph2In.2.2 _ h, ZFSet.mem_insert _ _⟩)⟩
  have hH_κ_N : IsGeneric (L₁.hor hκ_N) H_κ :=
    (show L₁.hor hκ_N = L₁.hor hκδ by
      change (sd.chainAt hg).horPoset _ = (sd.chainAt hg).horPoset _; congr 1).symm ▸ hH_κ
  have hord_eq_N : (L₁.order hH_κ_N).P = (L₁.order hH_κ).P := by
    have hh : ∀ {a b : ZFSet.{u}} (hi : a = b) (h₁ : a ∈ L₁.δ) (h₂ : b ∈ L₁.δ)
        (g₁ : IsGeneric (L₁.hor h₁) H_κ) (g₂ : IsGeneric (L₁.hor h₂) H_κ),
        (L₁.order g₁).P = (L₁.order g₂).P := by intro _ _ hi _ _ _ _; subst hi; rfl
    exact hh h2_N hκ_N hκδ hH_κ_N hH_κ
  have hW_eq_N : (L₁.world hH_κ_N).carrier = W_κ := by
    change genericExtension N₁.carrier (L₁.hor hκ_N).P H_κ =
      genericExtension N₁.carrier (L₁.hor hκδ).P H_κ
    rw [show L₁.hor hκ_N = L₁.hor hκδ by
      change (sd.chainAt hg).horPoset _ = (sd.chainAt hg).horPoset _; congr 1]
  have h2_W_N : aleph2In (L₁.world hH_κ_N).carrier = aleph2In N₁.carrier :=
    aleph2In_eq_of_aleph2CC _ (hasAleph2CC_of_hasCCC ((sd.chainAt hg).hor_ccc hκ_N)) hH_κ_N
      (ccc_preserves_aleph1 _ ((sd.chainAt hg).hor_ccc hκ_N) hH_κ_N)
  obtain ⟨i₁, hi₁_N, hU_ord_sub⟩ := exists_ord_cut_of_small_subset hκ_N hκ_lim hH_κ_N h2_W_N
    (hW_eq_N.symm ▸ union_mem hranW
      (singleton_mem (TransitiveModel.trans (L₁.order hH_κ).P_mem hr₀_in)))
    (fun _ hr ↦ hord_eq_N.symm ▸ (ZFSet.mem_union.mp hr).elim (fun h ↦ hranSub h)
      (fun h ↦ (ZFSet.mem_singleton.mp h) ▸ hr₀_in))
    (by convert union_size_aleph1 hranW
          (singleton_mem (TransitiveModel.trans (L₁.order hH_κ).P_mem hr₀_in))
          hranSz (singleton_size_aleph1 (TransitiveModel.trans (L₁.order hH_κ).P_mem hr₀_in)))
  have hi₁ : i₁ ∈ κ := h2_N ▸ hi₁_N
  obtain ⟨t₀, ht₀⟩ := (ZFSet.eq_empty_or_nonempty T).resolve_left hT.2.1
  obtain ⟨c₀, r₀', hcr₀, -, -⟩ := mem_val.mp (hτVal.symm ▸ ht₀)
  have hτPairs₁ : ∀ z ∈ τ_T, ∃ x ∈ S,
      ∃ r ∈ (L₁.order ((L₁.cut (L₁.ord.mem_trans hi₁ hκδ) hκδ
        (isOrdinal_aleph2In.subset_of_mem hi₁)).generic hH_κ)).P,
      z = ZFSet.pair (check (L₁.order hH_κ).one x) r := fun z hz ↦ by
    obtain ⟨x, hxS, r, _, he⟩ := hτPairs z hz
    exact ⟨x, hxS, r, by
      have h := hU_ord_sub (ZFSet.mem_union.mpr (.inl (mem_ran.mpr ⟨_, he ▸ hz⟩))); convert h, he⟩
  obtain ⟨i_star, hi_star, hi_star_δ, hi₁_le, hτ_star, hp₀_star⟩ :=
    descend_nice_tree_name sd hg hH_κ h1_W hi₁ hSW hSbp hSsz
      ⟨(hτPairs _ hcr₀).choose, (hτPairs _ hcr₀).choose_spec.1⟩ hτW hτsz ⟨_, hcr₀⟩ hτPairs₁ hp₀_in
  have hord_le : (L₁.order ((L₁.cut (L₁.ord.mem_trans hi₁ hκδ) hκδ
      (isOrdinal_aleph2In.subset_of_mem hi₁)).generic hH_κ)).P ⊆
      (L₁.order ((L₁.cut hi_star_δ hκδ (isOrdinal_aleph2In.subset_of_mem hi_star)).generic
        hH_κ)).P := by
    let s := L₁.earlier hH_κ fun _ _ ↦ L₁.valid _
    have h1s : s.order hi₁ = L₁.old hH_κ (L₁.ord.mem_trans hi₁ hκδ)
        (isOrdinal_aleph2In.subset_of_mem hi₁) :=
      record_inj (((s.code hi₁).symm.trans (L₁.previous_value (L₁.empty hH_κ) hi₁)).trans
        (L₁.old_live hH_κ _ _).code)
    have h2s : s.order hi_star = L₁.old hH_κ hi_star_δ (isOrdinal_aleph2In.subset_of_mem hi_star) :=
      record_inj (((s.code hi_star).symm.trans (L₁.previous_value (L₁.empty hH_κ) hi_star)).trans
        (L₁.old_live hH_κ _ _).code)
    intro r hr
    have hr2 := (s.chain hi₁ hi_star hi₁_le (s.order hi₁) (s.order hi_star) (s.code hi₁)
      (s.code hi_star)).sub (by rw [h1s, L₁.old_eq hH_κ _ _]; exact hr)
    rwa [h2s, L₁.old_eq hH_κ _ _] at hr2
  let hH_i := (L₁.cut hi_star_δ hκδ (isOrdinal_aleph2In.subset_of_mem hi_star)).generic hH_κ
  exact ⟨i_star, hi_star, hi_star_δ, τ_T, hτ_star,
    isName_nice_of_subset (L₁.order hH_i).one_mem_P fun z hz ↦
      let ⟨x, _, r, hr, he⟩ := hτPairs₁ z hz
      ⟨x, r, hord_le hr, ((L₁.live hH_κ).top.trans (L₁.live hH_i).top.symm) ▸ he⟩,
    hτN, hτVal, hord_le (by
      have h := hU_ord_sub (ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl))); convert h),
    hp₀_star⟩

/-- Case 1 of final Souslin-tree elimination: if `T ∈ CaptureMarks.targets P_a`, marking at
`insert a a` destroys `T`. -/
theorem case_marked_destroys {hP : PowerBase M} (sd : SourceData hP) {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {X₁ : ZFSet.{u}} (hX₁ : (sd.toSource.layout hg).Guided X₁) {H_κ : Set ZFSet.{u}}
    (hH_κ : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H_κ)
    {J_κ : Set ZFSet.{u}} (hJ_κ : IsGeneric ((sd.toSource.layout hg).order hH_κ) J_κ)
    {a T : ZFSet.{u}} (ha : a ∈ aleph2In M.carrier)
    (hT_final : IsBinarySouslinTreeIn
      (((sd.toSource.layout hg).world hH_κ).extend _ hJ_κ).carrier T)
    (hmark : ∀ (hJ_a : IsGeneric ((sd.toSource.layout hg).order
        (((sd.toSource.layout hg).cut ((sd.toSource.layout hg).ord.mem_trans ha
          (sd.toSource.last hg)) (sd.toSource.last hg)
          (isOrdinal_aleph2In.subset_of_mem ha)).generic hH_κ))
        (part ((sd.toSource.layout hg).old hH_κ ((sd.toSource.layout hg).ord.mem_trans ha
          (sd.toSource.last hg)) (isOrdinal_aleph2In.subset_of_mem ha)) J_κ)),
      T ∈ CaptureMarks.targets (later (W := ((((sd.toSource.layout hg).world
        (((sd.toSource.layout hg).cut ((sd.toSource.layout hg).ord.mem_trans ha
          (sd.toSource.last hg)) (sd.toSource.last hg)
          (isOrdinal_aleph2In.subset_of_mem ha)).generic hH_κ)).extend _ hJ_a).carrier))
        ((sd.toSource.layout hg).patternsAt _)
        (subset_genericExtension _ hJ_a.one_mem))) : False := by
  let L₁ := sd.toSource.layout hg; let N₁ := M.extend _ hg; let κ := aleph2In M.carrier
  let hκδ := sd.toSource.last hg; have haδ := L₁.ord.mem_trans ha hκδ
  have hsa := isLimitOrdinal_aleph2In.2.2 a ha; have hsaδ := L₁.ord.mem_trans hsa hκδ
  have ha_sub : a ⊆ κ := isOrdinal_aleph2In.subset_of_mem ha
  have hsa_sub : insert a a ⊆ κ := isOrdinal_aleph2In.subset_of_mem hsa
  have h1_W := ccc_preserves_aleph1 _ ((sd.chainAt hg).hor_ccc hκδ) hH_κ
  have h1_final := (omegaCovers_of_noNew_aleph2CC _ _
    (noNew_of_quiet ((hX₁.preserved hκδ).quiet hH_κ))
    (layout_order_aleph2CC sd hg hX₁ hκδ (by rw [sd.toSource.second hg]) hH_κ) hJ_κ).aleph1
  let hH_a := (L₁.cut haδ hκδ ha_sub).generic hH_κ
  let hH_sa := (L₁.cut hsaδ hκδ hsa_sub).generic hH_κ
  have h1_Wa := ccc_preserves_aleph1 _ ((sd.chainAt hg).hor_ccc haδ) hH_a
  have hκ_lim : Limit κ :=
    ⟨(ZFSet.isOrdinal_empty.subset_iff_eq_or_mem isLimitOrdinal_aleph2In.1).mp
        (ZFSet.empty_subset _) |>.resolve_left (Ne.symm isLimitOrdinal_aleph2In.2.1),
     fun h ↦ ZFSet.mem_irrefl _ (ZFSet.mem_sUnion.mpr
       ⟨_, isLimitOrdinal_aleph2In.2.2 _ h, ZFSet.mem_insert _ _⟩)⟩
  let s := L₁.earlier hH_κ fun _ _ ↦ L₁.valid _
  have hc_sa : Cut (L₁.old hH_κ hsaδ hsa_sub) (L₁.order hH_κ) := by
    rw [show L₁.old hH_κ hsaδ hsa_sub = s.order hsa from record_inj
      (((L₁.old_live hH_κ _ _).code.symm.trans (L₁.previous_value (L₁.empty hH_κ) hsa).symm).trans
        (s.code hsa)),
      show L₁.order hH_κ = s.result hκ_lim.1 (L₁.cut_mem hH_κ) from record_inj
        ((L₁.live hH_κ).code.symm.trans (L₁.at_limit hH_κ hκ_lim fun _ _ ↦ L₁.valid _).code)]
    exact s.toResult hκ_lim.1 (L₁.cut_mem hH_κ) hsa
  obtain ⟨R₁, hr₁⟩ := L₁.total.uses (P := L₁.order hH_a) (L₁.live hH_a).top (L₁.patternsAt hH_a)
  have ha_le_sa : a ⊆ insert a a := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hpart_a : part (L₁.hor haδ) (part (L₁.hor hsaδ) H_κ) = part (L₁.hor haδ) H_κ :=
    Set.ext fun x ↦ ⟨fun ⟨hx1, _, hx2⟩ ↦ ⟨hx1, hx2⟩,
      fun ⟨hx1, hx2⟩ ↦ ⟨hx1, (L₁.cut haδ hsaδ ha_le_sa).sub hx1, hx2⟩⟩
  let hH_a' := (L₁.cut haδ hsaδ ha_le_sa).generic hH_sa
  have hR₁_eq : ∀ {S₁ S₂ : Set ZFSet.{u}} (hS : S₁ = S₂)
      (g₁ : IsGeneric (L₁.hor haδ) S₁) (g₂ : IsGeneric (L₁.hor haδ) S₂)
      (R : ForcedPosetData (L₁.world g₁) (L₁.order g₁)), Uses L₁.recipe (L₁.patternsAt g₁) R →
      ∃ R' : ForcedPosetData (L₁.world g₂) (L₁.order g₂), Uses L₁.recipe (L₁.patternsAt g₂) R' ∧
        record (L₁.presentAt (L₁.live g₁) R).poset =
          record (L₁.presentAt (L₁.live g₂) R').poset := by
    intro _ _ hS _ _ R hr; subst hS; exact ⟨R, hr, rfl⟩
  obtain ⟨R₁', hr₁', hpos_eq⟩ := hR₁_eq hpart_a.symm hH_a hH_a' R₁ hr₁
  have hsub_a_sa : (L₁.world hH_a).carrier ⊆ (L₁.world hH_sa).carrier := by
    have := (L₁.cut haδ hsaδ ha_le_sa).extension (part (L₁.hor hsaδ) H_κ); rwa [hpart_a] at this
  have hnext : L₁.order hH_sa =
      later (W := (L₁.world hH_sa).carrier) (L₁.presentAt (L₁.live hH_a) R₁).poset hsub_a_sa :=
    (CaptureNoNew.next_eq hH_sa haδ ha_le_sa hH_a' hr₁').trans (record_inj hpos_eq.symm)
  let t := L₁.presentAt (L₁.live hH_a) R₁
  let J_t := part (L₁.old hH_κ hsaδ hsa_sub) J_κ
  have hJ_t : IsGeneric t.poset J_t := CaptureMixed.generic_down hsub_a_sa (by
    rw [← hnext]; exact (show ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
      {hs : W₁ ⊆ W₂} {P₁ : ForcingPoset W₁} {P₂ : ForcingPoset W₂} {J : Set ZFSet.{u}},
      P₂ = later P₁ hs → IsGeneric P₂ J → IsGeneric P₁ J from by
        intro _ _ _ _ _ _ _ _ he hg; subst he; exact CaptureMixed.generic_down _ hg)
      (L₁.old_eq hH_κ hsaδ hsa_sub) (hc_sa.generic hJ_κ))
  let hJ_a := (CaptureLift.cut t (L₁.live hH_a).normal).generic hJ_t
  have hJ_a_eq : part (L₁.order hH_a) J_t = part (L₁.old hH_κ haδ ha_sub) J_κ :=
    Set.ext fun p ↦ ⟨fun ⟨hp, hpJ⟩ ↦ ⟨by rw [L₁.old_eq hH_κ haδ ha_sub]; exact hp, hpJ.2⟩,
      fun ⟨hp, hpJ⟩ ↦ let hp' : p ∈ (L₁.order hH_a).P := (by
          rw [L₁.old_eq hH_κ haδ ha_sub] at hp; exact hp)
        ⟨hp', by rw [L₁.old_eq hH_κ hsaδ hsa_sub, hnext]
                 exact (CaptureLift.cut t (L₁.live hH_a).normal).sub hp', hpJ⟩⟩
  have hR_eval := eval_marking (sd.recipe_eq hg ▸ hr₁) (L₁.live hH_a).top hJ_a
  have hK_m' : IsGeneric (CaptureMarks.marking (later (W := ((L₁.world hH_a).extend _ hJ_a).carrier)
      (L₁.patternsAt hH_a) (subset_genericExtension _ hJ_a.one_mem))) (secondFilter t J_t) :=
    hR_eval ▸ CaptureMixed.second_generic t hJ_t hJ_a
  have hsub_ext : (((L₁.world hH_a).extend _ hJ_a).extend _ hK_m').carrier ⊆
      (((L₁.world hH_κ).extend _ hJ_κ).carrier) := by
    rw [show (((L₁.world hH_a).extend _ hJ_a).extend _ hK_m').carrier =
        ((L₁.world hH_a).extend t.poset hJ_t).carrier from
      (show genericExtension _ _ (secondFilter t J_t) =
          genericExtension _ (R₁.eval hJ_a).P (secondFilter t J_t) by rw [hR_eval]).trans
        (CaptureMixed.step_world t (L₁.live hH_a).normal hJ_t hJ_a).symm]
    intro x hx
    have hst : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
        {hs : W₁ ⊆ W₂} {P₁ : ForcingPoset W₁} {P₂ : ForcingPoset W₂} {F : Set ZFSet.{u}},
        P₂ = later P₁ hs → genericExtension W₁ P₁.P F ⊆ genericExtension W₂ P₂.P F := by
      intro _ _ _ _ hs _ _ _ he; subst he; exact fun _ ⟨τ, hτ, hy⟩ ↦ ⟨τ, hs hτ, hy⟩
    exact hc_sa.extension J_κ (hst (L₁.old_eq hH_κ hsaδ hsa_sub) (hst hnext hx))
  have hcast : ∀ {G₁ G₂ : Set ZFSet.{u}} (he : G₁ = G₂)
      (g₁ : IsGeneric (L₁.order hH_a) G₁) (g₂ : IsGeneric (L₁.order hH_a) G₂),
      T ∈ CaptureMarks.targets (later (W := ((L₁.world hH_a).extend _ g₂).carrier)
        (L₁.patternsAt hH_a) (subset_genericExtension _ g₂.one_mem)) →
      T ∈ CaptureMarks.targets (later (W := ((L₁.world hH_a).extend _ g₁).carrier)
        (L₁.patternsAt hH_a) (subset_genericExtension _ g₁.one_mem)) := by
    intro _ _ he _ _ hm; subst he; exact hm
  exact (CaptureMarks.sound ((hX₁.preserved haδ).keeps hH_a _ hJ_a)).destroys hK_m' hsub_ext
    (by
      have h1a : aleph1In ((sd.toSource.layout hg).world hH_κ).carrier =
          aleph1In N₁.carrier := h1_W
      have h1b : aleph1In ((sd.toSource.layout hg).world hH_a).carrier =
          aleph1In N₁.carrier := h1_Wa
      exact h1_final.trans (h1a.trans (h1b.symm.trans
        ((hX₁.preserved haδ).quiet hH_a _ hJ_a).aleph1.symm)))
    (hcast hJ_a_eq hJ_a (hJ_a_eq ▸ hJ_a) (hmark (hJ_a_eq ▸ hJ_a))) hT_final

end TopologyByExample.Forcing.CaptureFinal
