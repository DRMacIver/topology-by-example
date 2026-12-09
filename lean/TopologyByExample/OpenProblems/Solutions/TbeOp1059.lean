/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Basic.Denumerable
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Solutions.TbeOp1059.Baire
public import TopologyByExample.OpenProblems.Solutions.TbeOp1059.Dense
public import TopologyByExample.OpenProblems.Solutions.TbeOp1059.Space

/-!
# TBE-OP-1059: a locally compact space with a separable but no separable compact condensation

Arhangel'skii and Buzyakova (*Better subtopologies*, arXiv:2510.16254, Question 2.7) asked: if a
locally compact space admits a continuous bijection onto a separable space, must it admit a
continuous bijection onto a separable compact space? The answer is no, by I. Juhász, J. van Mill
and L. Soukup, *Condensations with extra properties*, arXiv:2511.13850v1 [math.GN] (17 November
2025; an unrefereed preprint with no journal reference), Theorems 3.1 and 3.2(1) together with
the examples of their §4.2. The preprint was read in full; the question's wording was read in the
arXiv version of Arhangel'skii–Buzyakova, not in its published version.

The witness, one of those listed in §4.2 of the preprint, is `X = ℕ × K`, where `K` is the
countable power of the one-point compactification of a discrete space of cardinality continuum.
`X` is locally compact and Hausdorff.

* No continuous bijection onto a separable compact Hausdorff space: `K` is nowhere separable, and
  the Baire category argument of the preprint's Theorem 3.2(1) applies
  (`no_compact_separable_condensation`).
* A continuous bijection onto a separable Hausdorff space: the preprint (Theorem 3.1) embeds the
  summands into disjoint fibres of a Tychonoff cube, each fibre containing one point of a
  countable dense set, using the homogeneity of the Hilbert cube. We use instead the Cantor cube
  `2 ^ (2 ^ ℕ)` with an explicit countable dense set of finitely determined functions, a coding of
  `K` into the coordinates that are not eventually-false sequences (on which distinct dense points
  already differ), and translation by exclusive or in place of homogeneity. These details are the
  agents' own; the strategy is the preprint's.

Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1059

/-- An enumeration of the countable dense set of finitely determined functions. -/
noncomputable def enumD : ℕ ≃ Dset :=
  haveI : Countable Dset := countable_Dset.to_subtype
  haveI : Infinite Dset := infinite_Dset.to_subtype
  haveI := (nonempty_denumerable Dset).some
  (Denumerable.eqv Dset).symm

/-- The base point of `Kc`. -/
def x₀ : Kc := fun _ => OnePoint.infty

/-- The map of `ℕ × Kc` into the Cantor cube: the `n`-th copy of `Kc` is coded into the fibre of
the `n`-th dense point, and translated so that its base point goes to that dense point. -/
noncomputable def condMap (p : ℕ × Kc) : (ℕ → Bool) → Bool :=
  fun s => xor ((enumD p.1 : (ℕ → Bool) → Bool) s) (xor (hmap p.2 s) (hmap x₀ s))

/-- The coding map is continuous. -/
theorem continuous_condMap : Continuous condMap := by
  refine continuous_pi fun s => ?_
  have hx : Continuous fun b : Bool × Bool => xor b.1 b.2 := continuous_of_discreteTopology
  have h1 : Continuous fun p : ℕ × Kc => (enumD p.1 : (ℕ → Bool) → Bool) s :=
    (continuous_of_discreteTopology : Continuous fun n : ℕ =>
      (enumD n : (ℕ → Bool) → Bool) s).comp continuous_fst
  have h2 : Continuous fun p : ℕ × Kc => hmap p.2 s :=
    (continuous_apply s).comp (continuous_hmap.comp continuous_snd)
  exact hx.comp (h1.prodMk (hx.comp (h2.prodMk continuous_const)))

/-- The base point of the `n`-th copy goes to the `n`-th dense point. -/
theorem condMap_x₀ (n : ℕ) : condMap (n, x₀) = enumD n := by
  funext s
  simp [condMap]

/-- The coding map is injective. -/
theorem condMap_injective : Injective condMap := by
  rintro ⟨n, x⟩ ⟨n', x'⟩ h
  have hE : EqOn (enumD n : (ℕ → Bool) → Bool) (enumD n') evZero := by
    intro s hs
    have := congrFun h s
    simpa [condMap, hmap_eq_false hs] using this
  have hn : n = n' :=
    enumD.injective (Subtype.ext (eq_of_eqOn_evZero (enumD n).property (enumD n').property hE))
  subst hn
  have hx : hmap x = hmap x' := by
    funext s
    have := congrFun h s
    simp only [condMap] at this
    revert this
    cases (enumD n : (ℕ → Bool) → Bool) s <;> cases hmap x s <;> cases hmap x' s <;>
      cases hmap x₀ s <;> simp
  rw [hmap_injective hx]

/-- Every dense point lies in the range of the coding map. -/
theorem Dset_subset_range : Dset ⊆ range condMap := fun δ hδ =>
  ⟨(enumD.symm ⟨δ, hδ⟩, x₀), by rw [condMap_x₀, Equiv.apply_symm_apply]⟩

/-- The range of the coding map is separable. -/
instance : SeparableSpace (range condMap) := by
  refine ⟨⟨Subtype.val ⁻¹' Dset, countable_Dset.preimage Subtype.val_injective, ?_⟩⟩
  rw [Subtype.dense_iff, Subtype.image_preimage_coe, inter_eq_right.mpr Dset_subset_range,
    dense_Dset.closure_eq]
  exact subset_univ _

/-- TBE-OP-1059 is refuted: `ℕ × (OnePoint (Set ℕ))^ℕ`, with `Set ℕ` discrete, is locally compact
and Hausdorff and condenses onto a separable Hausdorff space, but onto no separable compact
Hausdorff space (Juhász–van Mill–Soukup, arXiv:2511.13850, preprint). -/
theorem disproved :
    ¬ QagtPartQ3.ArhangelskiiBuzyakovaLocallyCompactOntoSeparableOntoSeparableCompact := by
  intro hP
  obtain ⟨K, _, g, _, _, _, hgc, hgb⟩ := hP (ℕ × Kc) inferInstance inferInstance
    ⟨range condMap, inferInstance, rangeFactorization condMap, inferInstance, inferInstance,
      continuous_condMap.subtype_mk _,
      ⟨fun a b h => condMap_injective (congrArg Subtype.val h), rangeFactorization_surjective⟩⟩
  exact no_compact_separable_condensation nowhereSeparable_kc g hgc hgb

end TopologyByExample.OpenProblems.Solutions.TbeOp1059
