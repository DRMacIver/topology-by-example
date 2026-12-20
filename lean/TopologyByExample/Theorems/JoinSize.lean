/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.JoinOpen
public import TopologyByExample.Theorems.FrechetJoinRows
public import Mathlib.SetTheory.Cardinal.Finsupp

/-!
# Size bounds for families of sequential topologies

An eventual value and a finitely supported error code an eventually
constant sequence. Convergence data code an arbitrary sequential topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.FrechetJoin

open OpenProblems.Solutions.OkunevProduct

open Cardinal
open scoped Cardinal Ordinal

/-- Coding by the eventual value and the finite deviations. -/
theorem mk_sequences (L : Type) [AddCommGroup L] [Infinite L] : #↥(Egrp L) = #L := by
  let err (e : Egrp L) (n : ℕ) := ofDisc (terms e n) - e.val.1
  have hs (e : Egrp L) : (support (err e)).Finite := by
    obtain ⟨m, hm⟩ := e.property
    refine (finite_Iio m).subset fun n hn ↦ mem_Iio.mpr (lt_of_not_ge fun h ↦ hn ?_)
    exact sub_eq_zero.mpr (hm n h)
  let code (e : Egrp L) : L × (ℕ →₀ L) := (e.val.1, Finsupp.ofSupportFinite _ (hs e))
  have hc : Injective code := by
    intro e f h
    have hl : e.val.1 = f.val.1 := congrArg (fun p : L × (ℕ →₀ L) ↦ p.1) h
    apply injective_snd
    funext n
    have hn : err e n = err f n := congrArg (fun p : L × (ℕ →₀ L) ↦ p.2 n) h
    unfold err at hn
    rw [hl] at hn
    exact sub_left_inj.mp hn
  refine le_antisymm ((mk_le_of_injective hc).trans ?_) (mk_le_of_surjective surjective_proj)
  rw [mk_prod, lift_id, lift_id, mk_finsupp_of_infinite, mk_nat, max_eq_right (aleph0_le_mk L),
    mul_eq_self (aleph0_le_mk L)]

/-- Tagging does not increase the cardinality of an infinite index set
at least as large as the target. -/
theorem mk_carrier (I G : Type) [Infinite I] [AddCommGroup G] [Infinite G] (h : #G ≤ #I) :
    #(Carrier I G) = #I := by
  have ht : #(Tag I) = #I := by
    rw [Tag, mk_prod, lift_id, mk_finset_of_infinite, mul_eq_self (aleph0_le_mk I)]
  rw [Carrier, mk_sequences, Letters, mk_prod, lift_id, lift_id, mk_finsupp_of_infinite, ht,
    max_eq_left h, mul_eq_max (aleph0_le_mk G) (aleph0_le_mk I), max_eq_right h]

open OpenProblems.Solutions.TbeOp0326

/-- The group of finitely supported rows has cardinality ℵ₁. -/
theorem mk_rows : #Rows = ℵ₁ := by
  have ho : #OmegaOne = ℵ₁ := by
    change #(ω₁ : Ordinal.{0}).ToType = _
    rw [mk_toType, Ordinal.card_omega]
  rw [Rows, mk_finsupp_of_infinite, max_eq_left (mk_lt_aleph0.le.trans (aleph0_le_mk OmegaOne)), ho]

variable {X : Type}

/-- Encode a topology by all pairs of a sequence and a possible limit. -/
def convergenceData (t : TopologicalSpace X) : Set ((ℕ → X) × X) :=
  {p | Tendsto p.1 atTop (𝓝 p.2)}

private theorem closed_transfer {s t : TopologicalSpace X} (ht : @SequentialSpace X t)
    (h : convergenceData t ⊆ convergenceData s) {A : Set X} (ha : IsClosed[s] A) :
    IsClosed[t] A := by
  let := t
  apply IsSeqClosed.isClosed
  intro u x hu hx
  exact (@IsClosed.isSeqClosed X s A ha) hu (h (show (u, x) ∈ convergenceData t from hx))

/-- A sequential topology is determined by its convergent sequences and their limits. -/
theorem data_injective :
    Injective (fun t : {t : TopologicalSpace X // @SequentialSpace X t} ↦
      convergenceData t.val) := by
  intro s t h
  change convergenceData s.val = convergenceData t.val at h
  apply Subtype.ext
  apply TopologicalSpace.ext_iff.mpr
  intro U
  constructor
  · intro hu
    have hc := closed_transfer t.property h.ge (@IsOpen.isClosed_compl X s.val U hu)
    let := t.val
    exact isClosed_compl_iff.mp hc
  intro hu
  have hc := closed_transfer s.property h.le (@IsOpen.isClosed_compl X t.val U hu)
  let := s.val
  exact isClosed_compl_iff.mp hc

/-- General upper bound on the number of sequential topologies. -/
theorem sequential_bound (X : Type) [Infinite X] :
    #{t : TopologicalSpace X // @SequentialSpace X t} ≤ 2 ^ (#X ^ ℵ₀) := by
  refine (mk_le_of_injective (data_injective (X := X))).trans ?_
  have hl : #X ≤ #X ^ ℵ₀ := by
    have h := mk_le_of_injective (Function.const_injective (α := ℕ) (β := X))
    rwa [mk_arrow, lift_id, lift_id, mk_nat] at h
  rw [mk_set, mk_prod, lift_id, lift_id, mk_arrow, lift_id, lift_id, mk_nat,
    mul_eq_left ((aleph0_le_mk X).trans hl) hl (mk_ne_zero X)]

end TopologyByExample.FrechetJoin
