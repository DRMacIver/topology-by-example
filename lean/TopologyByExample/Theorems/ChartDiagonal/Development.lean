/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.RegularGDeltaSequences
public import TopologyByExample.Theorems.LocalActionsFrontier
public import Mathlib.Topology.Connected.LocallyConnected
import all TopologyByExample.Theorems.LocalActionsFrontier

/-!
# From closed sections of the diagonal to a development

At a fixed point the complements of the closed sections cover the
compact frontier of a small neighbourhood. After imposing the finitely
many corresponding diagonal tests, a connected member of a cover
cannot cross that frontier.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

open HomeoGroups

variable {X : Type*} [TopologicalSpace X]

/-- Open neighbourhoods of the diagonal whose vertical sections
isolate each point after taking closures. -/
def ClosedSections (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ G : ℕ → Set (X × X), (∀ n, IsOpen (G n) ∧ Set.diagonal X ⊆ G n) ∧
    ∀ x y : X, (∀ n, y ∈ closure {z | (x, z) ∈ G n}) → x = y

theorem closedSections (h : RegularGDeltaDiagonal X) : ClosedSections X := by
  obtain ⟨G, ho, he⟩ := IsRegularGDelta.sequence h
  refine ⟨G, ho, fun x y hy ↦ he.subset (show (x, y) ∈ ⋂ n, closure (G n) from
    mem_iInter.mpr fun n ↦ ?_)⟩
  have hmap : MapsTo (fun z ↦ (x, z)) {z | (x, z) ∈ G n} (G n) := fun _ h ↦ h
  exact hmap.closure (continuous_const.prodMk continuous_id) (hy n)

/-- Closed sections already separate distinct points by disjoint
open neighbourhoods. -/
theorem ClosedSections.hausdorff (h : ClosedSections X) : T2Space X := by
  obtain ⟨G, ho, he⟩ := h
  constructor
  intro x y hxy
  obtain ⟨i, hi⟩ := not_forall.mp (mt (he x y) hxy)
  let V := {z | (x, z) ∈ G i}
  have hv : IsOpen V := (ho i).1.preimage (continuous_const.prodMk continuous_id)
  exact ⟨V, (closure V)ᶜ, hv, isClosed_closure.isOpen_compl, (ho i).2 rfl, hi,
    disjoint_left.mpr fun _ hx hy ↦ hy (subset_closure hx)⟩

variable [LocallyConnectedSpace X]

private theorem connected_square {G : Set (X × X)} {x : X} (hg : G ∈ 𝓝 (x, x)) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ IsPreconnected V ∧ V ×ˢ V ⊆ G := by
  obtain ⟨U, hu, hx, hh⟩ := exists_nhds_square hg
  obtain ⟨V, hv, ho, hp, hc⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp inferInstance x U (hu.mem_nhds hx)
  exact ⟨V, ho, hp, hc.isPreconnected, (Set.prod_mono hv hv).trans hh⟩

/-- On a locally connected space with a compact-frontier basis, closed
sections that isolate points suffice for developability. -/
theorem ClosedSections.developable (h : ClosedSections X) (hr : CompactFrontierBasis X) :
    Develop.Developable X := by
  obtain ⟨G, ho, he⟩ := h
  have hv (n : ℕ) (x : X) : ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ IsPreconnected V ∧
      V ×ˢ V ⊆ ⋂ i ≤ n, G i := by
    apply connected_square
    exact ((finite_le_nat n).isOpen_biInter (fun i _ ↦ (ho i).1)).mem_nhds
      (mem_iInter₂.mpr fun i _ ↦ (ho i).2 rfl)
  choose V hv hx hc hs using hv
  refine ⟨V, fun n x ↦ ⟨hv n x, hx n x⟩, fun x U hu ↦ ?_⟩
  obtain ⟨W, hw, hw', hxw⟩ := mem_nhds_iff.mp hu
  obtain ⟨B, hb, hxb, hsB, hk⟩ := hr x W hw' hxw
  let T (i : ℕ) := (closure {z | (x, z) ∈ G i})ᶜ
  have hT : frontier B ⊆ ⋃ i, T i := by
    intro y hy
    by_contra hn
    have ha : x = y := he x y fun i ↦ by
      by_contra hm
      exact hn (mem_iUnion.mpr ⟨i, hm⟩)
    exact hy.2 (hb.interior_eq.symm ▸ (ha ▸ hxb))
  obtain ⟨F, hF⟩ := hk.elim_finite_subcover T (fun _ ↦ isClosed_closure.isOpen_compl) hT
  obtain ⟨n, hn⟩ := F.finite_toSet.bddAbove
  refine ⟨n, fun y hy z hz ↦ hw (hsB ?_)⟩
  by_contra hz'
  obtain ⟨q, hq, hq'⟩ := CompactFrontierBasis.meets hb (hc n y)
    ⟨x, hy, hxb⟩ ⟨z, hz, hz'⟩
  obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp (hF hq')
  exact hi' (subset_closure (mem_iInter₂.mp (hs n y (show (x, q) ∈ V n y ×ˢ V n y from
    ⟨hy, hq⟩)) i (hn hi)))

/-- In the presence of compact neighbourhoods the frontier condition
is automatic. -/
theorem ClosedSections.development [WeaklyLocallyCompactSpace X] (h : ClosedSections X) :
    Develop.Developable X := by
  have := h.hausdorff
  apply h.developable
  intro x U hu hx
  obtain ⟨K, hk, hxk, hs⟩ := exists_compact_subset hu hx
  exact ⟨interior K, isOpen_interior, hxk, interior_subset.trans hs,
    hk.of_isClosed_subset isClosed_frontier
      (frontier_subset_closure.trans (closure_minimal interior_subset hk.isClosed))⟩

/-- A locally connected space with compact neighbourhoods and a regular
Gδ diagonal has a development. -/
theorem developable [WeaklyLocallyCompactSpace X] (h : RegularGDeltaDiagonal X) :
    Develop.Developable X := (closedSections h).development

end TopologyByExample.ChartDiagonal
