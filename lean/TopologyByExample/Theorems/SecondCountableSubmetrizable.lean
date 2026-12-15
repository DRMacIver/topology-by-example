/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Submetrizable
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Metrizable.Basic

/-!
# Second countable functionally Hausdorff spaces are submetrizable

Let `X` be functionally Hausdorff and second countable. For each pair of distinct points choose a
continuous real function separating them; the pairs it separates form an open subset of `X × X`.
These open sets cover the complement of the diagonal, which is Lindelöf because `X × X` is second
countable, so countably many of the functions already separate all pairs of distinct points.
Together they give a continuous injection of `X` into a countable power of `ℝ`, which is
metrizable, and the topology induced by this injection is a coarser metrizable topology.

Main result:
`TopologyByExample.submetrizableSpace_of_secondCountableTopology_of_functionallyHausdorffSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A second countable functionally Hausdorff space is submetrizable. -/
theorem submetrizableSpace_of_secondCountableTopology_of_functionallyHausdorffSpace
    [FunctionallyHausdorffSpace X] [SecondCountableTopology X] :
    SubmetrizableSpace X := by
  let P := {p : X × X // p.1 ≠ p.2}
  choose sep hsep using fun p : P ↦
    (functionallyHausdorffSpace_iff_real (X := X)).1 inferInstance p.val.1 p.val.2 p.property
  let U : P → Set (X × X) := fun p ↦ {q | sep p q.1 ≠ sep p q.2}
  have hUo : ∀ p, IsOpen (U p) := fun p ↦
    isOpen_ne_fun ((sep p).continuous.comp continuous_fst) ((sep p).continuous.comp continuous_snd)
  have hcov : {q : X × X | q.1 ≠ q.2} ⊆ ⋃ p, U p := fun q hq ↦
    mem_iUnion.mpr ⟨⟨q, hq⟩, hsep ⟨q, hq⟩⟩
  obtain ⟨r, hr, hrcov⟩ :=
    (HereditarilyLindelofSpace.isLindelof _).elim_countable_subcover U hUo hcov
  have : Countable r := hr.to_subtype
  let e : X → (r → ℝ) := fun x p ↦ sep p x
  have hecont : Continuous e := continuous_pi fun p ↦ (sep p).continuous
  have heinj : Function.Injective e := by
    intro x y hxy
    by_contra hne
    obtain ⟨p, hp, hpq⟩ := mem_iUnion₂.mp (hrcov (show (x, y) ∈ {q : X × X | q.1 ≠ q.2} from hne))
    exact hpq (congrFun hxy ⟨p, hp⟩)
  refine ⟨⟨induced e inferInstance, hecont.le_induced, ?_⟩⟩
  let _ : TopologicalSpace X := induced e inferInstance
  exact IsEmbedding.metrizableSpace (f := e) ⟨⟨rfl⟩, heinj⟩

end TopologyByExample
