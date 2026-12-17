/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.MillerConeBlowUp
public import TopologyByExample.Theorems.Consolidated.HomogeneousED
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Extremal disconnectedness and countable tightness

A common closure point of separated subsets would already be visible on
countable subsets. In a regular extremally disconnected space this is impossible.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [RegularSpace X] [ExtremallyDisconnected X]
  [CountablyTightSpace X]

/-- Separated sets have disjoint closures in a regular, countably tight,
extremally disconnected space. -/
theorem disjoint_closure_of_separated_countablyTight {A B : Set X}
    (h₁ : Disjoint (closure A) B) (h₂ : Disjoint A (closure B)) :
    Disjoint (closure A) (closure B) := by
  refine disjoint_left.mpr fun x hx hy ↦ ?_
  obtain ⟨C, hc, hc', hxc⟩ := CountablyTightSpace.out A x hx
  obtain ⟨D, hd, hd', hxd⟩ := CountablyTightSpace.out B x hy
  obtain ⟨a, ha⟩ := hc'.exists_eq_range (closure_nonempty_iff.mp ⟨x, hxc⟩)
  obtain ⟨b, hb⟩ := hd'.exists_eq_range (closure_nonempty_iff.mp ⟨x, hxd⟩)
  rw [← image_univ] at ha hb
  subst C D
  have h := OpenProblems.Solutions.HomogeneousED.disjoint_closure_image_of_separated
    (a := a) (b := b) (S := univ) (T := univ)
    (fun n hn h ↦ disjoint_left.mp h₂ (hc (mem_image_of_mem a hn)) (closure_mono hd h))
    (fun n hn h ↦ disjoint_left.mp h₁ (closure_mono hc h) (hd (mem_image_of_mem b hn)))
  exact disjoint_left.mp h hxc hxd

/-- Normality now suffices for complete normality. -/
theorem completelyNormal_of_extremallyDisconnected_countablyTight [NormalSpace X] :
    CompletelyNormalSpace X := by
  refine ⟨fun A B h₁ h₂ ↦ ?_⟩
  have h := normal_separation isClosed_closure isClosed_closure
    (disjoint_closure_of_separated_countablyTight h₁ h₂)
  exact (separatedNhds_iff_disjoint.mp h).mono (nhdsSet_mono subset_closure)
    (nhdsSet_mono subset_closure)

/-- Each point admits a neighbourhood meeting any given discrete set in
only countably many points. A Lindelöf cover gives countable spread. -/
theorem countableSpread_of_extremallyDisconnected_countablyTight [LindelofSpace X] :
    CountableSpread X := by
  refine ⟨fun A ha ↦ ?_⟩
  have aux {C D : Set X} (hc : C ⊆ A) (hd : D ⊆ A) (h : Disjoint C D) :
      Disjoint C (closure D) := by
    refine disjoint_left.mpr fun x hx hy ↦ ?_
    obtain ⟨U, ho, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp ha x (hc hx)
    obtain ⟨z, hz, hd'⟩ := mem_closure_iff.mp hy U ho
      ((show x ∈ U ∩ A from he.symm ▸ mem_singleton x).1)
    have hzx : z = x := show z ∈ ({x} : Set X) from he ▸ (show z ∈ U ∩ A from ⟨hz, hd hd'⟩)
    exact disjoint_left.mp h hx (hzx ▸ hd')
  have local_cover (x : X) : ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ (V ∩ A).Countable := by
    by_cases h : x ∈ closure A
    · obtain ⟨C, hc, hcount, hx⟩ := CountablyTightSpace.out A x h
      have hd : Disjoint C (A \ C) := disjoint_left.mpr fun _ hm hn ↦ hn.2 hm
      have hsep := disjoint_closure_of_separated_countablyTight
        (aux sdiff_subset hc hd.symm).symm (aux hc sdiff_subset hd)
      refine ⟨_, isClosed_closure.isOpen_compl, disjoint_left.mp hsep hx,
        hcount.mono fun y hy ↦ ?_⟩
      by_contra hn
      exact hy.1 (subset_closure ⟨hy.2, hn⟩)
    exact ⟨_, isClosed_closure.isOpen_compl, h,
      countable_empty.mono fun _ hy ↦ (hy.1 (subset_closure hy.2)).elim⟩
  choose V ho hv hc using local_cover
  obtain ⟨s, hs, hcov⟩ := isLindelof_univ.elim_countable_subcover V ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hv x⟩)
  refine (hs.biUnion fun x _ ↦ hc x).mono fun y hy ↦ ?_
  obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.mp (hcov (mem_univ y))
  exact mem_iUnion₂.mpr ⟨x, hx, hyx, hy⟩

end TopologyByExample
