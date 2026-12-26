/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Analysis.Normed.Group.Basic
import Mathlib.Topology.ContinuousMap.Bounded.Normed

/-!
# Tightness in free topological groups: common lemmas

Let `ι` be a map of a space `X` into a topological group `G`, such that every continuous map of `X`
into a commutative Hausdorff topological group extends to a continuous homomorphism on `G`. A
uniformly bounded equicontinuous family of real functions on `X` extends to an equicontinuous
family of homomorphisms on `G`: apply the extension property to the map of `X` into the bounded
functions on the index set.

The other lemmas are about functions on the first uncountable ordinal. They are used to show that
free topological groups of some spaces with uncountably many limit points do not have countable
tightness or countable o-tightness.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Topology Filter
open scoped BoundedContinuousFunction

namespace TopologyByExample.OpenProblems.Resolved.FreeTight

/-- Every continuous map into a commutative Hausdorff topological group extends to `G`. -/
def Extends {X G : Type} [TopologicalSpace X] [Group G] [TopologicalSpace G] (ι : X → G) : Prop :=
  ∀ (H : Type) [CommGroup H] [TopologicalSpace H], IsTopologicalGroup H → T2Space H →
    ∀ f : X → H, Continuous f → ∃ φ : G →* H, Continuous φ ∧ ∀ x, φ (ι x) = f x

