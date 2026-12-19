/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableActionsSpines

/-!
# Failure of compact-open inversion on the metric hedgehog

Raise the level on the nth spine to the power n+2. These maps converge
to the identity in the compact-open topology. Their inverses expand a
convergent sequence to midpoints on different spines. The obstruction
persists on attaching a space at the centre.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric
open scoped unitInterval

namespace TopologyByExample.Spaces.CountableMetricHedgehog

/-- A sequence compressing one arm at a time. -/
def squeezeSpine (n : ℕ) := power n (↑(n + 2 : ℕ)) (by positivity)

theorem squeeze_away (n : ℕ) {x : Hedgehog} (hx : proj n x = 0) :
    squeezeSpine n x = x := onSpine_else n _ _ hx

theorem squeeze_radius (n : ℕ) (t : I) :
    dist (squeezeSpine n (spine n t)) zero = t.val ^ (n + 2) := by
  rw [squeezeSpine, power_apply, radius]
  exact Real.rpow_natCast _ _

theorem squeeze_le (n : ℕ) (x : Hedgehog) :
    dist (squeezeSpine n x) zero ≤ dist x zero := by
  by_cases hx : proj n x = 0
  · rw [squeeze_away n hx]
  rw [eq_spine hx, squeeze_radius, radius]
  exact pow_le_of_le_one (proj n x).property.1 (proj n x).property.2 (by omega)

private theorem eventual_map {K U : Set Hedgehog} (hK : IsCompact K)
    (hU : IsOpen U) (h : K ⊆ U) : ∀ᶠ n in atTop, MapsTo (squeezeSpine n) K U := by
  by_cases h0 : zero ∈ U
  · obtain ⟨ε, he, hsub⟩ := Metric.mem_nhds_iff.mp (hU.mem_nhds h0)
    have hn : zero ∉ K \ ball zero ε := fun hh ↦ hh.2 (mem_ball_self he)
    filter_upwards [eventually_zero (hK.inter_right isOpen_ball.isClosed_compl) hn] with n hn
    intro x hx
    by_cases hm : x ∈ ball zero ε
    · exact hsub ((squeeze_le n x).trans_lt (mem_ball.mp hm))
    rw [squeeze_away n (hn x ⟨hx, hm⟩)]
    exact h hx
  filter_upwards [eventually_zero hK (mt (@h zero) h0)] with n hn
  intro x hx
  rw [squeeze_away n (hn x hx)]
  exact h hx

/-- A closed embedded hedgehog whose homeomorphisms extend by the identity. -/
structure Inclusion (X : Type) [TopologicalSpace X] where
  /-- The hedgehog inclusion. -/
  inc : Hedgehog → X
  /-- Compact tests restrict to compact tests. -/
  closed : IsClosedEmbedding inc
  /-- Extend each map. -/
  lift : (Hedgehog ≃ₜ Hedgehog) → (X ≃ₜ X)
  /-- Agreement on the hedgehog. -/
  inside : ∀ h x, lift h (inc x) = inc (h x)
  /-- The extension does not move any other point. -/
  outside : ∀ h x, x ∉ range inc → lift h x = x

namespace Inclusion

variable {X : Type} [TopologicalSpace X] (A : Inclusion X)

/-- The hedgehog is a closed subspace of itself. -/
def self : Inclusion Hedgehog where
  inc := id
  closed := IsClosedEmbedding.id
  lift := id
  inside _ _ := rfl
  outside _ x hx := (hx ⟨x, rfl⟩).elim

/-- Compact-open topology on the forward maps of the ambient space. -/
local instance : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X

private theorem tendsto_lift :
    Tendsto (fun n ↦ A.lift (squeezeSpine n)) atTop (𝓝 (Homeomorph.refl X)) := by
  have hi : IsInducing (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) := ⟨rfl⟩
  refine hi.tendsto_nhds_iff.mpr (ContinuousMap.tendsto_nhds_compactOpen.mpr ?_)
  intro K hK U hU h
  have hc := A.closed.toIsEmbedding.isInducing.isCompact_preimage A.closed.isClosed_range hK
  have ho := hU.preimage A.closed.continuous
  filter_upwards [eventual_map hc ho (preimage_mono (show K ⊆ U from h))] with n hn
  intro x hx
  change A.lift (squeezeSpine n) x ∈ U
  by_cases hm : x ∈ range A.inc
  · obtain ⟨y, rfl⟩ := hm
    rw [A.inside]
    exact hn (show y ∈ A.inc ⁻¹' K from hx)
  rw [A.outside _ _ hm]
  exact h hx

include A

theorem not_compactOpen : ¬CompactOpenHomeoGroup X := by
  intro hg
  let p (n : ℕ) := squeezeSpine n (spine n half)
  have hp : Tendsto p atTop (𝓝 zero) := by
    rw [tendsto_iff_dist_tendsto_zero]
    simp only [p, squeeze_radius]
    exact (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1/2)
      (by norm_num)).comp (tendsto_add_atTop_nat 2)
  let K := insert zero (range p)
  have hk : IsCompact (A.inc '' K) := hp.isCompact_insert_range.image A.closed.continuous
  let U := (A.inc '' (ball zero (1/2))ᶜ)ᶜ
  have ho : IsOpen U := (A.closed.isClosedMap _ isOpen_ball.isClosed_compl).isOpen_compl
  have hinc (x : Hedgehog) : A.inc x ∈ U ↔ dist x zero < 1/2 := by
    simp [U, A.closed.injective.mem_set_image]
  have hs : A.inc '' K ⊆ U := by
    rintro _ ⟨x, hx, rfl⟩
    rw [hinc]
    rcases hx with rfl | ⟨n, rfl⟩
    · simp
    unfold p
    rw [squeeze_radius]
    refine lt_of_le_of_lt (pow_le_pow_of_le_one half.property.1 half.property.2
      (by omega : 2 ≤ n + 2)) ?_
    norm_num [half]
  have hc : Continuous (fun h : X ≃ₜ X ↦ h.symm) := hg.continuous_symm
  have ht := (hc.tendsto _).comp A.tendsto_lift
  have hi : IsInducing (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) := ⟨rfl⟩
  obtain ⟨n, hn⟩ := (ContinuousMap.tendsto_nhds_compactOpen.mp
    (hi.tendsto_nhds_iff.mp ht) _ hk _ ho hs).exists
  have hm := hn (mem_image_of_mem A.inc (show p n ∈ K from Or.inr (mem_range_self _)))
  change (A.lift (squeezeSpine n)).symm (A.inc (squeezeSpine n (spine n half))) ∈ U at hm
  rw [← A.inside, Homeomorph.symm_apply_apply, hinc, radius] at hm
  exact lt_irrefl _ hm

