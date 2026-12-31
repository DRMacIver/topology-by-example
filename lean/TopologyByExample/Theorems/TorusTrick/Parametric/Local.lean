/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusTrick.Parametric.Compactification
public import TopologyByExample.Theorems.TorusTrick.Parametric.Extension
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Localizing an isotopy of a three-dimensional ball

The torus construction gives homeomorphisms with uniformly bounded
displacement. To obtain an isotopy, precompose with the inverse initial
map, which is the identity on the centre patch. Compactify while
preserving a common neighbourhood of the fixed centre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology Metric Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

/-- For a point fixed throughout an isotopy, any neighbourhood contains
the full tracks of all points in some smaller neighbourhood. -/
theorem Isotopy.uniform_nhds {X : Type*} [TopologicalSpace X] (G : Isotopy X) {z : X}
    (hz : ∀ t, G.map t z = z) {U : Set X} (hU : U ∈ 𝓝 z) :
    ∀ᶠ x in 𝓝 z, ∀ t, G.map t x ∈ U := by
  obtain ⟨W, hW, ho, hw⟩ := mem_nhds_iff.mp hU
  have hs : univ ×ˢ {z} ⊆ (fun p : I × X ↦ G.map p.1 p.2) ⁻¹' W := by
    rintro ⟨t, x⟩ ⟨-, rfl : x = z⟩
    exact show G.map t x ∈ W by rwa [hz]
  obtain ⟨V, O, -, hO, hv, ho', hsub⟩ :=
    generalized_tube_lemma isCompact_univ isCompact_singleton (ho.preimage G.continuous) hs
  filter_upwards [hO.mem_nhds (ho' (mem_singleton z))] with x hx
  exact fun t ↦ hW (hsub (show (t, x) ∈ V ×ˢ O from ⟨hv trivial, hx⟩))

namespace TorusTrick

open Real CollarFill

private theorem normalize {H : I → E ≃ₜ E}
    (hc : Continuous fun p : I × E ↦ H p.1 p.2)
    (hb : ∀ t x, dist (H t x) x < 1) :
    ∃ G : Isotopy E, (∀ t x, G.map t x = H t ((H 0).symm x)) ∧
      ∀ t x, dist (G.map t x) x ≤ 2 := by
  have hd (t : I) (x : E) : dist (H t ((H 0).symm x)) x ≤ 2 := by
    have hi := hb 0 ((H 0).symm x)
    rw [Homeomorph.apply_symm_apply, dist_comm] at hi
    exact (dist_triangle _ ((H 0).symm x) _).trans
      (by linarith [hb t ((H 0).symm x)])
  obtain ⟨G, hG⟩ := Isotopy.exists_of_bounded (fun t x ↦ H t ((H 0).symm x))
    (hc.comp (continuous_fst.prodMk ((H 0).symm.continuous.comp continuous_snd)))
    (H 0).apply_symm_apply (fun t ↦ (H t).bijective.comp (H 0).symm.bijective) hd
  exact ⟨G, hG, fun t x ↦ by rw [hG]; exact hd t x⟩

/-- A sufficiently small isotopy of a large ball fixing the origin may be
realized near zero by an isotopy supported in the open unit ball. -/
theorem small_local :
    ∃ R : ℝ, π < R ∧ ∃ δ : ℝ, 0 < δ ∧ ∀ h : I → OpenPartialHomeomorph E E,
      (∀ t x, ‖x‖ < R → x ∈ (h t).source ∧ dist (h t x) x < δ) →
      Varies h (ball 0 R) → (∀ t, h t 0 = 0) → (∀ x, h 0 x = x) →
      ∃ G ∈ Isotopy.supportedIn (ball (0 : E) 1),
        ∀ᶠ x in 𝓝 0, ∀ t, G.map t x = h t x := by
  obtain ⟨R, hR, h⟩ := lift_family (T := I)
  obtain ⟨δ, hδ, ht⟩ := h 1 one_pos
  refine ⟨R, hR, δ, hδ, fun f hf hv hz hi ↦ ?_⟩
  obtain ⟨H, hc, hb, he, -⟩ := ht f hf hv
  obtain ⟨F, hF, hd⟩ := normalize hc hb
  have hcore (t : I) (x : E) (hx : ‖x‖ ≤ π / 8) : F.map t x = f t x := by
    have hi' : (H 0).symm x = x := (H 0).symm_apply_eq.mpr ((he 0 x hx).trans (hi x)).symm
    rw [hF, hi', he t x hx]
  have h₀ (t : I) : F.map t 0 = 0 :=
    (hcore t _ (by rw [norm_zero]; positivity)).trans (hz t)
  have hp : 0 < (1 : ℝ) / 2 := by norm_num
  obtain ⟨G, hG, hg⟩ := compactify_isotopy hp (by norm_num : (1 : ℝ) / 2 < 1) F hd
  refine ⟨G, hG, ?_⟩
  filter_upwards [ball_mem_nhds (0 : E) (by positivity : 0 < π / 8),
    ball_mem_nhds (0 : E) hp, F.uniform_nhds h₀ (ball_mem_nhds _ hp)] with x hx hy hxy
  intro t
  rw [hg t x (mem_ball_zero_iff.mp hy).le (mem_ball_zero_iff.mp (hxy t)).le,
    hcore t x (mem_ball_zero_iff.mp hx).le]

assert_standard_axioms small_local

end TorusTrick

end TopologyByExample.FixedPointIndex
