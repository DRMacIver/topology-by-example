/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces

/-!
# Finite tests for a continuous extension operator

We use continuity in two different ways. At a fixed argument of the unit
cube, the value of an extended function is controlled by finitely many
point evaluations on the Cantor cube. For a fixed input function, compactness
gives a finite set of coordinates controlling the output on the whole cube.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Cube

/-- The vertices of the unit cube. -/
abbrev Face (κ : Type) : Set (κ → unitInterval) :=
  {x | ∀ i, (x i).val = 0 ∨ (x i).val = 1}

/-- A continuous extension operator in the pointwise topologies. -/
structure Ext (κ : Type) where
  /-- Action on continuous real-valued functions. -/
  e : CpSpace (Face κ) → CpSpace (κ → unitInterval)
  /-- Continuous in the input function. -/
  cont : Continuous e
  /-- Agrees with the input at the vertices. -/
  agree : ∀ f (x : Face κ), (e f).val x.val = f.val x

variable {κ A : Type}

/-- The bit read at one coordinate of a vertex. -/
def bit (x : Face κ) (i : κ) : Bool := decide ((x.val i).val = 1)

theorem bit_continuous (i : κ) : Continuous (fun x : Face κ ↦ bit x i) := by
  rw [continuous_iff_continuousAt]
  intro x
  have hc : Continuous (fun y : Face κ ↦ (y.val i).val) :=
    continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal)
  have hs : ∀ᶠ y : Face κ in 𝓝 x, bit y i = bit x i := by
    rcases x.property i with h | h
    · filter_upwards [(hc.tendsto x).eventually (gt_mem_nhds (h.trans_lt zero_lt_one))] with y hy
      simp [bit, h, hy.ne]
    · filter_upwards [(hc.tendsto x).eventually (lt_mem_nhds (zero_lt_one.trans_eq h.symm))]
        with y hy
      have he := (y.property i).resolve_left hy.ne'
      simp [bit, h, he]
  exact continuousAt_const.congr_of_eventuallyEq hs

/-- The Boolean cylinder function represented by a finite truth table. -/
def test [Fintype A] (u : A → κ) (F : (A → Bool) → Bool) : CpSpace (Face κ) :=
  ⟨fun x ↦ if F (bit x ∘ u) then 1 else 0, by
    have hc : Continuous (fun x : Face κ ↦ bit x ∘ u) :=
      continuous_pi fun i ↦ bit_continuous (u i)
    exact (continuous_of_discreteTopology (f := fun v ↦ if F v then (1 : ℝ) else 0)).comp hc⟩

namespace Ext

variable (T : Ext κ)

theorem probes (y : κ → unitInterval) (f : CpSpace (Face κ)) :
    ∃ P : Finset (Face κ), ∀ g : CpSpace (Face κ), (∀ x ∈ P, g.val x = f.val x) →
      |(T.e g).val y - (T.e f).val y| < 1 / 8 := by
  classical
  by_contra! h
  choose g hg ht using h
  have hg' : Tendsto g atTop (𝓝 f) := by
    apply tendsto_subtype_rng.mpr
    apply tendsto_pi_nhds.mpr
    intro x
    exact tendsto_const_nhds.congr' ((eventually_ge_atTop ({x} : Finset (Face κ))).mono
      fun P hP ↦ (hg P x (hP (Finset.mem_singleton_self x))).symm)
  have hy : Continuous (fun v : CpSpace (κ → unitInterval) ↦ v.val y) :=
    (continuous_apply _).comp continuous_subtypeVal
  have hlim := ((hy.comp T.cont).tendsto f).comp hg'
  obtain ⟨P, hP⟩ := (Metric.tendsto_nhds.mp hlim (1 / 8) (by norm_num)).exists
  exact (ht P).not_gt (by simpa only [Real.dist_eq, comp_apply] using hP)

theorem control (f : CpSpace (Face κ)) :
    ∃ (D : Finset κ) (ε : ℝ), 0 < ε ∧
      ∀ x y : κ → unitInterval, (∀ i ∈ D, dist (x i) (y i) < ε) →
        |(T.e f).val x - (T.e f).val y| < 1 / 8 := by
  classical
  by_contra! h
  let r (a : Finset κ × ℕ) : ℝ := 1 / ((a.2 : ℝ) + 1)
  choose x y hs hh using fun a : Finset κ × ℕ ↦ h a.1 (r a) (by unfold r; positivity)
  have hu : Tendsto (fun a ↦ (x a, y a)) atTop (uniformity (κ → unitInterval)) := by
    rw [Pi.uniformity, tendsto_iInf]
    intro i
    rw [tendsto_comap_iff]
    refine tendsto_uniformity_iff_dist_tendsto_zero.2 ?_
    have hr : Tendsto r atTop (𝓝 0) :=
      tendsto_one_div_add_atTop_nhds_zero_nat.comp
        (show Tendsto (Prod.snd : Finset κ × ℕ → ℕ) atTop atTop from
          tendsto_atTop.2 fun n ↦ (eventually_ge_atTop ((∅ : Finset κ), n)).mono
            fun _ h ↦ h.2)
    refine squeeze_zero' (.of_forall fun _ ↦ dist_nonneg) ?_ hr
    filter_upwards [eventually_ge_atTop (({i} : Finset κ), 0)] with a ha
    exact (hs a i (ha.1 (Finset.mem_singleton_self i))).le
  have hc := CompactSpace.uniformContinuous_of_continuous (T.e f).property
  obtain ⟨a, ha⟩ := (hu.eventually (hc (Metric.dist_mem_uniformity
    (show (0 : ℝ) < 1 / 8 by norm_num)))).exists
  exact (hh a).not_gt (by simpa only [mem_preimage, mem_ofPred_eq, Real.dist_eq] using ha)

end Ext
end TopologyByExample.OpenProblems.Resolved.Cube
