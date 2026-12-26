/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.AssignedVariable
public import TopologyByExample.Forcing.Capture.Iteration.Basic.LabelLaw
public import TopologyByExample.Forcing.Boolean.Evaluation
public import TopologyByExample.Forcing.Boolean.IndexedEval

/-!
# Selecting the label in a product extension

The original graph, the two generic filters and the evaluated table of
conditions determine the graph on the last forcing. This description uses
only the old conditions. The forcing extension with both factors can thus
compute the input graph for the prefix labelling table directly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan

open TransitiveModel CaptureEvents CapturePatterns TreePoset CaptureFormula

/-- Read the last entry of a condition through the table of evaluated names.
Missing final coordinates impose no restriction. -/
def LastSource (P X D L j y E q t : ZFSet.{u}) :=
  ∃ p ∈ P, restrict p j ∈ L ∧ At E (ZFSet.pair p y) t ∧
    (j ∈ dom p → q ⊆ apply D (apply X (apply p j)))

/-- The open graph on the final forcing as determined by the prefix generic.
Its domain of conditions is the union of the guides. -/
def LastGraph (I W P X D L j T E y F : ZFSet.{u}) :=
  (∀ v ∈ F, ∃ k ∈ I, ∃ q ∈ apply W k, ∃ t ∈ T, v = ZFSet.pair q t) ∧
    ∀ k ∈ I, ∀ q ∈ apply W k, ∀ t ∈ T, At F q t ↔ LastSource P X D L j y E q t

/-- Choose an index, a total slice and the corresponding label in the prefix table. -/
def SelectedLabel (V : Set ZFSet.{u}) (I W P R Y X D L s j T T' Z E z : ZFSet.{u}) :=
  z ∈ T' ∧ ∃ k ∈ I, ZFSet.pair j k ∈ s ∧ ∃ y ∈ Y, y ⊆ s ∧ TotalSlice P R T E y ∧
    ∃ F ∈ V, LastGraph I W P X D L j T E y F ∧ LabelAt Z k F z

@[zf_formula]
theorem selectedLabel_formula : Uniform.{u} fun V _ ρ ↦ SelectedLabel V (ρ 1) (ρ 2)
    (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) (ρ 10) (ρ 11) (ρ 12) (ρ 13) (ρ 14)
    (ρ 0) := by
  unfold SelectedLabel LastGraph LastSource TotalSlice LabelAt At
  uform_auto

namespace GuideLink

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {G : Set ZFSet.{u}}
  {j f X T t E F q y : ZFSet.{u}} {I : C.Iter f (insert j j)} {W : I.prev.poset.Name}
  (B : GuideLink I W X) (hg : IsGeneric I.prev.poset G)
  {Q : ForcingPoset (M.extend _ hg).carrier} (hQ : GuideCover Q C.indices (W.eval hg))

/-- The prefix evaluation table for all entries at this stage. -/
def reader := I.prev.poset.tableReader B.table.names.mem

private theorem at_localGraph (hq : q ∈ Q.P) (ht : t ∈ T) :
    At (B.localGraph hg hQ T E y) q t ↔
      LastSource I.poset.P X (B.reader.eval hg) (genericSet I.prev.poset G) j y E q t := by
  let A := B.lastMap hg hQ
  refine A.dense.at_pull.trans ((and_iff_right hq).trans ((and_iff_right ht).trans ?_))
  have hv p (hp : p ∈ I.poset.P) (h : j ∈ dom p) :
      apply (B.reader.eval hg) (apply X (apply p j)) = A.read p := by
    have he := (I.mem_iff.mp hp).entry h
    rw [A.read_of_mem h]
    exact I.prev.poset.read_table B.table.names.mem hg (trans (entries_mem wide) he)
      (B.table.names.name he).isName
  constructor
  · rintro ⟨p, hp, ha, hl⟩
    obtain ⟨hp', hpg⟩ := (I.mem_quotient I.prev hg).mp hp
    have hp'' := I.mem_iff.mpr hp'
    refine ⟨_, hp'', (mem_genericSet hg.subset).mpr hpg, (I.at_slice.mp ha).2.2, fun h ↦ ?_⟩
    rw [hv _ hp'' h]
    exact hQ.order.subset hl
  rintro ⟨p, hp, hpg, ha, h⟩
  refine ⟨p, (I.mem_quotient I.prev hg).mpr ⟨I.mem_iff.mp hp, (mem_genericSet hg.subset).mp hpg⟩,
    I.at_slice.mpr ⟨hp, ht, ha⟩, ?_⟩
  by_cases hh : j ∈ dom p
  · exact (hQ.order.le_iff hq (A.mem (I.mem_iff.mp hp))).mpr ((hv _ hp hh) ▸ h hh)
  rw [A.read_of_notMem hh]
  exact Q.le_one _ hq

/-- The internal description yields exactly the graph from the dense map. -/
theorem lastGraph_iff :
    LastGraph C.indices (W.eval hg) I.poset.P X (B.reader.eval hg)
      (genericSet I.prev.poset G) j T E y F ↔ F = B.localGraph hg hQ T E y := by
  have h (v) : v ∈ B.localGraph hg hQ T E y ↔ ∃ k ∈ C.indices,
      ∃ q ∈ apply (W.eval hg) k, ∃ t ∈ T, v = ZFSet.pair q t ∧
        LastSource I.poset.P X (B.reader.eval hg) (genericSet I.prev.poset G) j y E q t := by
    constructor
    · intro hv
      obtain ⟨q, hq, t, ht, rfl, -⟩ := ZFSet.mem_pairSep.mp hv
      obtain ⟨k, hk, hh⟩ := hQ.cover hq
      exact ⟨_, hk, _, hh, _, ht, rfl, (B.at_localGraph hg hQ hq ht).mp hv⟩
    rintro ⟨_, hk, q, hq, t, ht, rfl, ha⟩
    exact (B.at_localGraph hg hQ (hQ.subset hk hq) ht).mpr ha
  constructor
  · rintro ⟨hsub, hr⟩
    ext v
    rw [h]
    constructor
    · intro hv
      obtain ⟨k, hk, q, hq, t, ht, rfl⟩ := hsub v hv
      exact ⟨_, hk, _, hq, _, ht, rfl, (hr _ hk _ hq _ ht).mp hv⟩
    rintro ⟨_, hk, _, hq, _, ht, rfl, ha⟩
    exact (hr _ hk _ hq _ ht).mpr ha
  rintro rfl
  refine ⟨fun v hv ↦ ?_, fun _ hk _ hq _ ht ↦ B.at_localGraph hg hQ (hQ.subset hk hq) ht⟩
  obtain ⟨_, hk, _, hq, _, ht, he, -⟩ := (h v).mp hv
  exact ⟨_, hk, _, hq, _, ht, he⟩

end GuideLink

end TopologyByExample.Forcing.CaptureIteration.Plan
