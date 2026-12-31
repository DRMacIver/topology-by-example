/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPairRegion
public import TopologyByExample.Theorems.FixedPointPlaneSeparation
import TopologyByExample.Theorems.FixedPointAvoidance
import Mathlib.Topology.TietzeExtension

/-!
# Separating the strip while protecting fixed points

On a compact part of a strip missing the fixed points, a small
perturbation separates first coordinates at every return to the strip.
The perturbation can preserve the image of a second, disjoint compact
set and fix a neighbourhood of every original fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex.ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X] {c : ℝ → ℝ} {e : Space n → X}

private theorem extend_first (he : IsOpenEmbedding e) {K : Set (Space n)} (hk : IsCompact K) :
    ∃ b : X → ℝ, Continuous b ∧ ∀ x ∈ K, b (e x) = x.1 := by
  let := isCompact_iff_compactSpace.mp hk
  let q : C(K, ℝ) := ⟨fun x ↦ x.val.1, continuous_subtypeVal.fst⟩
  have h : IsClosedEmbedding (e ∘ ((↑) : K → Space n)) :=
    (he.continuous.comp continuous_subtypeVal).isClosedEmbedding
      (he.injective.comp Subtype.val_injective)
  obtain ⟨b, -, hb⟩ := q.exists_extension_forall_mem_of_isClosedEmbedding
    (fun x ↦ mem_univ _) univ_nonempty h
  exact ⟨b, b.continuous, fun x hx ↦ congrFun hb ⟨x, hx⟩⟩

/-- Perturb the image of K to break all first-coordinate coincidences
with the strip. Keep all fixed points and their germs, and do not
alter the image of N. -/
theorem separate_on_strip [CompactSpace X] (hn : 2 ≤ n) (he : IsOpenEmbedding e)
    (f : X ≃ₜ X) (hc : Continuous c) {K N : Set (Space n)}
    (hk : IsCompact K) (hK : K ⊆ stripSet n c) (hN : IsCompact N) (hkn : Disjoint K N)
    (hfix : ∀ x ∈ K, f (e x) ≠ e x) {ε : ℝ} (hε : 0 < ε) :
    ∃ H ∈ Isotopy.supportedIn (range e), (∀ x, dist (H.map 1 x) x < ε) ∧
      (∀ x, H.map 1 (f x) = x ↔ f x = x) ∧ (∀ x, f x = x → H.map 1 =ᶠ[𝓝 x] id) ∧
      (∀ x ∈ N, H.map 1 (f (e x)) = f (e x)) ∧
      ∀ x ∈ K, ∀ y ∈ stripSet n c, H.map 1 (f (e x)) = e y → x.1 ≠ y.1 := by
  let P := (f ∘ e) '' N
  have hp : IsCompact P := hN.image (f.continuous.comp he.continuous)
  let U := (range e ∩ Pᶜ) ∩ {x | f x ≠ x}
  have hu : IsOpen U := (he.isOpen_range.inter hp.isClosed.isOpen_compl).inter
    (isOpen_ne_fun f.continuous continuous_id)
  obtain ⟨C, hC, heq⟩ := stripSet_planar n hc
  have hs : f '' (e '' K) ∩ plane e '' C ⊆ U := by
    rintro _ ⟨⟨_, ⟨x, hx, rfl⟩, rfl⟩, ⟨p, -, hp'⟩⟩
    refine ⟨⟨⟨planar n p, hp'⟩, ?_⟩, fun h ↦ hfix x hx (f.injective h)⟩
    exact fun h ↦ Set.disjoint_left.mp hkn hx
      ((f.injective.comp he.injective).mem_set_image.mp h)
  obtain ⟨O, ho, ho', hcl⟩ := normal_exists_closure_subset
    (((hk.image he.continuous).image f.continuous).isClosed.inter
      (hC.image (plane_continuous he)).isClosed) hu hs
  obtain ⟨δ, hδ, hgap⟩ := displacement_gap isClosed_closure.isCompact f.continuous
    (fun x hx ↦ (hcl hx).2)
  obtain ⟨b, hb, hb'⟩ := extend_first he hk
  obtain ⟨H, hH, hd, hsep⟩ := separate_plane (by omega) he f hC (hk.image he.continuous)
    ((image_mono hK).trans (stripSet_in_plane e hc)) ho ho' hb (lt_min hε hδ)
  have hsub : O ⊆ U := subset_closure.trans hcl
  refine ⟨H, fun t y hy ↦ hH t y fun h ↦ hy (hsub h).1.1,
    fun x ↦ (lt_min_iff.mp (hd 1 x)).1, fun x ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩,
    fun x hx ↦ ?_, fun x hx ↦ ?_, fun x hx y hy hm ↦ ?_⟩
  · by_cases hx : x ∈ O
    · have hl := (lt_min_iff.mp (hd 1 (f x))).2
      rw [h, dist_comm] at hl
      exact (hl.not_ge (hgap x (subset_closure hx))).elim
    exact (H.map 1).injective (h.trans (hH 1 x hx).symm)
  · rw [h]
    exact hH 1 x fun h' ↦ (hsub h').2 h
  · have h : x ∈ (closure O)ᶜ := fun h' ↦ (hcl h').2 hx
    exact Filter.eventually_of_mem (isClosed_closure.isOpen_compl.mem_nhds h)
      (fun y hy ↦ hH 1 y fun hy' ↦ hy (subset_closure hy'))
  · exact hH _ _ fun h ↦ (hsub h).1.2 (mem_image_of_mem (f ∘ e) hx)
  rw [← heq] at hy
  obtain ⟨p, hp', rfl⟩ := hy
  have h := hsep _ (mem_image_of_mem _ hx) p hp' hm
  rw [hb' x hx] at h
  exact h

end TopologyByExample.FixedPointIndex.ChartStrip
