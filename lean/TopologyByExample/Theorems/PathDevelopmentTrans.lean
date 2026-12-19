/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathDevelopmentCore
public import Mathlib.Topology.Path
import Mathlib.Tactic.TypeStar

/-!
# Development on concatenated paths

Over a continuous nondecreasing reparametrisation, chart increments
at the points of a subordinate partition agree. Applying this to the two
halves of a concatenation gives the product formula.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set
open scoped unitInterval

namespace TopologyByExample.FreeCharts

variable {X G ι : Type*} [TopologicalSpace X] [Group G] {U : ι → Set X}
  {k : ι → X → G} {a b c d : X}

private theorem endpoint {p : Path a b} {q : Path c d} {D F : I → G}
    (hd : Develops U k p D) (hf : Develops U k q F) (hz : D 0 = 1)
    (ho : ∀ i, IsOpen (U i)) (hp : ∀ t, ∃ i, p t ∈ U i)
    (r : I → I) (hr : Monotone r) (hc : Continuous r) (he : ∀ t, q (r t) = p t) :
    F (r 1) = D 1 * F (r 0) := by
  obtain ⟨t, ht, hm, ⟨m, hm'⟩, hs⟩ :=
    exists_monotone_Icc_subset_open_cover_unitInterval (c := fun i ↦ p ⁻¹' U i)
      (fun i ↦ (ho i).preimage p.continuous) (fun x _ ↦ mem_iUnion.mpr (hp x))
  have h (n : ℕ) : F (r (t n)) = D (t n) * F (r 0) := by
    induction n with
    | zero => rw [ht, hz, one_mul]
    | succ n ih =>
      obtain ⟨i, hi⟩ := hs n
      have hn := hm (Nat.le_succ n)
      have hu (s) (hs' : s ∈ Icc (r (t n)) (r (t (n + 1)))) : q s ∈ U i := by
        obtain ⟨x, hx, rfl⟩ := intermediate_value_Icc hn hc.continuousOn hs'
        rw [he]
        exact hi hx
      rw [hf i _ _ (hr hn) hu, he, he, ih, hd i _ _ hn (fun _ h ↦ hi h), ← mul_assoc]
  simpa only [hm' m le_rfl] using h m

private noncomputable def halfPath (u t : I) : I :=
  ⟨((u : ℝ) + t) / 2, unitInterval.div_mem (add_nonneg u.property.1 t.property.1)
    zero_le_two (by linarith [u.property.2, t.property.2])⟩

private theorem halfPath_mono (u : I) : Monotone (halfPath u) := by
  intro a b h
  exact Subtype.coe_le_coe.mp (div_le_div_of_nonneg_right
    (add_le_add_right (Subtype.coe_le_coe.mpr h) _) zero_le_two)

private theorem halfPath_continuous (u : I) : Continuous (halfPath u) := by
  unfold halfPath
  fun_prop

/-- Developing a concatenation yields the product of the two developments,
with the second path acting on the left. -/
theorem develops_trans (p : Path a b) (q : Path b c) {D E F : I → G}
    (hd : Develops U k p D) (he : Develops U k q E) (hf : Develops U k (p.trans q) F)
    (hz : D 0 = 1) (hz' : E 0 = 1) (hf0 : F 0 = 1)
    (ho : ∀ i, IsOpen (U i)) (hp : ∀ t, ∃ i, p t ∈ U i) (hq : ∀ t, ∃ i, q t ∈ U i) :
    F 1 = E 1 * D 1 := by
  have h₁ (t : I) : (p.trans q) (halfPath 0 t) = p t := by
    have h : (halfPath 0 t : ℝ) ≤ 1 / 2 := by
      change (0 + (t : ℝ)) / 2 ≤ 1 / 2
      linarith [t.property.2]
    have e : 2 * (halfPath 0 t : ℝ) = (t : ℝ) := by
      change 2 * ((0 + (t : ℝ)) / 2) = (t : ℝ)
      ring
    rw [← Path.extend_apply _ (halfPath 0 t).property, Path.extend_trans_of_le_half _ _ h, e,
      Path.extend_apply _ t.property]
  have h₂ (t : I) : (p.trans q) (halfPath 1 t) = q t := by
    have h : 1 / 2 ≤ (halfPath 1 t : ℝ) := by
      change 1 / 2 ≤ (1 + (t : ℝ)) / 2
      linarith [t.property.1]
    have e : 2 * (halfPath 1 t : ℝ) - 1 = (t : ℝ) := by
      change 2 * ((1 + (t : ℝ)) / 2) - 1 = (t : ℝ)
      ring
    rw [← Path.extend_apply _ (halfPath 1 t).property, Path.extend_trans_of_half_le _ _ h, e,
      Path.extend_apply _ t.property]
  have hleft := endpoint hd hf hz ho hp _ (halfPath_mono 0) (halfPath_continuous 0) h₁
  have hright := endpoint he hf hz' ho hq _ (halfPath_mono 1) (halfPath_continuous 1) h₂
  have hz₀ : halfPath 0 0 = 0 := Subtype.ext (by simp [halfPath])
  have hmid : halfPath 1 0 = halfPath 0 1 := Subtype.ext (by simp [halfPath])
  have hz₁ : halfPath 1 1 = 1 := Subtype.ext (by norm_num [halfPath])
  rw [hz₁, hmid, hleft, hz₀, hf0, mul_one] at hright
  exact hright

end TopologyByExample.FreeCharts
