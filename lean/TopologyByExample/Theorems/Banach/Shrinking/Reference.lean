/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.Steps
public import TopologyByExample.Theorems.Banach.Shrinking.Rays

/-!
# Controlling a radial change between two reference heights

At a fixed point only finitely many of the reference heights are
distinct. This remains true on a neighbourhood with a common finite
bound, allowing simultaneous continuity estimates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.Banach.Shrinking

variable {X E : Type*} [NormedAddCommGroup X] [NormedAddCommGroup E]
  [NormedSpace ℝ E] {α : X → ℝ}

theorem dist_ray (w : Tip X E) (s t : I) :
    dist (ray w s) (ray w t) = |(s : ℝ) - t| := by
  rw [Prod.dist_eq, show (ray w s).1 = (ray w t).1 from rfl, dist_self,
    max_eq_right dist_nonneg, Subtype.dist_eq]
  change dist ((s : ℝ) • w.2.val) ((t : ℝ) • w.2.val) = _
  rw [dist_eq_norm, ← sub_smul, norm_smul, mem_sphere_zero_iff_norm.mp w.2.property,
    mul_one, Real.norm_eq_abs]

namespace Steps

variable (d : Steps (Tip X E)) (ha : ∀ x, 0 < α x ∧ α x ≤ 1)

/-- A radius lying between the reference values for n and n+2. -/
def Between (α : X → ℝ) (p : Tip X E × I) (n : ℕ) (s : I) : Prop :=
  ∃ v, d.cap p.1 n ≤ v ∧ v ≤ d.cap p.1 (n + 2) ∧
    (s : ℝ) = α p.1.1 * p.2 + (1 - α p.1.1) * v

/-- Image of the point using the lower endpoint as the ramp value. -/
def reference (ha : ∀ x, 0 < α x ∧ α x ≤ 1) (p : Tip X E × I) (n : ℕ) : I :=
  ⟨α p.1.1 * p.2 + (1 - α p.1.1) * d.cap p.1 n, by
    have h := (ha p.1.1).1.le
    have h' := sub_nonneg.mpr (ha p.1.1).2
    exact ⟨add_nonneg (mul_nonneg h p.2.property.1) (mul_nonneg h' (d.cap_mem _ _).1),
      by linarith [mul_le_of_le_one_right h p.2.property.2,
        mul_le_of_le_one_right h' (d.cap_mem p.1 n).2]⟩⟩

omit [NormedSpace ℝ E] in
theorem continuous_reference (hc : Continuous α) (n : ℕ) :
    Continuous fun p ↦ d.reference ha p n := by
  have h := d.continuous_cap n
  unfold reference
  fun_prop

theorem dist_reference {p : Tip X E × I} {n : ℕ} {s : I} (h : d.Between α p n s) :
    dist (ray p.1 (d.reference ha p n)) (ray p.1 s) ≤ 2 * d.β p.1 := by
  obtain ⟨v, hl, hu, he⟩ := h
  rw [dist_ray, he]
  change |α p.1.1 * p.2 + (1 - α p.1.1) * d.cap p.1 n - _| ≤ _
  have h₁ := mul_le_mul_of_nonneg_left hl (sub_nonneg.mpr (ha p.1.1).2)
  have h₂ := mul_nonneg (ha p.1.1).1.le (sub_nonneg.mpr hl)
  rw [abs_of_nonpos (by linarith)]
  linarith [d.cap_add_two_le p.1 n]

theorem eventually_reference (hc : Continuous α) (p : Tip X E × I) :
    ∀ᶠ q in 𝓝 p, ∀ n, dist (ray p.1 (d.reference ha p n))
      (ray q.1 (d.reference ha q n)) < d.β p.1 := by
  obtain ⟨N, hn⟩ := d.exists_saturation p.1
  let R (n) (q : Tip X E × I) := ray q.1 (d.reference ha q n)
  have hr (n) : Continuous (R n) :=
    continuous_ray.comp (continuous_fst.prodMk (d.continuous_reference ha hc n))
  have he (q : Tip X E × I) (hq : ∀ i ≥ N, d.cap q.1 i = 1) (n) (h : N ≤ n) :
      R n q = R N q := by
    apply congrArg (ray q.1)
    exact Subtype.ext (by simp only [reference, hq n h, hq N le_rfl])
  have hm : ∀ᶠ q in 𝓝 p, ∀ n ∈ Finset.range (N + 1), dist (R n p) (R n q) < d.β p.1 :=
    (eventually_all_finset _).mpr fun n _ ↦
      (isOpen_lt (continuous_const.dist (hr n)) continuous_const).mem_nhds
        (by simpa using d.pos p.1)
  filter_upwards [hm, continuous_fst.continuousAt.eventually hn] with q hq hh
  intro n
  change dist (R n p) (R n q) < _
  rcases le_total n N with h | h
  · exact hq n (Finset.mem_range.mpr (Nat.lt_succ_of_le h))
  rw [he p hn.self_of_nhds n h, he q hh n h]
  exact hq N (Finset.mem_range.mpr (Nat.lt_succ_self _))

end Steps

end TopologyByExample.Banach.Shrinking
