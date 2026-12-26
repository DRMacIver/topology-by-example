/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Capture.Localize.Words.Induction
public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Realised
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Stored
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Localization
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Frame
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b

/-!
# The preservation hypotheses at every proper prefix

In a proper prefix extension the continuum hypothesis still holds.
The ground generators describe all configuration tests there, and
the exact localization argument gives the two localization properties
used by the prediction and graph-coding constructions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureModels

open TransitiveModel CaptureTraces

open CaptureIteration CaptureIteration.Plan CaptureFrame CaptureFormula CaptureBorel
open CreatureQSet

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
  {i j k f p q r a b s t T E F Z d n m A D X Y W L H z v x U S : ZFSet.{u}}
  {G : Set ZFSet.{u}} {J : C.Iter f j} {I : C.Iter f i}
  {V : Set ZFSet.{u}} [TransitiveModel V] {aux : Auxiliary.{u}}

/-- Every proper prefix of the iteration preserves CH. -/
theorem prefix_ch (J : C.Iter f j) (hc : HasCCC M.carrier J.poset)
    (hch : CHIn M.carrier) (hj : j ∈ aleph2In M.carrier) (hg : IsGeneric J.poset G) :
    CHIn (M.extend _ hg).carrier := by
  have h := b3_ch_ccc_powerset_omega_bound M _ hc aleph1In_mem omega_subset_aleph1In
    (b3_hasInjectionIn_funsIn_omega_aleph1_of_ch hch) (C.size_stage hch hj) hg
  change HasInjectionIn _ (powersetIn _ ZFSet.omega) (aleph1In _)
  rwa [ccc_aleph1In_eq _ _ hc hg]

/-- Ground seeds generate the configuration tests in an extension. -/
theorem generated (hb : Base M.carrier X S) (hv : M.carrier ⊆ V) (hs : Sections V X) :
    tests V X S = CaptureTraces.generated V S (seeds M.carrier X S) := by
  rw [hb.seeds_eq (hb.lift hv)]
  exact (hb.lift hv).generated_eq hs

/-- The imposed first-order requirement supplies the node estimates
at every finite stem. -/
theorem criterion (hb : Base M.carrier X S)
    (D : Data M.carrier S X (seeds M.carrier X S)) (ht : T ∈ M.carrier) :
    Criterion M X S (jobs aux) (D.token T) := by
  refine ⟨hb, fun N hv hs U hu j W h s _ ↦ ?_⟩
  have h' := (D.stage_iff (L := aux) (j := j) hv ht (generated hb hv hs)
    ((hb.lift hv).algebra hs) hu).mp h
  rw [fanAt_const h'.1.ultra]
  exact h'.1

/-- Data at a prefix extension for building the next filter. -/
structure Present (M V : Set ZFSet.{u}) [TransitiveModel M] [TransitiveModel V]
    (X S : ZFSet.{u}) : Prop where
  /-- The old parameters belong to this model. -/
  sub : M ⊆ V
  /-- The first uncountable ordinal is unchanged. -/
  one : aleph1In V = aleph1In M
  /-- The extension satisfies the continuum hypothesis. -/
  ch : CHIn V
  /-- The same set of configurations can be used. -/
  base : Base V X S
  /-- Ground generators for the tests. -/
  gen : tests V X S = CaptureTraces.generated V S (seeds M X S)
  /-- The projection property for Borel tests. -/
  sections : Sections V X
  /-- Ground width bounds suffice for ordinary localization. -/
  reals : LocalizesIn (widths M) (Bound M) M V
  /-- The corresponding property for configurations. -/
  configurations : Capture.Trace.Localizes M V S (tests V X S)

/-- The hypotheses hold throughout the recursion. -/
theorem present (a : Criterion M X S R Z) (o : Origin C X)
    (B : C.Built R Z d f j) (hj : j ∈ aleph2In M.carrier) (hg : IsGeneric B.iter.poset G) :
    Present M.carrier (M.extend _ hg).carrier X S := by
  have hc := B.iter.ccc o.ccc
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hb := a.base.lift hv
  have hs := (a.traces o B hg).sections
  exact ⟨hv, ccc_aleph1In_eq _ _ hc hg, prefix_ch _ hc o.setup.ch hj hg,
    hb, generated a.base hv hs, hs, CaptureWords.localizesIn a o B hg,
    hb.localizes hv (CaptureWords.localizes a o B hg)⟩

end TopologyByExample.Forcing.CaptureModels
