/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.General.Bundle19
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps

/-!
# Neighbourhood contractions, open components and small paths

A relative contraction gives paths between the points of its domain, inside
the target. Its tracks also identify parallel paths up to homotopy in the
target. In Hausdorff spaces the closed arc inside a nonconstant path gives
obstructions to local countability and Rothberger selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.LocalHomotopy

namespace TopologyByExample.ForbiddenTriples

universe u

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Open path components which are singletons give the discrete topology. -/
theorem a2_1 (X : Type u) [TopologicalSpace X] (h : OpenPathComponents X)
    (hd : TotallyPathDisconnectedSpace X) (hn : ¬DiscreteTopology X) : False := by
  apply hn
  refine discreteTopology_iff_isOpen_singleton.2 fun x ↦ ?_
  have he : pathComponent x = {x} :=
    eq_singleton_iff_unique_mem.mpr ⟨mem_pathComponent_self x,
      fun y hy ↦ (hd.eq_of_joined x y hy).symm⟩
  exact he ▸ paths_iff.mp h x

/-- Open connected components which are singletons give the discrete topology. -/
theorem a2_2 (X : Type u) [TopologicalSpace X] (h : OpenComponents X)
    (hd : TotallyDisconnectedSpace X) (hn : ¬DiscreteTopology X) : False := by
  apply hn
  refine discreteTopology_iff_isOpen_singleton.2 fun x ↦ ?_
  have he : connectedComponent x = {x} :=
    eq_singleton_iff_unique_mem.mpr ⟨mem_connectedComponent,
      fun _ hy ↦ isPreconnected_connectedComponent.subsingleton hy mem_connectedComponent⟩
  exact he ▸ components_iff.mp h x

/-- When every path component is open, connectedness forces path connectedness. -/
theorem a2_3 (X : Type u) [TopologicalSpace X] (h : OpenPathComponents X)
    (hc : PreconnectedSpace X) (hn : ¬PathPreconnectedSpace X) : False := by
  apply hn
  refine ⟨fun x y ↦ ?_⟩
  have ho := paths_iff.mp h
  have hcl : IsClosed (pathComponent x) := by
    rw [← isOpen_compl_iff]
    refine isOpen_iff_mem_nhds.mpr fun z hz ↦ mem_of_superset
      ((ho z).mem_nhds (mem_pathComponent_self z)) fun w hw hxw ↦ ?_
    exact hz (Joined.trans hxw (Joined.symm hw))
  have hp : IsClopen (pathComponent x) := ⟨hcl, ho x⟩
  exact mem_pathComponent_iff.mp (hp.eq_univ (pathComponent.nonempty x) ▸ mem_univ y)

private theorem joined_image {f : C(X, Y)} (hf : f.Nullhomotopic) (x y : X) :
    Joined (f x) (f y) := by
  obtain ⟨z, ⟨H⟩⟩ := hf
  exact ⟨(H.evalAt x).trans (H.evalAt y).symm⟩

/-- A semilocal contraction puts its domain inside a path component. -/
theorem a2_4 (X : Type u) [TopologicalSpace X] (h : SemiContractible X)
    (hn : ¬OpenPathComponents X) : False := by
  apply hn
  rw [paths_iff]
  intro x
  refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
  obtain ⟨s, hs, hc⟩ := h y
  exact mem_of_superset hs fun z hz ↦
    Joined.trans hy (joined_image hc ⟨y, mem_of_mem_nhds hs⟩ ⟨z, hz⟩)

private theorem path_local (h : LocallyContractibleSpace X) : LocallyPathConnectedSpace X := by
  refine locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds.mpr fun x u hu hx ↦ ?_
  obtain ⟨s, hsu, hs, hc⟩ := h x u (hu.mem_nhds hx)
  exact mem_of_superset hs fun y hy ↦
    (joinedIn_iff_joined hx (hsu hy)).mpr
      (joined_image hc ⟨x, mem_of_mem_nhds hs⟩ ⟨y, hy⟩)

