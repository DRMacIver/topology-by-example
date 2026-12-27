/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecCompactSets
public import TopologyByExample.Cardinals.CountableExtent
public import TopologyByExample.Cardinals.StandardQualitative

/-!
# Cardinal estimates using isolated points

For a discrete subset of a T_D nodec space, bound the part consisting of isolated
points by cellularity and the rest by extent. Dense isolated points give a
π-base and control local π-bases as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Cardinal Topology

namespace TopologyByExample.Cardinals

universe u

variable {X : Type u} [TopologicalSpace X]

/-- In a T_D nodec space, cellularity and extent together bound spread. -/
theorem spread_le_of_cellularity_extent [TDSpace X] (hn : NodecSpace X)
    {κ : Cardinal.{u}} (hc : cellularity X ≤ κ) (he : extent X ≤ κ) : spread X ≤ κ := by
  have hk := (aleph0_le_cellularity X).trans hc
  refine (spread_le_iff hk).mpr fun D hd ↦ ?_
  let I := {x : X | IsOpen ({x} : Set X)}
  have hi : #(D ∩ I : Set X) ≤ κ :=
    (Standard.mk_le_cellularity_of_isolated (f := (Subtype.val : (D ∩ I : Set X) → X))
      Subtype.val_injective fun d ↦ d.property.2).trans hc
  have hd' : IsDiscrete (D \ I) := hd.mono sdiff_subset
  have hr : #(D \ I : Set X) ≤ κ :=
    (mk_le_extent (hn.closed_of_discrete hd' fun _ hx ↦ hx.2) hd').trans he
  have h := (mk_union_le _ _).trans ((add_le_add hi hr).trans (add_eq_self hk).le)
  rwa [inter_union_sdiff] at h

/-- In a crowded T_D nodec space every discrete subset is closed. -/
theorem spread_le_extent_of_no_isolated [TDSpace X] (hn : NodecSpace X)
    (hi : ¬ HasIsolatedPoint X) : spread X ≤ extent X :=
  (spread_le_iff (aleph0_le_extent X)).mpr fun _ hd ↦
    mk_le_extent (hn.closed_of_discrete hd fun x _ hx ↦ hi ⟨x, hx⟩) hd

/-- In a resolvable T_D nodec space, extent already measures spread. -/
theorem spread_le_extent_of_resolvable [TDSpace X] (hn : NodecSpace X)
    (hr : ResolvableSpace X) : spread X ≤ extent X :=
  spread_le_extent_of_no_isolated hn hr.no_isolated

/-- Open singletons form a π-base whenever the isolated points are dense. -/
theorem piWeight_le_cellularity_of_denseIsolated (h : DenseIsolatedPoints X) :
    piWeight X ≤ cellularity X := by
  let D := {x : X | IsOpen ({x} : Set X)}
  have hd : #D ≤ cellularity X :=
    Standard.mk_le_cellularity_of_isolated (f := (Subtype.val : D → X))
      Subtype.val_injective (fun d ↦ d.property)
  refine (piWeight_le_iff (aleph0_le_cellularity X)).mpr
    ⟨(fun x ↦ ({x} : Set X)) '' D, ⟨?_, ?_⟩, mk_image_le.trans hd⟩
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨hx, singleton_nonempty _⟩
  intro U ho hn
  obtain ⟨x, hx, hi⟩ := DenseIsolatedPoints.iff.mp h U ho hn
  exact ⟨_, mem_image_of_mem _ (show x ∈ D from hi), singleton_subset_iff.mpr hx⟩

/-- Tightness controls local π-bases of isolated points. -/
theorem piCharacter_le_tightness_of_denseIsolated (h : DenseIsolatedPoints X) :
    piCharacter X ≤ tightness X := by
  apply Standard.piCharacter_le_of_closure (aleph0_le_tightness X)
  intro x _
  obtain ⟨D, hs, hd, hx⟩ := (tightness_le_iff (X := X)
    (aleph0_le_tightness X)).mp le_rfl _ x (h x)
  exact ⟨D, hd, fun _ hx ↦ hs hx, hx⟩

/-- The countable version of the cellularity and extent bound. -/
theorem countableSpread_of_nodec [TDSpace X] (hn : NodecSpace X)
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    CountableSpread X :=
  spread_eq_aleph0_iff.mp (le_antisymm (spread_le_of_cellularity_extent hn
    (cellularity_eq_aleph0_iff.mpr hc).le (extent_eq_aleph0_iff.mpr he).le) (aleph0_le_spread X))

/-- Countable extent suffices in the absence of isolated points. -/
theorem countableSpread_of_nodec_no_isolated [TDSpace X] (hn : NodecSpace X)
    (hi : ¬ HasIsolatedPoint X) (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    CountableSpread X :=
  spread_eq_aleph0_iff.mp (le_antisymm ((spread_le_extent_of_no_isolated hn hi).trans_eq
    (extent_eq_aleph0_iff.mpr he)) (aleph0_le_spread X))

/-- The countable chain condition makes the π-base of isolated points countable. -/
theorem countablePiWeight_of_denseIsolated (h : DenseIsolatedPoints X)
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : CountablePiWeight X :=
  piWeight_eq_aleph0_iff.mp (le_antisymm ((piWeight_le_cellularity_of_denseIsolated h).trans_eq
    (cellularity_eq_aleph0_iff.mpr hc)) (aleph0_le_piWeight X))

/-- Countable tightness suffices for countable π-character when isolated points are dense. -/
theorem countablePiCharacter_of_denseIsolated [CountablyTightSpace X] (h : DenseIsolatedPoints X) :
    CountablePiCharacter X :=
  piCharacter_eq_aleph0_iff.mp (le_antisymm ((piCharacter_le_tightness_of_denseIsolated h).trans_eq
    (tightness_eq_aleph0_iff.mpr inferInstance)) (aleph0_le_piCharacter X))

end TopologyByExample.Cardinals
