/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FunctionallyCountableMetric
import Mathlib.Topology.ContinuousMap.Compact
import TopologyByExample.Operators.CountablePower

/-!
# Products of functionally countable spaces

If a countable family of compact subsets of one factor has dense union,
the restriction of a section to those compact subsets determines it.
The space of restrictions is metrizable, so there are only countably many
sections. Conversely a countable power has the property only if real
functions on the original space are constant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function TopologicalSpace

namespace TopologyByExample.FunctionallyCountable

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Functional countability of a nonempty product passes to both factors. -/
theorem of_prod [Nonempty X] [Nonempty Y] (h : FunctionallyCountable (X × Y)) :
    FunctionallyCountable X ∧ FunctionallyCountable Y :=
  ⟨h.image continuous_fst Prod.fst_surjective, h.image continuous_snd Prod.snd_surjective⟩

/-- It suffices to distinguish sections by a continuous map into a metrizable space. -/
theorem of_sections (hx : FunctionallyCountable X) (hy : FunctionallyCountable Y)
    {f : X × Y → ℝ} (hf : Continuous f) {M : Type*} [TopologicalSpace M] [MetrizableSpace M]
    {p : X → M} (hp : Continuous p) (he : ∀ x x', p x = p x' → ∀ y, f (x, y) = f (x', y)) :
    (range f).Countable := by
  have := (hx.metric_image hp).to_subtype
  apply (countable_iUnion fun i : range p ↦ hy (fun y ↦ f (rangeSplitting p i, y))
    (hf.comp (continuous_const.prodMk continuous_id))).mono
  rintro _ ⟨⟨x, y⟩, rfl⟩
  exact mem_iUnion.mpr ⟨rangeFactorization p x, y, he _ _ (apply_rangeSplitting p _) y⟩

/-- Products with a functionally countable factor having a dense countable union of
compact subspaces preserve functional countability. -/
theorem prod_dense_compacts (hx : FunctionallyCountable X) (hy : FunctionallyCountable Y)
    {ι : Type*} [Countable ι] (K : ι → Set Y) (hk : ∀ i, IsCompact (K i))
    (hd : Dense (⋃ i, K i)) : FunctionallyCountable (X × Y) := by
  intro f hf
  have hK (i) : CompactSpace (K i) := isCompact_iff_compactSpace.mp (hk i)
  let F (i) : C(X × K i, ℝ) := ⟨fun z ↦ f (z.1, z.2), hf.comp
    (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))⟩
  let p : X → ∀ i, C(K i, ℝ) := fun x i ↦ (F i).curry x
  have hs (x : X) : Continuous (fun y ↦ f (x, y)) :=
    hf.comp (continuous_const.prodMk continuous_id)
  refine hx.of_sections hy hf (p := p) (continuous_pi fun i ↦ (F i).curry.continuous) ?_
  intro x x' he
  apply congrFun
  refine hd.denseRange_subtypeVal.equalizer (hs x) (hs x') (funext fun y ↦ ?_)
  obtain ⟨i, hi⟩ := mem_iUnion.mp y.property
  exact DFunLike.congr_fun (congrFun he i) ⟨y.val, hi⟩

/-- With a separable factor, functional countability passes to the product. -/
theorem prod_separable (hx : FunctionallyCountable X) (hy : FunctionallyCountable Y)
    [SeparableSpace Y] : FunctionallyCountable (X × Y) := by
  obtain ⟨D, hD, hd⟩ := exists_countable_dense Y
  have := hD.to_subtype
  apply hx.prod_dense_compacts hy (fun d : D ↦ {d.val}) (fun _ ↦ isCompact_singleton)
  exact hd.mono fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, rfl⟩

/-- With a σ-compact factor, functional countability passes to the product. -/
theorem prod_sigmaCompact (hx : FunctionallyCountable X) (hy : FunctionallyCountable Y)
    [SigmaCompactSpace Y] : FunctionallyCountable (X × Y) :=
  hx.prod_dense_compacts hy (compactCovering Y) (isCompact_compactCovering Y)
    (by rw [iUnion_compactCovering]; exact dense_univ)

/-- A strongly connected factor preserves functional countability. -/
theorem prod_stronglyConnected (hx : FunctionallyCountable X) [hs : StronglyConnectedSpace Y] :
    FunctionallyCountable (X × Y) := by
  rcases isEmpty_or_nonempty Y with he | he
  · exact of_countable
  obtain ⟨y⟩ := he
  intro f hf
  apply (hx (fun x ↦ f (x, y)) (hf.comp (continuous_id.prodMk continuous_const))).mono
  rintro _ ⟨⟨x, z⟩, rfl⟩
  exact ⟨x, hs.apply_eq_apply ⟨fun w ↦ f (x, w),
    hf.comp (continuous_const.prodMk continuous_id)⟩ y z⟩

/-- The countable power is functionally countable precisely for strongly connected spaces. -/
theorem power_iff : FunctionallyCountable (ℕ → X) ↔ StronglyConnectedSpace X := by
  classical
  refine ⟨fun h ↦ ⟨?_⟩, fun hs ↦ ?_⟩
  · intro f x y
    by_contra hn
    let p (u : ℕ → X) (n : ℕ) := f (u n)
    have hp : Continuous p := continuous_pi fun n ↦ f.continuous.comp (continuous_apply n)
    have hne : (range p).Nonempty := ⟨_, mem_range_self (fun _ ↦ x)⟩
    obtain ⟨a, ha⟩ := (h.metric_image hp).exists_eq_range hne
    let u (n) := if a n n = f x then y else x
    obtain ⟨i, hi⟩ := (show p u ∈ range a from ha ▸ mem_range_self _)
    have he : a i i = f (u i) := congrFun hi i
    unfold u at he
    split at he
    · exact hn (by grind)
    contradiction
  have := stronglyConnectedSpace_pi_nat_iff.mpr hs
  exact of_stronglyConnected

end TopologyByExample.FunctionallyCountable
