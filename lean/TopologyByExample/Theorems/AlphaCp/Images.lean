/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCp.Baire
public import TopologyByExample.Theorems.AlphaCp.Tests
import all TopologyByExample.Theorems.AlphaReflection

/-!
# Baire images and QN spaces

Any family of Baire membership tests factors through a continuous
image in a countable power of the line. On that image we can use
perfect normality. This gives a criterion for arbitrary domains
using the Baire σ-algebra, with no separation requirements.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology
open scoped MeasureTheory

namespace TopologyByExample.SelectionPrinciples

open Alpha Alpha.Orthogonal CardinalCharacteristics

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {e : X → Y}

/-- Quasinormality passes to continuous images. -/
theorem QN.image (h : QN X) (he : Continuous e) (hs : Surjective e) : QN Y := by
  intro f hf
  obtain ⟨ε, hp, ht, hε⟩ := h (fun n ↦ (f n).comp ⟨e, he⟩) fun x ↦ hf (e x)
  refine ⟨ε, hp, ht, fun y ↦ ?_⟩
  obtain ⟨x, rfl⟩ := hs y
  exact hε x

/-- The same transfer with a subsequence. -/
theorem wQN.image (h : wQN X) (he : Continuous e) (hs : Surjective e) : wQN Y := by
  intro f hf
  obtain ⟨φ, hm, ε, hp, ht, hε⟩ := h (fun n ↦ (f n).comp ⟨e, he⟩) fun x ↦ hf (e x)
  refine ⟨φ, hm, ε, hp, ht, fun y ↦ ?_⟩
  obtain ⟨x, rfl⟩ := hs y
  exact hε x

/-- On perfectly normal spaces a quasinormal rate bounds all Borel images. -/
theorem QN.borel_bounded [PerfectlyNormalSpace X] (h : QN X) :
    ∀ g : X → ℕ → ℕ, Measurable[borel X, borel _] g → IsEventuallyBounded (range g) := by
  have : GDeltaSpace X := GDeltaSpace.of_perfectlyNormal
  apply Branch.bounded_borel_iff.mpr
  intro g hg
  exact h.bounded g fun i m ↦ isZeroSet_of_closed_perfectlyNormal
    ((lowerSemicontinuous_iff_isOpen_preimage.mp (hg i) m).isClosed_compl)

/-- QN controls the strongest uniform selection test on all Baire families. -/
theorem QN.one_baire (h : QN X) :
    OnFamilies .one (fun U : Set X ↦ MeasurableSet[baireSigma X] U) := by
  intro A ha
  obtain ⟨f, hf, B, hb, he⟩ := baireSigma.simultaneous ha
  let D (y : range f) := {n | y.val ∈ B n}
  have hd (n) : MeasurableSet[borel (range f)] {y | n ∈ D y} := by
    rw [← BorelSpace.measurable_eq (α := range f)]
    exact (hb n).preimage measurable_subtypeVal
  have hq := h.image hf.rangeFactorization rangeFactorization_surjective
  have hD := one_borel_iff.mpr hq.borel_bounded D hd
  have heq : A = D ∘ rangeFactorization f := by
    ext x n
    exact Set.ext_iff.mp (he n) x
  rwa [heq, range_comp, rangeFactorization_surjective.range_eq, image_univ]

/-- All five uniform tests coincide for every class between the cozero
and Baire sets, even without closure assumptions on that class. -/
theorem onFamilies_iff_qn {P : Set X → Prop} (k : Kind)
    (hl : ∀ U, IsCozero U → P U) (hu : ∀ U, P U → MeasurableSet[baireSigma X] U) :
    OnFamilies k P ↔ QN X := by
  constructor
  · intro h
    apply qn_of_four_cozero
    intro A ha
    let := topology (range A)
    exact (h A (fun n ↦ hl _ (ha n))).weaken (by cases k <;> decide)
  intro h A ha
  let := topology (range A)
  exact (h.one_baire A (fun n ↦ hu _ (ha n))).weaken (by cases k <;> decide)

/-- The QN property of any space is equivalent to eventual boundedness
of every Baire-measurable map into the Baire space. -/
theorem qn_iff_baire_bounded :
    QN X ↔ ∀ g : X → ℕ → ℕ,
      Measurable[baireSigma X, borel _] g → IsEventuallyBounded (range g) := by
  let : MeasurableSpace X := baireSigma X
  rw [← BorelSpace.measurable_eq (α := ℕ → ℕ), ← one_measurable_iff]
  exact (onFamilies_iff_qn .one (fun _ h ↦ baireSigma.cozero h) (fun _ h ↦ h)).symm

/-- For perfectly normal domains the criterion takes its Borel form. -/
theorem qn_iff_borel_bounded [PerfectlyNormalSpace X] :
    QN X ↔ ∀ g : X → ℕ → ℕ,
      Measurable[borel X, borel _] g → IsEventuallyBounded (range g) := by
  rw [qn_iff_baire_bounded, baireSigma.eq_borel]

end TopologyByExample.SelectionPrinciples