private theorem cancel_track {x y z : Y} (p q : Path x y) (r : Path y z)
    (h : (p.trans r).Homotopic (q.trans r)) : p.Homotopic q := by
  have hback (a : Path x y) : ((a.trans r).trans r.symm).Homotopic a :=
    (Path.Homotopic.trans_assoc a r r.symm).trans
      (((Path.Homotopic.refl a).hcomp (Path.Homotopic.trans_symm r)).trans
        (Path.Homotopic.trans_refl a))
  exact (hback p).symm.trans ((h.hcomp (.refl _)).trans (hback q))

private theorem kills_of_null {f : C(X, Y)} (hf : f.Nullhomotopic) : KillsLoops f := by
  obtain ⟨z, ⟨H⟩⟩ := hf
  intro x y p q
  refine cancel_track _ _ (H.evalAt y) ?_
  have he : p.map (ContinuousMap.const X z).continuous =
      q.map (ContinuousMap.const X z).continuous := Path.ext (funext fun _ ↦ rfl)
  have hp := Path.Homotopic.map_trans_evalAt H p
  rw [he] at hp
  exact hp.trans (Path.Homotopic.map_trans_evalAt H q).symm

/-- Classical local contractibility gives local path connectedness. -/
theorem a5_2 (X : Type u) [TopologicalSpace X] (h : LocallyContractibleSpace X)
    (hn : ¬LocallyPathConnectedSpace X) : False :=
  hn (path_local h)

/-- A relative contraction on a small path connected neighbourhood suffices for LC¹. -/
theorem a5_3 (X : Type u) [TopologicalSpace X] (h : LocallyContractibleSpace X)
    (hn : ¬LCOne X) : False := by
  have := path_local h
  apply hn
  intro x u hu
  obtain ⟨s, hsu, hs, hc⟩ := h x u hu
  obtain ⟨t, ⟨ht, hp⟩, hts⟩ := (path_connected_basis x).mem_iff.mp hs
  exact ⟨t, hts.trans hsu, ht, hp, kills_of_null (hc.comp_left (ContinuousMap.inclusion hts))⟩

/-- A closed arc cannot be locally countable. -/
theorem a6_1 (X : Type u) [TopologicalSpace X] (ht : T2Space X) (h : LocallyCountableSpace X)
    (hn : ¬TotallyPathDisconnectedSpace X) : False := by
  obtain ⟨f, hf⟩ := MapConsequences.closedArc hn
  have : LocallyCountableSpace unitInterval := LocallyCountableSpace.of_embedding hf.isEmbedding
  have : Countable unitInterval := LocallyCountableSpace.countable
  exact not_countable (α := unitInterval) inferInstance

/-- Restrict Rothberger selections to a closed arc and use the interval obstruction. -/
theorem a6_2 (X : Type u) [TopologicalSpace X] (ht : T2Space X)
    (h : CoverGames.Wins .point .one .sequence X)
    (hn : ¬TotallyPathDisconnectedSpace X) : False := by
  obtain ⟨f, hf⟩ := MapConsequences.closedArc hn
  let g : unitInterval → ℝ := fun t ↦ 5 * t.val
  have hg : Continuous g := by unfold g; fun_prop
  let r (x : X) := g (Function.invFun f x)
  have hr (t : unitInterval) : r (f t) = g t := by
    unfold r
    rw [Function.leftInverse_invFun hf.injective t]
  refine CoverGames.not_rothberger_on (f := r) (s := range f) ?_ ?_ h
  · intro a b
    have he : (range f)ᶜ ∪ r ⁻¹' Ioo a b = (f '' (g ⁻¹' (Ioo a b)ᶜ))ᶜ := by
      ext x
      by_cases hx : x ∈ range f
      · obtain ⟨t, rfl⟩ := hx
        simp [hf.injective.mem_set_image, hr]
      · exact iff_of_true (Or.inl hx) (fun ⟨t, _, ht⟩ ↦ hx ⟨t, ht⟩)
    rw [he]
    exact (hf.isClosedMap _ (isOpen_Ioo.isClosed_compl.preimage hg)).isOpen_compl
  · rintro t ⟨ht0, ht5⟩
    let x : unitInterval := ⟨t / 5, by constructor <;> linarith⟩
    exact ⟨f x, mem_range_self _, (hr x).trans (show 5 * (t / 5) = t by ring)⟩

end TopologyByExample.ForbiddenTriples
