/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/

module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Tactic

/-!
# Detecting the singletons of a closed subspace in a Wijsman topology

The distance coordinates from the probes give neighborhoods of a target singleton in which
every closed set is confined to a small ball. Such neighborhoods at countably many scales
make the singleton embedding of the closed target a G-delta embedding.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2248

variable {X : Type} [MetricSpace X]

/-- The distance-coordinate topology on the closed sets of the given topological space. -/
@[instance_reducible] def distanceTopology (D : X → X → ℝ) :
    TopologicalSpace (VietorisHyperspace X) :=
  TopologicalSpace.induced
    (fun F : VietorisHyperspace X ↦ fun p ↦ sInf (D p '' F.val)) inferInstance

private def sing (x : X) : VietorisHyperspace X := ⟨{x}, isClosed_singleton, singleton_nonempty x⟩

/-- A distance probe for every member of a dense family of centers makes the singleton
copy of the closed target a G-delta subspace in the distance-coordinate topology. -/
theorem singleton_target {Y P : Set X} (hY : IsClosed Y) (c : P → Y) (hc : DenseRange c)
    (D : X → X → ℝ) (hD : ∀ x, Continuous (D x)) (hn : ∀ p x, 0 ≤ D p x)
    (upper : ∀ (p : P) (x : X), D p x ≤ 1 - min (dist x (c p).val) (1 / 4))
    (lower : ∀ (p : P) (y : Y), 1 - min (dist y.val (c p).val) (1 / 4) ≤ D p y) :
    ∃ f : Y → VietorisHyperspace X,
      @IsEmbedding _ _ _ (distanceTopology D) f ∧ @IsGδ _ (distanceTopology D) (range f) := by
  let : TopologicalSpace (VietorisHyperspace X) := distanceTopology D
  let f (y : Y) := sing y.val
  let g (F : VietorisHyperspace X) (x : X) := sInf (D x '' F.val)
  have eval (y : Y) (x : X) : g (f y) x = D x y := by simp [g, f, sing]
  have hsing : Continuous f := by
    apply continuous_induced_rng.mpr
    apply continuous_pi
    intro x
    exact ((hD x).comp continuous_subtypeVal).congr fun y ↦ (eval y x).symm
  have hinj : Function.Injective f := by
    intro x y h
    exact Subtype.ext (singleton_injective (congrArg Subtype.val h))
  have obtainU (y : Y) (ε : ℝ) (he : 0 < ε) :
      ∃ U : Set (VietorisHyperspace X), IsOpen U ∧ f y ∈ U ∧
        ∀ F ∈ U, ∀ z ∈ F.val, dist y.val z < ε := by
    let r := min (ε / 4) (1 / 8)
    have hr : 0 < r := lt_min (by positivity) (by norm_num)
    obtain ⟨p, hp⟩ := hc.exists_dist_lt y hr
    change dist y.val (c p).val < r at hp
    let U := {F : VietorisHyperspace X | 1 - r < g F p}
    have hg : Continuous g := continuous_induced_dom
    refine ⟨U, isOpen_lt continuous_const ((continuous_apply p.val).comp hg), ?_, ?_⟩
    · change 1 - r < g (f y) p
      rw [eval]
      linarith [lower p y, min_le_left (dist y.val (c p).val) (1 / 4)]
    · intro F hF z hz
      change 1 - r < g F p at hF
      have hb : BddBelow (D p.val '' F.val) :=
        ⟨0, by rintro _ ⟨a, -, rfl⟩; exact hn _ _⟩
      have hle : g F p ≤ D p z := csInf_le hb (mem_image_of_mem _ hz)
      have hsmall : min (dist z (c p).val) (1 / 4) < r := by linarith [upper p z]
      rcases min_lt_iff.mp hsmall with hs | hs
      · linarith [dist_triangle_right y.val z (c p).val, min_le_left (ε / 4) (1 / 8)]
      · linarith [min_le_right (ε / 4) (1 / 8)]
  have hemb : IsEmbedding f := by
    apply IsEmbedding.mk' f hinj
    intro y
    apply le_antisymm _ (map_le_iff_le_comap.mp hsing.continuousAt)
    apply nhds_basis_ball.ge_iff.mpr
    intro r hr
    obtain ⟨U, hU, hy, hsub⟩ := obtainU y r hr
    apply mem_of_superset (preimage_mem_comap (hU.mem_nhds hy))
    intro z hz
    exact mem_ball.mpr (dist_comm z y ▸ hsub (f z) hz _ (mem_singleton _))
  choose U hU hmem hrestrict using fun (y : Y) (n : ℕ) ↦
    obtainU y (1 / (n + 1 : ℝ)) (by positivity)
  refine ⟨f, hemb, ?_⟩
  have heq : range f = ⋂ n, ⋃ y, U y n := by
    ext F
    constructor
    · rintro ⟨y, rfl⟩
      exact mem_iInter.mpr fun n ↦ mem_iUnion.mpr ⟨y, hmem y n⟩
    · intro h
      obtain ⟨a, ha⟩ := F.property.2
      have close (n : ℕ) : ∃ y : Y, ∀ z ∈ F.val, dist y.val z < 1 / (n + 1 : ℝ) := by
        obtain ⟨y, hy⟩ := mem_iUnion.mp (mem_iInter.mp h n)
        exact ⟨y, hrestrict y n F hy⟩
      have haY : a ∈ Y := by
        rw [← hY.closure_eq, Metric.mem_closure_iff]
        intro ε hε
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
        obtain ⟨y, hy⟩ := close n
        exact ⟨y, y.property, dist_comm a y.val ▸ (hy a ha).trans hn⟩
      refine ⟨⟨a, haY⟩, Subtype.ext (Subset.antisymm (singleton_subset_iff.mpr ha) ?_)⟩
      intro b hb
      apply mem_singleton_iff.mpr
      apply dist_eq_zero.mp
      by_contra! H
      have hd : 0 < dist b a := lt_of_le_of_ne dist_nonneg (Ne.symm H)
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hd)
      obtain ⟨y, hy⟩ := close n
      linarith [dist_triangle_left b a y.val, hy a ha, hy b hb]
  rw [heq]
  exact IsGδ.iInter_of_isOpen fun n ↦ isOpen_iUnion fun y ↦ hU y n

end TopologyByExample.OpenProblems.Solutions.TbeOp2248
