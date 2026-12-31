/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.LocalProperties

/-!
# Countable outer bases for compact sets

In a locally compact well-filtered space the ordinary neighbourhood filter
of a compact set is countably generated exactly when its saturation is
a countable intersection of open sets. No coherence assumption is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.FilteredCharacter

variable {X : Type*} [TopologicalSpace X] {K : Set X}

/-- Countable character detects a compact set up to saturation. -/
theorem compact_iff [LocallyCompactSpace X] [WellFilteredSpace X] (hk : IsCompact K) :
    (𝓝ˢ K).IsCountablyGenerated ↔ IsGδ (saturation K) := by
  constructor
  · intro hc
    obtain ⟨B, ho, hb⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
    refine isGδ_iff_eq_iInter_nat.mpr ⟨B, fun n ↦ (ho n).1, Subset.antisymm
      (subset_iInter fun i y hy ↦ hy _ (ho i)) ?_⟩
    intro y hy U hU
    obtain ⟨n, hn⟩ := hb.mem_iff.mp (hU.1.mem_nhdsSet.mpr hU.2)
    exact hn (mem_iInter.mp hy n)
  intro hg
  obtain ⟨V, hv, he⟩ := hg.eq_iInter_nat
  have hkv (n) : K ⊆ V n := (subset_saturation K).trans (he.subset.trans (iInter_subset V n))
  let P := {C : Set X // IsCompact C ∧ IsSaturated C ∧ K ⊆ interior C}
  have shrink (U : Set X) (hu : IsOpen U) (hs : K ⊆ U) : ∃ C : P, C.val ⊆ U := by
    obtain ⟨L, hl, hkl, hlu⟩ := exists_compact_between hk hu hs
    exact ⟨⟨saturation L, IsCompact.saturation hl, isSaturated_saturation L,
      hkl.trans (interior_mono (subset_saturation L))⟩, fun _ h ↦ h U ⟨hu, hlu⟩⟩
  choose f hf using fun (n : ℕ) (C : P) ↦ shrink (interior C.val ∩ V n)
    (isOpen_interior.inter (hv n)) (subset_inter C.property.2.2 (hkv n))
  let C : ℕ → P := Nat.rec (shrink univ isOpen_univ (subset_univ K)).choose f
  let F (n : ℕ) := (C n).val
  have hstep (n) : F (n + 1) ⊆ interior (F n) ∩ V n := hf n (C n)
  have ha : Antitone F := antitone_nat_of_succ_le fun i ↦
    (hstep i).trans (inter_subset_left.trans interior_subset)
  have hcap : ⋂₀ range F ⊆ saturation K := by
    rw [he]
    exact subset_iInter fun i y hy ↦ (hstep i (hy _ (mem_range_self (i + 1)))).2
  have hb : (𝓝ˢ K).HasBasis (fun _ ↦ True) F := by
    refine hasBasis_iff.mpr fun W ↦ ⟨fun hw ↦ ?_, ?_⟩
    · obtain ⟨U, ho, hs, ht⟩ := mem_nhdsSet_iff_exists.mp hw
      obtain ⟨_, ⟨i, rfl⟩, hi⟩ := WellFilteredSpace.exists_subset_of_sInter_subset
        (range F) (range_nonempty _) ha.directed_ge.directedOn_range
        (by rintro _ ⟨n, rfl⟩; exact ⟨(C n).property.1, (C n).property.2.1⟩) U ho
        (fun _ hy ↦ hcap hy U ⟨ho, hs⟩)
      exact ⟨i, trivial, hi.trans ht⟩
    rintro ⟨i, -, hi⟩
    exact mem_of_superset (isOpen_interior.mem_nhdsSet.mpr (C i).property.2.2)
      (interior_subset.trans hi)
  exact hb.isCountablyGenerated

/-- A pointwise version stated without separation assumptions. -/
theorem first_iff [LocallyCompactSpace X] [WellFilteredSpace X] :
    FirstCountableTopology X ↔ ∀ x : X, IsGδ (saturation ({x} : Set X)) := by
  simp_rw [← compact_iff isCompact_singleton, nhdsSet_singleton]
  exact ⟨fun _ _ ↦ inferInstance, fun h ↦ ⟨h⟩⟩

/-- The ordinary Gδ point assumption suffices. -/
theorem first_of_points [LocallyCompactSpace X] [WellFilteredSpace X]
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : FirstCountableTopology X := by
  apply first_iff.mpr
  intro x
  have he : saturation ({x} : Set X) = {x} := by
    obtain ⟨U, ho, hu⟩ := (hg x).eq_iInter_nat
    exact Subset.antisymm (fun y hy ↦ hu.symm.subset (mem_iInter.mpr fun n ↦
      hy _ ⟨ho n, hu.subset.trans (iInter_subset U n)⟩)) (subset_saturation _)
  rw [he]
  exact hg x

/-- If all closed sets are Gδ, points need not be closed. -/
theorem first_of_closed [LocallyCompactSpace X] [WellFilteredSpace X] [GDeltaSpace X] :
    FirstCountableTopology X := by
  apply first_iff.mpr
  intro x
  have he : saturation ({x} : Set X) = closure {x} := by
    refine Subset.antisymm ?_ ?_
    · obtain ⟨U, ho, hu⟩ := (GDeltaSpace.out (isClosed_closure (s := {x}))).eq_iInter_nat
      exact fun y hy ↦ hu.symm.subset (mem_iInter.mpr fun n ↦
        hy _ ⟨ho n, subset_closure.trans (hu.subset.trans (iInter_subset U n))⟩)
    intro y hy U hU
    obtain ⟨V, hv, he⟩ := (GDeltaSpace.out (isClosed_closure (s := {y}))).eq_iInter_nat
    have hxy : x ∈ closure {y} := by
      rw [he]
      exact mem_iInter.mpr fun n ↦ (specializes_iff_mem_closure.mpr hy).mem_open (hv n)
        (he.subset.trans (iInter_subset V n) (subset_closure (mem_singleton _)))
    exact (specializes_iff_mem_closure.mpr hxy).mem_open hU.1 (hU.2 rfl)
  rw [he]
  exact GDeltaSpace.out isClosed_closure

/-- Inside a countable neighbourhood one can exclude every point
outside the saturation separately. No separation axiom is needed. -/
theorem first_of_locallyCountable [LocallyCompactSpace X] [WellFilteredSpace X]
    [h : LocallyCountableSpace X] : FirstCountableTopology X := by
  apply first_iff.mpr
  intro x
  obtain ⟨D, hd, hc⟩ := h.out x
  let A := D \ saturation ({x} : Set X)
  have hx : x ∈ interior D := mem_interior_iff_mem_nhds.mpr hd
  have he : saturation ({x} : Set X) = interior D ∩ ⋂ y ∈ A, (closure {y})ᶜ := by
    refine Subset.antisymm (fun z hz ↦
      ⟨hz _ ⟨isOpen_interior, singleton_subset_iff.mpr hx⟩, mem_iInter₂.mpr fun y hy ↦ ?_⟩) ?_
    · intro hzy
      exact hy.2 fun U hu ↦ (specializes_iff_mem_closure.mpr hzy).mem_open hu.1 (hz U hu)
    rintro y ⟨hy, hi⟩
    exact by_contra fun hn ↦ mem_iInter₂.mp hi y ⟨interior_subset hy, hn⟩ (subset_closure rfl)
  rw [he]
  exact isOpen_interior.isGδ.inter (IsGδ.biInter_of_isOpen (hc.mono (show A ⊆ D from sdiff_subset))
    fun _ _ ↦ isClosed_closure.isOpen_compl)

end TopologyByExample.FilteredCharacter