theorem noncompact : ¬CompactSpace X := by
  intro h
  have hc := A.closed.toIsEmbedding.isInducing.isCompact_preimage
    A.closed.isClosed_range isCompact_univ
  exact not_compact (isCompact_univ_iff.mp hc)

theorem uncountable : ¬CountableHomeomorphismGroup X := by
  intro h
  have := h.out
  let t (u : Ioo (0 : ℝ) 1) : I := ⟨u.val, u.property.1.le, u.property.2.le⟩
  have ex (u : Ioo (0 : ℝ) 1) :
      ∃ g : X ≃ₜ X, g (A.inc (spine 0 half)) = A.inc (spine 0 (t u)) := by
    obtain ⟨f, -, hf⟩ := move_half 0 (t := t u) u.property.1 u.property.2
    exact ⟨A.lift f, (A.inside f _).trans (congrArg A.inc hf)⟩
  choose g hg using ex
  have hi : Injective g := by
    intro u v he
    have hh := hg u
    rw [he, hg] at hh
    exact Subtype.ext (congrArg (fun a : I ↦ a.val)
      (spine_injective 0 (A.closed.injective hh.symm)))
  have hle := Cardinal.mk_le_aleph0_iff.mpr hi.countable
  rw [Cardinal.mk_Ioo_real zero_lt_one] at hle
  exact Cardinal.aleph0_lt_continuum.not_ge hle

omit A in
private theorem shrink :
    dist (squeezeSpine 0 (spine 0 half)) zero < dist (spine 0 half) zero := by
  rw [squeeze_radius, radius]
  norm_num [half]

theorem nontorsion : ¬TorsionHomeomorphismGroup X := by
  intro h
  let f := squeezeSpine 0
  let x := spine 0 half
  have he : Semiconj A.inc f (A.lift f) := fun y ↦ (A.inside f y).symm
  obtain ⟨n, hn, hp⟩ := h.out (A.lift f)
  have hx : f^[n] x = x := A.closed.injective
    ((he.iterate_right n x).trans (congrFun hp _))
  have hd (k : ℕ) : dist (f^[k+1] x) zero < dist x zero := by
    induction k with
    | zero => exact shrink
    | succ k ih =>
      rw [iterate_succ_apply']
      exact (squeeze_le 0 _).trans_lt ih
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
  exact (hd k).ne (congrArg (fun p ↦ dist p zero) hx)

theorem nonabelian : ¬AbelianHomeomorphismGroup X := by
  intro h
  let f := squeezeSpine 0
  let g := swapSpines 0 1
  have he := DFunLike.congr_fun (h.out (A.lift f) (A.lift g)) (A.inc (spine 0 half))
  simp only [Homeomorph.trans_apply, A.inside] at he
  have hh := A.closed.injective he
  rw [show g (spine 0 half) = _ from swapSpines_apply 0 1 half,
    show f (spine 1 half) = _ from squeeze_away 0 (proj_other zero_ne_one half)] at hh
  have hx := g.injective (hh.trans (swapSpines_apply 0 1 half).symm)
  exact shrink.ne (congrArg (fun p ↦ dist p zero) hx)

end Inclusion

theorem uncountable : ¬CountableHomeomorphismGroup Hedgehog := Inclusion.self.uncountable

theorem nontorsion : ¬TorsionHomeomorphismGroup Hedgehog := Inclusion.self.nontorsion

theorem nonabelian : ¬AbelianHomeomorphismGroup Hedgehog := Inclusion.self.nonabelian

theorem not_compactOpen : ¬CompactOpenHomeoGroup Hedgehog := Inclusion.self.not_compactOpen

end TopologyByExample.Spaces.CountableMetricHedgehog
