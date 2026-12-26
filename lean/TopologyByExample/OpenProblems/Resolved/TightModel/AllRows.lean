/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.IndexCuts

/-!
# Indexing the rows and recognising their finite subsets

Rows are level names with values in the point-name space. The
same CH estimate gives an index for all rows at once.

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

open CohenSymmetry PPointLimit ProperIteration

/-- The point-name construction with the present chart as its raw data. -/
def reading : Reading V :=
  ⟨D.T, D.Y, D.I, D.R, D.tree, D.names, D.opens, D.incidences, D.souslin⟩

/-- All rows on all levels. -/
abbrev allRows := D.reading.codes

/-- The common row space belongs to the model. -/
theorem allRows_mem : D.allRows ∈ V := D.reading.codes_mem

/-- A row belongs to the space being indexed. -/
theorem to_all (ha : α ∈ aleph1In V) (hz : z ∈ D.rows α) : z ∈ D.allRows :=
  D.reading.mem_codes.mpr ⟨trans (D.rows_mem ha) hz, α, ha, D.row_func ha hz⟩

/-- Under CH an index of all rows exists. -/
theorem index_rows (hc : CHIn V) (hy : Small V D.Y) : Nonempty (Index V D.allRows) := by
  obtain ⟨f, hf, hi⟩ := D.reading.small hc hy
  exact ⟨f, D.allRows_mem, hf, hi⟩

namespace Filters

variable {D} {S : D.Filters} {h : ZFSet.{u}}

/-- A block contained in the submodel belongs to it. -/
theorem block_inside (N : Model V θ K) (ha : α ∈ Model.height V K)
    (hx : X ∈ D.blocks α) (hs : X ⊆ K) : X ∈ K :=
  N.finite_mem (ZFSet.mem_inter.mp ha).1
    ((mem_finSubsetsIn_iff (D.rows_mem (ZFSet.mem_inter.mp ha).2)).mp hx).2 fun _ h ↦ hs h

/-- A finite set of fixed earlier rows is itself fixed. -/
theorem fixed_block (N : IsoPair V θ K L h) (ha : α ∈ Model.height V K)
    (hx : X ∈ D.blocks α) (hs : X ⊆ K) (hf : ∀ x ∈ X, apply h x = x) : apply h X = X := by
  have hk := block_inside N.model₁ ha hx hs
  have hv := N.model₁.trans hk
  have hc := isCountableIn_of_isFiniteIn hv
    ((mem_b3FinSubsetsIn (D.rows_mem (ZFSet.mem_inter.mp ha).2)).mp hx).2.2
  ext x
  rw [N.mem_image hk hc]
  constructor
  · rintro ⟨y, hy, rfl⟩
    rwa [hf _ hy]
  exact fun h ↦ ⟨x, h, hf _ h⟩

/-- The two requirements on the submodel to compute cuts of the row index. -/
structure Indexed (I₀ : Index V D.allRows) (K : ZFSet.{u}) : Prop where
  /-- The set of all row codes is present. -/
  rows : D.allRows ∈ K
  /-- The index is present. -/
  index : I₀.f ∈ K

namespace Indexed

variable {I₀ : Index V D.allRows} (H₀ : Indexed I₀ K) (N : Model V θ K)
include H₀ N

/-- Row membership is tested by the index. -/
theorem cut_iff (ha : α ∈ aleph1In V) (hx : x ∈ D.rows α) :
    x ∈ I₀.cut (Model.height V K) ↔ x ∈ K :=
  I₀.at_height N H₀.rows H₀.index (D.to_all ha hx)

/-- Passing from the submodel to its row cut preserves every requirement. -/
theorem by_cut (ha : α ∈ Model.height V K) (hs : S.Satisfied K (Model.height V K) α w F z) :
    S.Satisfied (I₀.cut (Model.height V K)) (Model.height V K) α w F z := by
  obtain ⟨g, hg, B, hb, hl, n, hn, he⟩ := hs
  have hα := (ZFSet.mem_inter.mp ha).2
  have hG := ((mem_funsIn omega_mem (D.rows_mem hα)).mp hg).2
  refine ⟨g, hg, B, hb, hl, n, hn, fun k hk hnk ↦ ?_⟩
  have hx := apply_mem_codomain hG ((Indices.mem_pool.mp hb).2.1 hk)
  exact ⟨(H₀.cut_iff N hα hx).mpr (he k hk hnk).1, (he k hk hnk).2⟩

end Indexed

end Filters

end Chart

end TopologyByExample.Forcing.LevelSelection
