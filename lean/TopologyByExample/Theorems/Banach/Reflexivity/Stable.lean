/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.Real
public import Mathlib.Analysis.Normed.Group.Constructions
import Mathlib.Topology.Order.Compact
import Mathlib.Analysis.Normed.Group.Continuity
import Mathlib.Topology.Algebra.Order.Group
import Mathlib.Topology.Algebra.Ring.Real

/-!
# Stability of a norm

A real-valued norm is stable when iterated ultralimits of the distances
between two bounded families commute. We use the equivalent formulation
with the squared norm of a sum for compatibility with ℓ² sums.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Topology Set

namespace TopologyByExample.Banach

universe u

variable {I J : Type*}

/-- A bounded family of real numbers tends to its ultralimit. -/
theorem tendsto_ultralimit_of_abs_le (p : Ultrafilter I) {f : I → ℝ} {C : ℝ}
    (h : ∀ i, |f i| ≤ C) : Tendsto f p (𝓝 (limUnder p f)) := by
  have hb : ((p.map f : Ultrafilter ℝ) : Filter ℝ) ≤ 𝓟 (Icc (-C) C) := by
    rw [le_principal_iff, Ultrafilter.coe_map, Filter.mem_map]
    exact Filter.univ_mem' fun i ↦ abs_le.mp (h i)
  obtain ⟨a, -, ha⟩ := isCompact_Icc.ultrafilter_le_nhds _ hb
  rw [Ultrafilter.coe_map] at ha
  exact tendsto_nhds_limUnder ⟨a, ha⟩

/-- Stability of the norm of an additive group, tested on bounded families. -/
def HasStableNorm (E : Type u) [NormedAddCommGroup E] : Prop :=
  ∀ ⦃A B : Type u⦄ (p : Ultrafilter A) (q : Ultrafilter B)
    (x : A → E) (y : B → E) ⦃C D : ℝ⦄,
    (∀ i, ‖x i‖ ≤ C) → (∀ j, ‖y j‖ ≤ D) →
    limUnder p (fun i ↦ limUnder q fun j ↦ ‖x i + y j‖ ^ 2) =
      limUnder q (fun j ↦ limUnder p fun i ↦ ‖x i + y j‖ ^ 2)

/-- A finite-dimensional starting case for building stable spaces. -/
theorem hasStableNorm_real : HasStableNorm ℝ := by
  intro I J p q x y C D hx hy
  have tx := tendsto_ultralimit_of_abs_le p (f := x) (by simpa using hx)
  have ty := tendsto_ultralimit_of_abs_le q (f := y) (by simpa using hy)
  have h₁ (i : I) := ((ty.const_add (x i)).norm.pow 2).limUnder_eq
  have h₂ (j : J) := ((tx.add_const (y j)).norm.pow 2).limUnder_eq
  simp only [h₁, h₂]
  exact ((tx.add_const _).norm.pow 2).limUnder_eq.trans
    ((ty.const_add _).norm.pow 2).limUnder_eq.symm

namespace HasStableNorm

variable {E F : Type u} [NormedAddCommGroup E] [NormedAddCommGroup F]
  {x : I → E} {y : J → E} {C D : ℝ}

/-- A common bound on squared norms of sums. -/
theorem abs_sq_add_le (hx : ∀ i, ‖x i‖ ≤ C) (hy : ∀ j, ‖y j‖ ≤ D) (i : I) (j : J) :
    |‖x i + y j‖ ^ 2| ≤ (C + D) ^ 2 := by
  rw [abs_of_nonneg (sq_nonneg _)]
  exact pow_le_pow_left₀ (norm_nonneg _) ((norm_add_le _ _).trans (add_le_add (hx i) (hy j))) _

/-- Boundedness supplies the inner ultralimit of squared norms. -/
theorem tendsto_sq_add (q : Ultrafilter J) (x : E) (hy : ∀ j, ‖y j‖ ≤ D) :
    Tendsto (fun j ↦ ‖x + y j‖ ^ 2) q (𝓝 (limUnder q fun j ↦ ‖x + y j‖ ^ 2)) :=
  tendsto_ultralimit_of_abs_le q (C := (‖x‖ + D) ^ 2) fun j ↦
    abs_sq_add_le (x := fun _ : Unit ↦ x) (fun _ ↦ le_rfl) hy () j

/-- Boundedness also supplies the outer ultralimit. -/
theorem tendsto_iterated (p : Ultrafilter I) (q : Ultrafilter J)
    (hx : ∀ i, ‖x i‖ ≤ C) (hy : ∀ j, ‖y j‖ ≤ D) :
    Tendsto (fun i ↦ limUnder q fun j ↦ ‖x i + y j‖ ^ 2) p
      (𝓝 (limUnder p fun i ↦ limUnder q fun j ↦ ‖x i + y j‖ ^ 2)) :=
  tendsto_ultralimit_of_abs_le p (C := (C + D) ^ 2) fun i ↦
    le_of_tendsto (tendsto_sq_add q (x i) hy).abs
      (Eventually.of_forall (abs_sq_add_le hx hy i))

private theorem iterated_prod (p : Ultrafilter I) (q : Ultrafilter J)
    {a : I → E × F} {b : J → E × F} (ha : ∀ i, ‖a i‖ ≤ C) (hb : ∀ j, ‖b j‖ ≤ D) :
    limUnder p (fun i ↦ limUnder q fun j ↦ ‖a i + b j‖ ^ 2) =
      max (limUnder p (fun i ↦ limUnder q fun j ↦ ‖(a i).1 + (b j).1‖ ^ 2))
        (limUnder p (fun i ↦ limUnder q fun j ↦ ‖(a i).2 + (b j).2‖ ^ 2)) := by
  have ha₁ (i : I) := (norm_fst_le (a i)).trans (ha i)
  have ha₂ (i : I) := (norm_snd_le (a i)).trans (ha i)
  have hb₁ (j : J) := (norm_fst_le (b j)).trans (hb j)
  have hb₂ (j : J) := (norm_snd_le (b j)).trans (hb j)
  have hs (i : I) (j : J) : ‖a i + b j‖ ^ 2 =
      max (‖(a i).1 + (b j).1‖ ^ 2) (‖(a i).2 + (b j).2‖ ^ 2) := by
    rw [Prod.norm_def, Prod.fst_add, Prod.snd_add]
    exact max_pow_of_nonneg (norm_nonneg _) (norm_nonneg _) 2
  simp only [hs]
  have ht (i : I) := ((tendsto_sq_add q (a i).1 hb₁).max
    (tendsto_sq_add q (a i).2 hb₂)).limUnder_eq
  simp only [ht]
  exact ((tendsto_iterated p q ha₁ hb₁).max (tendsto_iterated p q ha₂ hb₂)).limUnder_eq

/-- Sup products preserve stability. -/
theorem prod (hE : HasStableNorm E) (hF : HasStableNorm F) : HasStableNorm (E × F) := by
  intro I J p q x y C D hx hy
  rw [iterated_prod p q hx hy]
  simp_rw [add_comm (x _) (y _)]
  rw [iterated_prod q p hy hx]
  simp_rw [add_comm (y _).1 (x _).1, add_comm (y _).2 (x _).2]
  exact congrArg₂ max
    (hE p q _ _ (fun i ↦ (norm_fst_le _).trans (hx i)) (fun j ↦ (norm_fst_le _).trans (hy j)))
    (hF p q _ _ (fun i ↦ (norm_snd_le _).trans (hx i)) (fun j ↦ (norm_snd_le _).trans (hy j)))

end HasStableNorm

end TopologyByExample.Banach
