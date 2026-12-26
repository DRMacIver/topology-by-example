/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.BranchLabels

/-!
# Evaluating the rows along the final branch

The union of the branch suffices to read every selected row.
Above the bound of an earlier label, incidence tests on that
row coincide with actual membership.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

open PPointLimit ProperIteration ENS PartitionTight Parts

variable {P Z l c γ τ : ZFSet.{u}}

/-- The union of all nodes on the branch. -/
def route (G : Set ZFSet.{u}) := ZFSet.sUnion (genericSet D.poset G)

/-- The point name selected on this branch. -/
abbrev seen (G : Set ZFSet.{u}) (l : ZFSet.{u}) := value l (D.route G)

variable (hg : IsGeneric D.poset G)
include hg

/-- Common refinement on a branch. -/
theorem refine_branch (ht : t ∈ G) (hs : s ∈ G) : ∃ v ∈ G, t ⊆ v ∧ s ⊆ v := by
  rcases (isBranch_of_isGeneric D.tree D.souslin hg).chain t ht s hs with h | h
  · exact ⟨s, hs, h, fun _ h ↦ h⟩
  exact ⟨t, ht, fun _ h ↦ h, h⟩

/-- Restricting the branch and restricting a long enough node agree. -/
theorem route_eq (ht : t ∈ G) (hle : δ ⊆ dom t) :
    restrict (D.route G) δ = restrict t δ := by
  apply ZFSet.ext
  intro p
  rw [mem_restrict, mem_restrict]
  apply and_congr_left
  rintro ⟨i, hi, b, rfl⟩
  constructor
  · intro h
    obtain ⟨u, hu, h'⟩ := ZFSet.mem_sUnion.mp h
    obtain ⟨v, hv, htv, huv⟩ := D.refine_branch hg ht ((mem_genericSet hg.subset).mp hu)
    obtain ⟨c, hc⟩ := mem_dom.mp (hle hi)
    have hf := TreePoset.tree_isFunction D.souslin (hg.subset hv)
    rwa [(apply_eq_of_mem hf (huv h')).symm.trans (apply_eq_of_mem hf (htv hc))]
  exact fun h ↦ ZFSet.mem_sUnion.mpr ⟨t, (mem_genericSet hg.subset).mpr ht, h⟩

/-- The branch meets the row's level at the restricted node. -/
theorem route_level (hδ : δ ∈ aleph1In V) :
    restrict (D.route G) δ ∈ level D.T δ ∧ restrict (D.route G) δ ∈ G := by
  obtain ⟨t, ht, htg⟩ := D.reading.reaches hg hδ
  have he : dom t = δ := (ZFSet.mem_sep.mp ht).2
  rw [D.route_eq hg htg (by rw [he]), D.restrict_eq (hg.subset htg) ht (fun _ h ↦ h)]
  exact ⟨ht, htg⟩

/-- The selected point name belongs to the row range. -/
theorem seen_range (hl : l ∈ D.cards) : D.seen G l ∈ ran (line l) := by
  obtain ⟨hd, hz, _⟩ := D.unpack hl
  exact mem_ran.mpr ⟨_, CohenSymmetry.graph (D.row_func hd hz) (D.route_level hg hd).1⟩

/-- The selected name is a name in the chart. -/
theorem seen_mem (hl : l ∈ D.cards) : D.seen G l ∈ D.Y := by
  obtain ⟨hd, hz, _⟩ := D.unpack hl
  exact D.values hz hd (D.seen_range hg hl)

/-- The same name is read on every long enough node of the branch. -/
theorem seen_eq (ht : t ∈ G) (hle : left l ⊆ dom t) : D.seen G l = value l t := by
  unfold seen value
  rw [D.route_eq hg ht hle]

/-- Negative answers cannot become positive along this branch. -/
theorem negative (ht : t ∈ G) (hy : y ∈ D.Y) (hi : i ∈ D.I)
    (h : D.Miss t y i) : ¬ D.Member G y i := by
  rintro ⟨s, hs, hh⟩
  obtain ⟨d, hd, htd, hsd⟩ := D.refine_branch hg ht hs
  exact h d (hg.subset hd) htd (D.up s (hg.subset hs) d (hg.subset hd) hsd i hi y hy hh)

/-- Avoidance of all earlier opens. -/
theorem avoids_index {I₀ : Index V D.allRows} (hl : l ∈ D.allowed I₀)
    (hi : i ∈ D.I) (hil : i ∈ left l) : ¬ D.Member G (D.seen G l) i := by
  obtain ⟨hl, _, hc⟩ := (D.mem_allowed I₀).mp hl
  obtain ⟨hw, hwg⟩ := D.route_level hg (D.unpack hl).1
  exact D.negative hg hwg (D.seen_mem hg hl) hi (hc _ hw i hi hil)

end Chart

end TopologyByExample.Forcing.LevelSelection
