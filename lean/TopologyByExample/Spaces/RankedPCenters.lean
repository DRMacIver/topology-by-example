/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPScan
public import TopologyByExample.Theorems.SparseTwin062

/-!
# A locally constant retraction for every neighbourhood assignment

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

variable {I X : Type} [TopologicalSpace X]

/-- Every assignment admits a locally constant choice of centres, fixing its range. -/
def Centres (X : Type) [TopologicalSpace X] : Prop :=
  ∀ U : X → Set X, (∀ x, x ∈ U x ∧ IsOpen (U x)) →
    ∃ r : X → X, (∀ x, x ∈ U (r x)) ∧ (∀ x, r (r x) = r x) ∧
      ∀ x, IsOpen {y | r y = r x}

theorem countable_centres (W : Set I) : Centres (Row (parts W)) := by
  classical
  intro U hu
  have h (S : Set I) (hs : S ∈ parts W) :
      ∃ K : Set I, K.Countable ∧ box (F := parts W) ⟨S, hs⟩ K ⊆ U ⟨S, hs⟩ :=
    isOpen_iff.mp (hu _).2 _ (hu _).1
  choose! L hl ha using h
  let K := fun S ↦ if S ∈ parts W then L S else ∅
  have hc (S) : (K S).Countable := by
    unfold K
    split
    · exact hl _ ‹_›
    exact countable_empty
  let r (x : Row (parts W)) : Row (parts W) :=
    ⟨output K x.val, x.mem.1.mono (output_subset K _), (output_subset K _).trans x.mem.2⟩
  refine ⟨r, fun x ↦ ?_, fun x ↦ ?_, fun x ↦ isOpen_iff.mpr ?_⟩
  · apply ha (r x).val (r x).mem
    have he : K (r x).val = L (r x).val := ite_eq_left (r x).mem
    rw [← he]
    exact (output_agree K _).symm.mono (inspected_output K x.mem.1)
  · exact Row.ext (output_eq K (output_agree K x.val))
  intro y hy
  refine ⟨inspected K y.val, inspected_countable K hc y.mem.1, fun z hz ↦ ?_⟩
  exact (show r z = r y from Row.ext (output_eq K hz)).trans hy

theorem Centres.isD [T1Space X] (h : Centres X) : VanDouwenDSpace X := by
  intro U hu
  obtain ⟨r, hr, he, ho⟩ := h U hu
  have fixed {x} (hx : x ∈ range r) : r x = x := by
    obtain ⟨y, rfl⟩ := hx
    exact he y
  have hc : IsClosed (range r) := by
    apply isOpen_compl_iff.mp
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    have hne : x ≠ r x := fun h ↦ hx ⟨x, h.symm⟩
    filter_upwards [(ho x).mem_nhds (show r x = r x from rfl),
      isClosed_singleton.isOpen_compl.mem_nhds hne] with y hy hn
    exact fun h ↦ hn ((fixed h).symm.trans hy)
  have hd : IsDiscrete (range r) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    intro x hx
    refine ⟨_, ho x, Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨rfl, hx⟩)⟩
    exact fun y h ↦ ((fixed h.2).symm.trans h.1).trans (fixed hx)
  exact ⟨range r, hc, hd,
    eq_univ_of_forall fun x ↦ mem_iUnion₂.mpr ⟨r x, mem_range_self x, hr x⟩⟩

end TopologyByExample.RankedP