/-- A bounded equicontinuous family of functions extends to an equicontinuous family of
homomorphisms. -/
theorem Extends.exists_family {X G : Type} [TopologicalSpace X] [Group G] [TopologicalSpace G]
    {ι : X → G} (h : Extends ι) {J : Type} (f : J → X → ℝ) (C : ℝ) (hC : ∀ j x, |f j x| ≤ C)
    (hf : ∀ x, ∀ ε > 0, ∀ᶠ y in 𝓝 x, ∀ j, |f j y - f j x| ≤ ε) :
    ∃ F : J → G →* Multiplicative ℝ, (∀ j x, (F j (ι x)).toAdd = f j x) ∧
      ∀ g, ∀ ε > 0, ∀ᶠ z in 𝓝 g, ∀ j, |(F j z).toAdd - (F j g).toAdd| < ε := by
  let : TopologicalSpace J := ⊥
  have : DiscreteTopology J := ⟨rfl⟩
  let Φ (x : X) : J →ᵇ ℝ := BoundedContinuousFunction.ofNormedAddCommGroupDiscrete
    (fun j ↦ f j x) C fun j ↦ hC j x
  have hΦ : Continuous Φ := Metric.continuous_iff'.2 fun x ε hε ↦ by
    filter_upwards [hf x (ε / 2) (by positivity)] with y hy
    refine lt_of_le_of_lt ((BoundedContinuousFunction.dist_le (by positivity)).2 fun j ↦ ?_)
      (half_lt_self hε)
    exact hy j
  obtain ⟨φ, hφ, hφ'⟩ := h (Multiplicative (J →ᵇ ℝ)) inferInstance inferInstance
    (fun x ↦ .ofAdd (Φ x)) (continuous_ofAdd.comp hΦ)
  let ev (j : J) : (J →ᵇ ℝ) →+ ℝ := ⟨⟨fun u ↦ u j, rfl⟩, fun _ _ ↦ rfl⟩
  refine ⟨fun j ↦ (AddMonoidHom.toMultiplicative (ev j)).comp φ, fun j x ↦ ?_, fun g ε hε ↦ ?_⟩
  · change (φ (ι x)).toAdd j = f j x
    rw [hφ']
    rfl
  · have h1 : Continuous fun z ↦ (φ z).toAdd := continuous_toAdd.comp hφ
    filter_upwards [Metric.continuous_iff'.1 h1 g ε hε] with z hz j
    exact (BoundedContinuousFunction.dist_coe_le_dist (f := (φ z).toAdd) (g := (φ g).toAdd)
      j).trans_lt hz

/-- For each countable ordinal an injection of its predecessors into the natural numbers. -/
theorem exists_injections : ∃ e : OmegaOne → OmegaOne → ℕ, ∀ β, InjOn (e · β) (Iio β) := by
  have h (β : OmegaOne) : ∃ f : OmegaOne → ℕ, InjOn f (Iio β) :=
    countable_iff_exists_injOn.1 (OmegaOne.countable_Iio β)
  choose f hf using h
  exact ⟨fun α β ↦ f β α, hf⟩

/-- On a countable set a function of two variables is dominated by a function of one variable. -/
theorem exists_dominating (e : OmegaOne → OmegaOne → ℕ) {D : Set OmegaOne} (hD : D.Countable) :
    ∃ g : OmegaOne → ℕ, ∀ α ∈ D, ∀ β ∈ D, α ≠ β → e α β < g α ∨ e α β < g β := by
  obtain ⟨n, hn⟩ := countable_iff_exists_injOn.1 hD
  have hfin (γ) : {η ∈ D | n η < n γ}.Finite :=
    Finite.of_finite_image ((finite_Iio (n γ)).subset (by rintro _ ⟨η, hη, rfl⟩; exact hη.2))
      (hn.mono fun η hη ↦ hη.1)
  have hb (γ) : ∃ N, ∀ η ∈ D, n η < n γ → e η γ ≤ N ∧ e γ η ≤ N := by
    obtain ⟨N₁, h₁⟩ := ((hfin γ).image (e · γ)).bddAbove
    obtain ⟨N₂, h₂⟩ := ((hfin γ).image (e γ ·)).bddAbove
    exact ⟨max N₁ N₂, fun η hη h ↦ ⟨(h₁ ⟨η, ⟨hη, h⟩, rfl⟩).trans (le_max_left _ _),
      (h₂ ⟨η, ⟨hη, h⟩, rfl⟩).trans (le_max_right _ _)⟩⟩
  choose N hN using hb
  refine ⟨fun γ ↦ N γ + 1, fun α hα β hβ hne ↦ ?_⟩
  rcases lt_or_gt_of_ne (hn.ne hα hβ hne) with h | h
  · exact .inr (Nat.lt_succ_of_le (hN β α hα h).1)
  · exact .inl (Nat.lt_succ_of_le (hN α β hβ h).2)

/-- Products of an element that is close to the identity and the square of another one accumulate
at the identity. -/
theorem exists_close {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    {e : OmegaOne → OmegaOne → ℕ} (he : ∀ β, InjOn (e · β) (Iio β)) (d : OmegaOne → ℕ → G)
    (hd : ∀ α, ∀ W ∈ 𝓝 (1 : G), ∃ i, d α i ∈ W) {V : Set G} (hV : V ∈ 𝓝 1) :
    ∃ α β i, α < β ∧ i ≤ e α β ∧ d α i * d β i ^ 2 ∈ V := by
  obtain ⟨W, hW, hWV⟩ : ∃ W ∈ 𝓝 (1 : G), ∀ x ∈ W, ∀ y ∈ W, x * y ^ 2 ∈ V := by
    have h : Tendsto (fun p : G × G ↦ p.1 * p.2 ^ 2) (𝓝 1 ×ˢ 𝓝 1) (𝓝 1) := by
      rw [← nhds_prod_eq]
      have : Continuous fun p : G × G ↦ p.1 * p.2 ^ 2 := by fun_prop
      simpa using this.tendsto (1, 1)
    obtain ⟨A, hA, B, hB, hAB⟩ := mem_prod_iff.1 (h hV)
    exact ⟨A ∩ B, inter_mem hA hB, fun x hx y hy ↦
      hAB (show (x, y) ∈ A ×ˢ B from ⟨hx.1, hy.2⟩)⟩
  choose p hp using fun α ↦ hd α W hW
  obtain ⟨m, hm⟩ : ∃ m, ¬ (p ⁻¹' {m}).Countable := by
    by_contra! h
    refine not_countable (α := OmegaOne) (countable_univ_iff.1 ?_)
    exact (countable_iUnion h).mono fun α _ ↦ mem_iUnion.2 ⟨p α, rfl⟩
  have hinf : (p ⁻¹' {m}).Infinite := fun h ↦ hm h.countable
  let t := hinf.natEmbedding
  have hc : (⋃ n, Iic (t n).val).Countable := countable_iUnion fun n ↦ OmegaOne.countable_Iic _
  obtain ⟨β, hβ, hβt⟩ : ∃ β ∈ p ⁻¹' {m}, β ∉ ⋃ n, Iic (t n).val := by
    by_contra! h
    exact hm (hc.mono h)
  have hlt (n) : (t n).val < β := not_le.1 fun h ↦ hβt (mem_iUnion.2 ⟨n, h⟩)
  have hinj : Injective fun n ↦ e (t n).val β := fun a b h ↦
    t.injective (Subtype.ext (he β (hlt a) (hlt b) h))
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := (infinite_range_of_injective hinj).exists_gt m
  refine ⟨(t n).val, β, m, hlt n, hn.le, hWV _ ?_ _ ?_⟩
  · have : p (t n).val = m := (t n).property
    have h1 := hp (t n).val
    rwa [this] at h1
  · have : p β = m := hβ
    rw [← this]
    exact hp β

end TopologyByExample.OpenProblems.Resolved.FreeTight
