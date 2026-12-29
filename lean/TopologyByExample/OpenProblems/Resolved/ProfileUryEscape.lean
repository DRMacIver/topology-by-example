/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileUryCopies
import Mathlib.Tactic

/-!
# Escape from finite sets

A strictly coarser Hausdorff group topology admits arbitrarily small
elements moving a given point a uniform distance away from any finite
set. Otherwise completeness gives a pointwise limit for every ultrafilter
converging to the identity. Inversion forces this limit to be surjective.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.UrysohnIsometries

@[expose] public noncomputable section

open RecentProgress3Part1

variable {U G : Type} [MetricSpace U] [Group G]


namespace Model

variable (M : Model U G)

variable [t : TopologicalSpace G] [IsTopologicalGroup G]

/-- Escape at scale ε from every finite set. -/
def Escape (x : U) (ε : ℝ) : Prop :=
  ∀ V ∈ 𝓝 (1 : G), ∀ D : Set U, D.Finite →
    ∃ g ∈ V, ∀ y ∈ D, ε ≤ dist (M.act g x) y

omit [IsTopologicalGroup G] in
private theorem limits (h : ∀ x ε, 0 < ε → ¬ M.Escape x ε)
    (l : Ultrafilter G) (u : G → G) (hu : Tendsto u l (𝓝 1)) :
    ∃ f : U → U, ∀ x, Tendsto (fun g ↦ M.act (u g) x) l (𝓝 (f x)) := by
  have := M.univ.1
  refine Classical.axiomOfChoice (r := fun x y ↦
    Tendsto (fun g ↦ M.act (u g) x) l (𝓝 y)) ?_
  intro x
  apply CompleteSpace.complete
  apply Metric.cauchy_iff.mpr
  refine ⟨inferInstance, fun ε he ↦ ?_⟩
  have h' := h x (ε / 2) (by positivity)
  unfold Escape at h'
  push Not at h'
  obtain ⟨V, hv, D, hd, h⟩ := h'
  have hl : ⋃ i ∈ D, {g | dist (M.act (u g) x) i < ε / 2} ∈ l := by
    apply mem_of_superset (hu.eventually hv)
    intro g hg
    obtain ⟨i, hi, hgi⟩ := h (u g) hg
    exact mem_biUnion hi hgi
  obtain ⟨i, _, hi⟩ := (Ultrafilter.finite_biUnion_mem_iff hd).mp hl
  refine ⟨Metric.ball i (ε / 2), hi, fun y hy z hz ↦ ?_⟩
  rw [Metric.mem_ball, dist_comm] at hz
  rw [Metric.mem_ball] at hy
  linarith [dist_triangle y i z]

