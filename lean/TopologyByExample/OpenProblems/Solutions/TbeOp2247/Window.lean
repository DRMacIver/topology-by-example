/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# Finite tests for Wijsman neighborhoods

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2247

open Set Filter Topology TopologicalSpace Function

noncomputable section

open QagtPartQ2 Metric

variable {X Y : Type} [MetricSpace X] [MetricSpace Y]

/-- The Wijsman topology on the hyperspace, used locally in this file. -/
local instance instWijsmanWindow : TopologicalSpace (VietorisHyperspace Y) :=
  wijsmanTopology Y

private theorem coordinate (y : Y) :
    Continuous (fun F : VietorisHyperspace Y ↦ infDist y F.val) := by
  have h : Continuous (fun F : VietorisHyperspace Y ↦
      fun x : Y ↦ sInf (dist x '' F.val)) := continuous_induced_dom
  apply ((continuous_apply y).comp h).congr
  intro F
  exact (isGLB_infDist F.property.2).csInf_eq (F.property.2.image _)

/-- Closed sets hitting an open set form a Wijsman-open family. -/
theorem open_hits {O : Set Y} (hO : IsOpen O) :
    IsOpen {F : VietorisHyperspace Y | (F.val ∩ O).Nonempty} := by
  rw [isOpen_iff_forall_mem_open]
  rintro A ⟨y, hy, hyO⟩
  obtain ⟨r, hr, hrO⟩ := Metric.isOpen_iff.mp hO y hyO
  refine ⟨{F | infDist y F.val < r}, ?_, isOpen_lt (coordinate y) continuous_const, ?_⟩
  · intro F hF
    obtain ⟨z, hz, hz'⟩ := (infDist_lt_iff F.property.2).mp hF
    exact ⟨z, hz, hrO (by simpa [mem_ball, dist_comm] using hz')⟩
  · simpa [infDist_zero_of_mem hy] using hr

/-- Finite hit conditions and buffered lower distance bounds inside a neighborhood. -/
structure Window (Y : Type) [MetricSpace Y] (A : VietorisHyperspace Y)
    (U : Set (VietorisHyperspace Y)) where
  /-- Open sets that the eventual closed set must hit. -/
  needs : Finset (Set Y)
  /-- Even an unrestricted neighborhood retains a nonemptiness test. -/
  inhabited : needs.Nonempty
  /-- Each test is open and hits the current closed set. -/
  tests : ∀ O ∈ needs, IsOpen O ∧ (A.val ∩ O).Nonempty
  /-- Open lower-distance restrictions on the hyperspace. -/
  lower : Set (VietorisHyperspace Y)
  /-- The restrictions hold in a neighborhood of the current set. -/
  neighborhood : IsOpen[wijsmanTopology Y] lower ∧ A ∈ lower
  /-- Closed region containing all allowable points. -/
  safe : Set Y
  /-- Limits of allowable points remain allowable. -/
  closed_safe : IsClosed safe
  /-- The lower tests imply containment. -/
  inside : ∀ F ∈ lower, F.val ⊆ safe
  /-- Region with room to spare in the lower tests. -/
  room : Set Y
  /-- Each point of the current set has room. -/
  room_nhds : IsOpen room ∧ A.val ⊆ room
  /-- Sets formed inside the buffered region pass the lower tests. -/
  free : ∀ F : VietorisHyperspace Y, F.val ⊆ room → F ∈ lower
  /-- The closed region and the finite hit requirements imply the original tests. -/
  capture : ∀ F : VietorisHyperspace Y, F.val ⊆ safe →
    (∀ O ∈ needs, (F.val ∩ O).Nonempty) → F ∈ U

/-- Every Wijsman neighborhood admits buffered finite tests. -/
theorem window_exists {A : VietorisHyperspace Y} {U : Set (VietorisHyperspace Y)}
    (hU : IsOpen U) (hA : A ∈ U) : Nonempty (Window Y A U) := by
  classical
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
  let v (y : Y) := infDist y A.val
  have eqv (F : VietorisHyperspace Y) (y : Y) : sInf (dist y '' F.val) = infDist y F.val :=
    (isGLB_infDist F.property.2).csInf_eq (F.property.2.image _)
  have hv : v ∈ V := by simpa only [mem_preimage, eqv, v] using hA
  obtain ⟨I, G, hG, hsub⟩ := isOpen_pi_iff.mp hV v hv
  choose r hr hball using fun i : ↥I ↦
    Metric.isOpen_iff.mp (hG i i.property).1 (v i) (hG i i.property).2
  let O (i : ↥I) := ball (i : Y) (v i + r i / 2)
  let needs := insert (univ : Set Y) (Finset.univ.image O)
  let safe := ⋂ i : ↥I, {y : Y | v i - r i / 2 ≤ dist (i : Y) y}
  let room := ⋂ i : ↥I, {y : Y | v i - r i / 3 < dist (i : Y) y}
  let lower := ⋂ i : ↥I, {F : VietorisHyperspace Y | v i - r i / 2 < infDist (i : Y) F.val}
  refine ⟨⟨needs, ⟨univ, Finset.mem_insert_self ..⟩, ?_, lower, ⟨?_, ?_⟩,
    safe, ?_, ?_, room, ⟨?_, ?_⟩, ?_, ?_⟩⟩
  · intro S hS
    simp only [needs, Finset.mem_insert, Finset.mem_image, Finset.mem_univ, true_and] at hS
    rcases hS with rfl | ⟨i, rfl⟩
    · exact ⟨isOpen_univ, by simpa using A.property.2⟩
    · obtain ⟨z, hz, hz'⟩ := (infDist_lt_iff A.property.2).mp
        (show v i < v i + r i / 2 by linarith [hr i])
      exact ⟨isOpen_ball, z, hz, by simpa [O, mem_ball, dist_comm] using hz'⟩
  · exact isOpen_iInter_of_finite fun i ↦ isOpen_lt continuous_const (coordinate (i : Y))
  · exact mem_iInter.mpr fun i ↦ show v i - r i / 2 < v i by linarith [hr i]
  · exact isClosed_iInter fun i ↦ isClosed_le continuous_const (continuous_const.dist continuous_id)
  · intro F hF y hy
    exact mem_iInter.mpr fun i ↦ (mem_iInter.mp hF i).le.trans (infDist_le_dist_of_mem hy)
  · exact isOpen_iInter_of_finite fun i ↦
      isOpen_lt continuous_const (continuous_const.dist continuous_id)
  · intro y hy
    refine mem_iInter.mpr fun i ↦ ?_
    have h : v i ≤ dist (i : Y) y := infDist_le_dist_of_mem hy
    change v i - r i / 3 < dist (i : Y) y
    linarith [hr i]
  · intro F hF
    refine mem_iInter.mpr fun i ↦ ?_
    have h : v i - r i / 3 ≤ infDist (i : Y) F.val :=
      (le_infDist F.property.2).mpr fun _ hy ↦ (mem_iInter.mp (hF hy) i).le
    change v i - r i / 2 < infDist (i : Y) F.val
    linarith [hr i]
  · intro F hsafe hhit
    apply hsub
    intro y hy
    let i : ↥I := ⟨y, hy⟩
    apply hball i
    change sInf (dist y '' F.val) ∈ ball (v i) (r i)
    rw [eqv, mem_ball, Real.dist_eq, abs_lt]
    have h₁ : v i - r i / 2 ≤ infDist y F.val :=
      (le_infDist F.property.2).mpr fun _ hz ↦ mem_iInter.mp (hsafe hz) i
    obtain ⟨z, hz, hzo⟩ := hhit (O i)
      (Finset.mem_insert_of_mem (Finset.mem_image_of_mem O (Finset.mem_univ i)))
    have h₂ : dist y z < v i + r i / 2 := by simpa [O, mem_ball, dist_comm, i] using hzo
    have h₃ : infDist y F.val ≤ dist y z := infDist_le_dist_of_mem hz
    change -r i < infDist y F.val - v i ∧ infDist y F.val - v i < r i
    constructor <;> linarith [hr i]

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2247

