/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.Primitive
public import TopologyByExample.Spaces.KanThurston.Holonomy

/-!
# Trivialising a flat labelling on a simply connected order

Transport from a chosen point gives a primitive independent of the path
used. Equality of two normalised primitives propagates along comparable
pairs, and hence on the whole order by connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.KanThurston

open FinitePoset FinitePoset.EdgePath CategoryTheory Set

variable {J G : Type} [PartialOrder J] [TopologicalSpace J] [Topology.IsUpperSet J] [Group G]

theorem Flat.Primitive.unique [PreconnectedSpace J] {L : Flat J G} {l : J} {u v : J → G}
    (hu : L.Primitive l u) (hv : L.Primitive l v) : u = v := by
  let S : Set J := {x | u x = v x}
  have he {x y : J} (h : x ≤ y) : y ∈ S ↔ x ∈ S := by
    change u y = v y ↔ u x = v x
    rw [hu.2 h, hv.2 h, mul_right_inj]
  have hc : IsClopen S :=
    ⟨isOpen_compl_iff.mp (Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
      fun _ _ h hx hy ↦ hx ((he h).mp hy)),
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun _ _ h ↦ (he h).mpr⟩
  have hall : S = univ := (isClopen_iff.mp hc).resolve_left
    (show S.Nonempty from ⟨l, hu.1.trans hv.1.symm⟩).ne_empty
  exact funext fun x ↦ show x ∈ S from hall.symm ▸ mem_univ x

/-- All flat labellings on a simply connected upper set space split. -/
theorem splits_of_simplyConnected (J : Type) [PartialOrder J] [TopologicalSpace J]
    [Topology.IsUpperSet J] [SimplyConnectedSpace J] : Splits J := by
  intro G _ L l
  let p (j : J) : FundamentalGroupoid.mk l ⟶ FundamentalGroupoid.mk j :=
    FundamentalGroupoid.fromPath (.mk (PathConnectedSpace.somePath l j))
  have hs (x y : J) : Subsingleton (FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y) :=
    (simply_connected_iff_paths_homotopic.mp inferInstance).2 x y
  let u (j : J) : G := L.hol.map (p j)
  have hu : L.Primitive l u := by
    constructor
    · have h : p l = 𝟙 _ := (hs l l).elim _ _
      unfold u
      rw [h, L.hol.map_id]
      rfl
    intro x y h
    have he : p y = p x ≫ chartArrow x le_rfl h := (hs l y).elim _ _
    have hc : (L.hol.map (chartArrow x le_rfl h) : G) = L.step h := by
      rw [Flat.hol, holonomy_map_chartArrow, eps_self, mul_one]
      rcases h.eq_or_lt with rfl | k
      · rw [eps_self, L.unit, inv_one]
      rw [eps_of_lt _ k, inv_inv]
    unfold u
    rw [he, L.hol.map_comp, SingleObj.comp_as_mul, hc]
  exact ⟨u, hu, fun _ hv ↦ hv.unique hu⟩

end TopologyByExample.KanThurston
