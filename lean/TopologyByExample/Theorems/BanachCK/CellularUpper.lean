/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.CellularFamilies
public import TopologyByExample.Theorems.BanachCK.CoordinateBounds
import TopologyByExample.Theorems.BanachCK.FiniteClassification
import TopologyByExample.Theorems.BanachCK.Restriction

/-!
# Copies of c₀ yield disjoint open families

A bounded linear embedding into a real function space produces a
nonvanishing uniformly bounded family of columns. The ℓ¹ row bound
gives bounded multiplicity of their superlevel sets. Finite index
sets are handled by separating finitely many points and counting
dimensions on finite spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set Topology
open scoped ZeroAtInfty

namespace TopologyByExample

variable {X I : Type*} [TopologicalSpace X]

/-- Finite sets of distinct points yield disjoint open families in Hausdorff spaces. -/
theorem HasCellularFamily.of_finite [T2Space X] [Finite I] (e : I ↪ X) :
    HasCellularFamily X I := by
  obtain ⟨U, ho, hd⟩ := (finite_range e).t2_separation
  exact ⟨U ∘ e, fun i ↦ (ho _).2, fun i ↦ ⟨e i, (ho _).1⟩,
    fun i j h ↦ hd (mem_range_self i) (mem_range_self j) (e.injective.ne h)⟩

namespace BanachCK.C0

open Banach

variable [TopologicalSpace I] [DiscreteTopology I] {T : C₀(I, ℝ) →L[ℝ] C₀(X, ℝ)}

/-- Uniformly large images of coordinate vectors suffice for an infinite cellular family.
No separation axiom on X is needed in this direction. -/
theorem hasCellularFamily_of_lt_norm_unit [Infinite I] {ε : ℝ}
    (he : 0 < ε) (hu : ∀ i : I, ε < ‖T (c0Unit i)‖) : HasCellularFamily X I := by
  obtain ⟨M, hm⟩ := bounded_multiplicity_unit T he
  refine HasCellularFamily.of_bounded_multiplicity
    (fun i ↦ isOpen_lt continuous_const (T (c0Unit i)).continuous.norm) ?_ hm
  intro i
  by_contra hn
  apply (hu i).not_ge
  exact (norm_le he.le).mpr fun x ↦ le_of_not_gt fun h ↦ hn ⟨x, h⟩

/-- For finitely many coordinates an injective map suffices. -/
theorem hasCellularFamily_of_finite_injective [Finite I] [T2Space X] (h : Injective T) :
    HasCellularFamily X I := by
  let := Fintype.ofFinite I
  rcases finite_or_infinite X with hX | hX
  · let := Fintype.ofFinite X
    let i := (equivFnOfDiscrete I ℝ).symm.trans compactEquivZeroAtInfty.toLinearEquiv
    let j := compactEquivZeroAtInfty.symm.toLinearEquiv.trans (equivFnOfDiscrete X ℝ)
    let f := j.toLinearMap.comp (T.toLinearMap.comp i.toLinearMap)
    have hi : Injective f := j.injective.comp (h.comp i.injective)
    have hc : Fintype.card I ≤ Fintype.card X := by
      simpa only [Module.finrank_pi] using LinearMap.finrank_le_finrank_of_injective hi
    exact HasCellularFamily.of_finite (Embedding.nonempty_of_card_le hc).some
  exact HasCellularFamily.of_finite
    ((Fintype.equivFin I).toEmbedding.trans (Fin.valEmbedding.trans (Infinite.natEmbedding X)))

/-- An isomorphic copy of c₀(I) forces an I-indexed cellular family. -/
theorem hasCellularFamily_of_isEmbedding [T2Space X] (h : IsEmbedding T) :
    HasCellularFamily X I := by
  rcases finite_or_infinite I with hi | hi
  · exact hasCellularFamily_of_finite_injective h.injective
  obtain ⟨_, he, hu⟩ := exists_lt_norm_unit h
  exact hasCellularFamily_of_lt_norm_unit he hu

end BanachCK.C0

end TopologyByExample
