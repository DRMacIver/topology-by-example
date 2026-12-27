/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveCompactClosure
public import TopologyByExample.Theorems.CantorCopies

/-!
# Scattered pseudocompact subspaces

In functionally Hausdorff spaces an injection into a cube lets us
pass scatteredness of compact closures to pseudocompact subspaces.
The projective Rothberger property therefore excludes Cantor copies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.ProjectivelyRothberger

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [FunctionallyHausdorffSpace X]

/-- Every pseudocompact space mapping continuously and injectively
into a projectively Rothberger functionally Hausdorff space is scattered. -/
theorem scattered_of_injective [PseudocompactSpace Y] (h : ProjectivelyRothberger X)
    {p : Y → X} (hp : Continuous p) (hi : Injective p) : ScatteredSpace Y := by
  let e (x : X) (f : C(X, unitInterval)) := f x
  have he : Continuous e := continuous_pi fun f ↦ f.continuous
  have hi' : Injective e := by
    intro x y hxy
    by_contra hn
    obtain ⟨f, hx, hy⟩ := FunctionallyHausdorffSpace.exists_continuousMap x y hn
    have hf : f x = f y := congrFun hxy f
    exact zero_ne_one (hx.symm.trans (hf.trans hy))
  have := h.scattered_closure hp he
  let i : Y → closure (range (e ∘ p)) := fun y ↦
    ⟨e (p y), subset_closure (mem_range_self y)⟩
  have hc : Continuous i := (he.comp hp).subtype_mk _
  exact ScatteredSpace.of_injective
    (fun _ _ h' ↦ hi (hi' (congrArg Subtype.val h'))) hc

/-- In particular a pseudocompact space of this kind is scattered. -/
theorem scattered [PseudocompactSpace X] (h : ProjectivelyRothberger X) :
    ScatteredSpace X :=
  h.scattered_of_injective continuous_id injective_id

/-- All compact subspaces are scattered. -/
theorem compact_scattered (h : ProjectivelyRothberger X) {K : Set X} (hk : IsCompact K) :
    ScatteredSpace K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  exact h.scattered_of_injective continuous_subtypeVal Subtype.val_injective

/-- There is no Cantor copy. -/
theorem not_containsCantorSet (h : ProjectivelyRothberger X) : ¬ContainsCantorSet X := by
  rintro ⟨f, hf⟩
  exact ContainsCantorSet.not_scattered_cantor
    (h.scattered_of_injective hf.continuous hf.injective)

/-- With compact neighbourhoods scatteredness holds globally. -/
theorem scattered_of_weaklyLocallyCompact [WeaklyLocallyCompactSpace X]
    (h : ProjectivelyRothberger X) : ScatteredSpace X := by
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  obtain ⟨x, hx⟩ := hs
  obtain ⟨K, hk, hxk⟩ := exists_compact_mem_nhds x
  have := h.compact_scattered hk
  have hi : (interior K ∩ S).Nonempty := ⟨x, mem_interior_iff_mem_nhds.mpr hxk, hx⟩
  have he : interior K ∩ S ⊆ range (Subtype.val : K → X) := by
    rw [Subtype.range_coe]
    exact inter_subset_left.trans interior_subset
  obtain ⟨y, hy, U, hu, hy'⟩ := ScatteredSpace.exists_isolated_of_isEmbedding
    IsEmbedding.subtypeVal he hi
  exact ⟨y, hy.2, U ∩ interior K, Filter.inter_mem hu (isOpen_interior.mem_nhds hy.1),
    fun _ hz ↦ hy' ⟨hz.1.1, hz.1.2, hz.2⟩⟩

end TopologyByExample.ProjectivelyRothberger
