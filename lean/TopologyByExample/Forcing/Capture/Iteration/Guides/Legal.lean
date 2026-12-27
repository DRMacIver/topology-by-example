/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Expressions
public import TopologyByExample.Forcing.Capture.Iteration.Guides.Consistent

/-!
# Internality of the consistency test

To express consistency in the model, quantify over finite subsets of a
fixed space of instances. The externally finite subsets of this space are
precisely the internally finite ones.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureGuides

open TransitiveModel

open Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {S X B Ω π I α β γ D C U A g b z t l k : ZFSet.{u}} {P : (ZFSet.{u} → Prop) → Prop}

open CaptureFrame CaptureVertices

/-- The pool of all possible instances. -/
def instances (S Ω B : ZFSet.{u}) := ZFSet.prod (ZFSet.prod Ω B) S

namespace Context

variable (K : Context V S X B Ω π P I)

include K in
/-- The instance pool belongs to the model. -/
theorem instances_mem : instances S Ω B ∈ V :=
  prod_mem (prod_mem K.levels.indices K.stored.tests) K.stored.domain

/-- The internal test using positive letter sets. -/
def Legal (V : Set ZFSet.{u}) [TransitiveModel V] (S B Ω π I C : ZFSet.{u}) : Prop :=
  C ⊆ ZFSet.prod Ω B ∧ ∀ t ∈ b3FinSubsetsIn V (instances S Ω B),
    (∀ z ∈ t, (unpack z).1 ∈ C) → ∀ β ∈ Ω, (∀ z ∈ t, level z ⊆ β) →
      ∃ A ∈ I, A ⊆ ZFSet.omega ∧ ∀ l ∈ ZFSet.omega, l ∈ A ↔ ∀ z ∈ t, holds π β z l

include K

/-- The joint test is internal. -/
theorem joint_mem (ht : t ∈ V) (hβ : β ∈ V) :
    ZFSet.sep (fun l ↦ ∀ z ∈ t, holds π β z l) ZFSet.omega ∈ V := by
  have hπ := K.levels.mem
  have hl := internal_left (V := V)
  have hr := internal_right (V := V)
  apply sep_mem_of_definable _ omega_mem
  unfold holds level row down
  zfdef [hl.defn, hl.mem, hr.defn, hr.mem, def_app (V := V), app_mem (V := V)]

/-- The external and internal tests agree. -/
theorem legal_iff : Legal V S B Ω π I C ↔ Consistent S B Ω π P C := by
  constructor
  · rintro ⟨hs, h⟩
    refine ⟨hs, fun t ht ha β hβ he ↦ ?_⟩
    let d := ZFSet.sep (fun z ↦ z ∈ t) (instances S Ω B)
    have hd {z} : z ∈ d ↔ z ∈ t := by
      rw [ZFSet.mem_sep]
      refine and_iff_right_of_imp fun hz ↦ ?_
      obtain ⟨x, hx, u, hu, rfl⟩ := ZFSet.mem_prod.mp (ha _ hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hs hx, hu⟩
    have hf := (mem_finSubsetsIn_iff (a := d) K.instances_mem).mpr
      ⟨ZFSet.sep_subset, ht.subset fun _ hz ↦ hd.mp hz⟩
    obtain ⟨A, hA, hA', hA''⟩ := h _ hf (by
      intro z hz
      obtain ⟨x, hx, u, -, rfl⟩ := ZFSet.mem_prod.mp (ha z (hd.mp hz))
      simpa only [unpack_pair] using hx) β hβ fun z hz ↦ he z (hd.mp hz)
    have eq : ZFSet.sep (fun l ↦ ∀ z ∈ t, holds π β z l) ZFSet.omega = A := by
      ext l
      rw [ZFSet.mem_sep]
      have hh : (∀ z ∈ t, holds π β z l) ↔ ∀ z ∈ d, holds π β z l :=
        forall_congr' fun _ ↦ imp_congr_left hd.symm
      rw [hh]
      exact ⟨fun h ↦ (hA'' l h.1).mpr h.2, fun h ↦ ⟨hA' h, (hA'' l (hA' h)).mp h⟩⟩
    exact (K.presents.iff _ (eq ▸ trans K.presents.mem hA)).mpr (eq ▸ hA)
  intro h
  refine ⟨h.sub, fun t ht hc β hβ he ↦ ?_⟩
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff K.instances_mem).mp ht
  have ht' := trans (b3FinSubsetsIn_mem K.instances_mem) ht
  have hp := h.joint _ hf (by
    intro z hz
    obtain ⟨x, _, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
    exact ZFSet.pair_mem_prod.mpr ⟨by simpa only [unpack_pair] using hc _ hz, hu⟩) β hβ he
  exact ⟨_, (K.presents.iff _ (K.joint_mem ht' (trans K.levels.indices hβ))).mp hp,
    ZFSet.sep_subset, fun _ hl ↦ ZFSet.mem_sep.trans (and_iff_right hl)⟩

/-- Definability of consistency over the model. -/
theorem consistent_def : Definable1 V (Consistent S B Ω π P) := by
  have hΩ := K.levels.indices
  have hπ := K.levels.mem
  have hI := K.presents.mem
  have hω := omega_mem (M := V)
  have hF := b3FinSubsetsIn_mem K.instances_mem
  have hB := prod_mem hΩ K.stored.tests
  have hl := internal_left (V := V)
  have hr := internal_right (V := V)
  have hd : Definable1 V (Legal V S B Ω π I) := by
    unfold Legal holds level row down
    zfdef [hl.defn, hl.mem, hr.defn, hr.mem, def_app (V := V), app_mem (V := V)]
  exact hd.of_iff fun _ _ ↦ K.legal_iff

end Context

end TopologyByExample.Forcing.CaptureGuides
