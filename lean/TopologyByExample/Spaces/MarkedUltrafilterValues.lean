/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedUltrafilter
public import TopologyByExample.Spaces.MarkedCozero
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Spaces.MarkedDimension
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.OrdinalExamples
import all TopologyByExample.Theorems.CozeroComplements

/-!
# Cozero sets and dimension in the marked single ultrafilter spaces

The isolated points of each original copy form a cozero set missing all
marks and accumulating at one. Two copies therefore obstruct separation
by zero sets. The dimension bound follows by shrinking the original
cover with one chosen index for each of the two marks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.MarkedUltrafilter

open SingleUltrafilter

variable {I : Type}

private noncomputable def row (i : I) : Set (I × Branch) :=
  range (fun n ↦ (i, nat (hyperfilter ℕ) n))

private theorem disjoint_marks (i : I) : Disjoint (row i) (marks I) := by
  apply disjoint_left.mpr
  rintro _ ⟨n, rfl⟩ ⟨j, he⟩
  exact nat_ne_point n (congrArg Prod.snd he.symm)

variable [TopologicalSpace I] [DiscreteTopology I]

private theorem cozero_row (i : I) : IsCozero (row i) := by
  let a (n : ℕ) := (i, nat (hyperfilter ℕ) n)
  have hc (n) : IsClopen {a n} := by
    rw [show a n = (i, nat (hyperfilter ℕ) n) from rfl, ← singleton_prod_singleton]
    exact (show IsClopen ({i} : Set I) from ⟨isClosed_discrete _, isOpen_discrete _⟩).prod
      (isClopen_singleton_of_ne hyperfilter_le_cofinite (nat_ne_point n))
  have h := isCozero_sUnion (countable_range fun n ↦ {a n})
    (forall_mem_range.mpr fun n ↦ clopen_zero (hc n).compl)
  rw [sUnion_range, iUnion_singleton_eq_range] at h
  exact h

omit [DiscreteTopology I] in
private theorem limit_in_closure (i : I) : (closure (row i) ∩ marks I).Nonempty := by
  refine ⟨(i, limit), mem_closure_iff.mpr ?_, mem_range_self i⟩
  intro W hw hi
  have ho : IsOpen ((fun z : Branch ↦ (i, z)) ⁻¹' W) :=
    hw.preimage (continuous_const.prodMk continuous_id)
  obtain ⟨n, hn⟩ := (hyperfilter ℕ).nonempty_of_mem (SingleUltrafilter.isOpen_iff.mp ho hi)
  exact ⟨_, hn, mem_range_self n⟩

/-- The original sum is extremally disconnected, so the attachment
preserves the F-space property. -/
theorem fSpace [Nonempty I] : FSpace (Space I) := by
  have : ExtremallyDisconnected (I × Branch) :=
    extremallyDisconnected_prod_iff_of_discreteTopology_left.mpr
      extremallyDisconnected_hyperfilter
  have : BasicallyDisconnectedSpace (I × Branch) := extremallyDisconnected_basicallyDisconnected
  have : ZeroSetFSpace (I × Branch) := basicallyDisconnected_zeroSetF
  have : FSpace (I × Branch) := zeroSetF_fSpace
  exact UltrafilterAttachment.fSpace

/-- A single row of isolated points obstructs cozero complementation. -/
theorem not_cozeroComplemented [Nonempty I] : ¬ CozeroComplementedSpace (Space I) :=
  let i := Classical.arbitrary I
  UltrafilterAttachment.not_cozeroComplemented (cozero_row i) (disjoint_marks i)
    (limit_in_closure i)

/-- Two distinct rows cannot lie in disjoint zero sets. -/
theorem not_zeroSetFSpace [Nontrivial I] : ¬ ZeroSetFSpace (Space I) := by
  obtain ⟨i, j, hij⟩ := exists_pair_ne I
  refine UltrafilterAttachment.not_zeroSetFSpace (cozero_row i) (cozero_row j) ?_
    (disjoint_marks i) (disjoint_marks j) (limit_in_closure i) (limit_in_closure j)
  apply disjoint_left.mpr
  rintro _ ⟨m, rfl⟩ ⟨n, he⟩
  exact hij (congrArg Prod.fst he.symm)

private theorem branch_ultranormal : UltranormalSpace Branch := by
  have ho (S : Set Branch) (hs : limit ∉ S) : IsOpen S :=
    SingleUltrafilter.isOpen_iff.mpr fun h ↦ (hs h).elim
  constructor
  intro S T hs ht hd
  by_cases h : limit ∈ S
  · refine ⟨Tᶜ, (show IsClopen T from ⟨ht, ho T (disjoint_left.mp hd h)⟩).compl,
      disjoint_left.mp hd, ?_⟩
    exact fun _ hx he ↦ he hx
  exact ⟨S, ⟨hs, ho S h⟩, Subset.rfl, disjoint_left.mp hd.symm⟩

/-- The space with two marked points has covering dimension at most one. -/
theorem dimension_two : DimAtMostOneSpace (Space Bool) := by
  have : T1Space Branch := isEmbedding_toUltrafilter_hyperfilter.t1Space
  have : UltranormalSpace Branch := branch_ultranormal
  have : DimAtMostOneSpace Branch := dimAtMostOne_of_ultranormal
  have : DimAtMostOneSpace (Bool × Branch) := PolishSpaces.prod_dimAtMostOne_of_discrete
  refine UltrafilterAttachment.dimAtMostOne_singleton (range_nonempty _) (finite_range _) ?_
  have hi : Function.Injective (fun i : Bool ↦ (i, limit)) :=
    fun _ _ h ↦ congrArg Prod.fst h
  rw [marks, ncard_range_of_injective hi, Nat.card_eq_fintype_card, Fintype.card_bool]

end TopologyByExample.MarkedUltrafilter
