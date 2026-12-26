/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.TupleLimit

/-!
# One subsequence for all names on a countable level

Choose the coordinates after a diagonal set of indices has been
fixed. This also handles empty coordinate sets.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- A chart in which every sequence of point names can be thinned
to one with a simultaneous limit. -/
def Compact : Prop :=
  ∀ f ∈ D.tuples ZFSet.omega, ∀ A ∈ Indices.pool V, ∃ B ∈ Indices.pool V,
    B ⊆ A ∧ ∃ x ∈ D.Y, D.Limit f B x

/-- The property of being a limit at a single specified coordinate. -/
def Coordinate (f i B x : ZFSet.{u}) :=
  ∃ h ∈ D.tuples ZFSet.omega, Projects f i h ∧ D.Limit h B x

/-- Definability of the test for a fixed sequence. -/
theorem coordinate_def (hf : f ∈ V) : Definable3 V (D.Coordinate f) := by
  have hy := funsIn_mem omega_mem D.names
  unfold Coordinate tuples
  zfdef [def_projects (V := V), D.def_limit]

/-- Diagonal thinning to make each coordinate convergent. -/
theorem simultaneous (hc : D.Compact) (hw : W ∈ V) (hcw : IsCountableIn V W)
    (hf : f ∈ D.strings W) (ha : A ∈ Indices.pool V) :
    ∃ B ∈ Indices.pool V, B ⊆ A ∧ ∀ i ∈ W, ∃ x ∈ D.Y, D.Coordinate f i B x := by
  by_cases h : ∃ i, i ∈ W
  · let P (i B : ZFSet.{u}) := ∃ x ∈ D.Y, D.Coordinate f i B x
    have hy := D.names
    have hv := trans (funsIn_mem omega_mem (funsIn_mem hw D.names)) hf
    have hd : Definable2 V P := by unfold P; zfdef [D.coordinate_def hv]
    have step (i) (hi : i ∈ W) (B) (hb : B ∈ Indices.pool V) :
        ∃ X ∈ Indices.pool V, X ⊆ B ∧ P i X := by
      obtain ⟨g, hg, hp⟩ := D.projects hw hf hi
      obtain ⟨X, hx, hxb, x, hxy, hl⟩ := hc _ hg B hb
      exact ⟨X, hx, hxb, x, hxy, g, hg, hp, hl⟩
    obtain ⟨B, hb, hba, hh⟩ := Indices.diagonal Indices.pool_mem (fun _ h ↦ h)
      ha hw hcw h hd step
    refine ⟨B, hb, hba, fun i hi ↦ ?_⟩
    obtain ⟨_, _, ⟨x, hx, g, hg, hp, hl⟩, hsub⟩ := hh i hi
    exact ⟨x, hx, g, hg, hp, fun s hs ↦ D.tends_thin (Indices.mem_pool.mp hb).2 hsub (hl _ hs)⟩
  exact ⟨A, ha, fun _ h ↦ h, fun i hi ↦ (h ⟨i, hi⟩).elim⟩

/-- A chosen tuple of limits exists internally. -/
theorem extract (hc : D.Compact) (hw : W ∈ V) (hcw : IsCountableIn V W)
    (hf : f ∈ D.strings W) (ha : A ∈ Indices.pool V) :
    ∃ B ∈ Indices.pool V, B ⊆ A ∧ ∃ z ∈ D.tuples W, D.Joint W f B z := by
  obtain ⟨B, hb, hba, hh⟩ := D.simultaneous hc hw hcw hf ha
  have hv := trans (funsIn_mem omega_mem (funsIn_mem hw D.names)) hf
  have hb' := (Indices.mem_pool.mp hb).1
  have hd : Definable2 V (fun i x ↦ D.Coordinate f i B x) := by zfdef [D.coordinate_def hv]
  obtain ⟨z, hz, hZ, he⟩ := Singular.select_rel hw D.names hd hh
  exact ⟨_, hb, hba, z, (mem_funsIn hw D.names).mpr ⟨hz, hZ⟩, fun i hi ↦
    he _ _ (CohenSymmetry.graph hZ hi)⟩

/-- The level-name chart has the required compactness property. -/
theorem of_reading {M : CTM.{u}} (E : Reading M.carrier) (hs : E.Sequential) :
    E.chart.Compact := by
  intro f hf A ha
  obtain ⟨hv, hF⟩ := (mem_funsIn omega_mem E.codes_mem).mp hf
  exact E.subsequence hs hv hF ha

end Chart

end TopologyByExample.Forcing.LevelSelection