omit t [IsTopologicalGroup G] in
private theorem inverse_limits {l : Ultrafilter G} {f b : U → U}
    (hf : ∀ x, Tendsto (fun g ↦ M.act g x) l (𝓝 (f x)))
    (hb : ∀ x, Tendsto (fun g ↦ M.act g⁻¹ x) l (𝓝 (b x))) :
    ∀ x y, dist (f x) y = dist x (b y) := by
  intro x y
  apply tendsto_nhds_unique ((hf x).dist tendsto_const_nhds)
  refine ((tendsto_const_nhds (x := x)).dist (hb y)).congr (fun g ↦ ?_)
  rw [← (M.iso g).dist_eq x (M.act g⁻¹ y), M.inv']

theorem pointwise [T2Space G] (hle : TopologicalSpace.induced M.act inferInstance ≤ t)
    (h : ∀ x ε, 0 < ε → ¬ M.Escape x ε) : Tendsto M.act (𝓝 1) (𝓝 (M.act 1)) := by
  refine (tendsto_iff_ultrafilter _ _ _).mpr fun l hl ↦ ?_
  have ht : Tendsto id l (𝓝 (1 : G)) := tendsto_id.mono_left hl
  obtain ⟨f, hf⟩ := M.limits h l id ht
  obtain ⟨b, hb⟩ := M.limits h l Inv.inv (by simpa using ht.inv)
  have hh : Isometry f := by
    apply Isometry.of_dist_eq
    intro x y
    apply tendsto_nhds_unique ((hf x).dist (hf y))
    simp_rw [(M.iso _).dist_eq]
    exact tendsto_const_nhds
  have hs : Surjective f := by
    intro y
    exact ⟨b y, dist_eq_zero.mp ((M.inverse_limits hf hb (b y) y).trans (dist_self _))⟩
  obtain ⟨g, rfl⟩ := M.full f ⟨hh.injective, hs⟩ hh
  have hc : Tendsto M.act l (𝓝 (M.act g)) := tendsto_pi_nhds.mpr hf
  have hg : (l : Filter G) ≤ 𝓝 g := by
    refine le_trans ?_ (nhds_mono hle)
    rwa [nhds_induced, ← tendsto_iff_comap]
  exact (tendsto_nhds_unique (tendsto_id.mono_left hg) ht) ▸ hc

omit [IsTopologicalGroup G] in
theorem small (hle : TopologicalSpace.induced M.act inferInstance ≤ t)
    {V : Set G} (hv : V ∈ 𝓝 1) :
    ∃ D : Set U, D.Finite ∧ ∀ g, (∀ x ∈ D, M.act g x = x) → g ∈ V := by
  have h := nhds_mono (a := (1 : G)) hle hv
  rw [nhds_induced, mem_comap] at h
  obtain ⟨T, ht, hs⟩ := h
  rw [nhds_pi, Filter.mem_pi'] at ht
  obtain ⟨F, W, hw, he⟩ := ht
  refine ⟨F, F.finite_toSet, fun g hg ↦ hs (he ?_)⟩
  intro i hi
  rw [hg i hi]
  simpa only [M.one] using mem_of_mem_nhds (hw i)

theorem escape_all {p : U} {ε : ℝ} (h : M.Escape p ε) (x : U) : M.Escape x ε := by
  intro V hv D hd
  obtain ⟨g, hg⟩ := M.transitive p x
  have hc : Continuous fun k : G ↦ g * k * g⁻¹ := by fun_prop
  have h' : (fun k ↦ g * k * g⁻¹) ⁻¹' V ∈ 𝓝 (1 : G) :=
    hc.continuousAt.preimage_mem_nhds (by simpa using hv)
  obtain ⟨k, hk, he⟩ := h _ h' _ (hd.image (M.act g⁻¹))
  refine ⟨_, hk, fun y hy ↦ ?_⟩
  change ε ≤ dist (M.act (g * k * g⁻¹) x) y
  rw [M.mul, M.mul, ← hg, M.inv, ← (M.iso g⁻¹).dist_eq, M.inv]
  exact he _ (mem_image_of_mem _ hy)

end Model

/-- Shrink a neighbourhood for a binary operation preserving the identity. -/
theorem narrow [TopologicalSpace G] {W : Set G} (hw : W ∈ 𝓝 1)
    (f : G × G → G) (hf : Continuous f) (he : f (1, 1) = 1) :
    ∃ V ∈ 𝓝 (1 : G), V ⊆ W ∧ ∀ a ∈ V, ∀ b ∈ V, f (a, b) ∈ W := by
  have h : f ⁻¹' W ∈ 𝓝 ((1, 1) : G × G) := hf.continuousAt.preimage_mem_nhds (he.symm ▸ hw)
  rw [nhds_prod_eq] at h
  obtain ⟨V, hv, hvw⟩ := mem_prod_self_iff.mp h
  exact ⟨V ∩ W, inter_mem hv hw, inter_subset_right, fun _ ha _ hb ↦ hvw ⟨ha.1, hb.1⟩⟩

end

end TopologyByExample.OpenProblems.Resolved.UrysohnIsometries
