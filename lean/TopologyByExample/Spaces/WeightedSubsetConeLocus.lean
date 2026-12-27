/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeightedSubsetConeInsertion
import TopologyByExample.Theorems.TinyBundle047
import Mathlib.Order.Interval.Set.Infinite

/-!
# Pseudo-instability away from the apex

Every nondegenerate connected set through the basepoint contains a
point outside any given admissible support. Thus arbitrarily small
connected families of insertions suffice to miss all points with
support contained in that fixed support.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Metric

namespace TopologyByExample

/-- No admissible support contains a nondegenerate connected subset through the basepoint. -/
theorem WeightedSets.Fits.exists_outside {X : Type*} [MetricSpace X] {p : X}
    {K D : Set X} {t : ℝ} (h : WeightedSets.Fits p K t)
    (hd : IsPreconnected D) (hp : p ∈ D) (hn : ¬ D.Subsingleton) :
    ∃ c ∈ D, c ∉ K := by
  obtain ⟨b, hb, hne⟩ : ∃ b ∈ D, b ≠ p := by
    by_contra! he
    exact hn fun x hx y hy ↦ (he x hx).trans (he y hy).symm
  let d (c : X) := dist c p
  have hpos : 0 < d b := dist_pos.mpr hne
  let ε := d b / 2
  have he : 0 < ε := half_pos hpos
  obtain ⟨n, hn⟩ := exists_nat_gt (max t 0 / ε)
  have hf := (h.bounded he ((div_lt_iff₀ he).mp hn)).1
  have hi : Icc (d p) (d b) ⊆ d '' D :=
    hd.intermediate_value hp hb (continuous_id.dist continuous_const).continuousOn
  by_contra! hsub
  apply Ioo_infinite (half_lt_self hpos)
  refine (hf.image d).subset fun r hr ↦ ?_
  obtain ⟨x, hx, rfl⟩ := hi (show r ∈ Icc (d p) (d b) from
    ⟨(dist_self p).le.trans (he.trans hr.1).le, hr.2.le⟩)
  exact ⟨x, ⟨hsub x hx, hr.1⟩, rfl⟩

namespace WeightedSubsetCone

open WeightedSets UnstablePoint

attribute [local instance] compactSpace

variable {X : Type*} [MetricSpace X] [CompactSpace X] [ConnectedSpace X] [Nontrivial X]
  {p : X} {K : Set X} {t : ℝ}

/-- Arbitrarily small connected families of insertions can avoid all
points below the apex supported in one fixed admissible set. -/
theorem smallPseudoAvoidance_supported (hf : Fits p K t) {B : Set (Space p 0)}
    (hb : ∀ y ∈ B, height y < 1 ∧ (support y : Set X) ⊆ K) :
    SmallPseudoAvoidance B := by
  let F (c : X) : C(Space p 0, Space p 0) :=
    ⟨fun x ↦ adjoin (x, c), continuous_adjoin.comp (continuous_id.prodMk continuous_const)⟩
  have hc : Continuous F := ContinuousMap.continuous_of_continuous_uncurry _
    (continuous_adjoin.comp continuous_swap)
  have he : F p = ContinuousMap.id _ := ContinuousMap.ext adjoin_base
  intro ε hε
  have hu : F ⁻¹' ball (ContinuousMap.id _) ε ∈ 𝓝 p :=
    (isOpen_ball.preimage hc).mem_nhds (by rw [mem_preimage, he]; exact mem_ball_self hε)
  obtain ⟨D, hp, hsub, hd, hconn, hn⟩ :=
    MillerTheory.exists_local_subcontinuum isClosed_univ isPreconnected_univ
      (fun h ↦ not_subsingleton X (Set.subsingleton_of_univ_subsingleton h)) (mem_univ p) hu
  obtain ⟨c, hcD, hck⟩ := hf.exists_outside hconn hp hn
  refine ⟨F '' D, image_subset_iff.mpr (hsub.trans inter_subset_right), hd.image hc,
    (show IsConnected D from ⟨⟨p, hp⟩, hconn⟩).image _ hc.continuousOn,
    ⟨p, hp, he⟩, F c, mem_image_of_mem _ hcD, ?_⟩
  rintro _ ⟨x, rfl⟩ hy
  exact hck ((hb _ hy).2 (mem_support_adjoin x c (hb _ hy).1))

/-- Every point below the apex of the zero-based cone is pseudo-unstable. -/
theorem pseudoAvoids_below {y : Space p 0} (hy : height y < 1) : PseudoAvoids {y} := by
  apply SmallPseudoAvoidance.pseudoAvoids _ isClosed_singleton (singleton_nonempty _)
  exact smallPseudoAvoidance_supported (B := {y}) (data y).2.2.1 (by
    rintro _ rfl
    exact ⟨hy, Subset.rfl⟩)

end WeightedSubsetCone

end TopologyByExample
