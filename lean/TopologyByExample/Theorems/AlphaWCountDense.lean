/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.SeparationMore

/-!
# Regular open neighbourhoods of a point in a locally separable W-space

Take a countable dense set in a neighbourhood. The W-game gives a
countable base of traces at the point. The interiors of their closures
are cofinal among the regular open neighbourhoods at the point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WSpace

variable {X : Type*} [TopologicalSpace X] [WSpace X] [hl : LocallySeparableSpace X]

/-- Each regular open neighbourhood contains one of a fixed countable
family of regular open neighbourhoods. -/
theorem regular_open_sequence (x : X) :
    ∃ U : ℕ → Set X, (∀ n, IsRegularOpen (U n) ∧ x ∈ U n) ∧
      ∀ V ∈ 𝓝 x, ∃ n, U n ⊆ interior (closure V) := by
  obtain ⟨N, hn, hs⟩ := hl.out x
  obtain ⟨A, ha, hd⟩ := exists_countable_dense N
  let D := Subtype.val '' A
  have hc : closure D ∈ 𝓝 x := by
    apply mem_of_superset hn
    intro y hy
    exact map_mem_closure continuous_subtypeVal (hd (⟨y, hy⟩ : N))
      (fun _ h ↦ mem_image_of_mem _ h)
  have := countably_generated x D (ha.image _)
  obtain ⟨B, hb⟩ := (𝓝[D] x).exists_antitone_basis
  refine ⟨fun n ↦ interior (closure (B n)), fun n ↦ ⟨isRegularOpen_interior_closure _, ?_⟩,
    fun V hv ↦ ?_⟩
  · obtain ⟨W, hw, hs⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp (hb.mem n)
    apply mem_interior_iff_mem_nhds.mpr
    refine mem_of_superset (inter_mem (interior_mem_nhds.mpr hw) hc) fun y hy ↦ ?_
    apply mem_closure_iff.mpr
    intro G hg hyG
    obtain ⟨z, ⟨hz, hz'⟩, hzD⟩ := mem_closure_iff.mp hy.2 _
      (hg.inter isOpen_interior) ⟨hyG, hy.1⟩
    exact ⟨z, hz, hs ⟨interior_subset hz', hzD⟩⟩
  obtain ⟨n, hn⟩ := hb.mem_iff.mp (mem_nhdsWithin_of_mem_nhds hv)
  exact ⟨n, interior_mono (closure_mono hn)⟩

/-- The countable family is a neighbourhood base wherever regular open
neighbourhoods suffice. -/
theorem countable_at (x : X)
    (h : ∀ V ∈ 𝓝 x, ∃ W ∈ 𝓝 x, interior (closure W) ⊆ V) :
    (𝓝 x).IsCountablyGenerated := by
  obtain ⟨U, hu, hb⟩ := regular_open_sequence x
  suffices (𝓝 x).HasBasis (fun _ ↦ True) U from this.isCountablyGenerated
  rw [hasBasis_iff]
  intro V
  refine ⟨fun hv ↦ ?_, fun ⟨n, _, hn⟩ ↦
    mem_of_superset ((hu n).1.isOpen.mem_nhds (hu n).2) hn⟩
  obtain ⟨W, hw, hs⟩ := h V hv
  obtain ⟨n, hn⟩ := hb W hw
  exact ⟨n, trivial, hn.trans hs⟩

/-- Semiregularity suffices for first countability. -/
theorem first_semiregular [SemiregularSpace X] : FirstCountableTopology X := by
  constructor
  intro x
  apply countable_at
  intro V hv
  obtain ⟨W, hw, hx, hs⟩ := SemiregularSpace.isTopologicalBasis.mem_nhds_iff.mp hv
  exact ⟨W, (SemiregularSpace.isTopologicalBasis.isOpen hw).mem_nhds hx, by
    rwa [show interior (closure W) = W from hw]⟩

/-- In a semi-Hausdorff space the countable family isolates the point. -/
theorem gdelta_semi [SemiHausdorffSpace X] (x : X) : IsGδ ({x} : Set X) := by
  obtain ⟨U, hu, hb⟩ := regular_open_sequence x
  have hi : ⋂ n, U n = {x} := by
    refine subset_antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr
      (mem_iInter.mpr fun n ↦ (hu n).2))
    by_contra hne
    obtain ⟨V, hv, hx, hny⟩ := SemiHausdorffSpace.out
      (show x ≠ y from Ne.symm (show y ≠ x from hne))
    obtain ⟨n, hn⟩ := hb V (hv.isOpen.mem_nhds hx)
    rw [isRegularOpen_iff.mp hv] at hn
    exact hny (hn (mem_iInter.mp hy n))
  rw [← hi]
  exact IsGδ.iInter (fun n ↦ (hu n).1.isOpen.isGδ)

end TopologyByExample.WSpace
