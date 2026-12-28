/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FoldedFan.Sectors
public import TopologyByExample.Theorems.DendroidHulls
import TopologyByExample.Theorems.PathToArc
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Tactic.NormNum

/-!
# The folded fan is a dendroid

Intersecting two subcontinua can be done one spoke at a time. Unless
the intersection lies on one spoke, both subcontinua contain the common
vertex and the nonempty spoke intersections all contain it as well.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.FoldedFan


theorem point_ne_apex {t : Height} (c : Address) (ht : 0 < t.val) :
    point c t ≠ apex := by
  intro h
  have he := (eq_iff.mp h).symm.bottom rfl
  exact ht.ne' he

instance : Nontrivial Space :=
  ⟨_, _, point_ne_apex (t := ⟨4, by norm_num⟩) (fun _ => false) (by norm_num)⟩

theorem path_spoke (c : Address) : IsPathConnected (spoke c) := by
  have : PathConnectedSpace Height := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 4).isPathConnected ⟨0, by simp⟩)
  exact isPathConnected_range (continuous_point c)

private theorem to_apex (x : Space) : Joined x apex := by
  obtain ⟨c, t, rfl⟩ := exists_rep x
  exact ((path_spoke c).joinedIn _ (mem_range_self t) _ (apex_mem c)).joined

instance : PathConnectedSpace Space :=
  ⟨⟨apex⟩, fun x y => (to_apex x).trans (to_apex y).symm⟩

/-- Intersection of any two subcontinua is connected or empty. -/
theorem overlap {K L : Set Space} (hk : IsCompact K) (hp : IsPreconnected K)
    (hl : IsCompact L) (hq : IsPreconnected L) : IsPreconnected (K ∩ L) := by
  let S (c : Address) := K ∩ L ∩ spoke c
  have hc (c : Address) : IsPreconnected (S c) := by
    have he : S c = K ∩ spoke c ∩ (L ∩ spoke c) := by ext; simp [S]; tauto
    rw [he]
    exact unicoherent_spoke c _ _ inter_subset_right inter_subset_right
      (hk.inter_right (compact_spoke c).isClosed) (cut_spoke hk hp c)
      (hl.inter_right (compact_spoke c).isClosed) (cut_spoke hl hq c)
  apply isPreconnected_of_forall_pair
  rintro x hx y hy
  obtain ⟨c, t, rfl⟩ := exists_rep x
  have hx' : point c t ∈ S c := ⟨hx, mem_range_self t⟩
  by_cases h : apex ∈ K ∩ L
  · obtain ⟨d, u, rfl⟩ := exists_rep y
    have h₁ : apex ∈ S c := ⟨h, apex_mem c⟩
    have h₂ : apex ∈ S d := ⟨h, apex_mem d⟩
    exact ⟨S c ∪ S d, union_subset inter_subset_left inter_subset_left, .inl hx',
      .inr ⟨hy, mem_range_self u⟩, IsPreconnected.union apex h₁ h₂ (hc c) (hc d)⟩
  refine ⟨S c, inter_subset_left, hx', ⟨hy, ?_⟩, hc c⟩
  by_cases ho : apex ∈ K
  · exact one_spoke hq (fun hh => h ⟨ho, hh⟩) hx.2 hy.2
  exact one_spoke hp ho hx.1 hy.1

theorem dendroid : Dendroids.Dendroid Space :=
  ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩,
    arcConnectedSpace_iff_injectivelyPathConnectedSpace.mpr
      injectivelyPathConnectedSpace_of_t2_pathPreconnected,
    ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, fun _ _ h k =>
      overlap h.1 h.2.isPreconnected k.1 k.2.isPreconnected⟩

end TopologyByExample.FoldedFan
