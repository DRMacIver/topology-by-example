/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailPaint
public import TopologyByExample.Spaces.OrdinalTailSmall

/-!
# A locally finite family at cofinality ω₁

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

namespace Alternating

variable {I : Type} [LinearOrder I] (e : Alternating I)

/-- A positive endpoint and a prescribed first positive cut. -/
def cell (i : OmegaOne) : Set (Space I) :=
  {x | ⊤ ∈ x.val ∧ (e.b i : WithTop I) ∈ x.val ∧
    ∀ j < i, (e.b j : WithTop I) ∉ x.val}

theorem mem_cell (i : OmegaOne) : point (e.b i) ∈ e.cell i :=
  ⟨top_mem_tail _, mem_tail.mpr le_rfl, fun j hj h ↦
    ((e.before j i hj).trans (e.same i)).not_ge (mem_tail.mp h)⟩

theorem open_cell (i : OmegaOne) : IsOpen (e.cell i) := by
  refine RankedP.isOpen_iff.mpr fun x hx ↦ ⟨_, e.countable_through i, fun y hy ↦ ?_⟩
  refine ⟨(hy _ (Or.inl rfl)).mpr hx.1, (hy _ (e.second_mem i)).mpr hx.2.1, fun j hj hv ↦ ?_⟩
  exact hx.2.2 _ hj ((hy _ (Or.inr (Or.inr (mem_image_of_mem _ (mem_Iic.mpr hj.le))))).mp hv)

theorem unique {i j : OmegaOne} {x : Space I} (hi : x ∈ e.cell i) (hj : x ∈ e.cell j) :
    i = j :=
  le_antisymm (le_of_not_gt fun h ↦ hi.2.2 _ h hj.2.1)
    (le_of_not_gt fun h ↦ hj.2.2 _ h hi.2.1)

variable [Nonempty I]

theorem locally_finite : LocallyFinite e.cell := by
  intro x
  by_cases hx : ⊤ ∈ x.val
  · let S := {i | (e.b i : WithTop I) ∈ x.val}
    obtain ⟨b, hb⟩ := settled x
    obtain ⟨i, hi⟩ := e.cofinal b
    have hs : S.Nonempty := ⟨i, (hb (e.b i) (hi.trans (e.same i).le)).mpr hx⟩
    let j := wellFounded_lt.min S hs
    have hj : x ∈ e.cell j :=
      ⟨hx, wellFounded_lt.min_mem S hs, fun k hk hv ↦ wellFounded_lt.not_lt_min S hv hk⟩
    refine ⟨_, (e.open_cell j).mem_nhds hj, (finite_singleton j).subset ?_⟩
    rintro k ⟨y, hy, hz⟩
    exact e.unique hy hz
  refine ⟨_, (test_clopen (F := span (tails I)) ⊤).isClosed.isOpen_compl.mem_nhds hx,
    finite_empty.subset ?_⟩
  rintro i ⟨y, hy, hz⟩
  exact (hz hy.1).elim

include e

theorem no_pseudo : ¬ Pseudo (Space I) := by
  intro h
  have := h _ e.cell (fun i ↦ ⟨e.open_cell i, _, e.mem_cell i⟩) e.locally_finite
  exact aleph0_lt_aleph_one.not_ge (omega_card.symm.trans_le (mk_le_aleph0_iff.mpr this))

theorem closed_discrete :
    ∃ D : Set (Space I), IsClosed D ∧ IsDiscrete D ∧ #D = ℵ₁ := by
  let u (i : OmegaOne) := point (e.b i)
  have hu (i : OmegaOne) : u i ∈ e.cell i := e.mem_cell i
  have hi : Function.Injective u :=
    fun i j he ↦ e.unique (hu i) (show u i ∈ e.cell j by rw [he]; exact hu j)
  have hf : LocallyFinite (fun i ↦ {u i}) :=
    e.locally_finite.subset fun i ↦ singleton_subset_iff.mpr (hu i)
  refine ⟨range u, ?_, ?_, (mk_range_eq _ hi).trans omega_card⟩
  · have he : range u = ⋃ i, {u i} := by ext x; simp [eq_comm]
    rw [he]
    exact hf.isClosed_iUnion (fun _ ↦ isClosed_singleton)
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨i, rfl⟩
  refine ⟨_, e.open_cell i, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨hu i, mem_range_self _⟩)⟩
  rintro _ ⟨hx, j, rfl⟩
  exact congrArg u (e.unique (hu j) hx)

end Alternating

end TopologyByExample.OrdinalTail
