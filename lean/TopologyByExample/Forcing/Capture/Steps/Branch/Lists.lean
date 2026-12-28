/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Traces.Ground
public import TopologyByExample.Forcing.Capture.Steps.Branch.Catches
public import TopologyByExample.Forcing.Capture.Steps.Branch.Panel
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# One list works for every guide on a fixed level

Only the guides with indices below the reading level can have any
discrepancies there. These are countably many, so a diagonal union
at a smaller width suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureGuides

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {Ω π α η k B X Y U R S r H L m : ZFSet.{u}}

open CaptureVertices CaptureTraces CaptureFrame PartitionForcing CaptureLists
open Capture.Trace (Alphabet Budget Large)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {c : ℕ → ℕ}
  {F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- The list property at each index. -/
def AllLists (M : Set ZFSet.{u}) [TransitiveModel M] (V : Set ZFSet.{u})
    (Ω S B U : ZFSet.{u}) : Prop :=
  ∀ η ∈ Ω, HasLists M V S B Ω (guideAt Ω U η)

/-- Choose one list for every guide. -/
theorem Panel.lists (A : Panel V Ω π S (tests V X S) U)
    (L : Levels V Ω π) (ha : α ∈ Ω) (hr : Rows V X m H F)
    (hmv : M ⊆ V) (h : Base V X S) (hs : Sections V X) (hm : m ∈ ZFSet.omega)
    (hl : AllLists M V Ω S (tests V X S) U) (hw : Budget M c) (hH : Alphabet M Y H) :
    ∃ R, Slim V Y c R ∧ ∀ η ∈ Ω, Catches (tuples V X m) H F (apply (guideAt Ω U η) α) R := by
  obtain ⟨r, hr', hrc⟩ := hw.root
  obtain ⟨ρ, hρ⟩ := hr'.code
  have hv := trans L.indices ha
  have ht := tuples_mem _ h.mem_X _ (trans omega_mem hm)
  have hy := hmv hH.values
  have hd := def_catches ht (hmv hH.mem) hr.defn
  have ho := L.indices
  have hu := A.mem
  have he : Definable2 V fun η R ↦ Catches (tuples V X m) H F (apply (guideAt Ω U η) α) R := by
    unfold guideAt
    zfdef [hd]
  have hsub : α ⊆ Ω := by
    intro η hη
    rcases L.height with rfl | rfl
    · exact isOrdinal_aleph1In.isTransitive _ ha hη
    exact (ZFSet.notMem_empty η ((ZFSet.mem_singleton.mp ha) ▸ hη)).elim
  obtain ⟨f, hf, hff, hh⟩ := exists_selector_of_definable hv
    (slaloms_mem hy (hρ.mono hmv)) he (by
      intro η hη
      have h := catches_exists hr hmv h hs hm ((A.family _ (hsub hη)).ultra _ ha)
        (hl _ (hsub hη) _ ha) hr' hH
      obtain ⟨R, hR, hh⟩ := h
      exact ⟨R, (mem_slaloms hy).mpr hR, hh⟩)
  obtain ⟨R, hR, hh'⟩ := merge hy (ran_mem hf)
    (isCountableIn_ran hv (isCountableIn_of_mem_aleph1In (L.small ha)) hf hff)
    (fun _ h ↦ (ZFSet.pair_mem_prod.mp (hff.1 (mem_ran.mp h).choose_spec)).2)
    (hρ.mono hmv) hr'.grows hr'.one hrc
  refine ⟨_, hR, ?_⟩
  intro η hη
  by_cases h : η ∈ α
  · exact (hh _ h).replace ((A.family _ hη).ultra _ ha) ht (hmv hH.mem) hr.defn
      (finite_missing hH (hh' _ (mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hff h⟩)))
  obtain ⟨k, _, hh⟩ := A.earlier L hη ha h
  exact catches_principal hh

end TopologyByExample.Forcing.CaptureBranch
