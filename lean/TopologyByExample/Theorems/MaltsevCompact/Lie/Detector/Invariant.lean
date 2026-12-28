/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Detector.Ideal
public import TopologyByExample.Theorems.MaltsevCompact.Lie.Detector.Exponentiate

/-!
# The connected group preserves each Lie ideal

Orthogonal projection onto the ideal commutes with infinitesimal
conjugation. Its exponential consequently preserves the ideal. This
holds near the identity, so it holds throughout the connected group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

namespace TopologyByExample.MaltsevCompact.Lie

attribute [local instance 100] LieRing.ofAssociativeRing

variable {ι : Type} [Fintype ι] [DecidableEq ι] {S : Closed ι}

attribute [local instance] tracePair

open scoped InnerProductSpace

variable {I : Submodule ℂ (Mat ι)}

open Set Filter Topology

namespace MatrixIdeal

variable (h : MatrixIdeal S I)

include h

theorem exp_stable {X Y : Mat ι} (hx : X ∈ S.alg) (hy : Y ∈ I) :
    exp X * Y * exp (-X) ∈ I := by
  have hz := S.alg_mem hx
  have hc (Z) : ⁅X, I.starProjection Z⁆ = I.starProjection ⁅X, Z⁆ :=
    (project_bracket (h.bracket hz) (h.bracket (S.cx_adjoint hz)) Z).symm
  have he := intertwine_exp I.starProjection.toLinearMap X X hc Y
  apply Submodule.starProjection_eq_self_iff.mp
  exact he.trans (by rw [ContinuousLinearMap.coe_coe, Submodule.starProjection_eq_self_iff.mpr hy])

/-- Preservation under conjugation. -/
def Preserves (I : Submodule ℂ (Mat ι)) (p : Mat ι) := ∀ Y ∈ I, p * Y * pᴴ ∈ I

omit h in
theorem preserves_of_product (p q : Mat ι) (hp : p ∈ S)
    (he : Preserves I (pᴴ * q)) (ht : Preserves I p) : Preserves I q := by
  intro Y hy
  have hh := ht _ (he Y hy)
  rwa [conjTranspose_mul, conjTranspose_conjTranspose,
    ← mul_assoc p, ← mul_assoc p, ← mul_assoc p, S.right hp, one_mul,
    mul_assoc (q * Y), mul_assoc qᴴ p, S.right hp, mul_one] at hh

theorem preserves_exp {B : Mat ι} (hb : B ∈ S.alg) : Preserves I (exp B) := by
  intro Y hy
  rw [S.adj_exp (S.exp_mem hb)]
  exact h.exp_stable hb hy

theorem preserves_near {p q : Mat ι} (hp : p ∈ S) (hq : q ∈ S)
    {A : Mat ι} (ha : A ∈ S.alg) (e : exp A = pᴴ * q) :
    Preserves I q = Preserves I p := by
  have hpq : Preserves I (pᴴ * q) := by rw [← e]; exact h.preserves_exp ha
  have hqp : Preserves I (qᴴ * p) := by
    rw [← conjTranspose_conjTranspose p, ← conjTranspose_mul, ← e,
      S.adj_exp (S.exp_mem ha)]
    exact h.preserves_exp (S.alg.neg_mem ha)
  exact propext ⟨preserves_of_product q p hq hqp, preserves_of_product p q hp hpq⟩

theorem locally_preserves : IsLocallyConstant (fun p : S.carrier ↦ Preserves I p.val) := by
    refine (IsLocallyConstant.iff_eventually_eq _).mpr fun p ↦ ?_
    have ht : Tendsto (fun q : S.carrier ↦ p.valᴴ * q.val) (𝓝 p) (𝓝 1) := by
      have hh : Continuous fun q : S.carrier ↦ p.valᴴ * q.val :=
        continuous_const.mul continuous_subtypeVal
      simpa only [S.left p.property] using! hh.continuousAt.tendsto (x := p)
    filter_upwards [ht.eventually S.generates_near] with q hq
    obtain ⟨A, ha, e⟩ := hq (S.mul (S.adj p.property) q.property)
    exact h.preserves_near p.property q.property ha e

theorem group_stable (hc : IsPreconnected S.carrier)
    {g : Mat ι} (hg : g ∈ S) {X : Mat ι} (hx : X ∈ I) : g * X * gᴴ ∈ I := by
  have : PreconnectedSpace S.carrier := isPreconnected_iff_preconnectedSpace.mp hc
  have he := h.locally_preserves.apply_eq_of_isPreconnected isPreconnected_univ
    (x := ⟨1, S.one⟩) (y := ⟨g, hg⟩) (mem_univ _) (mem_univ _)
  change Preserves I 1 = Preserves I g at he
  have hone : Preserves I 1 := by
    intro Y hY
    rwa [one_mul, conjTranspose_one, mul_one]
  exact he.mp hone X hx

end MatrixIdeal

end TopologyByExample.MaltsevCompact.Lie
