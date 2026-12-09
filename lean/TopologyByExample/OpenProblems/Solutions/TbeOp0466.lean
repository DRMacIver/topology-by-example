/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# TBE-OP-0466: a group condensing onto a compactum need not condense onto a compact group

We disprove `QagtPartQ3.ArhangelskiiBuzyakovaGroupOntoCompactOntoCompactGroup`, the compact case
of Question 2.8 of Arhangel'skii and Buzyakova: must a Hausdorff topological group that admits a
continuous bijection onto a compact Hausdorff space admit one onto a compact Hausdorff
topological group?

The answer is no, for a reason of cardinality. The discrete group `ℤ` (written multiplicatively)
condenses onto the one-point compactification of `ℕ`, since both are countably infinite and every
map out of a discrete space is continuous. But a countable compact Hausdorff group is finite
(`finite_of_countable`): it is a countable union of closed singletons, so by the Baire category
theorem some singleton is open, and then the group is discrete and compact. Hence no continuous
bijection from `ℤ` onto a compact Hausdorff group exists, whatever the group structure.

The answer is in the literature: I. Juhász, J. van Mill and L. Soukup, *Condensations with extra
properties* (arXiv:2511.13850, preprint), §4.3, quote the compact case for locally compact groups
and answer it negatively by a cardinality argument, with a discrete group of cardinality `ℵ_ω`
(an infinite compact group has cardinality `2^τ` for some `τ`, by a theorem of Comfort). They
remark that the intended question may be about groups of the right cardinality, and answer that
version too: `ℝ` and `ℤ × (S¹)^τ` condense onto compact spaces but not onto compact homogeneous
spaces. Our counterexample is discrete, hence locally compact, so it also answers the locally
compact form. The countable witness `ℤ` and the Baire argument below differ from the paper's
witness and argument. Section 4.3 of the arXiv version of the paper, and Question 2.8 in the
arXiv version of Arhangel'skii and Buzyakova, *Better subtopologies* (arXiv:2510.16254), were read
directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0466

open Function

/-- A countable compact Hausdorff topological group is finite. -/
theorem finite_of_countable (H : Type*) [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
    [CompactSpace H] [T2Space H] [Countable H] : Finite H := by
  obtain ⟨x, hx⟩ := nonempty_interior_of_iUnion_of_closed (fun x : H ↦ isClosed_singleton)
    (Set.iUnion_singleton_eq_range id ▸ Set.range_id)
  have hx' : interior ({x} : Set H) = {x} := by
    obtain ⟨y, hy⟩ := hx
    obtain rfl : y = x := interior_subset hy
    exact Set.Subset.antisymm interior_subset (Set.singleton_subset_iff.2 hy)
  have h1 : IsOpen ({1} : Set H) := by
    have := (Homeomorph.mulLeft x⁻¹).isOpenMap _ (hx' ▸ isOpen_interior : IsOpen ({x} : Set H))
    simpa [Set.image_singleton] using this
  have : DiscreteTopology H := discreteTopology_of_isOpen_singleton_one h1
  exact finite_of_compact_of_discrete

/-- The discrete topology on the multiplicative integers. -/
@[implicit_reducible]
def discreteInt : TopologicalSpace (Multiplicative ℤ) := ⊥

attribute [local instance] discreteInt

instance : DiscreteTopology (Multiplicative ℤ) := ⟨rfl⟩

/-- The counterexample group is locally compact (it is discrete). -/
theorem locallyCompactSpace_int : LocallyCompactSpace (Multiplicative ℤ) := inferInstance

/-- The discrete group `ℤ` condenses onto the one-point compactification of `ℕ`. -/
theorem exists_condensation_onePoint :
    ∃ f : Multiplicative ℤ → OnePoint ℕ, Continuous f ∧ Bijective f :=
  let e : Multiplicative ℤ ≃ OnePoint ℕ :=
    (Multiplicative.toAdd.trans (Denumerable.eqv ℤ)).trans (Denumerable.eqv (Option ℕ)).symm
  ⟨e, continuous_of_discreteTopology, e.bijective⟩

/-- The discrete group `ℤ` admits no continuous bijection onto a compact Hausdorff topological
group. -/
theorem not_exists_condensation_compactGroup :
    ¬ ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (g : Multiplicative ℤ → H),
      IsTopologicalGroup H ∧ CompactSpace H ∧ T2Space H ∧ Continuous g ∧ Bijective g := by
  rintro ⟨H, _, _, g, _, _, _, -, hg⟩
  have : Countable (Multiplicative ℤ) := inferInstanceAs (Countable ℤ)
  have : Countable H := (Equiv.ofBijective g hg).symm.injective.countable
  have := finite_of_countable H
  have : Finite ℤ := Finite.of_injective g hg.1
  exact not_finite ℤ

/-- **TBE-OP-0466** fails: the discrete group `ℤ` condenses onto a compact Hausdorff space but
not onto a compact Hausdorff topological group. -/
theorem disproved : ¬ QagtPartQ3.ArhangelskiiBuzyakovaGroupOntoCompactOntoCompactGroup := by
  intro h
  obtain ⟨f, hf, hb⟩ := exists_condensation_onePoint
  exact not_exists_condensation_compactGroup
    (h (Multiplicative ℤ) inferInstance inferInstance ⟨OnePoint ℕ, inferInstance, f,
      inferInstance, inferInstance, hf, hb⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0466
