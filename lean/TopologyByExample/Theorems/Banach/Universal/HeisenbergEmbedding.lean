/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Universal.CentralDisplacement
public import TopologyByExample.Theorems.Banach.Asplund.StrongEmbedding

/-!
# A Heisenberg obstruction to faithful representations

If the central unit of the Heisenberg group moves some point under a
continuous isometric action, the restriction to the vector subgroup
is a strong operator embedding. Thus failure of representability for
a normed additive group obstructs even faithful representations of
the associated Heisenberg group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Topology Multiplicative

namespace TopologyByExample.Banach.Heisenberg

variable {E V : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup V]
    {π : Heisenberg E → V → V}

/-- A vector moved by the central unit detects every sufficiently large displacement
in the vector subgroup. -/
theorem exists_single_test (h₁ : ∀ x, π 1 x = x)
    (hm : ∀ a b x, π (a * b) x = π a (π b x))
    (hi : ∀ a, Isometry (π a)) (hc : ∀ x, Continuous fun g ↦ π g x)
    {v : V} (hv : π (central 1) v ≠ v) {ε : ℝ} (hε : 0 < ε) :
    ∃ η > 0, ∀ x : E, ‖π (left (ofAdd x)) v - v‖ < η → ‖x‖ < ε := by
  let L (a : Heisenberg E) := dist (π a v) v
  have hl : Continuous L := (hc v).dist continuous_const
  have hz : L 1 = 0 := by simp [L, h₁]
  have hs (a b : Heisenberg E) : L (a * b) ≤ L a + L b := by
    unfold L
    rw [hm, add_comm, ← (hi a).dist_eq (π b v) v]
    exact dist_triangle _ _ _
  have hinv (a : Heisenberg E) : L a⁻¹ = L a := by
    unfold L
    rw [← (hi a).dist_eq, ← hm, mul_inv_cancel, h₁, dist_comm]
  obtain ⟨η, hη, he⟩ := norm_control hl hz hs hinv (dist_pos.mpr hv) hε
  exact ⟨η, hη, fun x hx ↦ he _ (by unfold L; rwa [dist_eq_norm])⟩

/-- A nontrivially acting central unit forces a topological embedding on
the vector subgroup. -/
theorem isEmbedding_left (h₁ : ∀ x, π 1 x = x)
    (hm : ∀ a b x, π (a * b) x = π a (π b x))
    (hi : ∀ a, Isometry (π a)) (hc : ∀ x, Continuous fun g ↦ π g x)
    {v : V} (hv : π (central 1) v ≠ v) :
    IsEmbedding (π ∘ left) := by
  classical
  have h : ∀ ε > 0, ∃ η > 0, ∀ g : Multiplicative E, ‖π (left g) v - v‖ < η →
      ‖g.toAdd‖ < ε := fun _ hε ↦ exists_single_test h₁ hm hi hc hv hε
  apply (isEmbedding_iff_finite_tests (π := π ∘ left) (by simpa using h₁)
    (fun a b x ↦ by simp only [Function.comp_apply, map_mul, hm])
    (fun a ↦ hi _) (fun x ↦ (hc x).comp continuous_left)).mpr
  constructor
  · intro a b he
    by_contra hne
    have hz : (a⁻¹ * b).toAdd ≠ 0 := by
      change -a.toAdd + b.toAdd ≠ 0
      exact fun hh ↦ hne (toAdd.injective (neg_add_eq_zero.mp hh))
    obtain ⟨η, hη, he'⟩ := h _ (norm_pos_iff.mpr hz)
    apply lt_irrefl _ (he' (a⁻¹ * b) ?_)
    change π (left a) = π (left b) at he
    rw [map_mul, hm, ← he, ← hm, ← map_mul, inv_mul_cancel, map_one, h₁,
      sub_self, norm_zero]
    exact hη
  · intro U ho hu
    obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp
      (show ofAdd ⁻¹' U ∈ 𝓝 (0 : E) from (ho.preimage continuous_id).mem_nhds hu)
    obtain ⟨η, hη, he⟩ := h ε hε
    exact ⟨{v}, η, hη, fun g hg ↦ hsub (mem_ball_zero_iff.mpr
      (he g (hg v (Finset.mem_singleton_self v))))⟩

end TopologyByExample.Banach.Heisenberg
