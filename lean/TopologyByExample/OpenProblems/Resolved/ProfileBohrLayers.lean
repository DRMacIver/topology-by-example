/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Theorems.Consolidated.TbeOp3311
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A compact union of dyadic spaces that is not dyadic

A compactum consists of a binary cube of size greater than the continuum at
infinity and a single isolated point on each finite level. The isolated
points project onto a dense subset of the cube. A surjection from any
Cantor cube would realize all the isolated values on a compact subcube
using just countably many coordinates, contradicting the size of the
projection.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BohrLayers


@[expose] public noncomputable section

open Cardinal

/-- A compact Boolean group larger than the continuum. -/
abbrev Big := (ℕ → Bool) → ZMod 2

/-- Retain the entire final level and one point at each finite level. -/
def layers (d : ℕ → Big) : Set (Big × OnePoint ℕ) := {p | ∀ n : ℕ, p.2 = ↑n → p.1 = d n}

/-- The isolated points. -/
def mark (d : ℕ → Big) (n : ℕ) : layers d :=
  ⟨(d n, ↑n), fun _ h ↦ congrArg d (OnePoint.coe_injective h)⟩

/-- The compact top level. -/
def upper (d : ℕ → Big) (x : Big) : layers d :=
  ⟨(x, OnePoint.infty), fun n h ↦ False.elim (OnePoint.infty_ne_coe n h)⟩

private theorem level_open (n : ℕ) : IsOpen ({↑n} : Set (OnePoint ℕ)) := by
  simpa using OnePoint.isOpenMap_coe _ (isOpen_discrete {n})

instance (d : ℕ → Big) : CompactSpace (layers d) := by
  apply isCompact_iff_compactSpace.mp
  apply IsClosed.isCompact
  unfold layers
  simp only [ofPred_forall]
  refine isClosed_iInter fun n ↦ ?_
  have h₁ : IsClosed {p : Big × OnePoint ℕ | p.2 ≠ ↑n} :=
    ((level_open n).preimage continuous_snd).isClosed_compl
  have h₂ : IsClosed {p : Big × OnePoint ℕ | p.1 = d n} :=
    isClosed_eq continuous_fst continuous_const
  simpa only [← Set.ofPred_or, ← imp_iff_not_or] using h₁.union h₂

private theorem mark_open (d : ℕ → Big) (n : ℕ) : IsOpen ({mark d n} : Set (layers d)) := by
  have he : ({mark d n} : Set (layers d)) =
      (fun x : layers d ↦ x.val.2) ⁻¹' ({↑n} : Set (OnePoint ℕ)) := by
    ext x
    exact ⟨fun h ↦ congrArg (fun y : layers d ↦ y.val.2) h,
      fun h ↦ Subtype.ext (Prod.ext (x.property n h) h)⟩
  rw [he]
  exact (level_open n).preimage continuous_subtypeVal.snd

private theorem large : Cardinal.continuum < #Big := by
  unfold Big
  rw [mk_arrow, lift_id, lift_id, mk_arrow, lift_id, mk_nat, mk_bool, lift_id,
    two_power_aleph0, mk_fintype, ZMod.card]
  simpa using cantor Cardinal.continuum.{0}

/-- The large layer is separable. -/
theorem dense_seq : ∃ d : ℕ → Big, DenseRange d := by
  have : TopologicalSpace.SeparableSpace Big :=
    OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective id injective_id
  exact TopologicalSpace.exists_dense_seq _

/-- The finite levels exclude a surjection from any Cantor cube. -/
theorem not_dyadic {d : ℕ → Big} (hd : DenseRange d) : ¬ DyadicSpace (layers d) := by
  classical
  intro h
  obtain ⟨ι, f, hf, hs⟩ := h.out.2.2.resolve_left (fun hh ↦ hh.false (mark d 0))
  choose x hx using fun n ↦ hs (mark d n)
  have small (n : ℕ) :
      ∃ S : Finset ι, ∀ y : ι → Bool, (∀ i ∈ S, y i = x n i) → f y = mark d n := by
    obtain ⟨S, V, hv, hsub⟩ := isOpen_pi_iff.mp ((mark_open d n).preimage hf)
      (x n) (show f (x n) = mark d n from hx n)
    exact ⟨S, fun y hy ↦ hsub (show y ∈ (S : Set ι).pi V from fun i hi ↦ by
      rw [hy i hi]; exact (hv i hi).2)⟩
  choose S hS using small
  let J := ⋃ n, (S n : Set ι)
  have hJ : J.Countable := countable_iUnion fun n ↦ (S n).finite_toSet.countable
  let pad (t : J → Bool) : ι → Bool := fun i ↦ if h : i ∈ J then t ⟨i, h⟩ else false
  have hpad : Continuous pad := by
    apply continuous_pi
    intro i
    by_cases hi : i ∈ J
    · simpa only [pad, dite_eq_left hi] using (continuous_apply (A := fun _ : J ↦ Bool) ⟨i, hi⟩)
    · simp only [pad, dite_eq_right hi]
      exact continuous_const
  let g (t : J → Bool) := (f (pad t)).val.1
  have hg : Continuous g := (continuous_subtypeVal.comp (hf.comp hpad)).fst
  have hmem : range d ⊆ range g := by
    rintro _ ⟨n, rfl⟩
    let t : J → Bool := fun i ↦ x n i.val
    have ht : f (pad t) = mark d n := hS n _ (fun i hi ↦ by
      have h : i ∈ J := mem_iUnion.mpr ⟨n, hi⟩
      simp [pad, h, t])
    exact ⟨t, congrArg (fun y : layers d ↦ y.val.1) ht⟩
  have hsur : Surjective g := fun y ↦
    closure_minimal hmem (isCompact_range hg).isClosed (hd y)
  apply large.not_ge
  apply (mk_le_of_surjective hsur).trans
  rw [mk_arrow, lift_id, lift_id, mk_bool, ← two_power_aleph0]
  exact power_le_power_left (by simp) (le_aleph0_iff_set_countable.mpr hJ)

assert_standard_axioms not_dyadic

end

end TopologyByExample.OpenProblems.Resolved.BohrLayers
