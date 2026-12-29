/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneReturns.Boxes
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Three disjoint families suffice for a planar compactum

In the plane with last coordinate zero, a point cannot lie on a
wall from each of three grids with pairwise disjoint sets of wall
levels avoiding zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.PlaneReturns
variable {K U V : Set Space} {p : Space} {R δ : ℝ}

private theorem split (hk : IsCompact K) (hu : IsOpen U) (hv : IsOpen V)
    (hs : K ⊆ U ∪ V) :
    ∃ K₁ K₂ : Set Space, IsCompact K₁ ∧ K₁ ⊆ U ∧ IsCompact K₂ ∧ K₂ ⊆ V ∧ K ⊆ K₁ ∪ K₂ := by
  have hc : IsCompact (K \ V) := hk.inter_right hv.isClosed_compl
  obtain ⟨W, hw, h, h₁, h₂⟩ := exists_open_between_and_isCompact_closure hc hu
    (fun x hx ↦ (hs hx.1).resolve_right hx.2)
  refine ⟨closure W, K \ W, h₂, h₁, hk.inter_right hw.isClosed_compl, ?_, ?_⟩
  · exact fun x hx ↦ by_contra fun hn ↦ hx.2 (h ⟨hx.1, hn⟩)
  exact fun x hx ↦ or_iff_not_imp_left.mpr fun hn ↦ ⟨hx, fun h ↦ hn (subset_closure h)⟩

/-- Three compact parts of a plane compactum, each admitting a displacement
into any dense open set. The parts may depend on the displacement bound. -/
theorem cover (hk : IsCompact K) (hp : ∀ x ∈ K, x 2 = 0)
    (hR : 0 < R) (hs : K ⊆ ball p R) (hd : 0 < δ) :
    ∃ A B C : Set Space, IsCompact A ∧ IsCompact B ∧ IsCompact C ∧ K ⊆ A ∪ (B ∪ C) ∧
      Movable p R δ A ∧ Movable p R δ B ∧ Movable p R δ C := by
  obtain ⟨L, U, hl, hu, hu', h₁, hu''⟩ := movable_grid hk hR hs hd (finite_singleton 0)
  obtain ⟨M, V, hm, hv, hv', h₂, hv''⟩ := movable_grid hk hR hs hd (hl.insert 0)
  obtain ⟨_, W, _, hw, hw', h₃, hw''⟩ := movable_grid hk hR hs hd ((hl.union hm).insert 0)
  have hsub : K ⊆ U ∪ (V ∪ W) := by
    intro x hx
    by_contra hn
    obtain ⟨i, hi⟩ := hu'' x hx (fun h ↦ hn (Or.inl h))
    obtain ⟨j, hj⟩ := hv'' x hx (fun h ↦ hn (Or.inr (Or.inl h)))
    obtain ⟨k, hk'⟩ := hw'' x hx (fun h ↦ hn (Or.inr (Or.inr h)))
    have hi' : i ≠ 2 := fun he ↦ disjoint_left.mp hu hi (he.symm ▸ hp x hx)
    have hj' : j ≠ 2 := fun he ↦ disjoint_left.mp hv hj (Or.inl (he.symm ▸ hp x hx))
    have hk'' : k ≠ 2 := fun he ↦ disjoint_left.mp hw hk' (Or.inl (he.symm ▸ hp x hx))
    have hij : i ≠ j := fun he ↦ disjoint_left.mp hv hj (Or.inr (he ▸ hi))
    have hik : i ≠ k := fun he ↦ disjoint_left.mp hw hk' (Or.inr (Or.inl (he ▸ hi)))
    have hjk : j ≠ k := fun he ↦ disjoint_left.mp hw hk' (Or.inr (Or.inr (he ▸ hj)))
    omega
  obtain ⟨A, D, ha, ha', h, hh, hA⟩ := split hk hu' (hv'.union hw') hsub
  obtain ⟨B, C, hb, hb', hc, hc', hB⟩ := split h hv' hw' hh
  exact ⟨A, B, C, ha, hb, hc, hA.trans (union_subset_union_right _ hB),
    fun _ _ h hs ↦ h₁ h (hs.trans ha'), fun _ _ h hs ↦ h₂ h (hs.trans hb'),
    fun _ _ h hs ↦ h₃ h (hs.trans hc')⟩

end TopologyByExample.FixedPointIndex.PlaneReturns
