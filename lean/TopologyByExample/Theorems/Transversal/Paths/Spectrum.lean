/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Paths.Factors
public import TopologyByExample.Theorems.Transversal.Product.Cross
import TopologyByExample.Theorems.CountableProductNetworks
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Two power spectra for the partial dichotomy in ZFC

One space loses the partial dichotomy on passing from finite powers
to the countable power. A second space loses it already on the square.
For each space the full dichotomy has threshold the bounding number.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.Paths

open CardinalCharacteristics

open Cardinal hiding univ

variable {X : Type} [TopologicalSpace X] [T2Space X] [AlmostDiscreteSpace X]

/-- Precise upper and lower bounds on the index set for an almost
discrete Hausdorff space with capture of every row. -/
theorem thresholds (h : ∀ x : X, AllRowsAt x) (I : Type) :
    (FullTransversalDichotomy (I → X) ↔ #I < boundingNumber) ∧
    (UnrestrictedFullTransversalDichotomy (I → X) ↔ #I < boundingNumber) ∧
    ((∀ x : I → X, AllRowsAt x) ↔ #I < boundingNumber) := by
  have : Nontrivial X := AlmostDiscreteSpace.nontrivial
  have he : #{i : I | NontrivialTopology X} = #I := by
    have hu : {i : I | NontrivialTopology X} = Set.univ := eq_univ_of_forall fun _ ↦ inferInstance
    rw [hu, mk_univ]
  have hf := full_pi_iff_of_allRows (Y := fun _ : I ↦ X) (fun _ ↦ h)
  rw [he] at hf
  have ha : (∀ x : I → X, AllRowsAt x) ↔ #I < boundingNumber := by
    rw [allRows_pi_iff (Y := fun _ : I ↦ X), he, and_iff_right (fun _ ↦ h)]
  exact ⟨hf, ⟨fun hu ↦ hf.mp hu.full, fun hi ↦ ⟨fun x ↦ (ha.mpr hi x).unrestricted⟩⟩, ha⟩

theorem first_countable_power (I : Type) [Countable I] :
    CountableKNetwork (I → First) ∧ PartialTransversalDichotomy (I → First) := by
  have hn : CountableKNetwork (I → First) := CountableKNetwork.pi
  exact ⟨hn, (CountableCsStar.transversal CountableKNetwork.csStar).2⟩

/-- A pair of spaces which pass the partial test in all finite powers
but lose it on multiplication. One factor even has a countable k-network. -/
theorem exists_pair :
    ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      Countable X ∧ T2Space X ∧ FrechetUrysohnSpace X ∧ AlmostDiscreteSpace X ∧
      CountableKNetwork X ∧ ¬Space .four X ∧ (∀ x : X, AllRowsAt x) ∧
      PartialTransversalDichotomy X ∧
      (∀ I : Type, Countable I → PartialTransversalDichotomy (I → X)) ∧
      Countable Y ∧ T2Space Y ∧ FrechetUrysohnSpace Y ∧ AlmostDiscreteSpace Y ∧
      ¬Space .four Y ∧ (∀ y : Y, AllRowsAt y) ∧ PartialTransversalDichotomy Y ∧
      (∀ I : Type, PartialTransversalDichotomy (I → Y) ↔ Finite I) ∧
      (∀ z : X × Y, AllRowsAt z) ∧ ¬PartialTransversalDichotomy (X × Y) := by
  obtain ⟨f, hf⟩ := exists_scale
  exact ⟨First, Second f, _, _, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, first_not_four, first_all, first_partial, fun I _ ↦ (first_countable_power I).2,
    inferInstance, inferInstance, inferInstance, inferInstance, second_not_four hf, second_all hf,
    second_partial hf, partial_power_iff hf, fun z ↦ (first_all z.1).prod (second_all hf z.2),
    product_failure hf⟩

/-- A single countable Hausdorff Fréchet space with two distinct cutoffs,
the first infinite cardinal for the partial dichotomy and the bounding
number for the full dichotomy. -/
theorem exists_finite :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Countable Y ∧ T2Space Y ∧
      FrechetUrysohnSpace Y ∧ AlmostDiscreteSpace Y ∧ ¬Space .four Y ∧
      (∀ y : Y, AllRowsAt y) ∧ PartialTransversalDichotomy Y ∧
      ∀ I : Type, (PartialTransversalDichotomy (I → Y) ↔ Finite I) ∧
        (FullTransversalDichotomy (I → Y) ↔ #I < boundingNumber) ∧
        (UnrestrictedFullTransversalDichotomy (I → Y) ↔ #I < boundingNumber) ∧
        ((∀ x : I → Y, AllRowsAt x) ↔ #I < boundingNumber) := by
  obtain ⟨f, hf⟩ := exists_scale
  exact ⟨Second f, _, inferInstance, inferInstance, inferInstance, inferInstance,
    second_not_four hf, second_all hf, second_partial hf,
    fun I ↦ ⟨partial_power_iff hf I, thresholds (second_all hf) I⟩⟩

/-- A failure of the partial dichotomy on every power with two or
more factors while the full threshold remains the bounding number. -/
theorem exists_square :
    ∃ (Z : Type) (_ : TopologicalSpace Z), Countable Z ∧ T2Space Z ∧
      FrechetUrysohnSpace Z ∧ AlmostDiscreteSpace Z ∧ ¬Space .four Z ∧
      (∀ z : Z, AllRowsAt z) ∧ PartialTransversalDichotomy Z ∧
      ¬PartialTransversalDichotomy (Z × Z) ∧
      ∀ I : Type, (Nontrivial I → ¬PartialTransversalDichotomy (I → Z)) ∧
        (FullTransversalDichotomy (I → Z) ↔ #I < boundingNumber) ∧
        (UnrestrictedFullTransversalDichotomy (I → Z) ↔ #I < boundingNumber) ∧
        ((∀ x : I → Z, AllRowsAt x) ↔ #I < boundingNumber) := by
  obtain ⟨f, hf⟩ := exists_scale
  obtain ⟨W, hw, ha, hp, hn⟩ := exists_axes_of_failure first_partial (second_partial hf)
    (product_failure hf)
  have hr (w : W) : AllRowsAt w :=
    AllRowsAt.of_inducing (x := w) (f := Subtype.val)
      ((first_all w.val.1).prod (second_all hf w.val.2)) IsEmbedding.subtypeVal.isInducing
  exact ⟨W, _, inferInstance, inferInstance, hw, ha,
    fun h ↦ hn (hp.prod_of_three (three_of_four_partial h hp)), hr, hp, hn,
    fun I ↦ ⟨fun _ ↦ not_partial_power_of_not_square hn, thresholds hr I⟩⟩

end TopologyByExample.Alpha.Transversal.Paths
