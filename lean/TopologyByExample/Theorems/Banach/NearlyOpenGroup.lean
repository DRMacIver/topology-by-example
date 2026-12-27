/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.MatchImages
public import Mathlib.Topology.Algebra.OpenSubgroup
public import Mathlib.Topology.MetricSpace.Polish

/-!
# Open mapping from local density for completely metrizable groups

Continuity and near openness suffice. Match the image of the
homomorphism with a translate of itself, and take quotients of the
matched points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter

namespace TopologyByExample.Banach

universe u v w z

open TopologicalSpace

variable {H : Type u} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
  {G : Type v} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

omit [Group H] [IsTopologicalGroup H] in
theorem IsNearlyOpen.mul_left {f : H → G} (hf : IsNearlyOpen f) (g : G) :
    IsNearlyOpen fun x ↦ g * f x := by
  intro x U hu
  apply mem_of_superset ((isOpenMap_mul_left g).image_mem_nhds (hf x U hu))
  simpa only [image_image] using
    (image_closure_subset_closure_image (s := f '' U) (continuous_const_mul g))

theorem nearlyOpen_of_nhds_one (f : H →* G)
    (h : ∀ U ∈ 𝓝 (1 : H), closure (f '' U) ∈ 𝓝 (1 : G)) : IsNearlyOpen f := by
  intro x U hu
  have hv : (x * ·) ⁻¹' U ∈ 𝓝 (1 : H) := by
    rw [← mem_map, map_mul_left_nhds_one]
    exact hu
  have he := (isOpenMap_mul_left (f x)).image_mem_nhds (h _ hv)
  rw [mul_one] at he
  apply mem_of_superset he
  apply (image_closure_subset_closure_image (continuous_const_mul _)).trans
  apply closure_mono
  rintro _ ⟨_, ⟨y, hy, rfl⟩, rfl⟩
  exact ⟨x * y, hy, map_mul f x y⟩

/-- A continuous nearly open homomorphism from a completely metrizable
group into a Hausdorff group is open. -/
theorem isOpenMap_of_nearlyOpen [IsCompletelyMetrizableSpace H] [T2Space G]
    (f : H →* G) (cf : Continuous f) (hf : IsNearlyOpen f) : IsOpenMap f := by
  let := upgradeIsCompletelyMetrizable H
  refine IsTopologicalGroup.isOpenMap_iff_nhds_one.mpr fun U hu ↦ ?_
  have hd : Continuous (fun p : H × H ↦ p.2 / p.1) := continuous_snd.div' continuous_fst
  have hn : (fun p : H × H ↦ p.2 / p.1) ⁻¹' (f ⁻¹' U) ∈ 𝓝 (1, 1) :=
    hd.continuousAt.preimage_mem_nhds (by simpa using (mem_map.mp hu))
  obtain ⟨ε, he, hs⟩ := Metric.mem_nhds_iff.mp hn
  have hp : 0 < ε / 4 := by positivity
  have hv := hf 1 _ (Metric.ball_mem_nhds 1 hp)
  rw [map_one] at hv
  refine mem_of_superset hv fun g hg ↦ ?_
  obtain ⟨a, b, hab, ha, hb⟩ := (hf.mul_left g).matching hf
    (continuous_const.mul cf) cf (x := 1) hp (by simpa using hg)
  have hba : (a, b) ∈ Metric.ball ((1 : H), 1) ε :=
    Metric.mem_ball'.mpr (max_lt (by linarith : dist 1 a < ε) (by linarith : dist 1 b < ε))
  have h : f (b / a) ∈ U := hs hba
  rwa [map_div, ← hab, mul_div_cancel_right] at h

omit [IsTopologicalGroup H] in
/-- An open homomorphism with dense image is onto. -/
theorem surjective_of_dense_open (f : H →* G) (ho : IsOpenMap f) (hd : DenseRange f) :
    Surjective f := by
  have h : IsOpen (f.range : Set G) := by simpa using ho univ isOpen_univ
  exact fun g ↦ (f.range.isClosed_of_isOpen h).closure_subset (hd g)

end TopologyByExample.Banach
