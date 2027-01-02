/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.BinaryRuns
public import TopologyByExample.Forcing.Internal.Compacta.ClosedSequences
import TopologyByExample.Forcing.FormulaMeta.InModel
import TopologyByExample.Forcing.Definability.Choice

/-!
# The closure of the integer rows

This is the passage from a matrix defined by internal recursion to a closed
subspace of an actual internal Cantor cube. Every finite pattern on a point of
that subspace is realized by an integer row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.InternalCube.Binary

open TransitiveModel
open Internal

/-- The ambient product on the first uncountable ordinal. -/
abbrev ambient (M : Set ZFSet.{u}) [TransitiveModel M] : Space M :=
  cube (aleph1In_mem (M := M))

/-- The transpose of the column matrix, bundled with its evaluation rule. -/
structure Rows (M : Set ZFSet.{u}) [TransitiveModel M] (r : ZFSet.{u}) where
  /-- The sequence of points of the product given by the rows. -/
  seq : (ambient M).Sequence
  reads : ∀ n ∈ ZFSet.omega, Reads r n (aleph1In M) (apply seq.graph n)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {Γ D r α x F G n : ZFSet.{u}}

/-- The transpose belongs to the model. -/
theorem exists_rows (hr : r ∈ M) : Nonempty (Rows M r) := by
  let W := aleph1In M
  have hW : W ∈ M := aleph1In_mem
  have hp : ∀ n ∈ ZFSet.omega, ∃ y ∈ powersetIn M W, Reads r n W y := by
    intro n hn
    refine ⟨ZFSet.sep (fun i ↦ n ∈ apply r i) W,
      (mem_powersetIn hW).mpr ⟨by in_model, ZFSet.sep_subset⟩, fun i hi ↦ ?_⟩
    rw [ZFSet.mem_sep, and_iff_right hi]
  obtain ⟨d, hd, hf, h⟩ := exists_selector_of_definable (P := fun n y ↦ Reads r n W y)
    omega_mem (powersetIn_mem hW) (by in_model) hp
  exact ⟨⟨⟨d, hd, hf⟩, h⟩⟩

namespace Rows

variable (d : Rows M r)

/-- The internal subset spanned by the rows. -/
abbrev compactum := d.seq.range.closure

/-- Every finite pattern at a point of the closure is realized on the rows. -/
theorem hits (hx : x ∈ d.compactum.val) (hF : F ∈ finSubsetsIn M (aleph1In M)) :
    ∃ n ∈ ZFSet.omega, Reads r n F x := by
  obtain ⟨hx, ha⟩ := d.seq.range.mem_closure_val.mp hx
  obtain ⟨y, hy, hy'⟩ := ha _ (cylinder_open aleph1In_mem hF hx) (self_mem_cylinder _ hx)
  obtain ⟨n, hn, rfl⟩ := d.seq.mem_range_iff.mp hy
  exact ⟨n, hn, ((d.reads n hn).mono (subset_of_mem_finSubsetsIn aleph1In_mem hF)).trans
    (mem_cylinder.mp hy').2⟩

/-- Any implication between finite patterns on integer rows holds on the closure. -/
theorem implies (hx : x ∈ d.compactum.val) {E y : ZFSet.{u}}
    (hF : F ∈ finSubsetsIn M (aleph1In M)) (hE : E ∈ finSubsetsIn M (aleph1In M))
    (h : ∀ n ∈ ZFSet.omega, Reads r n F G → Reads r n E y) (ha : Agrees F x G) :
    Agrees E x y := by
  obtain ⟨n, hn, hnr⟩ := d.hits hx (union_mem_finSubsetsIn aleph1In_mem hF hE)
  exact (hnr.mono (fun _ h ↦ ZFSet.mem_union.mpr (.inr h))).agrees
    (h n hn ((hnr.mono (fun _ h ↦ ZFSet.mem_union.mpr (.inl h))).trans ha))

end Rows

/-- Restricting the matrix to an initial segment leaves its old coordinates unchanged. -/
theorem Run.restrict_eq (h : Run M Γ D r) (hα : α ∈ aleph1In M) :
    ∀ i ∈ α, apply (restrict r α) i = apply r i := fun _ hi ↦
  apply_restrict (isFunction_of_isFunc h.func)
    ((dom_eq_of_isFunc h.func).symm ▸ isOrdinal_aleph1In.mem_trans hi hα) hi

/-- The natural-number columns distinguish individual integer rows. -/
theorem Run.isolates (h : Run M Γ D r) (hn : n ∈ ZFSet.omega) : apply r n = {n} :=
  ((h.step n (omega_subset_aleph1In hn)).resolve_right (fun h ↦ h.1 hn)).2

end TopologyByExample.Forcing.InternalCube.Binary
