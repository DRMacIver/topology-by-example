/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UrysohnSphere.Basic
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Tactic.Linarith

/-!
# Automatic continuity of actions on compact metric spaces

The inverse maps of an action lie in a separable metric space of continuous maps. Approximating
them uniformly shows that a displacement bound gives a countably left syndetic set. Steinhaus
then gives uniform control on a neighbourhood of the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open TopologicalSpace
open scoped Pointwise

namespace TopologyByExample.Urysohn

variable {G X : Type} [Group G] [MetricSpace X] (a : G → X → X)
    (he : ∀ x, a 1 x = x) (hm : ∀ g h x, a (g * h) x = a g (a h x))

/-- Elements whose action moves every point by at most `r`. -/
def movers (r : ℝ) : Set G := {g | ∀ x, dist (a g x) x ≤ r}

include he hm in
/-- A displacement bound gives a symmetric subset of the group. -/
theorem inv_mem_movers {g : G} {r : ℝ} (hg : g ∈ movers a r) : g⁻¹ ∈ movers a r := by
  intro x
  have h := hg (a g⁻¹ x)
  rwa [← hm, mul_inv_cancel, he, dist_comm] at h

include he hm in
/-- Countably many left translates of the displacement set cover the acting group. -/
theorem syndetic_movers [CompactSpace X] (hc : ∀ g, Continuous (a g)) {r : ℝ} (hr : 0 < r) :
    ∃ f : ℕ → G, ∀ g, ∃ i, (f i)⁻¹ * g ∈ movers a r := by
  let b (g : G) : C(X, X) := ⟨a g⁻¹, hc _⟩
  obtain ⟨d, hd⟩ := exists_dense_seq (Set.range b)
  choose f hf using fun n ↦ (d n).property
  refine ⟨f, fun g ↦ ?_⟩
  obtain ⟨i, hi⟩ := Metric.denseRange_iff.mp hd ⟨b g, Set.mem_range_self g⟩ r hr
  change dist (b g) (d i).val < r at hi
  rw [← hf i, dist_comm] at hi
  refine ⟨i, fun x ↦ ?_⟩
  have h := ((ContinuousMap.dist_lt_iff hr).mp hi (a g x)).le
  change dist (a (f i)⁻¹ (a g x)) (a g⁻¹ (a g x)) ≤ r at h
  rw [← hm g⁻¹, inv_mul_cancel, he] at h
  rwa [hm]

include he hm in
/-- Products of `n` small moves have displacement at most `n` times the bound. -/
theorem displacement_pow {r : ℝ} (n : ℕ) {g : G} (hg : g ∈ movers a r ^ n) (x : X) :
    dist (a g x) x ≤ (n : ℝ) * r := by
  induction n generalizing g x with
  | zero =>
    rw [pow_zero, Set.mem_one] at hg
    rw [hg, he, dist_self, Nat.cast_zero, zero_mul]
  | succ n ih =>
    rw [pow_succ, Set.mem_mul] at hg
    obtain ⟨k, hk, l, hl, rfl⟩ := hg
    rw [hm, Nat.cast_succ, add_mul, one_mul]
    exact (dist_triangle _ (a l x) _).trans (add_le_add (ih hk _) (hl x))

/-- For a group of isometries with the Steinhaus property, separate continuity in the
compact metric variable suffices for uniform control at the identity. -/
theorem Steinhaus.smallAction {U : Type} [MetricSpace U] [CompactSpace X] (h : Steinhaus U)
    (a : (U ≃ᵢ U) → X → X) (hc : ∀ g, Continuous (a g)) (he : ∀ x, a 1 x = x)
    (hm : ∀ g k x, a (g * k) x = a g (a k x)) : SmallAction a := by
  obtain ⟨n, hn⟩ := h
  intro ε hε
  let r := ε / ((n : ℝ) + 1)
  have hn' : 0 < (n : ℝ) + 1 := by positivity
  have hr : 0 < r := div_pos hε hn'
  have hnr : (n : ℝ) * r < ε := by
    have heq : ((n : ℝ) + 1) * r = ε := mul_div_cancel₀ ε hn'.ne'
    linarith only [hr, heq]
  obtain ⟨F, δ, hδ, hF⟩ := hn (movers a r) (fun x ↦ by rw [he, dist_self]; exact hr.le)
    (fun _ hg ↦ inv_mem_movers a he hm hg) (syndetic_movers a he hm hc hr)
  exact ⟨F, δ, hδ, fun g hg x ↦ (displacement_pow a he hm n (hF g hg) x).trans_lt hnr⟩

end TopologyByExample.Urysohn
