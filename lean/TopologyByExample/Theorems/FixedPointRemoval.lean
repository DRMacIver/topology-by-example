/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointDisplacement
public import TopologyByExample.Theorems.FixedPointGraph
public import TopologyByExample.Theorems.HopfDegree

/-!
# Removing a compact fixed set in one chart

Let a self-map homotopic to the identity on a compact CW-complex fix
points only in an open coordinate ball. Assume the map takes the closed
ball into the coordinate chart. If the Euler characteristic is zero and
the dimension of the chart is at least two, there is a fixed-point-free
replacement in that ball, still homotopic to the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex

variable {X : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X] [CWComplexSpace X]
  {n : ℕ}

local notation "E" => Fin (n + 1) → ℝ

/-- If the exterior of a coordinate ball accounts for the full Lefschetz number
for every additive assignment, the boundary values in coordinates have an
extension to the ball without fixed points. -/
theorem fixed_free_coordinates (hn : 1 ≤ n) {e : E → X} (he : IsOpenEmbedding e)
    (f : C(X, X)) (F : C(E, E)) (hF : ∀ x, ‖x‖ ≤ 1 → f (e x) = e (F x))
    (hb : ∀ x, ‖x‖ = 1 → F x ≠ x)
    (hL : ∀ I : Lefschetz.Index X, I.eval (e '' ball 0 1)ᶜ f = Lefschetz.number f) :
    ∃ H : C(E, E), (∀ x, ‖x‖ = 1 → H x = F x) ∧ ∀ x, ‖x‖ ≤ 1 → H x ≠ x := by
  obtain ⟨w, φ, hw, hφ⟩ := displacement F hb
  obtain ⟨G, hG, hG', hG₀⟩ := radial_replacement F w hw φ hφ
  obtain ⟨r, hr, hr₁, hr₂⟩ := replace_in_ball he f F G hF hG
  have heq : ∀ᶠ x in 𝓝 (0 : E), r (e x) = e (expand φ x) := by
    filter_upwards [hG₀, closedBall_mem_nhds (0 : E) zero_lt_one] with x hx hx'
    rw [hr₁ x (mem_closedBall_zero_iff.mp hx'), hx]
  have hz : singularHomologyMap ℚ φ n = 0 := by
    apply radial_degree_zero_of_eval hn he φ r _ heq
    intro I
    have ht : I.eval {e 0}ᶜ r = I.eval (e '' ball 0 1)ᶜ r := by
      have h0 : e 0 ∈ e '' ball 0 1 := ⟨0, mem_ball_self zero_lt_one, rfl⟩
      have ht : (e '' ball 0 1)ᶜ ∪ (e '' ball 0 1 \ {e 0}) = {e 0}ᶜ := by
        ext y
        by_cases h : y = e 0
        · simp [h, h0]
        simp only [mem_union, mem_compl_iff, Set.mem_sdiff, mem_singleton_iff, h, not_false_eq_true]
        tauto
      have hd : Disjoint (e '' ball 0 1)ᶜ (e '' ball 0 1 \ {e 0}) :=
        disjoint_compl_left.mono_right sdiff_subset
      rw [← ht, I.union r hd, I.zero (U := e '' ball 0 1 \ {e 0}), add_zero]
      rintro _ ⟨⟨x, hx, rfl⟩, hn⟩ hy
      rw [hr₁ x (mem_ball_zero_iff.mp hx).le] at hy
      exact hn (congrArg e (hG' _ (he.injective hy)))
    have hrf : I.eval (e '' ball 0 1)ᶜ r = I.eval (e '' ball 0 1)ᶜ f := by
      apply I.congr
      intro y hy
      by_cases h : y ∈ e '' closedBall 0 1
      · obtain ⟨x, hx, rfl⟩ := h
        have hx' : ‖x‖ = 1 := le_antisymm (mem_closedBall_zero_iff.mp hx)
          (not_lt.mp fun h ↦ hy ⟨x, mem_ball_zero_iff.mpr h, rfl⟩)
        have hf : f (e x) ≠ e x := by
          rw [hF _ hx'.le]
          exact he.injective.ne (hb x hx')
        exact Or.inl ⟨(hr₂ (e x) hy).trans_ne hf, hf⟩
      have hc := ((isCompact_closedBall (0 : E) 1).image he.continuous).isClosed
      right
      filter_upwards [hc.isOpen_compl.mem_nhds h] with u hu
      exact hr₂ u (fun h ↦ hu (image_mono ball_subset_closedBall h))
    have h := I.partition r {e 0}
    rw [ht, hrf, hL, Lefschetz.number_homotopic hr, add_eq_right] at h
    exact h
  obtain ⟨P, hP⟩ := (CWComplexes.piSphere_extension_iff_degree_zero hn φ).mpr hz
  obtain ⟨p, hp⟩ := extend_coordinates P
  let H : C(E, E) :=
    ⟨fun x ↦ x + w x • p x, continuous_id.add (w.continuous.smul p.continuous)⟩
  have hH (x : E) (hx : ‖x‖ = 1) : H x = F x := by
    let u : sphere (0 : E) 1 := ⟨x, mem_sphere_zero_iff_norm.mpr hx⟩
    have hpu : p x = (φ u).val := by
      rw [← hP]
      exact hp (SphereExtension.inclusion u)
    change x + w x • p x = F x
    rw [hpu]
    change x + w u • (φ u).val = _
    rw [hφ, add_sub_cancel]
  refine ⟨H, hH, fun x hx heq ↦ ?_⟩
  have hn : ‖p x‖ = 1 := by
    let a : closedBall (0 : E) 1 := ⟨x, mem_closedBall_zero_iff.mpr hx⟩
    change ‖p a‖ = _
    rw [hp, mem_sphere_zero_iff_norm.mp (P a).property]
  have h : x + w x • p x = x := heq
  exact smul_ne_zero (hw x).ne' (norm_ne_zero_iff.mp (hn.trans_ne one_ne_zero))
    (add_left_cancel (h.trans (add_zero x).symm))

/-- Remove fixed points inside a coordinate ball whose exterior accounts
for the entire Lefschetz number, leaving the exterior unchanged. -/
theorem remove_fixed_set_relative (hn : 1 ≤ n) {e : E → X} (he : IsOpenEmbedding e)
    (f : C(X, X)) (F : C(E, E)) (hF : ∀ x, ‖x‖ ≤ 1 → f (e x) = e (F x))
    (hb : ∀ x, ‖x‖ = 1 → F x ≠ x)
    (hL : ∀ I : Lefschetz.Index X, I.eval (e '' ball 0 1)ᶜ f = Lefschetz.number f) :
    ∃ g : C(X, X), g.Homotopic f ∧ (∀ y, y ∉ e '' ball 0 1 → g y = f y) ∧
      MapsTo g (e '' ball 0 1) (range e) ∧ ∀ y ∈ e '' ball 0 1, g y ≠ y := by
  obtain ⟨H, hH, hfree⟩ := fixed_free_coordinates hn he f F hF hb hL
  obtain ⟨g, hg, hg₁, hg₂⟩ := replace_in_ball he f F H hF hH
  have hmap : MapsTo g (e '' ball 0 1) (range e) := by
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨H x, (hg₁ x (mem_ball_zero_iff.mp hx).le).symm⟩
  refine ⟨g, hg.symm, hg₂, hmap, ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  rw [hg₁ x (mem_ball_zero_iff.mp hx).le]
  exact he.injective.ne (hfree x (mem_ball_zero_iff.mp hx).le)

/-- Delete all the fixed points in a coordinate ball without changing
the map outside that ball. -/
theorem remove_fixed_set (hn : 1 ≤ n) (hχ : EulerCharacteristicZeroSpace X)
    {e : E → X} (he : IsOpenEmbedding e)
    (f : C(X, X)) (hi : f.Homotopic (ContinuousMap.id X))
    (hout : ∀ y, y ∉ e '' ball 0 1 → f y ≠ y)
    (F : C(E, E)) (hF : ∀ x, ‖x‖ ≤ 1 → f (e x) = e (F x)) :
    ∃ g : C(X, X), g.Homotopic (ContinuousMap.id X) ∧
      (∀ y, y ∉ e '' ball 0 1 → g y = f y) ∧
      MapsTo g (e '' ball 0 1) (range e) ∧ ∀ y, g y ≠ y := by
  have hb (x : E) (hx : ‖x‖ = 1) : F x ≠ x := by
    have hx' : e x ∉ e '' ball 0 1 := by
      rw [he.injective.mem_set_image, mem_ball_zero_iff, hx]
      exact lt_irrefl _
    intro h
    exact hout _ hx' ((hF x hx.le).trans (congrArg e h))
  have hL (I : Lefschetz.Index X) : I.eval (e '' ball 0 1)ᶜ f = Lefschetz.number f := by
    rw [I.zero hout, Lefschetz.number_homotopic hi, Lefschetz.number_id_zero hχ]
  obtain ⟨g, hg, heq, hm, hfree⟩ := remove_fixed_set_relative hn he f F hF hb hL
  refine ⟨g, hg.trans hi, heq, hm, fun y ↦ ?_⟩
  by_cases hy : y ∈ e '' ball 0 1
  · exact hfree y hy
  exact (heq y hy).trans_ne (hout y hy)

end TopologyByExample.FixedPointIndex
