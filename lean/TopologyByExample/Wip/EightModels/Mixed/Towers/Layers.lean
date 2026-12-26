/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.Towers.Relations

public import TopologyByExample.Wip.EightModels.Mixed.Towers.Generic
public import TopologyByExample.Wip.EightModels.Mixed.System.Posets
public import TopologyByExample.Wip.EightModels.Mixed.System.Fusion

/-!
# The layers of the mixed iteration

In the poset of all prefixes and all tails, the conditions with prefixes at a cut `j` and tails born
before a cut `i` outside `Z` form a layer.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel

namespace Frame

variable {M : CTM.{u}} {F : Frame M} {A : ForcingPoset M.carrier}
  {C a c c' d h h' i i' j j' k p q q' r z ξ : ZFSet.{u}}

/-- The condition with the prefix `q` and the tail `h` belongs to the layer of `i` and `j`. -/
def Mem (F : Frame M) (C i j q h : ZFSet.{u}) : Prop := F.Pre j q ∧ InH C i h

/-- The cut `i` for the tails and the cut `j` for the prefixes give a layer. -/
structure Adm (F : Frame M) (i j : ZFSet.{u}) : Prop where
  seg : F.Seg i
  seg' : F.Seg j
  base : F.b ⊆ i
  base' : F.b ⊆ j
  notMem : i ∉ F.Z
  le : i ⊆ insert j j

theorem Seg.κ (F : Frame M) : F.Seg F.κ := ⟨fun _ ↦ id, F.κ_ord⟩

/-- For tails born at `j` or before, the prefix can be restricted to `j`. -/
theorem Seg.le_restrict_iff (hC : F.IsSystem C) (hj : F.Seg j) (hij : i ⊆ insert j j)
    (hh' : InH C i h') (hh : InH C i h) (hq' : q' ∈ F.P.P) :
    F.HLe C (restrict q' j) h' h ↔ F.HLe C q' h' h := by
  rcases hj.cases with hjκ | rfl
  · rw [hC.hLe_iff_rel' hjκ (hC.orders hj.subset hj.ord) (pre_restrict hjκ hq').1 (hh'.mono hij)
      (hh.mono hij), hC.hLe_iff_rel' hjκ (hC.orders hj.subset hj.ord) hq' (hh'.mono hij)
        (hh.mono hij), (pre_restrict hjκ hq').restrict_eq]
  · rw [restrict_κ hq']

/-- Comparisons with conditions of a layer remain true if the prefix is restricted. -/
theorem Adm.restrict_le (hC : F.IsSystem C) (hij : F.Adm i j) (hh' : InH C i h') (hh : InH C i h)
    (hq : F.Pre j q) (hle : F.LE C h' q' h q) : F.LE C h' (restrict q' j) h q := by
  refine ⟨?_, (hij.seg'.le_restrict_iff hC hij.le hh' hh hle.1.mem_left).mpr hle.2⟩
  rcases hij.seg'.cases with hj | rfl
  · have h₁ := F.restrict_mono _ _ hle.1 j hj
    rwa [hq.restrict_eq] at h₁
  · rw [restrict_κ hle.1.mem_left]
    exact hle.1

theorem IsSystem.mem_layer (hC : F.IsSystem C) (hi : F.Seg i) :
    c ∈ F.conds C i j ↔ ∃ q h, F.Mem C i j q h ∧ c = q ∪ h := by
  rw [mem_conds hC.mem hi.mem]
  exact exists_congr fun q ↦ exists_congr fun h ↦ and_assoc.symm

variable (hC : F.IsSystem C) (hA : F.IsPoset C F.κ F.κ A)

include hC hA

/-- The order of the poset of all conditions. -/
theorem IsPoset.le_iff' (hq' : q' ∈ F.P.P) (hh' : InH C F.κ h') (hq : q ∈ F.P.P)
    (hh : InH C F.κ h) : A.Le (q' ∪ h') (q ∪ h) ↔ F.LE C h' q' h q :=
  hA.le_iff hC (.κ F) ⟨hq', F.dom_subset _ hq'⟩ hh' ⟨hq, F.dom_subset _ hq⟩ hh

/-- Members of a layer are conditions. -/
theorem IsPoset.layer_subset (hi : F.Seg i) : F.conds C i j ⊆ A.P := fun c hc ↦ by
  obtain ⟨q, h, ⟨hq, hh⟩, rfl⟩ := (hC.mem_layer hi).mp hc
  exact (hA.mem_iff hC (.κ F)).mpr ⟨q, h, ⟨hq.1, F.dom_subset _ hq.1⟩, hh.mono hi.subset, rfl⟩

/-- **The layers.** Conditions with bounded prefixes and tails have reducts. -/
theorem Adm.isLayer (hij : F.Adm i j) : IsLayer A (F.conds C i j) := by
  have hO := orders_κ hC
  refine ⟨conds_mem hC.mem hij.seg.mem hij.seg'.mem, hA.layer_subset hC hij.seg,
    fun z a a' ha ha' hza hza' ↦ ?_⟩
  obtain ⟨q₁, h₁, ⟨hq₁, hh₁⟩, rfl⟩ := (hC.mem_layer hij.seg).mp ha
  obtain ⟨q₂, h₂, ⟨hq₂, hh₂⟩, rfl⟩ := (hC.mem_layer hij.seg).mp ha'
  obtain ⟨q, h, hq, hh, rfl⟩ := (hA.mem_iff hC (.κ F)).mp hza.mem_left
  have hκ {h : ZFSet.{u}} (hh : InH C i h) := hh.mono hij.seg.subset
  rw [hA.le_iff' hC hq.1 hh hq₁.1 (hκ hh₁)] at hza
  rw [hA.le_iff' hC hq.1 hh hq₂.1 (hκ hh₂)] at hza'
  obtain ⟨h₀, q₀, ⟨hh₀, hq₀, hred⟩, h₃, h₄⟩ := hC.exists_reduct (fun _ ↦ id) F.κ_ord
    hij.seg.subset hij.seg.ord hij.base hij.notMem hh hq.1 hh₁ hh₂ hza hza'
  have hr := hij.seg'.pre hq₀.mem_left
  refine ⟨restrict q₀ j ∪ h₀, ⟨(hC.mem_layer hij.seg).mpr ⟨_, _, ⟨hr, hh₀⟩, rfl⟩,
    fun k' hk' hle ↦ ?_⟩, (hA.le_iff' hC hr.1 (hκ hh₀) hq₁.1 (hκ hh₁)).mpr
      (hij.restrict_le hC hh₀ hh₁ hq₁ h₃), (hA.le_iff' hC hr.1 (hκ hh₀) hq₂.1 (hκ hh₂)).mpr
        (hij.restrict_le hC hh₀ hh₂ hq₂ h₄)⟩
  obtain ⟨q', h', ⟨hq', hh'⟩, rfl⟩ := (hC.mem_layer hij.seg).mp hk'
  have hle := (hA.le_iff' hC hq'.1 (hκ hh') hr.1 (hκ hh₀)).mp hle
  obtain ⟨s, hs₁, hs₂⟩ := hij.seg'.glue hij.base' hq₀.mem_left hq' hle.1
  obtain ⟨h₅, q₅, hh₅, h₆, h₇⟩ := hred h' s hh' ⟨hs₁, hO.mono _ _ hs₂ _ _ (hκ hh') (hκ hh₀) hle.2⟩
  have hy := (hA.mem_iff hC (.κ F)).mpr ⟨q₅, h₅, ⟨h₆.1.mem_left, F.dom_subset _ h₆.1.mem_left⟩,
    hh₅, rfl⟩
  exact ⟨_, hy, (hA.le_iff' hC h₆.1.mem_left hh₅ hq'.1 (hκ hh')).mpr ⟨h₆.1.trans hs₂, h₆.2⟩,
    (hA.le_iff' hC h₆.1.mem_left hh₅ hq.1 hh).mpr h₇⟩

end Frame

end TopologyByExample.Forcing.EightModels.Mixed
