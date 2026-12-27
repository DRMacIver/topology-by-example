/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Topology.UrysohnsLemma

/-!
# Unicoherence and components of a closed cover

In a normal, simply connected, locally path connected space, take two
closed sets covering the space. If two points can be joined by connected
subsets on each side, they cannot be separated by a relatively clopen
partition of the overlap. Indeed, a putative partition produces a circle
map whose two lifts on the pieces disagree by a full turn.

For a compact Hausdorff overlap, this identifies its connected components
even if neither member of the closed cover is connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [NormalSpace X]
  [LocallyPathConnectedSpace X] [SimplyConnectedSpace X] {A B : Set X}

open Real in
/-- Two points in a common component on each side of a closed cover cannot
be separated by disjoint closed sets covering the overlap. -/
theorem not_disjoint_of_mem_connectedComponentIn_of_isClosed_cover
    (ha : IsClosed A) (hb : IsClosed B) (hab : A ∪ B = univ)
    {x y : X} (hx : x ∈ A ∩ B)
    (hy : y ∈ connectedComponentIn A x ∩ connectedComponentIn B x)
    {C D : Set X} (hc : IsClosed C) (hd : IsClosed D) (hcd : A ∩ B ⊆ C ∪ D)
    (hxc : x ∈ C) (hyd : y ∈ D) : ¬Disjoint C D := by
  classical
  intro h
  obtain ⟨u, hu, hv, -⟩ := exists_continuous_zero_one_of_isClosed hc hd h
  let v (z : X) := 2 * π * u z
  have hvc : Continuous v := continuous_const.mul u.continuous
  have hz (z : X) (hz : z ∈ C) : v z = 0 := by simp [v, hu hz]
  have ho (z : X) (hz : z ∈ D) : v z = 2 * π := by simp [v, hv hz]
  let f := A.piecewise (Circle.exp ∘ v) (fun _ ↦ Circle.exp 0)
  have hfa : EqOn f (Circle.exp ∘ v) A := A.piecewise_eqOn _ _
  have hfb : EqOn f (fun _ ↦ Circle.exp 0) B := by
    intro z hzb
    by_cases hza : z ∈ A
    · rw [hfa hza, Function.comp_apply]
      rcases hcd ⟨hza, hzb⟩ with hzc | hzd
      · rw [hz z hzc]
      · rw [ho z hzd, Circle.exp_two_pi, Circle.exp_zero]
    · exact A.piecewise_eqOn_compl _ _ hza
  have hfc : Continuous f := by
    rw [← continuousOn_univ, ← hab]
    exact ((Circle.exp.continuous.comp hvc).continuousOn.congr hfa).union_of_isClosed
      (continuousOn_const.congr hfb) ha hb
  obtain ⟨L, ⟨hl, he⟩, -⟩ := Circle.isCoveringMap_exp.existsUnique_continuousMap_lifts
    ⟨f, hfc⟩ x 0 (hfb hx.2).symm
  have hL : Circle.exp ∘ L = f := he
  have h₁ := Circle.isCoveringMap_exp.eqOn_of_comp_eqOn
    isPreconnected_connectedComponentIn L.continuous.continuousOn hvc.continuousOn
    (hL ▸ hfa.mono (connectedComponentIn_subset _ _))
    (mem_connectedComponentIn hx.1) (hl.trans (hz x hxc).symm) hy.1
  have h₂ := Circle.isCoveringMap_exp.eqOn_of_comp_eqOn
    isPreconnected_connectedComponentIn L.continuous.continuousOn
    (continuousOn_const (c := (0 : ℝ)))
    (hL ▸ hfb.mono (connectedComponentIn_subset _ _))
    (mem_connectedComponentIn hx.2) hl hy.2
  exact (mul_pos two_pos pi_pos).ne' ((ho y hyd).symm.trans (h₁.symm.trans h₂))

/-- Unicoherence of simply connected, locally path connected normal spaces. -/
theorem isPreconnected_inter_of_isClosed_cover
    (ha : IsClosed A) (hb : IsClosed B) (hab : A ∪ B = univ)
    (hpa : IsPreconnected A) (hpb : IsPreconnected B) : IsPreconnected (A ∩ B) := by
  rw [isPreconnected_closed_iff]
  rintro C D hc hd hcd ⟨x, hx, hxc⟩ ⟨y, hy, hyd⟩
  have hn := not_disjoint_of_mem_connectedComponentIn_of_isClosed_cover ha hb hab hx
    ⟨hpa.subset_connectedComponentIn hx.1 Subset.rfl hy.1,
     hpb.subset_connectedComponentIn hx.2 Subset.rfl hy.2⟩
    ((ha.inter hb).inter hc) ((ha.inter hb).inter hd)
    (by rw [← inter_union_distrib_left]; exact subset_inter Subset.rfl hcd)
    ⟨hx, hxc⟩ ⟨hy, hyd⟩
  obtain ⟨z, ⟨hz, hzc⟩, -, hzd⟩ := not_disjoint_iff_nonempty_inter.mp hn
  exact ⟨z, hz, hzc, hzd⟩

/-- For a closed cover with compact Hausdorff overlap, intersecting the two
components of a point gives exactly its component in the overlap. -/
theorem connectedComponentIn_inter_of_isClosed_cover [T2Space X]
    (ha : IsClosed A) (hb : IsClosed B) (hab : A ∪ B = univ)
    (hk : IsCompact (A ∩ B)) (x : X) :
    connectedComponentIn (A ∩ B) x =
      connectedComponentIn A x ∩ connectedComponentIn B x := by
  refine Subset.antisymm (subset_inter (connectedComponentIn_mono x inter_subset_left)
    (connectedComponentIn_mono x inter_subset_right)) ?_
  intro y hy
  have hx : x ∈ A ∩ B := by
    constructor
    · by_contra hx
      exact (connectedComponentIn_eq_empty hx ▸ hy.1 : y ∈ (∅ : Set X)).elim
    · by_contra hx
      exact (connectedComponentIn_eq_empty hx ▸ hy.2 : y ∈ (∅ : Set X)).elim
  have hy' : y ∈ A ∩ B :=
    ⟨connectedComponentIn_subset _ _ hy.1, connectedComponentIn_subset _ _ hy.2⟩
  let : CompactSpace ↥(A ∩ B) := isCompact_iff_compactSpace.mp hk
  rw [connectedComponentIn_eq_image hx, connectedComponent_eq_iInter_isClopen]
  refine ⟨⟨y, hy'⟩, mem_iInter.mpr ?_, rfl⟩
  rintro ⟨C, hc, hxc⟩
  by_contra hyc
  refine not_disjoint_of_mem_connectedComponentIn_of_isClosed_cover ha hb hab hx hy
    ((ha.inter hb).isClosedMap_subtypeVal _ hc.isClosed)
    ((ha.inter hb).isClosedMap_subtypeVal _ hc.compl.isClosed) ?_
    ⟨⟨x, hx⟩, hxc, rfl⟩ ⟨⟨y, hy'⟩, hyc, rfl⟩ ?_
  · rw [← image_union, union_compl_self, image_univ, Subtype.range_val]
  · exact (disjoint_image_iff Subtype.val_injective).mpr disjoint_compl_right

end TopologyByExample
