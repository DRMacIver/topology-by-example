/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ManifoldFixedPoints
public import TopologyByExample.Theorems.CwManifold
import TopologyByExample.Theorems.OneManifoldClassification
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Crosswalk.AssertDecl
import all TopologyByExample.Theorems.EuclideanCharts

/-!
# The Euler characteristic and deformation of the identity on a manifold

On a connected closed topological manifold with a CW structure, the
identity is homotopic to a fixed-point-free map if and only if the Euler
characteristic vanishes. The one-dimensional case follows by rotation of
a circle. A compact homogeneous CW-complex has the required local charts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology TopologicalSpace

namespace TopologyByExample.FixedPointIndex

open CWComplexes

variable {X : Type*} [TopologicalSpace X]

private theorem centered_chart {x : X} {m : ℕ} (hx : LocalModels.At x (Fin m → ℝ)) :
    ∃ e : (Fin m → ℝ) → X, IsOpenEmbedding e ∧ e 0 = x := by
  obtain ⟨e, he⟩ := hx
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp (e.open_target.mem_nhds (e.map_source he))
  let b := OpenPartialHomeomorph.univBall (e x) r
  let g := b.trans e.symm
  have hg : g.source = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    have hz : z ∈ b.source := by simp only [OpenPartialHomeomorph.univBall_source, mem_univ, b]
    refine ⟨hz, hs ?_⟩
    rw [← OpenPartialHomeomorph.univBall_target _ hr]
    exact b.map_source hz
  refine ⟨g, g.isOpenEmbedding hg, ?_⟩
  change e.symm (b 0) = x
  rw [show b 0 = e x from OpenPartialHomeomorph.univBall_apply_zero _ _, e.left_inv he]

private theorem group_translation {X : Type*} [MetricSpace X] [CompactSpace X]
    [Nontrivial X] [PathConnectedSpace X]
    (h : AdmitsTopologicalGroupStructure X) {ε : ℝ} (hε : 0 < ε) :
    ∃ f : C(X, X), f.Homotopic (ContinuousMap.id X) ∧
      (∀ x, dist (f x) x < ε) ∧ ∀ y, f y ≠ y := by
  obtain ⟨G, hG⟩ := h.out
  have hc : Continuous (fun p : X × X ↦ p.1 * p.2) := continuous_fst.mul continuous_snd
  obtain ⟨δ, hδ, hs⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous hc) ε hε
  have hex : ∃ a ∈ ball (1 : X) δ, a ≠ 1 := by
    by_contra! hn
    have he : ball (1 : X) δ = {1} :=
      eq_singleton_iff_unique_mem.mpr ⟨mem_ball_self hδ, hn⟩
    have ho : IsOpen ({1} : Set X) := he ▸ isOpen_ball
    have hu := IsClopen.eq_univ ⟨isClosed_singleton, ho⟩ (singleton_nonempty (1 : X))
    obtain ⟨b, hb⟩ := exists_ne (1 : X)
    exact hb (hu.ge (mem_univ b))
  obtain ⟨a, ha', ha⟩ := hex
  let p := PathConnectedSpace.somePath a 1
  refine ⟨⟨fun x ↦ a * x, continuous_const.mul continuous_id⟩, ⟨{
    toFun := fun v ↦ p v.1 * v.2
    continuous_toFun := (p.continuous.comp continuous_fst).mul continuous_snd
    map_zero_left := fun x ↦ congrArg (· * x) p.source
    map_one_left := fun x ↦ (congrArg (· * x) p.target).trans (one_mul x)
  }⟩, ?_, fun y hy ↦ ?_⟩
  · intro x
    have hd : dist (a, x) (1, x) < δ := by
      rw [Prod.dist_eq]
      exact max_lt ha' (by rwa [dist_self])
    change dist (a * x) x < ε
    simpa only [one_mul] using hs hd
  exact ha (mul_right_cancel (show a * y = 1 * y from hy.trans (one_mul y).symm))

/-- A compact connected metrizable manifold with a CW structure and
Euler characteristic zero admits arbitrarily small fixed-point-free maps
homotopic to the identity. -/
theorem small_motion {X : Type*} [MetricSpace X] [CWComplexSpace X] [CompactSpace X]
    [ConnectedSpace X] (h : LocalModels.Manifold false X) (hχ : EulerCharacteristicZeroSpace X)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ f : C(X, X), f.Homotopic (ContinuousMap.id X) ∧
      (∀ x, dist (f x) x < ε) ∧ ∀ y, f y ≠ y := by
  have hs : ¬ Subsingleton X := by
    intro _
    have : ContractibleSpace X := nonempty_subsingleton_contractible
    have : RationallyAcyclicSpace X := contractible_rationallyAcyclic
    exact rationallyAcyclic_not_eulerCharacteristicZero hχ
  have : SecondCountableTopology X := h.2.2
  obtain ⟨m, hm, hc⟩ := h.1.exists_positive_dimension hs
  match m with
  | 0 => omega
  | 1 =>
    have hch : LocalModels.Charts X ℝ :=
      ⟨fun x ↦ (hc x).change (_root_.Homeomorph.funUnique (Fin 1) ℝ)⟩
    obtain ⟨e⟩ := Characterisations.compact_connected_oneManifold hch (not_isEmpty_of_nonempty X)
    have := not_subsingleton_iff_nontrivial.mp hs
    have : PathConnectedSpace X := cw_connected_nonempty_pathConnected
    exact group_translation ((Homeomorph.admitsTopologicalGroupStructure_iff e).mpr
      ⟨⟨inferInstance, inferInstance⟩⟩) hε
  | n + 2 =>
    exact manifold_motion X (n + 1) (by omega) hχ (fun z ↦ centered_chart (hc z)) ε hε

/-- Vanishing Euler characteristic characterizes when the identity on a
connected closed manifold with a CW structure is homotopic to a map without
fixed points. -/
theorem motion_iff_eulerCharacteristicZero [CWComplexSpace X] [CompactSpace X]
    [ConnectedSpace X] (h : LocalModels.Manifold false X) :
    (∃ f : C(X, X), f.Homotopic (ContinuousMap.id X) ∧ ∀ y, f y ≠ y) ↔
      EulerCharacteristicZeroSpace X := by
  constructor
  · rintro ⟨f, hi, hf⟩
    exact eulerCharacteristicZero_of_motion f hi hf
  intro hχ
  have : MetrizableSpace X := cw_compact_metrizable
  let : MetricSpace X := metrizableSpaceMetric X
  obtain ⟨f, hi, -, hf⟩ := small_motion h hχ zero_lt_one
  exact ⟨f, hi, hf⟩

/-- The identity on a compact connected homogeneous CW-complex with
vanishing Euler characteristic deforms to a fixed-point-free map. -/
theorem exists_fixedPointFree_homotopic_id [CWComplexSpace X] [ConnectedSpace X]
    [CompactSpace X] [HomogeneousSpace X] (hχ : EulerCharacteristicZeroSpace X) :
    ∃ f : C(X, X), f.Homotopic (ContinuousMap.id X) ∧ ∀ y, f y ≠ y :=
  (motion_iff_eulerCharacteristicZero cw_compact_homogeneous_manifold).mpr hχ

assert_standard_axioms small_motion
assert_standard_axioms motion_iff_eulerCharacteristicZero
assert_standard_axioms exists_fixedPointFree_homotopic_id

end TopologyByExample.FixedPointIndex
