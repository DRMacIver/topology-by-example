/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinDiagonal.Charts
public import TopologyByExample.Theorems.PiCharts

/-!
# The geometry of the translated surface

The projection separates all pairs except points on a common lower
fibre. The central chart separates those pairs. The ordinary upper
square is dense since every chart meets only countably many lower
fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

open RudinManifold RudinManifold.Panel TopologicalSpace

/-- Only lower fibres can be collapsed nontrivially. -/
theorem common_fibre {p q : Surface} (he : projection p = projection q) (hn : p ≠ q) :
    ∃ x y z, p = point true (x, y) ∧ q = point true (x, z) ∧ y ≠ z := by
  have hf := congrArg (fun d : I × ℝ ↦ d.1) he
  have hh := congrArg Prod.snd he
  rcases p with ⟨_ | _, a, b⟩ <;> rcases q with ⟨_ | _, c, d⟩ <;>
    change a = c at hf <;> subst c <;>
    simp only [projection, flat, place, Bool.false_eq_true, ↓reduceIte] at hh
  · exact (hn (by rw [show b = d from Subtype.ext hh])).elim
  · exact (b.property.1.ne hh.symm).elim
  · exact (d.property.1.ne hh).elim
  exact ⟨a, b, d, rfl, rfl, fun h ↦ hn (by rw [h])⟩

instance : T2Space Surface where
  t2 := by
    intro p q hn
    by_cases h : projection p = projection q
    · obtain ⟨x, y, z, rfl, rfl, hyz⟩ := common_fibre h hn
      obtain ⟨U, V, hu, hv, hy, hz, hd⟩ := t2_separation
        (show (x, y) ≠ (x, z) from fun he ↦ hyz (congrArg Prod.snd he))
      have e := embedding (some x)
      exact ⟨_, _, e.isOpenMap _ hu, e.isOpenMap _ hv, ⟨_, hy, anchor _ _⟩,
        ⟨_, hz, anchor _ _⟩, disjoint_image_of_injective e.injective hd⟩
    obtain ⟨U, V, hu, hv, hp, hq, hd⟩ := t2_separation h
    exact ⟨_, _, hu.preimage continuous_projection, hv.preimage continuous_projection,
      hp, hq, hd.preimage projection⟩

instance : WeaklyLocallyCompactSpace Surface where
  exists_compact_mem_nhds z := by
    let : LocallyCompactSpace I := isOpen_Ioo.locallyCompactSpace
    obtain ⟨i, d, rfl⟩ := cover z
    obtain ⟨K, hk, hd⟩ := exists_compact_mem_nhds d
    exact ⟨_, hk.image (continuous_param i), (embedding i).isOpenMap.image_mem_nhds hd⟩

/-- The upper square is dense. -/
theorem dense_upper : DenseRange (point false) := by
  intro z
  obtain ⟨i, ⟨a, b⟩, rfl⟩ := cover z
  rw [mem_closure_iff]
  intro s hs h
  obtain ⟨U, hU, V, hV, hs'⟩ := mem_nhds_prod_iff.mp
    ((hs.preimage (continuous_param i)).mem_nhds h)
  obtain ⟨l, u, ⟨hl, hu⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hU
  obtain ⟨x, hx, he⟩ := (good i).gap (hl.trans hu)
  refine ⟨param i (x, b), hs' ⟨hsub hx, mem_of_mem_nhds hV⟩,
    (x, (face i x).2 b), ?_⟩
  simp only [param, point, run, he]
  rfl

instance : SeparableSpace Surface := dense_upper.separableSpace (continuous_param none)

/-- The charts and their upper square give path connectedness. -/
theorem paths : PathPreconnectedSpace Surface := by
  have : PathConnectedSpace D := plane.symm.pathConnectedSpace
  have join_upper (z : Surface) : ∃ d, Joined z (point false d) := by
    obtain ⟨i, d, rfl⟩ := cover z
    obtain ⟨e, y, he⟩ := dense_upper.exists_mem_open (embedding i).isOpen_range
      (range_nonempty _)
    exact ⟨e, he ▸ (PathConnectedSpace.joined d y).map (continuous_param i)⟩
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨u, hu⟩ := join_upper x
  obtain ⟨v, hv⟩ := join_upper y
  exact hu.trans (((PathConnectedSpace.joined u v).map (continuous_param none)).trans hv.symm)

end TopologyByExample.RudinDiagonal
