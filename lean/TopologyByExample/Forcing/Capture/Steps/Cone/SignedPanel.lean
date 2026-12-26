/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Formula.Panel
public import TopologyByExample.Forcing.Capture.Steps.Cone.Signed
public import TopologyByExample.Forcing.Capture.Steps.Cone.Stamp

/-!
# A family of signed guides on a cone

The schedule may depend on the guide index. Each realizable request
is a positive scheme and so admits a signed guide for any one of these
schedules. Select the witnesses with the index constraints in force,
retaining all conclusions of the ordinary panel theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open Filter TransitiveModel CaptureTraces CaptureFrame CaptureSmall CaptureSmall.Program
open Capture.Trace (Large Scheme row binary_row)
open CaptureFormula (OnTests Scales)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {X S B D Ω n U A K w q J W : ZFSet.{u}} {N : Device.{u}}

namespace CaptureSmall.JointCheck

/-- The ordinary panel predicate with a certificate for every entry. -/
def SignedPanel (V : Set ZFSet.{u}) [TransitiveModel V] (N : Device.{u})
    (S B D I A K Ω w q J W : ZFSet.{u}) :=
  CaptureFormula.Panel V S B D I A K Ω W ∧
    ∀ η ∈ Ω, Signed V N S B D Ω w q (apply J η) (apply W η)

theorem signed_at (N : Device.{u}) (S B D Ω w q J η U : ℕ) :
    TreePoset.Uniform.{u} fun V _ ρ ↦ Signed V N (ρ S) (ρ B) (ρ D) (ρ Ω) (ρ w) (ρ q)
      (apply (ρ J) (ρ η)) (ρ U) := by
  have h : TreePoset.Uniform.{u} fun V _ ρ ↦ ∃ j ∈ V, j = apply (ρ J) (ρ η) ∧
      Signed V N (ρ S) (ρ B) (ρ D) (ρ Ω) (ρ w) (ρ q) j (ρ U) := by
    uform [CaptureFormula.Term.value, signed_formula N]
  exact h.of_iff fun _ _ _ hρ ↦ ⟨fun ⟨_, _, he, hh⟩ ↦ he ▸ hh,
    fun hh ↦ ⟨_, apply_mem (hρ J) (hρ η), rfl, hh⟩⟩

theorem signed_at_def (N : Device.{u}) (hs : S ∈ V) (hb : B ∈ V) (hd : D ∈ V)
    (ho : Ω ∈ V) (hw : w ∈ V) (hq : q ∈ V) (hj : J ∈ V) :
    Definable2 V fun η U ↦ Signed V N S B D Ω w q (apply J η) U := by
  have h := internal (V := V) (signed_at N 0 1 2 3 4 5 6 7 8)
  have h' := Rule.fill (Rule.fill (Rule.fill h hs) hb) hd
  exact Rule.fill (Rule.fill (Rule.fill (Rule.fill h' ho) hw) hq) hj

theorem signed_panel (N : Device.{u}) :
    TreePoset.Uniform.{u} fun V _ ρ ↦ SignedPanel V N (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6)
      (ρ 7) (ρ 8) (ρ 9) (ρ 10) (ρ 0) := by
  refine TreePoset.Uniform.and ?_ ?_
  · exact (CaptureFormula.panel.reindex fun i ↦ if i = 7 then 0 else i + 1).of_iff
      fun _ _ _ _ ↦ Iff.rfl
  have h : TreePoset.Uniform.{u} fun V _ ρ ↦ ∀ η ∈ ρ 7, ∃ U ∈ V, U = apply (ρ 0) η ∧
      Signed V N (ρ 1) (ρ 2) (ρ 3) (ρ 7) (ρ 8) (ρ 9) (apply (ρ 10) η) U := by
    uform [CaptureFormula.Term.value, signed_at N]
  refine h.of_iff fun _ _ _ hρ ↦ ⟨?_, fun h η hη ↦
    ⟨_, apply_mem (hρ 0) (trans (hρ 7) hη), rfl, h η hη⟩⟩
  intro h η hη
  obtain ⟨_, _, rfl, hh⟩ := h η hη
  exact hh

end CaptureSmall.JointCheck

namespace PositiveCone

open CaptureSmall.JointCheck

variable (C : PositiveCone V X n)

/-- The ordinary guide properties together with a recoverable station at every index. -/
structure SignedFamily (C : PositiveCone V X n) (M : Set ZFSet.{u}) [TransitiveModel M]
    (N : Device.{u}) (S w q J W : ZFSet.{u}) : Prop extends C.Panel M (aleph1In V) W where
  /-- Each station uses its prescribed schedule. -/
  signed : ∀ η ∈ aleph1In V,
    Signed V N S (tests V X S) C.base (aleph1In V) w q (apply J η) (apply W η)

/-- Internal guides can be chosen with a prescribed schedule at every index. -/
theorem signed_panel_formula (hmv : M ⊆ V) (h : Base V X S) (hs : Sections V X)
    (hf : FreshSections V X) (hcc : TraceCCC V X) (hc : CHIn V) (hl : Localizes M V X)
    (hk : Scales M A K) (hw : w ∈ V) (hi : IsInjection (aleph1In V) X w)
    (hn : N.Correct q) (hq : q ∈ V) (hJ : J ∈ V) :
    ∃ W ∈ V, SignedPanel V N S (tests V X S) C.base C.poset.P A K (aleph1In V) w q J W := by
  have ht := h.stored hc
  have hp := signed_at_def N ht.domain ht.tests C.base_mem aleph1In_mem hw hq hJ
  have make (η) (hη : η ∈ aleph1In V) {Γ} (hΓ : Scheme S (tests V X S) C.accepts Γ) :=
    C.signed_for hmv h hs hf hcc hc hl hk hw hi hn hq (apply_mem hJ (trans aleph1In_mem hη)) hΓ
  refine CaptureFormula.exists_panel_with ht.domain ht.tests C.base_mem C.poset.P_mem
    (hmv hk.widths.mem) (hmv hk.sizes.mem) aleph1In_mem ht.size hp ?_ ?_
  · intro η hη
    obtain ⟨_, hu, hv, hh, _⟩ := make η hη (C.constant_scheme h hs C.poset.one_mem_P)
    exact ⟨_, hu, hv, hh⟩
  rintro g hg ⟨U, hu, hv, hh⟩ η hη
  have hguide := (C.of_onTests hmv h hs hk hu hv).1
  have hv' : Scheme S (tests V X S) C.accepts (row g) := by
    refine ⟨binary_row (h.algebra hs) hg, fun _ ht ↦ hguide.accepts ?_⟩
    exact ht.1.eventually_all.mpr fun _ hu ↦ hh _ (ht.2 hu)
  exact make η hη hv'

/-- Decode a signed panel, including the usual coverage and discrepancy conclusions. -/
theorem signed_panel_of (hmv : M ⊆ V) (h : Base V X S) (hs : Sections V X)
    (hf : FreshSections V X) (hc : CHIn V) (hl : Localizes M V X) (hk : Scales M A K)
    (hW : W ∈ V)
    (hw : SignedPanel V N S (tests V X S) C.base C.poset.P A K (aleph1In V) w q J W) :
    C.SignedFamily M N S w q J W :=
  ⟨C.panel_of hmv h hs hf hc hl hk hW aleph1In_mem hw.1, hw.2⟩

end PositiveCone

end TopologyByExample.Forcing
