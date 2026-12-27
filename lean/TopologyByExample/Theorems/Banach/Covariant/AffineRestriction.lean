/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Covariant.BoundedAffine
public import TopologyByExample.Theorems.Banach.Covariant.PowerAction

/-!
# Restricting affine group representations to one coordinate

The affine group of the coordinatewise action contains copies of the
original two factors in each coordinate. Restricting a representation
to such a pair gives covariant actions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open SemidirectProduct
open scoped TopologyByExample.Banach.Semidirect

namespace TopologyByExample.Banach.UniformlyBoundedAction

variable {G K V : Type*} [Group G] [TopologicalSpace G] [DiscreteTopology G]
  [NormedAddCommGroup K] [NormedSpace ℝ K]
  [NormedAddCommGroup V] [NormedSpace ℝ V]
  {π : UniformlyBoundedAction G K} (σ : StrongLinearAction (π.power ℕ 2).AffineGroup V)

omit [DiscreteTopology G] in
/-- Restriction to a single coordinate of the translation subgroup. -/
def singleTranslation (n : ℕ) : IsometricRepresentation K V where
  act x := (σ.act ((π.power ℕ 2).translation (lp.single 2 n x))).toContinuousLinearMap
  norm_act x v := LinearIsometry.norm_map _ _
  zero_act v := by
    have hz : (lp.single (E := fun _ : ℕ ↦ K) 2 n 0) = 0 :=
      map_zero (lp.singleAddMonoidHom (E := fun _ : ℕ ↦ K) 2 n)
    rw [hz]
    exact σ.one_act v
  add_act x y v := by
    rw [lp.single_add, translation_add]
    exact σ.mul_act _ _ v
  continuous_act v := (σ.continuous_act v).comp <|
    (π.power ℕ 2).continuous_translation.comp (lp.isometry_single n).continuous

/-- Restriction to a single coordinate of the acting group. -/
def singleAction (n : ℕ) : StrongLinearAction G V :=
  σ.comp (inr.comp (MonoidHom.mulSingle (fun _ : ℕ ↦ G) n)) continuous_of_discreteTopology

theorem covariant_single (n : ℕ) :
    π.Covariant (singleTranslation σ n) (singleAction σ n) := by
  intro g x v
  let γ : ℕ → G := Pi.mulSingle n g
  let t := (π.power ℕ 2).translation
  change σ.act (inr γ) (σ.act (t (lp.single 2 n x)) v) =
    σ.act (t (lp.single 2 n (π.act g x))) (σ.act (inr γ) v)
  dsimp only [t]
  rw [← σ.mul_act, ← σ.mul_act, inr_translation, power_single,
    show γ n = g from Pi.mulSingle_eq_same ..]

end TopologyByExample.Banach.UniformlyBoundedAction
