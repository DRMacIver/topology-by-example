/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.StarCountableCovers
import all TopologyByExample.Theorems.StarCountableCovers

/-!
# Level cuts on countable clopen pieces

In a locally countable meta-Lindelöf space the components of the intersection
graph of a suitable open cover give countable clopen pieces. A continuous
function misses a level on each piece.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Relation Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [LocallyCountableSpace X] [MetaLindelofSpace X]

private theorem avoiding_level (k : X → ℝ) :
    ∃ r : X → ℝ, Continuous r ∧ ∀ x, r x ∈ Ioo (0 : ℝ) 1 ∧ r x ≠ k x := by
  obtain ⟨V, h, hc⟩ := countablePieces (X := X)
  let U (i : V) := i.val
  let block (i : V) : {s : Set X // s.Countable} :=
    ⟨⋃ j ∈ StarCountableCover.component U i, U j,
      (h.component_countable i).biUnion fun j _ ↦ hc j⟩
  have same {i j : V} (hij : (U j ∩ U i).Nonempty) : block i = block j := by
    have he : StarCountableCover.component U i = StarCountableCover.component U j := by
      ext a
      exact ⟨fun ha ↦ ReflTransGen.head (inter_comm _ _ ▸ hij) ha,
        fun ha ↦ ReflTransGen.head hij ha⟩
    exact Subtype.ext (by simp only [block, he])
  choose i hi using fun x ↦ mem_iUnion.mp (h.cover.ge (mem_univ x))
  choose t ht hn using fun s : {s : Set X // s.Countable} ↦
    ((s.property.image k).dense_compl ℝ).inter_open_nonempty _
      isOpen_Ioo (nonempty_Ioo.mpr zero_lt_one)
  refine ⟨fun x ↦ t (block (i x)), continuous_def.mpr ?_, fun x ↦ ⟨ht _, ?_⟩⟩
  · intro A _
    refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ⟨U (i x), ?_, h.isOpen _, hi x⟩
    intro y hy
    have he := same (show (U (i y) ∩ U (i x)).Nonempty from ⟨y, hi y, hy⟩)
    exact show t (block (i y)) ∈ A from he ▸ (show t (block (i x)) ∈ A from hx)
  · intro he
    exact hn _ ⟨x, mem_iUnion₂.mpr ⟨i x, ReflTransGen.refl, hi x⟩, he.symm⟩

theorem stronglyZeroDimensional_of_locallyCountable_metaLindelof :
    StronglyZeroDimensionalSpace X := by
  constructor
  intro A B ha hb hd
  obtain ⟨f, hf, rfl⟩ := ha
  obtain ⟨g, hg, rfl⟩ := hb
  have hpos (x : X) : 0 < |f x| + |g x| := by
    by_cases he : f x = 0
    · exact add_pos_of_nonneg_of_pos (abs_nonneg _) (abs_pos.mpr (disjoint_left.mp hd he))
    · exact add_pos_of_pos_of_nonneg (abs_pos.mpr he) (abs_nonneg _)
  let k := fun x ↦ |f x| / (|f x| + |g x|)
  have hk : Continuous k := hf.abs.div (hf.abs.add hg.abs) fun x ↦ (hpos x).ne'
  obtain ⟨r, hr, hh⟩ := avoiding_level k
  refine ⟨{x | k x < r x}, ⟨?_, isOpen_lt hk hr⟩, ?_, ?_⟩
  · have he : {x | k x < r x} = {x | k x ≤ r x} :=
      by
        ext x
        change k x < r x ↔ k x ≤ r x
        exact ⟨le_of_lt, fun hx ↦ lt_of_le_of_ne hx (hh x).2.symm⟩
    rw [he]
    exact isClosed_le hk hr
  · intro x hx
    change f x = 0 at hx
    change k x < r x
    simpa [k, hx] using (hh x).1.1
  · intro x hx
    change g x = 0 at hx
    have he : f x ≠ 0 := disjoint_left.mp hd.symm hx
    change ¬k x < r x
    simp [k, hx, he, (hh x).1.2.le]

end TopologyByExample
