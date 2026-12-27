/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PseudoArcMixedFold
import TopologyByExample.Theorems.IndecomposableAvoidance

/-!
# Graphs of connected families through the identity of the pseudo-arc

If a subcontinuum is not covered by every member of the family on that
subcontinuum, the closure of the union of their restricted graphs
contains the entire square of the subcontinuum. Consequently a bound
on displacement forces every member to cover every subcontinuum of
larger diameter. For families of homeomorphisms these subcontinua are
preserved setwise.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.PseudoArcConstruction

variable {T : Type*} [TopologicalSpace T] [PreconnectedSpace T] {H : T × Space → Space}
  {B : Set Space}

/-- On a subcontinuum not covered by some family member, the closure of
the union of the restricted graphs contains the whole square. The
parameter space need not be compact. -/
theorem square_subset_graph_closure (hH : Continuous H)
    (a : T) (ha : ∀ x, H (a, x) = x) (b : T) (hk : IsCompact B)
    (hc : IsPreconnected B) (hb : ¬B ⊆ (fun x => H (b, x)) '' B) :
    B ×ˢ B ⊆ closure {z : Space × Space | z.1 ∈ B ∧ ∃ c, H (c, z.1) = z.2} := by
  rintro ⟨x, y⟩ ⟨hx, hy⟩
  by_cases he : x = y
  · exact subset_closure ⟨hx, a, (ha x).trans he⟩
  have hf : Continuous (fun u => H (b, u)) := hH.comp (continuous_const.prodMk continuous_id)
  refine Metric.mem_closure_iff.mpr fun ε hε => ?_
  have hr := half_pos hε
  obtain ⟨K, hKB, hK, hKc, hd, ⟨s, hs, hsx⟩, t, ht, hty⟩ :=
    hasNestedSubcontinua.avoiding hk ⟨⟨x, hx⟩, hc⟩ ⟨x, hx, y, hy, he⟩
      (hk.image hf) (hc.image _ hf.continuousOn) hb Metric.isOpen_ball Metric.isOpen_ball
      ⟨x, hx, Metric.mem_ball_self hr⟩ ⟨y, hy, Metric.mem_ball_self hr⟩
  obtain ⟨c, z, hz, hzs, hzt⟩ := approximate_graph_of_disjoint hH a ha b hK hKc
    (hd.mono_right (image_mono hKB)) hs ht hr
  refine ⟨(z, H (c, z)), ⟨hKB hz, c, rfl⟩, ?_⟩
  rw [dist_comm, Prod.dist_eq]
  rw [Metric.mem_ball] at hsx hty
  exact max_lt (by linarith [dist_triangle z s x]) (by linarith [dist_triangle (H (c, z)) t y])

/-- A uniform displacement bound on a subcontinuum below its diameter
forces every member of the family to cover it on that subcontinuum. -/
theorem covers_of_displacement (hH : Continuous H)
    (a : T) (ha : ∀ x, H (a, x) = x) (hk : IsCompact B) (hc : IsPreconnected B)
    {r : ℝ} (hr : ∀ t x, x ∈ B → dist x (H (t, x)) ≤ r)
    {x y : Space} (hx : x ∈ B) (hy : y ∈ B) (hxy : r < dist x y) (b : T) :
    B ⊆ (fun x => H (b, x)) '' B := by
  by_contra hb
  have hsub := square_subset_graph_closure hH a ha b hk hc hb
  apply hxy.not_ge
  refine closure_minimal (t := {z : Space × Space | dist z.1 z.2 ≤ r}) ?_
    (isClosed_le (continuous_fst.dist continuous_snd) continuous_const)
    (hsub (show (x, y) ∈ B ×ˢ B from ⟨hx, hy⟩))
  rintro ⟨s, t⟩ ⟨hs, c, h⟩
  change H (c, s) = t at h
  subst t
  exact hr c s hs

/-- A connected family of homeomorphisms through the identity preserves
each subcontinuum larger in diameter than the displacement bound. -/
theorem preserves_of_displacement {f : T → Space ≃ₜ Space}
    (hf : Continuous (fun z : T × Space => f z.1 z.2))
    (hg : Continuous (fun z : T × Space => (f z.1).symm z.2))
    (a : T) (ha : ∀ x, f a x = x) (hk : IsCompact B) (hc : IsPreconnected B)
    {r : ℝ} (hr : ∀ t x, dist x (f t x) ≤ r) {x y : Space}
    (hx : x ∈ B) (hy : y ∈ B) (hxy : r < dist x y) (b : T) : f b '' B = B := by
  have hia (x) : (f a).symm x = x := (f a).symm_apply_eq.mpr (ha x).symm
  have hi (t) (x) : dist x ((f t).symm x) ≤ r := by
    rw [dist_comm]
    simpa only [Homeomorph.apply_symm_apply] using hr t ((f t).symm x)
  refine Subset.antisymm ?_ (covers_of_displacement hf a ha hk hc
    (fun t x _ => hr t x) hx hy hxy b)
  rintro _ ⟨s, hs, rfl⟩
  obtain ⟨u, hu, he⟩ := covers_of_displacement hg a hia hk hc
    (fun t x _ => hi t x) hx hy hxy b hs
  change (f b).symm u = s at he
  rwa [← he, Homeomorph.apply_symm_apply]

end TopologyByExample.PseudoArcConstruction
