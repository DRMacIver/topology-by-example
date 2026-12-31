/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointTame
import TopologyByExample.Theorems.FixedPointBoxCompression
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.UniformSpace.HeineCantor

/-!
# Moving a prescribed meagre set by a small isotopy

An isotopy whose endpoint fixed set admits disjoint chart boxes of every
mesh can be conjugated by arbitrarily small changes to put that fixed set
in a prescribed dense open set. Baire's theorem imposes countably many
such conditions simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {X : Type} [MetricSpace X] [CompactSpace X]

private theorem close_conjugate {f : I × X → X} (hf : Continuous f) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ ψ : X ≃ₜ X, (∀ x, dist (ψ x) x < δ) →
      ∀ t x, dist (ψ (f (t, ψ.symm x))) (f (t, x)) < ε := by
  obtain ⟨a, ha, hs⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous hf) _ (half_pos hε)
  refine ⟨min a (ε / 2), lt_min ha (half_pos hε), fun ψ hψ t x ↦ ?_⟩
  have h : dist (t, ψ.symm x) (t, x) < a := by
    rw [Prod.dist_eq, dist_self, dist_comm (ψ.symm x)]
    exact max_lt ha (by simpa only [ψ.apply_symm_apply] using (lt_min_iff.mp
      (hψ (ψ.symm x))).1)
  exact (dist_triangle _ _ _).trans_lt
    ((add_lt_add (lt_min_iff.mp (hψ _)).2 (hs h)).trans_eq (add_halves ε))

/-- A sufficiently small change of coordinates preserves membership in any
open neighbourhood of an isotopy. -/
theorem Isotopy.conjugate_mem {A : Set (Isotopy X)} (hA : IsOpen A)
    {F : Isotopy X} (hF : F ∈ A) :
    ∃ δ > 0, ∀ ψ : X ≃ₜ X, (∀ x, dist (ψ x) x < δ) → F.conjugate ψ ∈ A := by
  obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.mp hA F hF
  obtain ⟨a, ha, h₁⟩ := close_conjugate F.continuous hε
  obtain ⟨b, hb, h₂⟩ := close_conjugate F.continuous_symm hε
  exact ⟨min a b, lt_min ha hb, fun ψ hψ ↦ hsub (mem_ball.mpr ((dist_lt_iff hε).mpr
    ⟨h₁ ψ (fun x ↦ (lt_min_iff.mp (hψ x)).1), h₂ ψ (fun x ↦ (lt_min_iff.mp (hψ x)).2)⟩))⟩

variable {m : ℕ} [NeZero m]
local notation "V" => Fin m → ℝ

theorem dense_fixed_subset_of_dense_open
    (hc : ∀ x : X, ∃ e : (V) → X, IsOpenEmbedding e ∧ e 0 = x)
    {U : Set X} (hU : IsOpen U) (hd : Dense U) :
    Dense {F : Isotopy X | F.coincidences id ⊆ U} := by
  refine dense_iff_inter_open.mpr fun A hA hn ↦ ?_
  have ht : Dense {F : Isotopy X | HasSmallChartBoxes m (F.coincidences id)} :=
    dense_of_mem_residual (residual_small_chart_boxes hc continuous_id)
  obtain ⟨F, hF, hboxes⟩ := ht.inter_open_nonempty _ hA hn
  obtain ⟨δ, hδ, hnear⟩ := Isotopy.conjugate_mem hA hF
  obtain ⟨ψ, hψ, hm⟩ := (hboxes δ hδ).move_to_dense hδ
    (F.isCompact_coincidences continuous_id) hU hd
  refine ⟨F.conjugate ψ, hnear ψ hψ, fun x hx ↦ ?_⟩
  obtain ⟨y, rfl⟩ := ψ.surjective x
  change ψ (F.map 1 (ψ.symm (ψ y))) = ψ y at hx
  rw [ψ.symm_apply_apply] at hx
  exact hm (ψ.injective hx)

/-- Every residual set in a compact manifold of positive dimension contains
the fixed set of the endpoint of a generic isotopy. -/
theorem residual_fixed_subset (hc : ∀ x : X, ∃ e : (V) → X, IsOpenEmbedding e ∧ e 0 = x)
    {U : Set X} (hU : U ∈ residual X) :
    ∀ᶠ F in residual (Isotopy X), F.coincidences id ⊆ U := by
  obtain ⟨S, ho, hd, hcount, hs⟩ := mem_residual_iff.mp hU
  have h : ∀ᶠ F in residual (Isotopy X), ∀ W ∈ S, F.coincidences id ⊆ W :=
    (eventually_countable_ball hcount).mpr fun W hW ↦ residual_of_dense_open
      (Isotopy.isOpen_coincidences_subset continuous_id (ho W hW))
      (dense_fixed_subset_of_dense_open hc (ho W hW) (hd W hW))
  exact h.mono fun _ hF ↦ (subset_sInter hF).trans hs

/-- A prescribed meagre subset of a compact manifold of positive dimension
can be moved at the endpoint of an arbitrarily small isotopy. Its fixed set
still admits disjoint chart boxes of arbitrarily small mesh. -/
theorem small_isotopy_meagre (hc : ∀ x : X, ∃ e : (V) → X, IsOpenEmbedding e ∧ e 0 = x)
    {K : Set X} (hK : IsMeagre K) {ε : ℝ} (hε : 0 < ε) :
    ∃ F : Isotopy X, (∀ t x, dist (F.map t x) x < ε) ∧
      (∀ x ∈ K, F.map 1 x ≠ x) ∧ HasSmallChartBoxes m {x | F.map 1 x = x} := by
  have hd : Dense {F : Isotopy X | F.coincidences id ⊆ Kᶜ ∧
      HasSmallChartBoxes m (F.coincidences id)} :=
    dense_of_mem_residual ((residual_fixed_subset hc hK).and
      (residual_small_chart_boxes hc continuous_id))
  obtain ⟨F, hF, hm, hb⟩ := Metric.dense_iff.mp hd (.refl X) _ hε
  exact ⟨F, ((Isotopy.dist_lt_iff hε).mp (mem_ball.mp hF)).1,
    fun _ hx he ↦ hm he hx, hb⟩

assert_standard_axioms residual_fixed_subset
assert_standard_axioms small_isotopy_meagre

end TopologyByExample.FixedPointIndex
