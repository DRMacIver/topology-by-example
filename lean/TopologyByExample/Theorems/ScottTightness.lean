/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
import Mathlib.Tactic.TypeStar

/-!
# Countable tightness in Scott spaces and C-spaces

Under countable tightness every point in the closure of a directed set is the
limit of a sequence from that set. In the Scott topology this suffices to
test closedness by sequences. In a C-space, countable tightness gives
a countable local base of interiors of principal upper sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [CountablyTightSpace X]

/-- In a countably tight space a set directed in the specialisation preorder
has the same closure and sequential closure. -/
theorem seqClosure_eq_closure_of_directedOn_specLE {D : Set X} (hd : DirectedOn SpecLE D) :
    seqClosure D = closure D := by
  refine seqClosure_subset_closure.antisymm fun s hs ↦ ?_
  obtain ⟨B, hsub, hcount, hsB⟩ := CountablyTightSpace.out D s hs
  obtain ⟨e, rfl⟩ := hcount.exists_eq_range (closure_nonempty_iff.mp ⟨s, hsB⟩)
  have he (n : ℕ) : e n ∈ D := hsub (mem_range_self n)
  have step (n : ℕ) (a : D) : ∃ b : D, SpecLE a.val b.val ∧ SpecLE (e n) b.val := by
    obtain ⟨b, hb, hab, heb⟩ := hd a.val a.property (e n) (he n)
    exact ⟨⟨b, hb⟩, hab, heb⟩
  choose advance hn he' using step
  let u : ℕ → D := Nat.rec ⟨e 0, he 0⟩ advance
  have hm (i j : ℕ) (h : i ≤ j) : SpecLE (u i).val (u j).val := by
    induction j, h using Nat.le_induction with
    | base => exact specLE_refl _
    | succ j _ ih => exact ih.trans (hn j (u j))
  refine ⟨fun i ↦ (u i).val, fun i ↦ (u i).property, tendsto_nhds.mpr ?_⟩
  intro U ho hsu
  obtain ⟨_, hu, i, rfl⟩ := mem_closure_iff.mp hsB U ho hsu
  refine eventually_atTop.mpr ⟨i + 1, fun j h ↦ ?_⟩
  have hle : SpecLE (e i) (u (i + 1)).val := he' i (u i)
  exact specLE_iff_forall_isOpen.mp (hle.trans (hm _ j h)) U ho hu

/-- Every countably tight space with the Scott topology of its specialisation
preorder is sequential. -/
theorem sequential_of_countablyTight_scott [ScottTopologySpace X] : SequentialSpace X where
  isClosed_of_seq C hc := by
    apply isOpen_compl_iff.mp
    apply (ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mpr
    constructor
    · refine isSaturated_iff_forall_specLE.mpr fun a ha b hab hb ↦ ha ?_
      refine hc (x := fun _ ↦ b) (fun _ ↦ hb) (tendsto_nhds.mpr fun U ho hU ↦ ?_)
      exact Eventually.of_forall fun _ ↦ specLE_iff_forall_isOpen.mp hab U ho hU
    intro D hn hd s hs hsc
    have hcl : s ∈ closure D := by
      refine mem_closure_iff.mpr fun U ho hsu ↦ ?_
      rw [inter_comm]
      exact ((ScottTopologySpace.isOpen_iff_isScottOpenSpec U).mp ho).2 D hn hd s hs hsu
    rw [← seqClosure_eq_closure_of_directedOn_specLE hd] at hcl
    obtain ⟨u, hu, ht⟩ := hcl
    by_contra h
    exact hsc (hc (fun i ↦ by_contra fun hi ↦ h ⟨u i, hu i, hi⟩) ht)

/-- A countably tight C-space is first countable. -/
theorem firstCountableTopology_of_cSpace_countablyTight [CSpace X] : FirstCountableTopology X where
  nhds_generated_countable x := by
    let A := {y : X | x ∈ interior (saturation {y})}
    have hx : x ∈ closure A := mem_closure_iff.mpr fun U ho hxU ↦
      CSpace.exists_mem_interior_saturation U ho x hxU
    obtain ⟨B, hsub, hcount, hxB⟩ := CountablyTightSpace.out A x hx
    suffices (𝓝 x).HasCountableBasis (· ∈ B) (fun y ↦ interior (saturation {y})) from
      this.isCountablyGenerated
    refine ⟨⟨fun U ↦ ?_⟩, hcount⟩
    constructor
    · intro hU
      obtain ⟨V, hVU, ho, hxV⟩ := mem_nhds_iff.mp hU
      obtain ⟨y, hyV, hyB⟩ := mem_closure_iff.mp hxB V ho hxV
      have hs : saturation {y} ⊆ V := fun _ hz ↦ hz V ⟨ho, singleton_subset_iff.mpr hyV⟩
      exact ⟨y, hyB, interior_subset.trans (hs.trans hVU)⟩
    · rintro ⟨y, hyB, hyU⟩
      exact mem_nhds_iff.mpr ⟨_, hyU, isOpen_interior, hsub hyB⟩

end TopologyByExample
