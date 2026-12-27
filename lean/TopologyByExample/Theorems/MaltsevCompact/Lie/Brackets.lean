/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Chart
public import Mathlib.Topology.LocallyConstant.Basic

/-!
# Adjoints and commutators in a compact matrix Lie algebra

The one-parameter subgroups give skew Hermitian velocities. Conjugation
preserves the Lie algebra and differentiating it gives commutators.
For a connected group, commuting with the Lie algebra is equivalent to
commuting with the group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

namespace Closed

variable (S : Closed ι)

theorem skew {X : Mat ι} (hx : X ∈ S.alg) : Xᴴ = -X := by
  have he : (fun t : ℝ ↦ exp (t • Xᴴ)) = fun t : ℝ ↦ exp (t • -X) := by
    funext t
    have hs : t • Xᴴ = (t • X)ᴴ := by rw [conjTranspose_smul,star_trivial]
    rw [hs, Matrix.exp_conjTranspose,smul_neg,
      S.adj_exp (S.exp_smul_mem hx t)]
  exact ((curve_deriv Xᴴ).congr_of_eventuallyEq (Filter.EventuallyEq.of_eq he.symm)).unique
    (curve_deriv (-X))

theorem commute_alg {A : Mat ι} (h : ∀ g ∈ S, Commute A g) {X : Mat ι} (hx : X ∈ S.alg) :
    Commute A X := by
  have he : (fun t : ℝ ↦ A * exp (t • X)) = fun t : ℝ ↦ exp (t • X) * A :=
    funext fun t ↦ (h _ (S.exp_smul_mem hx t)).eq
  exact (((curve_deriv X).const_mul A).congr_of_eventuallyEq
    (Filter.EventuallyEq.of_eq he.symm)).unique ((curve_deriv X).mul_const A)

theorem conj_mem {g X : Mat ι} (hg : g ∈ S) (hx : X ∈ S.alg) : g * X * gᴴ ∈ S.alg :=
  S.tangent_of_deriv (((curve_deriv X).const_mul g).mul_const gᴴ)
    (by simp [S.right hg]) (Eventually.of_forall fun t ↦
      S.mul (S.mul hg (S.exp_smul_mem hx t)) (S.adj hg))

theorem deriv_mem {f : ℝ → Mat ι} {X : Mat ι} (h : ∀ t, f t ∈ S.alg)
    (hf : HasDerivAt f X 0) : X ∈ S.alg := by
  apply S.alg.isClosed_of_finiteDimensional.mem_of_tendsto hf.tendsto_slope_zero
  exact Eventually.of_forall fun _ ↦ S.alg.smul_mem _ (S.alg.sub_mem (h _) (h _))

theorem bracket {X Y : Mat ι} (hx : X ∈ S.alg) (hy : Y ∈ S.alg) :
    X * Y - Y * X ∈ S.alg := by
  apply S.deriv_mem (f := fun t ↦ exp (t • X) * Y * exp (t • -X))
  · intro t
    rw [smul_neg,← S.adj_exp (S.exp_smul_mem hx t)]
    exact S.conj_mem (S.exp_smul_mem hx t) hy
  · simpa [sub_eq_add_neg] using!
      ((curve_deriv X).mul_const Y).mul (curve_deriv (-X))

theorem commute_group (hs : IsPreconnected S.carrier)
    {A : Mat ι} (h : ∀ X ∈ S.alg, Commute A X) {g : Mat ι} (hg : g ∈ S) : Commute A g := by
  let f := fun p : S.carrier ↦ p.val * A * p.valᴴ
  have hf : IsLocallyConstant f := by
    refine (IsLocallyConstant.iff_eventually_eq _).mpr fun p ↦ ?_
    have ht : Tendsto (fun q : S.carrier ↦ p.valᴴ * q.val) (𝓝 p) (𝓝 1) := by
      have hh : Continuous fun q : S.carrier ↦ p.valᴴ * q.val :=
        continuous_const.mul continuous_subtypeVal
      simpa only [S.left p.property] using! hh.continuousAt.tendsto (x := p)
    filter_upwards [ht.eventually S.generates_near] with q hq
    obtain ⟨X,hx,e⟩ := hq (S.mul (S.adj p.property) q.property)
    have hc : Commute A (p.valᴴ * q.val) := e ▸ (h X hx).exp_right
    change q.val * A * q.valᴴ = p.val * A * p.valᴴ
    calc
      _ = p.val * (p.valᴴ * q.val) * A * q.valᴴ := by
        rw [← mul_assoc p.val,S.right p.property,one_mul]
      _ = _ := by
        rw [mul_assoc p.val (p.valᴴ * q.val),← hc.eq,← mul_assoc,mul_assoc,
          mul_assoc p.valᴴ,S.right q.property,mul_one]
  have : PreconnectedSpace S.carrier := isPreconnected_iff_preconnectedSpace.mp hs
  have he : 1 * A * (1 : Mat ι)ᴴ = g * A * gᴴ :=
    hf.apply_eq_of_isPreconnected isPreconnected_univ
      (mem_univ (⟨1,S.one⟩ : S.carrier)) (mem_univ ⟨g,hg⟩)
  rw [one_mul,conjTranspose_one,mul_one] at he
  exact show A * g = g * A by
    calc
      _ = g * A * gᴴ * g := congrArg (· * g) he
      _ = _ := by rw [mul_assoc,S.left hg,mul_one]

end Closed

end TopologyByExample.MaltsevCompact.Lie
