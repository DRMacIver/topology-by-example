/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.SparseTwin006

/-!
# The Arens–Fort space inside Arens space

Delete the column limits but keep their common limit. The subspace consists
of that point and the isolated grid. Its neighbourhoods at the common limit
contain a cofinite subset of each of cofinitely many columns.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Subspaces

open ArensSpace ArensFort

/-- Send the special point to the apex, shifting the remaining points of column zero down one. -/
def arens (x : ArensFort) : ArensSpace :=
  match equivProd x with
  | (0, 0) => .top
  | (0, n + 1) => .pt 0 n
  | (m + 1, n) => .pt (m + 1) n

private def readPoint : ArensSpace → ArensFort
  | .pt 0 n => equivProd.symm (0, n + 1)
  | .pt (m + 1) n => equivProd.symm (m + 1, n)
  | _ => basePoint

private theorem leftInverse_arens : Function.LeftInverse readPoint arens := by
  intro x
  obtain ⟨⟨m, n⟩, rfl⟩ := equivProd.symm.surjective x
  cases m <;> cases n <;> rfl

/-- Exactly the column limits are missing from the image. -/
theorem range_arens : range arens = (range ArensSpace.lim)ᶜ := by
  ext x
  constructor
  · rintro ⟨y, rfl⟩ ⟨k, he⟩
    obtain ⟨⟨m, n⟩, rfl⟩ := equivProd.symm.surjective y
    cases m <;> cases n <;> cases he
  · cases x with
    | top => exact fun _ ↦ ⟨basePoint, rfl⟩
    | lim m => exact fun h ↦ (h (mem_range_self m)).elim
    | pt m n => exact fun _ ↦ ⟨readPoint (.pt m n), by cases m <;> rfl⟩

/-- Deleting the column limits gives the Arens–Fort topology. -/
theorem arens_embedding : IsEmbedding arens := by
  have hc : Continuous arens := by
    refine continuous_def.mpr fun U hU ↦ ArensFort.isOpen_iff.mpr fun hp ↦ ?_
    filter_upwards [(ArensSpace.isOpen_iff.mp hU).2 hp,
      (finite_singleton (0 : ℕ)).eventually_cofinite_notMem] with m hm hm0
    cases m with
    | zero => exact (hm0 rfl).elim
    | succ m => exact (ArensSpace.isOpen_iff.mp hU).1 (m + 1) hm
  refine ⟨⟨hc.le_induced.antisymm ?_⟩, leftInverse_arens.injective⟩
  intro U hU
  let V := {x : ArensSpace | match x with
    | .lim m => ∀ᶠ n in cofinite, readPoint (.pt m n) ∈ U
    | _ => readPoint x ∈ U}
  refine ⟨V, ArensSpace.isOpen_iff.mpr ⟨fun _ hm ↦ hm, fun ht ↦ ?_⟩, ?_⟩
  · filter_upwards [ArensFort.isOpen_iff.mp hU ht,
      (finite_singleton (0 : ℕ)).eventually_cofinite_notMem] with m hm hm0
    cases m with
    | zero => exact (hm0 rfl).elim
    | succ m => exact hm
  · ext x
    obtain ⟨⟨m, n⟩, rfl⟩ := equivProd.symm.surjective x
    cases m <;> cases n <;> rfl

/-- The image is dense because it contains the entire grid. -/
theorem arens_dense : Dense (range arens) := by
  rw [range_arens]
  intro x
  cases x with
  | top => exact subset_closure (fun ⟨_, h⟩ ↦ nomatch h)
  | pt m n => exact subset_closure (fun ⟨_, h⟩ ↦ nomatch h)
  | lim m =>
    refine mem_closure_of_tendsto (tendsto_pt_lim m Function.injective_id) ?_
    exact .of_forall fun _ ⟨_, h⟩ ↦ nomatch h

/-- Every neighbourhood of the apex in Arens space contains a column limit. -/
theorem arens_not_open : ¬IsOpen (range arens) := by
  intro ho
  obtain ⟨m, h⟩ := ((ArensSpace.isOpen_iff.mp ho).2 (mem_range_self basePoint)).exists
  rw [range_arens] at h
  exact h (mem_range_self m)

end TopologyByExample.Subspaces
