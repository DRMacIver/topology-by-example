/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Guides.Coherent
public import TopologyByExample.Forcing.Capture.Iteration.Guides.Lists

/-!
# Coherent guides with additional requests

For any internal rule allowing further requests at a countable stage, build
a family of measurable ultrafilters obeying the rule whenever compatible
with the requests made so far. The schedule witnessing this is internal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureGuides

open TransitiveModel

open Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {S X B Ω π I C H D f α β g : ZFSet.{u}} {P : (ZFSet.{u} → Prop) → Prop}

variable {M : Set ZFSet.{u}} [TransitiveModel M]
variable {Add : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- A schedule witnessing construction of a particular family. -/
structure Record (V : Set ZFSet.{u}) [TransitiveModel V] (S B Ω π : ZFSet.{u})
    (P : (ZFSet.{u} → Prop) → Prop) (C : ZFSet.{u})
    (Add : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (D f : ZFSet.{u}) : Prop
    extends Schedule V (states V S B Ω π P) C Add f where
  /-- Every request is realized in the final family. -/
  contains : ∀ α ∈ aleph1In V, Contains S D (apply f α)
  /-- Every test is decided at some stage. -/
  decide : ∀ α ∈ Ω, ∀ g ∈ B, ∃ i ∈ aleph1In V, Decided S B Ω π α g (apply f i)

/-- The extension at the next stage handles every compatible auxiliary task. -/
theorem Record.accept (h : Record V S B Ω π P C Add D f) (K : Context V S X B Ω π P I)
    (hα : α ∈ aleph1In V) (hH : H ∈ V) (hc : IsCountableIn V H)
    (ha : Add α (apply f α) H) (hh : Consistent S B Ω π P (apply f α ∪ H)) :
    ∃ H' ∈ V, Add α (apply f α) H' ∧ H' ⊆ apply f (insert α α) :=
  K.accept h.toSchedule hα hH hc ha hh

namespace Context

variable (K : Context V S X B Ω π P I)
include K

/-- Build a family allowing arbitrary additional definable requests at each stage. -/
theorem run (hmv : M ⊆ V) (hl : AddsLists M V S B P)
    (hc : C ∈ states V S B Ω π P) (hd : Definable3 V Add) :
    ∃ D, Family V S B Ω π P D ∧ HasLists M V S B Ω D ∧ Contains S D C ∧
      ∃ f, Record V S B Ω π P C Add D f := by
  obtain ⟨f, hf, ht, hdec⟩ := K.complete hc hd
  obtain ⟨D, hD, hh, he⟩ := K.family ht
  have hz := omega_subset_aleph1In (M := V) ZFSet.omega_zero
  refine ⟨D, hD, fun α hα ↦ ?_, fun α g hg ↦ hh α g (hf.subset hz (hf.initial _ hz hg)),
    f, hf, fun i hi α g hg ↦ hh α g (hf.subset hi hg), hdec⟩
  rw [he α hα]
  exact K.lists hmv hl ht hα

/-- Every countable consistent state admits a completion. -/
theorem exists_family (hmv : M ⊆ V) (hl : AddsLists M V S B P)
    (hc : C ∈ states V S B Ω π P) :
    ∃ D, Family V S B Ω π P D ∧ HasLists M V S B Ω D ∧ Contains S D C := by
  obtain ⟨D, hD, ha, h, -⟩ := K.run hmv hl hc (Add := fun _ _ _ ↦ False) (by zfdef)
  exact ⟨D, hD, ha, h⟩

end Context

end TopologyByExample.Forcing.CaptureGuides
