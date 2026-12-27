/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Models.ChangeCodes
public import TopologyByExample.Forcing.Capture.Signs.Models.FamilyRelations
public import TopologyByExample.Forcing.Capture.Signs.Models.NumericExtension

/-!
# Tables for changing all pairs of arrays

Compile the arithmetic program once. The resulting two tables
implement it for any input arrays in the indicated set, with the
row number as part of the address.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Program

open TransitiveModel Capture.Trace Language

variable {M : CTM.{u}} {D W S B k : ZFSet.{u}}
  {w : Reindex.{u}} {m : Language.{u}} [Numerical m] {a : Selection.{u}}

/-- All substitutions by a fixed arithmetic program on a family of forcings. -/
structure ChangeTables (Q : ForcingFamily M.carrier D) (S B W : ZFSet.{u})
    (w : Reindex.{u}) where
  /-- The ground token for the two arithmetic operations. -/
  token : ZFSet.{u}
  /-- Open codes of variables, indexed by the inputs. -/
  labels : ZFSet.{u}
  /-- Open codes of coefficients, indexed by the inputs. -/
  cuts : ZFSet.{u}
  /-- Membership of the two parts of the fixed input. -/
  token_mem : token ∈ M.carrier
  /-- The codes for the variable graphs belong to the ground. -/
  labels_mem : labels ∈ M.carrier
  /-- The codes for the cuts belong to the ground. -/
  cuts_mem : cuts ∈ M.carrier
  /-- The substitutions work at all indices. -/
  change : ∀ A ∈ W, ∀ F ∈ W, ∀ r, ∀ i, ∀ hi : i ∈ D,
    let x := ZFSet.pair (ZFSet.pair A F) (changeToken token S r)
    Changed (Q.poset i hi) S B w r (apply A i) (apply F i)
      (apply (apply labels x) i) (apply (apply cuts x) i)

/-- Build both tables by uniform interpretation over the family of orders. -/
theorem Selection.Computes.tables (h : a.Computes k w) (hw : Known w)
    (hs : Stored M.carrier m.space m.tests) (hk : k ∈ M.carrier)
    (Q : ForcingFamily M.carrier D) (hd : D ∈ M.carrier) (hW : W ∈ M.carrier) :
    Nonempty (ChangeTables Q m.space m.tests W w) := by
  let H := ZFSet.prod (ZFSet.prod {k} ZFSet.omega) {ZFSet.pair m.space (entries m.space)}
  have hH : H ∈ M.carrier := prod_mem (prod_mem (singleton_mem hk) omega_mem)
    (singleton_mem (pair_mem hs.domain (trans hs.tests (entries_test m))))
  have hx (r) : changeToken k m.space r ∈ H :=
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.mem_singleton.mpr rfl, zfNat_mem_omega r⟩, ZFSet.mem_singleton.mpr rfl⟩
  obtain ⟨U, hu, hU⟩ := Q.relation_table a.labels hd hs.domain hW hH
  obtain ⟨V, hv, hV⟩ := Q.relation_table a.coefficients hd hs.domain hW hH
  refine ⟨⟨k, U, V, hk, hu, hv, fun A ha F hf r i hi ↦ ?_⟩⟩
  obtain ⟨hu, hU⟩ := (hU A ha F hf _ (hx r)).2 i hi
  obtain ⟨hv, hV⟩ := (hV A ha F hf _ (hx r)).2 i hi
  refine ⟨hu, hv, fun G hg L hL hsub ha hf ↦ ?_⟩
  let := numerical_enlarge hL hsub
  exact h.rewritten (m := m.enlarge hL hsub) hw ha hf (hU _ hg) (hV _ hg)

end TopologyByExample.Forcing.CaptureSmall.Program
