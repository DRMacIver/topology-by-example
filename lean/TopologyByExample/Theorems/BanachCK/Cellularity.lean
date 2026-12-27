/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.CellularEmbedding
public import TopologyByExample.Theorems.BanachCK.CellularVector
public import TopologyByExample.Theorems.BanachCK.CoordinateSupport
import TopologyByExample.Theorems.BanachCK.BanachMazurC0

/-!
# Cellularity as an invariant of real function spaces

With nonzero separable coefficients, the linear isomorphism type of
the functions vanishing at infinity determines the cellularity of
the domain. More generally an embedding gives an inequality, and
even a bounded linear injection bounds the cellularity of the
source domain by the density of the target domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set Topology TopologicalSpace
open scoped Cardinal ZeroAtInfty

namespace TopologyByExample

open Cardinals BanachCK

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Test upper bounds on cellularity using indexed cellular families. -/
theorem cellularity_le_iff_forall_hasCellularFamily {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) :
    cellularity X ≤ κ ↔ ∀ I : Type u, HasCellularFamily X I → #I ≤ κ := by
  refine ⟨fun h _ hi ↦ hi.mk_le_cellularity.trans h, fun h ↦ ?_⟩
  refine (cellularity_le_iff hκ).mpr fun U ho hd ↦ h U ?_
  exact ⟨Subtype.val, fun i ↦ (ho _ i.property).1, fun i ↦ (ho _ i.property).2,
    fun i j h ↦ hd i.property j.property (Subtype.val_injective.ne h)⟩

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [Nontrivial E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [SeparableSpace F]
  [T2Space X] [WeaklyLocallyCompactSpace X]

/-- Scalar c₀ embeds into functions with nonzero coefficients on any domain
carrying the appropriate cellular family. -/
theorem HasCellularFamily.nonempty_vector_linearIsometry (E : Type*)
    [NormedAddCommGroup E] [NormedSpace ℝ E] [Nontrivial E] {I : Type*}
    [TopologicalSpace I] [DiscreteTopology I] (h : HasCellularFamily X I) :
    Nonempty (C₀(I, ℝ) →ₗᵢ[ℝ] C₀(X, E)) := by
  obtain ⟨i⟩ := C0.nonempty_linearIsometry_scalar (X := X) E
  exact ⟨i.comp (h.nonempty_linearIsometry ℝ).some⟩

namespace BanachCK.C0

/-- The cardinal bound for every linear topological embedding, with separable
target coefficients. -/
theorem cellularity_le_of_isEmbedding {T : C₀(X, E) →L[ℝ] C₀(Y, F)} (h : IsEmbedding T) :
    cellularity X ≤ cellularity Y := by
  refine (cellularity_le_iff_forall_hasCellularFamily (aleph0_le_cellularity _)).mpr
    fun I hi ↦ ?_
  let : TopologicalSpace I := ⊥
  have := discreteTopology_bot I
  obtain ⟨i⟩ := hi.nonempty_vector_linearIsometry E
  exact mk_le_cellularity_of_isEmbedding (T := T.comp i.toContinuousLinearMap)
    (h.comp i.isometry.isEmbedding)

/-- A bounded linear injection need not have closed range. It still bounds
the cellularity of X by the density of Y. -/
theorem cellularity_le_density_of_injective {T : C₀(X, E) →L[ℝ] C₀(Y, F)} (h : Injective T) :
    cellularity X ≤ density Y := by
  refine (cellularity_le_iff_forall_hasCellularFamily (aleph0_le_density _)).mpr
    fun I hi ↦ ?_
  let : TopologicalSpace I := ⊥
  have := discreteTopology_bot I
  obtain ⟨i⟩ := hi.nonempty_vector_linearIsometry E
  simpa only [Cardinal.lift_id] using lift_mk_le_density_of_injective
    (T := T.comp i.toContinuousLinearMap) (h.comp i.injective)

/-- Cellularity is a linear isomorphism invariant with nonzero separable coefficients. -/
theorem cellularity_eq_of_equiv [SeparableSpace E] [Nontrivial F] [T2Space Y]
    [WeaklyLocallyCompactSpace Y] (e : C₀(X, E) ≃L[ℝ] C₀(Y, F)) :
    cellularity X = cellularity Y :=
  le_antisymm (cellularity_le_of_isEmbedding (T := e.toContinuousLinearMap)
    e.toHomeomorph.isEmbedding) (cellularity_le_of_isEmbedding (T := e.symm.toContinuousLinearMap)
      e.symm.toHomeomorph.isEmbedding)

/-- Detect the cellularity directly from the sizes of the c₀ spaces admitting
bounded linear embeddings. -/
theorem cellularity_le_iff_c0_embeddings (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [Nontrivial E] [SeparableSpace E] {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) :
    cellularity X ≤ κ ↔ ∀ (I : Type u) [TopologicalSpace I] [DiscreteTopology I],
      ∀ T : C₀(I, ℝ) →L[ℝ] C₀(X, E), IsEmbedding T → #I ≤ κ := by
  refine ⟨fun h _ _ _ _ ht ↦ (mk_le_cellularity_of_isEmbedding ht).trans h, fun h ↦ ?_⟩
  refine (cellularity_le_iff_forall_hasCellularFamily hκ).mpr fun I hi ↦ ?_
  let : TopologicalSpace I := ⊥
  have := discreteTopology_bot I
  obtain ⟨i⟩ := hi.nonempty_vector_linearIsometry E
  exact h I i.toContinuousLinearMap i.isometry.isEmbedding

end BanachCK.C0

end TopologyByExample
