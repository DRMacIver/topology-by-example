/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.Cardinals.GchConsistency
public import TopologyByExample.OpenProblems.Resolved.LargeAsym
public import TopologyByExample.OpenProblems.Resolved.LargeButterfly

/-!
# There is no bound on the densities of indecomposable Banach spaces

Koszmider, Shelah and Świętek proved that under the generalized continuum hypothesis there are
arbitrarily large compact Hausdorff spaces K for which the Banach space C(K) is indecomposable:
for every bounded projection, the range or the kernel has finite dimension (P. Koszmider,
S. Shelah, M. Świętek, *There is no bound on sizes of indecomposable Banach spaces*, Adv. Math. 323
(2018), 745-783). The space constructed here is a variant of theirs, with a simpler combinatorial
description.

It follows that, under the generalized continuum hypothesis, no cardinal is an upper bound for the
densities of indecomposable Banach spaces, and there is an infinite-dimensional Banach space in
which no complemented subspace of infinite dimension has density at most 𝔠.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set unitInterval Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LargeIndecomposable

theorem topDensity_le_of_surjective {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : Y → X} (hf : Continuous f) (hs : Function.Surjective f) {D : Set Y} (hD : Dense D) :
    topDensity X ≤ #D :=
  (csInf_le' (s := {κ | ∃ D : Set X, Dense D ∧ #D = κ})
    ⟨f '' D, hs.denseRange.dense_image hf hD, rfl⟩).trans mk_image_le

