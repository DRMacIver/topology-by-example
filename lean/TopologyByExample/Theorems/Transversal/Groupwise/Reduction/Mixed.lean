/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Product.Inducing
public import TopologyByExample.Theorems.Transversal.Submatrix
import TopologyByExample.Operators.ProductTransfers
import all TopologyByExample.Theorems.Transversal.Basic
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# A common countable support for failure in mixed products

A failure on arbitrary overlapping rows becomes a failure on disjoint
rows by adding indiscrete labels. Restrict to a countable support and
pull back each coordinate topology. The resulting common refinement
still fails the ordinary test.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.Reduction

variable {I : Type} {Y : I → Type*} [t : ∀ i, TopologicalSpace (Y i)]

/-- A failure of the unrestricted dichotomy at a point of a product
can be displayed by disjoint rows on ℕ with one topology per factor. -/
theorem joint_failure (x : ∀ i, Y i) (h : ∀ i, UnrestrictedFullAt (x i))
    (hn : ¬UnrestrictedFullAt x) :
    ∃ (T : I → TopologicalSpace ℕ) (a : ℕ),
      (∀ i, @UnrestrictedFullAt ℕ (T i) a) ∧ ¬@FullAt ℕ (⨅ i, T i) a := by
  let y := (⟨0⟩ : IndiscreteNat.{0})
  have hf : ¬FullAt (x, y) := mt fullAt_indiscrete_prod_iff.mp hn
  unfold FullAt at hf
  push Not at hf
  obtain ⟨s, hs, hd, ht, hm⟩ := hf
  let D := insert (x, y) (⋃ n, s n)
  have hsub (n) : s n ⊆ D := (subset_iUnion s n).trans (subset_insert _ _)
  have : Countable D := ((countable_iUnion fun n ↦ (hs n).1).insert (x, y)).to_subtype
  have : Infinite D := ((hs 0).2.1.mono (hsub 0)).to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ D) := nonempty_equiv_of_countable
  let f (n : ℕ) := (e n).val
  let a := e.symm ⟨(x, y), mem_insert _ _⟩
  have he : f a = (x, y) := congrArg Subtype.val (e.apply_symm_apply _)
  let T (i : I) := induced (fun n ↦ (f n).1 i) (t i)
  let := ⨅ i, T i
  have hi : IsEmbedding f := by
    refine ⟨isInducing_fst_of_indiscreteTopology.of_comp_iff.mp ⟨?_⟩,
      Subtype.val_injective.comp e.injective⟩
    rw [Pi.topologicalSpace, induced_iInf]
    exact iInf_congr fun i ↦
      (induced_compose (f := Prod.fst ∘ f) (g := eval i) (tγ := t i)).symm
  have hr (n) : s n ⊆ range f := fun z hz ↦
    ⟨e.symm ⟨z, hsub n hz⟩, congrArg Subtype.val (e.apply_symm_apply _)⟩
  refine ⟨T, a, fun i ↦ ?_, fun hF ↦ ?_⟩
  · refine @UnrestrictedFullAt.of_inducing ℕ (Y i) (T i) (t i) a (fun n ↦ (f n).1 i)
      ?_ (.induced _)
    rw [he]
    exact h i
  obtain ⟨A, ha, hc⟩ := hF.on_matrix hs hd hi he hr ht
  exact hm A ha hc

end TopologyByExample.Alpha.Transversal.Reduction
