/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.RowsData
public import TopologyByExample.Theorems.ConnectedCuts.MomentSupport
import Mathlib.Topology.Algebra.Monoid

/-!
# From coefficient rows to binary functions

Every finite-row array determines a product point. Reading its algebraic
normal form is an additive bijection onto the moment space, and each
evaluation on the product is continuous.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Moment

theorem FiniteRows.row {a : Array} (h : FiniteRows a) (d : ℕ) :
    (support (fun s : Key d ↦ a s.val)).Finite := by
  refine ((h d).preimage (f := (Subtype.val : Key d → Finset ℕ))
    Subtype.val_injective.injOn).subset ?_
  exact fun i hi ↦ ⟨i.property.2, hi⟩

/-- Pack the coefficients into their discrete rows. -/
def packRows (a : Array) (h : FiniteRows a) : Series :=
  (a ∅, fun d ↦ DiscreteSum.pack _ (h.row d))

theorem unpack_packRows (a : Array) (h : FiniteRows a) : unpack (packRows a h) = a := by
  funext s
  rw [unpack_apply]
  obtain rfl | hs := s.eq_empty_or_nonempty
  · exact entry_empty _
  · exact entry_key (⟨s, hs, rfl⟩ : Key (gap s)) _

/-- Evaluate an algebraic normal form. -/
def evaluate : Series →+ Full := read.comp unpack

theorem evaluate_coeff (b : Series) : coeff (evaluate b) = unpack b := coeff_read _

theorem evaluate_injective : Injective evaluate := fun a b he ↦ unpack_injective
  ((evaluate_coeff a).symm.trans ((congrArg coeff he).trans (evaluate_coeff b)))

theorem evaluate_mem (b : Series) : evaluate b ∈ full := by
  rw [mem_full_iff_finiteRows, evaluate_coeff]
  exact unpack_finite _

theorem evaluate_apply (b : Series) (x : V) :
    evaluate b x = ∑ s ∈ x.support.powerset, entry s b := rfl

theorem continuous_evaluate : Continuous evaluate := by
  apply continuous_pi
  intro x
  simp only [evaluate_apply]
  exact continuous_finsetSum _ fun s _ ↦ continuous_entry s

/-- The explicit product description, before puncturing. -/
def fullEquiv : Series ≃+ full where
  toFun b := ⟨evaluate b, evaluate_mem b⟩
  invFun f := packRows (coeff f.val) (finiteRows_of_mem f.property)
  left_inv b := by
    apply unpack_injective
    dsimp only
    rw [unpack_packRows, evaluate_coeff]
  right_inv f := by
    apply Subtype.ext
    change read (unpack (packRows _ _)) = _
    rw [unpack_packRows, read_coeff]
  map_add' a b := Subtype.ext (map_add evaluate a b)

theorem fullEquiv_apply (b : Series) : (fullEquiv b).val = evaluate b := rfl

theorem continuous_fullEquiv : Continuous fullEquiv :=
  continuous_evaluate.subtype_mk evaluate_mem

/-- The same product also describes the punctured space. -/
def seriesEquiv : Series ≃+ space := fullEquiv.trans full_finFree.equiv.toAddEquiv

theorem seriesEquiv_apply (b : Series) : (seriesEquiv b).val = restriction (evaluate b) := rfl

theorem continuous_seriesEquiv : Continuous seriesEquiv := by
  apply Continuous.subtype_mk
  exact continuous_pi fun i ↦ (continuous_apply i.val).comp continuous_evaluate

end Moment

end TopologyByExample.ConnectedCuts.Boolean
