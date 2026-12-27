/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Cellularity
public import TopologyByExample.Theorems.BanachCK.StoneCech
import TopologyByExample.Cardinals.MapMonotonicity
import TopologyByExample.Theorems.Banach.Norming

/-!
# Cellularity and bounded continuous functions

For Tychonoff spaces, bounded continuous functions with nonzero
separable coefficients determine cellularity up to linear isomorphism.
For general spaces the same comparison holds on Stone–Čech
compactifications. Only scalar functions need to extend over the
compactification in the proof of the upper bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set Topology TopologicalSpace
open scoped Cardinal ZeroAtInfty BoundedContinuousFunction

namespace TopologyByExample.BanachCK

open Banach Cardinals

universe u

variable {X Y I : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace I] [DiscreteTopology I]
  {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [Nontrivial E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [SeparableSpace F]

/-- A copy of c₀ in bounded continuous functions is controlled by
the cellularity of the Stone–Čech compactification. -/
theorem mk_le_cellularity_stoneCech_of_isEmbedding {T : C₀(I, ℝ) →L[ℝ] (Y →ᵇ F)}
    (h : IsEmbedding T) : #I ≤ cellularity (StoneCech Y) := by
  obtain ⟨ε, he, hu⟩ := C0.exists_lt_norm_unit h
  obtain ⟨p, -, hp⟩ := exists_norming_sequence F
  let j := ((stoneCechEquiv (𝕜 := ℝ) (X := Y) (E := ℝ)).symm.trans
    compactEquivZeroAtInfty).toLinearIsometry
  let S (n : ℕ) := j.toContinuousLinearMap.comp (((p n).compLeftContinuousBounded Y).comp T)
  refine C0.mk_le_cellularity_of_countable_family S he fun i ↦ ?_
  obtain ⟨y, hy⟩ : ∃ y, ε < ‖T (c0Unit i) y‖ := by
    by_contra! h
    exact (hu i).not_ge (((T (c0Unit i)).norm_le he.le).mpr h)
  obtain ⟨n, hn⟩ := hp _ _ hy
  let f := (p n).compLeftContinuousBounded Y (T (c0Unit i))
  refine ⟨n, hn.trans_le ?_⟩
  change p n (T (c0Unit i) y) ≤ ‖j f‖
  rw [j.norm_map]
  exact (le_abs_self _).trans ((Real.norm_eq_abs _).symm.le.trans (f.norm_coe_le_norm y))

/-- A bounded linear embedding between spaces of bounded functions compares
the cellularities of the compactifications. -/
theorem cellularity_stoneCech_le_of_isEmbedding {T : (X →ᵇ E) →L[ℝ] (Y →ᵇ F)}
    (h : IsEmbedding T) : cellularity (StoneCech X) ≤ cellularity (StoneCech Y) := by
  refine (cellularity_le_iff_forall_hasCellularFamily (aleph0_le_cellularity _)).mpr
    fun I hi ↦ ?_
  let : TopologicalSpace I := ⊥
  have := discreteTopology_bot I
  obtain ⟨i⟩ := hi.nonempty_vector_linearIsometry E
  let j : C₀(I, ℝ) →ₗᵢ[ℝ] (X →ᵇ E) :=
    stoneCechRestriction.comp ((vectorCompactEquivZeroAtInfty E).symm.toLinearIsometry.comp i)
  exact mk_le_cellularity_stoneCech_of_isEmbedding (T := T.comp j.toContinuousLinearMap)
    (h.comp j.isometry.isEmbedding)

/-- For Tychonoff spaces the comparison passes to the original spaces. -/
theorem cellularity_le_of_isEmbedding_bounded [T35Space X] [T35Space Y]
    {T : (X →ᵇ E) →L[ℝ] (Y →ᵇ F)} (h : IsEmbedding T) : cellularity X ≤ cellularity Y := by
  have he (Z : Type u) [TopologicalSpace Z] [T35Space Z] :
      cellularity Z = cellularity (StoneCech Z) :=
    cellularity_eq_of_isDenseEmbedding isEmbedding_stoneCechUnit denseRange_stoneCechUnit
  rw [he X, he Y]
  exact cellularity_stoneCech_le_of_isEmbedding h

/-- Bounded function spaces with nonzero separable coefficients determine
the cellularity of a Tychonoff space. -/
theorem cellularity_eq_of_equiv_bounded [T35Space X] [T35Space Y] [SeparableSpace E]
    [Nontrivial F] (e : (X →ᵇ E) ≃L[ℝ] (Y →ᵇ F)) : cellularity X = cellularity Y :=
  le_antisymm (cellularity_le_of_isEmbedding_bounded (T := e.toContinuousLinearMap)
    e.toHomeomorph.isEmbedding) (cellularity_le_of_isEmbedding_bounded
      (T := e.symm.toContinuousLinearMap) e.symm.toHomeomorph.isEmbedding)

end TopologyByExample.BanachCK
