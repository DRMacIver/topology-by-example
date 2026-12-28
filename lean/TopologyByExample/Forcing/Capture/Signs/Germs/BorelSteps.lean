/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.VariableProjection
public import TopologyByExample.Forcing.Capture.Signs.Germs.Internal
public import TopologyByExample.Forcing.Capture.Signs.Germs.Intervals
public import TopologyByExample.Forcing.Capture.Iteration.Wide.Preserved
public import TopologyByExample.Forcing.Model.Elements

/-!
# Borel one-step projections of labels

The same configuration domain contains the parameters and all the
label alphabets. In addition to the ordinary preservation hypotheses
only the given maps at single steps need to be checked for Borel
dependence on a parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan

open TransitiveModel ForcingPoset CaptureVertices CaptureTraces CaptureEvents
open CaptureLocate CaptureFrame CaptureWide

variable {M : CTM.{u}} {C : Plan M.carrier true}
  {i j k δ f o Y E X S : ZFSet.{u}} {K : C.Iter f δ} {L : LabelPlan K o Y E}
  {I : C.Iter f i} {J : C.Iter f j} {N : C.Iter f k}
  {ho : o ⊆ i} {h : i ⊆ j} {hj : j ⊆ δ}

/-- The data for projection of Borel families on all subintervals. -/
structure BorelSteps (L : LabelPlan K o Y E) (X S : ZFSet.{u}) : Prop where
  /-- The common space of configurations. -/
  base : Base M.carrier X S
  /-- The section property already holds in the ground. -/
  sections : Sections M.carrier X
  /-- The ordinary iteration satisfies the trace and projection hypotheses. -/
  kept : ∀ i, ∀ I : C.Iter f i, i ⊆ δ → Preserved I X
  /-- Every label belongs to the configuration space. -/
  pool : ∀ i, C.Iter f i → o ⊆ i → i ⊆ δ → apply Y i ⊆ S
  /-- Each single step projects Borel families. -/
  step : ∀ {i} (J : C.Iter f (insert i i)) (hi : o ⊆ i) (hj : insert i i ⊆ δ),
    BorelVariables X S (L.one J hi hj)

/-- Borel projection for all intervals ending strictly before the given cut. -/
def BorelBefore (L : LabelPlan K o Y E) (X S : ZFSet.{u}) (J : C.Iter f j) (hj : j ⊆ δ) :=
  ∀ {i k}, ∀ I : C.Iter f i, ∀ N : C.Iter f k, ∀ ho : o ⊆ i, ∀ h : i ⊆ k, ∀ hk : k ∈ j,
    BorelVariables X S (L.projection I N ho h (fun _ e ↦ hj (J.ord.isTransitive _ hk e))).map

/-- Every projection has internal output on each internal family. -/
theorem Projection.internal (P : L.Projection I J ho h hj)
    {v : ZFSet.{u} → Variable Y J} (hs : S ∈ M.carrier) (hv : VariableFamily S v) :
    VariableFamily S (fun t ↦ P.map.label (v t)) :=
  hv.project hs (L.alphabet J) (L.table_mem _ I.mem _ J.mem) (L.represents P)

/-- Projection at the same cut preserves the input graph. -/
theorem Projection.borel_self {hi : i ⊆ δ} (P : L.Projection I I ho (fun _ h ↦ h) hi)
    (X S : ZFSet.{u}) : BorelVariables X S P.map := by
  intro v _ hg x
  obtain ⟨g, hg, he⟩ := hg x
  exact ⟨g, hg, fun t ht z hz ↦ (he _ ht _ hz).trans (by rw [P.self])⟩

/-- Independent verification at the last step suffices at a successor. -/
theorem BorelSteps.successor (B : BorelSteps L X S) {J : C.Iter f (insert j j)}
    {hij : i ⊆ insert j j} {hj : insert j j ⊆ δ}
    (P : L.Projection I J ho hij hj) (D : BorelBefore L X S J hj) (hi : i ∈ insert j j) :
    BorelVariables X S P.map := by
  have h := below_last J hi
  have hj' : j ⊆ δ := fun _ e ↦ hj (subset_insert_self j e)
  have ho' : o ⊆ j := fun _ e ↦ h (ho e)
  let Q := L.projection I J.prev ho h hj'
  let R := L.projection J.prev J ho' (subset_insert_self j) hj
  intro v hv hb x
  have hg : BorelGraph X S (fun t ↦ R.map.label (v t)) := by
    intro y
    obtain ⟨g, hg, he⟩ := B.step J ho' hj _ hv hb y
    exact ⟨g, hg, fun t ht z hz ↦ (he _ ht _ hz).trans (by rw [L.one_eq J hj ho' R])⟩
  obtain ⟨g, hg, he⟩ := D I J.prev ho h (ZFSet.mem_insert _ _) _
    (R.internal B.base.mem_S hv) hg x
  exact ⟨g, hg, fun t ht z hz ↦ (he _ ht _ hz).trans (by rw [Q.coherent R P])⟩

end TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan
