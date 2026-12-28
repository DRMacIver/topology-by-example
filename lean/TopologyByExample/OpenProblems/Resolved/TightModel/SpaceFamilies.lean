/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Avoidance

/-!
# Level families for a name of a noncompact space

Read a basis with no finite subcover. Noncoverage on the branches
supplies all the finite avoidance requirements in the ground model.
The simultaneous subsequence property and the maximal families can
therefore be used together.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises CoherentTree CohenSymmetry

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Reading

variable (D : Reading V) {M : CTM.{u}} (E : Reading M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open Requests SouslinPair

/-- No finite list of basic opens covers on any generic branch. -/
def NoFinite :=
  ∀ G, IsGeneric E.poset G → ∀ A ∈ b3FinSubsetsIn M.carrier E.I,
    ∃ x ∈ E.X, ∀ i ∈ A, ¬ E.InOpen G x i

/-- A ground name witnessing noncoverage can be used on an entire cone. -/
theorem escapes (he : E.NoFinite) : E.chart.Escapes := by
  intro t ht A ha
  obtain ⟨G, hg, htg⟩ := exists_generic M E.poset ht
  obtain ⟨x, hx, hm⟩ := he G hg A ha
  obtain ⟨y, hy, hv⟩ := E.constant hx
  obtain ⟨ha', hs, -⟩ := (mem_b3FinSubsetsIn E.opens).mp ha
  have hr := E.chart.incidences
  have hy' : y ∈ M.carrier := trans E.codes_mem hy
  have hd : Definable2 M.carrier (E.chart.Hit y) := by unfold Chart.Hit; zfdef
  have hu : Solved A (E.chart.Hit y) (fun _ _ ↦ False) G := by
    intro r hrg i hi hri
    exact (hm i hi ((E.member hg hy hx (hv G hg) (hs hi)).mp ⟨r, hrg, hri⟩)).elim
  obtain ⟨s, hsg, hh⟩ := responds E.tree E.souslin hg ha' hd (by zfdef)
    (fun _ _ _ _ _ _ _ h ↦ h) hu
  obtain ⟨d, hdg, hdt, hds⟩ := hg.directed htg hsg
  have le := @souslinTreePoset_le_iff M E.T E.tree E.souslin
  refine ⟨d, hg.subset hdg, (le.mp hdt).2.2, y, hy, fun i hi r hr hdr h ↦ ?_⟩
  obtain ⟨_, -, -, hf⟩ := hh r hr (fun _ h ↦ hdr ((le.mp hds).2.2 h)) i hi h
  exact hf

/-- Simultaneous subsequences and coherent level families for the space name. -/
theorem level_families (hm : Merging E.T) (hs : E.Sequential) (he : E.NoFinite) :
    E.chart.Compact ∧ Nonempty E.chart.Filters :=
  ⟨Chart.of_reading E hs, E.chart.filters hm (E.escapes he)⟩

end Reading

end TopologyByExample.Forcing.LevelSelection