theorem exists_dense (X : Type) [TopologicalSpace X] :
    ∃ D : Set X, Dense D ∧ #D = topDensity X :=
  csInf_mem (s := {κ | ∃ D : Set X, Dense D ∧ #D = κ}) ⟨_, univ, dense_univ, rfl⟩

section

variable {X : Type} [NormedAddCommGroup X] [NormedSpace ℝ X]

theorem exists_basis {F : Submodule ℝ X} (hF : Module.Finite ℝ F) :
    ∃ (n : ℕ) (v : Fin n → X), ∀ x ∈ F, ∃ c : Fin n → ℝ, x = ∑ i, c i • v i := by
  obtain ⟨n, s, hs⟩ := Module.Finite.exists_fin (R := ℝ) (M := F)
  refine ⟨n, fun i => s i, fun x hx => ?_⟩
  have h : (⟨x, hx⟩ : F) ∈ Submodule.span ℝ (range s) := hs ▸ Submodule.mem_top
  obtain ⟨c, hc⟩ := Submodule.mem_span_range_iff_exists_fun ℝ |>.mp h
  refine ⟨c, ?_⟩
  have h2 := congrArg Subtype.val hc
  simpa using h2.symm

/-- Adding a subspace of finite dimension does not change the density of an infinite set. -/
theorem topDensity_le_of_add {S : Set X} (hS : topDensity S ≤ 𝔠) {n : ℕ} {v : Fin n → X}
    (h : ∀ x : X, ∃ y ∈ S, ∃ c : Fin n → ℝ, x = y + ∑ i, c i • v i) : topDensity X ≤ 𝔠 := by
  obtain ⟨D, hD, hD'⟩ := exists_dense S
  obtain ⟨E, hE, hE'⟩ := TopologicalSpace.exists_countable_dense (Fin n → ℝ)
  refine (topDensity_le_of_surjective (Y := S × (Fin n → ℝ))
    (f := fun y => y.1 + ∑ i, y.2 i • v i) (by fun_prop) (fun x => ?_) (hD.prod hE')).trans ?_
  · obtain ⟨y, hy, c, hc⟩ := h x
    exact ⟨(⟨y, hy⟩, c), hc.symm⟩
  · rw [mk_congr (Equiv.Set.prod D E), mk_prod, lift_id, lift_id, hD']
    exact mul_le_of_le aleph0_le_continuum hS (hE.le_aleph0.trans aleph0_le_continuum)

end

/-- Distinct coordinate functions have distance at least 1. -/
theorem mk_le_topDensity {Ω : Type} (g : Ω → (Ω → I) → ℝ) [CompactSpace (Spc g)] :
    #Ω ≤ topDensity C(Spc g, ℝ) := by
  classical
  obtain ⟨D, hD, hD'⟩ := exists_dense C(Spc g, ℝ)
  rw [← hD']
  choose f hf hfd using fun ξ => hD.exists_dist_lt (coord g (ξ, true)) (ε := 1 / 2) (by norm_num)
  refine mk_le_of_injective (f := fun ξ => (⟨f ξ, hf ξ⟩ : D)) fun ξ ζ h => ?_
  by_contra hne
  have h1 : f ξ = f ζ := congrArg Subtype.val h
  let x : Ω → I := Function.update (fun _ => 0) ξ 1
  have h2 : coord g (ξ, true) (pt g x) = 1 := by
    have h : x ξ = 1 := Function.update_self _ _ _
    exact congrArg Subtype.val h
  have h3 : coord g (ζ, true) (pt g x) = 0 := by
    have h : x ζ = 0 := Function.update_of_ne (Ne.symm hne) _ _
    exact congrArg Subtype.val h
  have h4 := (ContinuousMap.dist_apply_le_dist (f := coord g (ξ, true)) (g := coord g (ζ, true))
    (pt g x)).trans (dist_triangle_right _ _ (f ξ))
  have h5 := hfd ζ
  rw [← h1] at h5
  rw [h2, h3, Real.dist_eq] at h4
  norm_num at h4
  linarith [hfd ξ]

/-- Under the generalized continuum hypothesis there are compact spaces with few operators and
without butterfly points whose spaces of continuous functions have arbitrarily large density. -/
theorem exists_space (hG : Cardinals.GCH.{0}) (κ : Cardinal.{0}) :
    ∃ (K : Type) (_ : TopologicalSpace K) (_ : CompactSpace K) (_ : ConnectedSpace K),
      T2Space K ∧ Nontrivial K ∧ Few K ∧ NoButterfly K ∧ κ < topDensity C(K, ℝ) ∧
        𝔠 < topDensity C(K, ℝ) := by
  let c : Cardinal.{0} := 2 ^ max κ ℵ₀
  have hκ : ℵ₀ ≤ max κ ℵ₀ := le_max_right _ _
  have h0 : ℵ₀ ≤ c := hκ.trans (cantor _).le
  have h1 : c ^ (ℵ₀ : Cardinal.{0}) = c := by
    rw [← power_mul, mul_eq_left hκ hκ aleph0_ne_zero]
  have h3 : 𝔠 ≤ c := by
    rw [← two_power_aleph0]
    exact power_le_power_left two_ne_zero hκ
  have hκc : κ ≤ c := (le_max_left _ _).trans (cantor _).le
  let Ω : Type := (Order.succ c).ord.ToType
  have hΩ : LongOrder Ω c.out := exists_longOrder h1 (hG c h0) h3
  obtain ⟨η, g, hg, hg'⟩ := hΩ.exists_guessing
  have hK : CompactSpace (Spc g) := compactSpace_spc hg.fam_mem_Icc
  have hC : ConnectedSpace (Spc g) := connectedSpace_spc hg
  have : Nonempty Ω := hΩ.nontrivial.to_nonempty
  have hd (ξ : Ω) (z : Spc g) : coord g (ξ, true) z ∈ Icc (0 : ℝ) 1 := by
    have h : IsClosed {z : Spc g | coord g (ξ, true) z ∈ Icc (0 : ℝ) 1} :=
      isClosed_Icc.preimage (coord g (ξ, true)).continuous
    exact denseRange_pt.induction_on (p := fun z => coord g (ξ, true) z ∈ Icc (0 : ℝ) 1) z h
      fun x => (x ξ).property
  have hlt : c < topDensity C(Spc g, ℝ) :=
    ((Order.lt_succ c).trans_eq (mk_ord_toType _).symm).trans_le (mk_le_topDensity g)
  exact ⟨Spc g, inferInstance, hK, hC, inferInstance, nontrivial_spc,
    fun T f x h0 h1 hf hx => (asymmetric_spc hg').tendsto dense_poly (fun ξ z => (hd ξ z).1)
      (fun ξ z => (hd ξ z).2) T h0 h1 hf hx,
    hΩ.noButterfly hg, hκc.trans_lt hlt, h3.trans_lt hlt⟩

open Opit2Ch38To55

theorem not_finite_of_lt_density {X : Type} [NormedAddCommGroup X] [NormedSpace ℝ X]
    (h : 𝔠 < topDensity X) :
    ¬ ∃ (n : ℕ) (v : Fin n → X), ∀ x : X, ∃ c : Fin n → ℝ, x = ∑ i, c i • v i := by
  rintro ⟨n, v, hv⟩
  refine h.not_ge (topDensity_le_of_add (S := {0}) (v := v) ?_ fun x => ⟨0, rfl, ?_⟩)
  · exact (topDensity_le_of_surjective continuous_id Function.surjective_id dense_univ).trans
      ((mk_le_aleph0 (α := (univ : Set ({0} : Set X)))).trans aleph0_le_continuum)
  · obtain ⟨c, hc⟩ := hv x
    exact ⟨c, by rw [zero_add, hc]⟩

/-- Under the generalized continuum hypothesis no cardinal bounds the densities of indecomposable
Banach spaces. -/
theorem op0292 (hG : Cardinals.GCH.{0}) : ¬ ArgyrosDensityBoundIndecomposableBanach := by
  rintro ⟨κ, hκ⟩
  obtain ⟨K, _, _, _, _, _, hF, hB, h1, h2⟩ := exists_space hG κ
  refine h1.not_ge (hκ C(K, ℝ) inferInstance (not_finite_of_lt_density h2) fun P hP => ?_)
  rcases finite_or_finite hF hB hP with h | h
  · obtain ⟨n, v, hv⟩ := exists_basis h
    exact .inl ⟨n, v, fun x => hv _ ⟨x, rfl⟩⟩
  · obtain ⟨n, v, hv⟩ := exists_basis h
    exact .inr ⟨n, v, fun x hx => hv x ⟨x, by simp [hx]⟩⟩

/-- Under the generalized continuum hypothesis there is an infinite-dimensional Banach space in
which every complemented subspace of infinite dimension has density greater than 𝔠. -/
theorem op0585 (hG : Cardinals.GCH.{0}) :
    ¬ KoszmiderConsistentEveryCkHasComplementedDensityC := by
  intro h
  obtain ⟨K, _, _, _, _, _, hF, hB, -, h2⟩ := exists_space hG 0
  obtain ⟨P, hP, h3, h4⟩ := h C(K, ℝ) inferInstance (not_finite_of_lt_density h2)
  rcases finite_or_finite hF hB hP with h | h
  · obtain ⟨n, v, hv⟩ := exists_basis h
    exact h3 ⟨n, v, fun x => hv _ ⟨x, rfl⟩⟩
  · obtain ⟨n, v, hv⟩ := exists_basis h
    refine h2.not_ge (topDensity_le_of_add h4 (v := v) fun x => ⟨P x, ⟨x, rfl⟩, ?_⟩)
    obtain ⟨c, hc⟩ := hv (x - P x) ⟨x, rfl⟩
    exact ⟨c, by rw [← hc]; abel⟩

end TopologyByExample.OpenProblems.Resolved.LargeIndecomposable
