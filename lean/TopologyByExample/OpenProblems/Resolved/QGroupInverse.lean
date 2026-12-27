/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

/-!
# Inverses in the intersection of shrinking neighborhoods

Suppose H is a closed, countably compact submonoid of a paratopological
group. Assume in addition that H is the intersection of the sets V H
as V ranges over neighborhoods of the identity. This last property
holds for an intersection of identity neighborhoods whose successive
squares shrink into their predecessors.

For h in H, take y clustering the positive powers of h. All the backward
iterates rₙ = y h⁻ⁿ belong to H. If z clusters these iterates, each rₘ
belongs to zH, since rₘ belongs to rₙ H whenever n ≥ m. Consequently
each z⁻¹rₘ belongs to Hh. The latter set is closed and 1 clusters these
points, so h⁻¹ is in H.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Filter Set Topology

namespace TopologyByExample.OpenProblems.Resolved.QGroup

variable {G : Type} [TopologicalSpace G]

/-- A continuous map sends a cluster point into any closed set that
eventually contains the images. -/
public theorem closed_limit {s : ℕ → G} {z : G} (hz : MapClusterPt z atTop s)
    {f : G → G} (hf : Continuous f) {H : Set G} (hc : IsClosed H)
    (h : ∀ᶠ n in atTop, f (s n) ∈ H) : f z ∈ H := by
  by_contra hbad
  have hit : ∀ᶠ x in 𝓝 z, f x ∉ H :=
    hf.continuousAt.preimage_mem_nhds (hc.isOpen_compl.mem_nhds hbad)
  exact (hz.frequently hit) (by simpa only [not_not] using h)

variable [Group G] [ContinuousMul G]

/-- The extra separation condition on H lets us recover inverses
without assuming continuity of inversion on the ambient group. -/
public theorem inverse {H : Set G} (one : (1 : G) ∈ H)
    (mul : ∀ x ∈ H, ∀ y ∈ H, x * y ∈ H) (hc : IsClosed H)
    (cluster : ∀ s : ℕ → G, (∀ n, s n ∈ H) → ∃ z, MapClusterPt z atTop s)
    (hsep : ∀ b, (∀ V ∈ 𝓝 (1 : G), ∃ v ∈ V, ∃ a ∈ H, v * a = b) → b ∈ H)
    (h : G) (hh : h ∈ H) : h⁻¹ ∈ H := by
  have pow (n : ℕ) : h ^ n ∈ H := by
    induction n with
    | zero => simpa using one
    | succ n ih => rw [pow_succ]; exact mul _ ih _ hh
  obtain ⟨y, hy⟩ := cluster (fun n ↦ h ^ n) pow
  let r (n : ℕ) := y * (h ^ n)⁻¹
  have shift (m n : ℕ) (h₀ : m ≤ n) : h ^ n * (h ^ m)⁻¹ = h ^ (n - m) := by
    rw [← mul_inv_cancel_right (h ^ (n - m)) (h ^ m), ← pow_add, Nat.sub_add_cancel h₀]
  have hr (m : ℕ) : r m ∈ H := by
    refine closed_limit (f := fun x ↦ x * (h ^ m)⁻¹) hy
      (continuous_id.mul continuous_const) hc ?_
    filter_upwards [eventually_ge_atTop m] with n hn
    rw [shift m n hn]
    exact pow _
  obtain ⟨z, hz⟩ := cluster r hr
  have back (m n : ℕ) (h₀ : m ≤ n) : r n * h ^ (n - m) = r m := by
    unfold r
    rw [← shift m n h₀, ← mul_assoc, inv_mul_cancel_right]
  have rel (m : ℕ) : z⁻¹ * r m ∈ H := by
    apply hsep
    intro V hV
    have ev : ∀ᶠ x in 𝓝 z, z⁻¹ * x ∈ V :=
      (continuous_const.mul continuous_id : Continuous (fun x ↦ z⁻¹ * x)).continuousAt
        |>.preimage_mem_nhds (by simpa only [Pi.mul_apply, inv_mul_cancel] using hV)
    obtain ⟨n, hn, hmn⟩ := ((hz.frequently ev).and_eventually (eventually_ge_atTop m)).exists
    exact ⟨_, hn, _, pow (n - m), by rw [mul_assoc, back _ _ hmn]⟩
  have e : z⁻¹ * z * h⁻¹ ∈ H := by
    refine closed_limit (f := fun x ↦ z⁻¹ * x * h⁻¹) hz
      ((continuous_const.mul continuous_id).mul continuous_const) hc ?_
    filter_upwards with n
    have hnext : r (n + 1) * h = r n := by simpa using back n (n + 1) (by omega)
    change z⁻¹ * r n * h⁻¹ ∈ H
    rw [← hnext, ← mul_assoc, mul_inv_cancel_right]
    exact rel _
  simpa using e

end TopologyByExample.OpenProblems.Resolved.QGroup
