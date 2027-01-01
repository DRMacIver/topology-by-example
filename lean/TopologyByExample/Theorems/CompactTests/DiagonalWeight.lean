/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactTests.ProbeWeight
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Least weight detecting failure of closedness of the diagonal

A diagonal probe consists of a compact Hausdorff space and two maps to a fixed target
whose equalizer is not closed. Countable weight detects exactly failure of uniqueness
of sequential limits. In a T₁ target both maps of every such probe have infinite image.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace Topology
open scoped OnePoint

namespace TopologyByExample.CondensedTopology.Weight

open Cardinals Cardinals.Standard

universe u

/-- Two continuous maps from a compact Hausdorff space of weight at most `κ`
to `X` have a nonclosed coincidence set. -/
def HasDiagonalProbeAtMost (X : Type u) [TopologicalSpace X] (κ : Cardinal.{u}) : Prop :=
  ∃ (K : Type u) (_ : TopologicalSpace K) (_ : CompactSpace K) (_ : T2Space K),
    weight K ≤ κ ∧ ∃ f g : C(K, X), ¬ IsClosed {x | f x = g x}

/-- Some compact Hausdorff probe detects a nonclosed diagonal. -/
def HasDiagonalProbe (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ κ, HasDiagonalProbeAtMost X κ

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {κ μ : Cardinal.{u}}

/-- The minimum weight of a diagonal probe, defined when there is a witness. -/
def leastDiagonalWeight (_h : HasDiagonalProbe X) : Cardinal.{u} :=
  sInf {κ | HasDiagonalProbeAtMost X κ}

/-- A probe witnessing the threshold still works at any larger weight. -/
theorem HasDiagonalProbeAtMost.mono (h : HasDiagonalProbeAtMost X κ) (hle : κ ≤ μ) :
    HasDiagonalProbeAtMost X μ := by
  obtain ⟨K, t, hc, ht, hw, hp⟩ := h
  exact ⟨K, t, hc, ht, hw.trans hle, hp⟩

/-- The infimum is a minimum. -/
theorem isLeast_leastDiagonalWeight (h : HasDiagonalProbe X) :
    IsLeast {κ | HasDiagonalProbeAtMost X κ} (leastDiagonalWeight h) :=
  isLeast_csInf h

/-- Diagonal probes exist precisely at bounds above or equal to the minimum. -/
theorem hasDiagonalProbeAtMost_iff (h : HasDiagonalProbe X) :
    HasDiagonalProbeAtMost X κ ↔ leastDiagonalWeight h ≤ κ :=
  ⟨fun hκ ↦ (isLeast_leastDiagonalWeight h).2 hκ,
    fun hκ ↦ HasDiagonalProbeAtMost.mono (isLeast_leastDiagonalWeight h).1 hκ⟩

/-- A probe attaining the minimum has a domain of exactly that weight. -/
theorem exists_probe_of_leastDiagonalWeight (h : HasDiagonalProbe X) :
    ∃ (K : Type u) (_ : TopologicalSpace K) (_ : CompactSpace K) (_ : T2Space K),
      weight K = leastDiagonalWeight h ∧ ∃ f g : C(K, X), ¬ IsClosed {x | f x = g x} := by
  obtain ⟨K, t, hc, ht, hw, hp⟩ := (isLeast_leastDiagonalWeight h).1
  exact ⟨K, t, hc, ht, le_antisymm hw ((hasDiagonalProbeAtMost_iff h).mp
    ⟨K, t, hc, ht, le_rfl, hp⟩), hp⟩

/-- Countable weight detects exactly nonunique sequential limits. -/
theorem hasDiagonalProbeAtMost_aleph0_iff :
    HasDiagonalProbeAtMost X ℵ₀ ↔ ¬ UniqueSequentialLimitsSpace X := by
  constructor
  · rintro ⟨K, _, _, _, hw, f, g, hn⟩ hu
    have : SecondCountableTopology K :=
      weight_eq_aleph0_iff.mp (le_antisymm hw (aleph0_le_weight K))
    apply hn
    apply IsSeqClosed.isClosed
    intro a x ha ht
    have he : f ∘ a = g ∘ a := funext ha
    exact hu.eq_of_tendsto ((f.continuous.tendsto _).comp ht)
      (he.symm ▸ (g.continuous.tendsto _).comp ht)
  · intro hn
    by_contra hd
    apply hn
    constructor
    intro a x y hx hy
    let g (b : X) (z : OnePoint ℕ) := OnePoint.elim z b a
    have cx : Continuous (g x) := (OnePoint.continuous_iff_from_nat _).mpr hx
    have cy : Continuous (g y) := (OnePoint.continuous_iff_from_nat _).mpr hy
    let e : ULift.{u} (OnePoint ℕ) ≃ₜ OnePoint ℕ := Homeomorph.ulift
    have : SecondCountableTopology (OnePoint ℕ) :=
      weight_eq_aleph0_iff.mp ((weight_onePoint ℕ).trans (weight_eq_aleph0_iff.mpr inferInstance))
    have he : IsClosed {z | g x z = g y z} := by
      apply e.isClosed_preimage.mp
      by_contra h
      exact hd ⟨_, inferInstance, inferInstance, inferInstance,
        (weight_eq_aleph0_iff.mpr e.isEmbedding.secondCountableTopology).le,
        ⟨g x ∘ e, cx.comp e.continuous⟩, ⟨g y ∘ e, cy.comp e.continuous⟩, h⟩
    refine he.closure_subset_iff.mpr ?_ (OnePoint.denseRange_coe (∞ : OnePoint ℕ))
    rintro _ ⟨n, rfl⟩
    rfl

/-- When sequential limits are unique the minimum is uncountable. -/
theorem aleph_one_le_leastDiagonalWeight [hu : UniqueSequentialLimitsSpace X]
    (h : HasDiagonalProbe X) : ℵ₁ ≤ leastDiagonalWeight h :=
  aleph_one_le_iff.mpr (lt_of_not_ge fun hle ↦
    hasDiagonalProbeAtMost_aleph0_iff.mp ((hasDiagonalProbeAtMost_iff h).mpr hle) hu)

/-- In a T₁ target a finite image for either map would make the coincidence set a
finite union of closed sets. -/
theorem infinite_range_of_not_isClosed_eq [T1Space X] (f g : C(Y, X))
    (hn : ¬ IsClosed {x | f x = g x}) : (range f).Infinite := by
  intro hf
  apply hn
  have he : {x | f x = g x} = ⋃ a ∈ range f, f ⁻¹' {a} ∩ g ⁻¹' {a} := by
    ext x
    exact ⟨fun h ↦ mem_iUnion₂.mpr ⟨f x, mem_range_self _, rfl, Eq.symm h⟩,
      fun h ↦ by
        obtain ⟨a, _, ha, hb⟩ := mem_iUnion₂.mp h
        exact (show f x = a from ha).trans (Eq.symm hb)⟩
  rw [he]
  exact hf.isClosed_biUnion fun _ _ ↦ (isClosed_singleton.preimage f.continuous).inter
    (isClosed_singleton.preimage g.continuous)

/-- In a T₁ target a diagonal probe also detects an infinite image. -/
theorem HasDiagonalProbeAtMost.hasProbeAtMost [T1Space X]
    (h : HasDiagonalProbeAtMost X κ) : HasProbeAtMost X κ := by
  obtain ⟨K, t, hc, ht, hw, f, g, hn⟩ := h
  exact ⟨K, t, hc, ht, hw, f, infinite_range_of_not_isClosed_eq f g hn⟩

/-- In a T₁ target failure of the diagonal test implies existence of an infinite image. -/
theorem HasDiagonalProbe.hasProbe [T1Space X] (h : HasDiagonalProbe X) : HasProbe X :=
  ⟨_, HasDiagonalProbeAtMost.hasProbeAtMost h.choose_spec⟩

/-- For a T₁ target the least diagonal weight is at least the least weight for
infinite image. -/
theorem leastWeight_le_leastDiagonalWeight [T1Space X] (h : HasDiagonalProbe X) :
    leastWeight h.hasProbe ≤ leastDiagonalWeight h :=
  (hasProbeAtMost_iff h.hasProbe).mp
    (HasDiagonalProbeAtMost.hasProbeAtMost (isLeast_leastDiagonalWeight h).1)

/-- An injection preserves the entire coincidence set. -/
theorem HasDiagonalProbeAtMost.map_of_injective (h : HasDiagonalProbeAtMost X κ)
    {f : X → Y} (hf : Continuous f) (hi : Function.Injective f) :
    HasDiagonalProbeAtMost Y κ := by
  obtain ⟨K, t, hc, ht, hw, a, b, hn⟩ := h
  refine ⟨K, t, hc, ht, hw, ⟨f ∘ a, hf.comp a.continuous⟩, ⟨f ∘ b, hf.comp b.continuous⟩, ?_⟩
  change ¬ IsClosed {x | f (a x) = f (b x)}
  simpa only [hi.eq_iff] using hn

/-- The least possible diagonal weight occurs exactly for spaces in which one
sequence has two distinct limits. -/
theorem leastDiagonalWeight_eq_aleph0_iff (h : HasDiagonalProbe X) :
    leastDiagonalWeight h = ℵ₀ ↔ ¬ UniqueSequentialLimitsSpace X := by
  rw [← hasDiagonalProbeAtMost_aleph0_iff, hasDiagonalProbeAtMost_iff h]
  obtain ⟨K, _, _, _, hw, _⟩ := exists_probe_of_leastDiagonalWeight h
  exact ⟨fun he ↦ he.le, fun hl ↦ le_antisymm hl ((aleph0_le_weight K).trans_eq hw)⟩

/-- In particular any failure of T₁ can be detected at countable weight. -/
theorem hasDiagonalProbeAtMost_aleph0_of_not_t1Space (hn : ¬ T1Space X) :
    HasDiagonalProbeAtMost X ℵ₀ :=
  hasDiagonalProbeAtMost_aleph0_iff.mpr fun _ ↦ hn t1Space_of_uniqueSequentialLimitsSpace

end TopologyByExample.CondensedTopology.Weight
