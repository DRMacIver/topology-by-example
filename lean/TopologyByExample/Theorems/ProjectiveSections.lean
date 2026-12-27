/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveCopies
import TopologyByExample.Theorems.FunctionallyCountableRectangles
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Topology.Metrizable.Urysohn

/-!
# A functionally countable factor

If countably many coordinates or countably many compact subspaces of the
second factor distinguish the sections, then a metrizable image of a product
is the union of the ranges of countably many maps from the second factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Projectively.Stable

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {P : ∀ Y : Type, [TopologicalSpace Y] → Prop}

/-- When one factor is strongly connected, all its sections into a metrizable
space are constant. -/
theorem prod_stronglyConnected (hst : Stable P) [hx : StronglyConnectedSpace X]
    (h : Projectively P Y) : Projectively P (X × Y) := by
  rcases isEmpty_or_nonempty X with he | he
  · exact hst.of_countable
  intro Z _ _ _ f hf hs
  let := metrizableSpaceMetric Z
  let a := Classical.arbitrary X
  refine h Z (fun y ↦ f (a, y)) (hf.comp (continuous_const.prodMk continuous_id)) ?_
  intro z
  obtain ⟨⟨x, y⟩, rfl⟩ := hs z
  refine ⟨y, dist_eq_zero.mp ?_⟩
  have he := hx.apply_eq_apply ⟨fun t ↦ dist (f (t, y)) (f (x, y)),
    (hf.comp (continuous_id.prodMk continuous_const)).dist continuous_const⟩ a x
  exact he.trans (dist_self _)

/-- Encode each section by one value in a metrizable space. -/
theorem of_sections (hst : Stable P) (hx : FunctionallyCountable X) (h : Projectively P Y)
    {Z : Type} [TopologicalSpace Z] [SeparableSpace Z] [MetrizableSpace Z]
    {f : X × Y → Z} (hf : Continuous f) (hs : Surjective f)
    {M : Type*} [TopologicalSpace M] [MetrizableSpace M] {p : X → M} (hp : Continuous p)
    (he : ∀ x x', p x = p x' → ∀ y, f (x, y) = f (x', y)) : P Z := by
  rcases isEmpty_or_nonempty X with hi | hi
  · have : IsEmpty Z := hs.isEmpty
    exact hst.countable
  have := (hx.metric_image hp).to_subtype
  obtain ⟨a, ha⟩ := exists_surjective_nat (range p)
  let g (n : ℕ) (y : Y) := f (rangeSplitting p (a n), y)
  have hg (n) : Continuous (g n) := hf.comp (continuous_const.prodMk continuous_id)
  have hc (z) : ∃ n y, g n y = z := by
    obtain ⟨⟨x, y⟩, rfl⟩ := hs z
    obtain ⟨n, hn⟩ := ha (rangeFactorization p x)
    refine ⟨n, y, he _ _ ?_ y⟩
    exact (apply_rangeSplitting p _).trans (congrArg Subtype.val hn)
  exact hst.of_images h g hg hc Z id continuous_id surjective_id

/-- A dense countable union of compact sets distinguishes continuous sections. -/
theorem prod_dense_compacts (hst : Stable P) (hx : FunctionallyCountable X)
    (h : Projectively P Y) {ι : Type*} [Countable ι] (K : ι → Set Y)
    (hk : ∀ i, IsCompact (K i)) (hd : Dense (⋃ i, K i)) : Projectively P (X × Y) := by
  intro Z _ _ _ f hf hs
  let := metrizableSpaceMetric Z
  have hK (i) : CompactSpace (K i) := isCompact_iff_compactSpace.mp (hk i)
  let F (i) : C(X × K i, Z) := ⟨fun z ↦ f (z.1, z.2), hf.comp
    (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))⟩
  let p : X → ∀ i, C(K i, Z) := fun x i ↦ (F i).curry x
  have hse (x : X) : Continuous (fun y ↦ f (x, y)) :=
    hf.comp (continuous_const.prodMk continuous_id)
  refine hst.of_sections hx h hf hs (p := p) (continuous_pi fun i ↦ (F i).curry.continuous) ?_
  intro x x' he
  apply congrFun
  refine hd.denseRange_subtypeVal.equalizer (hse x) (hse x') (funext fun y ↦ ?_)
  obtain ⟨i, hi⟩ := mem_iUnion.mp y.property
  exact DFunLike.congr_fun (congrFun he i) ⟨y.val, hi⟩

/-- The product of a functionally countable space and a separable witness retains the
projective property. -/
theorem prod_separable (hst : Stable P) (hx : FunctionallyCountable X)
    (h : Projectively P Y) [SeparableSpace Y] : Projectively P (X × Y) := by
  obtain ⟨D, hD, hd⟩ := exists_countable_dense Y
  have := hD.to_subtype
  apply hst.prod_dense_compacts hx h (fun d : D ↦ {d.val}) (fun _ ↦ isCompact_singleton)
  exact hd.mono fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, rfl⟩

/-- The product of a functionally countable space and a σ-compact witness retains the
projective property. -/
theorem prod_sigmaCompact (hst : Stable P) (hx : FunctionallyCountable X)
    (h : Projectively P Y) [SigmaCompactSpace Y] : Projectively P (X × Y) :=
  hst.prod_dense_compacts hx h (compactCovering Y) (isCompact_compactCovering Y)
    (by rw [iUnion_compactCovering]; exact dense_univ)

/-- A Lindelöf product admits countably many tests for each of the coordinates in the
Hilbert cube. -/
theorem prod_lindelof (hst : Stable P) (hx : FunctionallyCountable X)
    (h : Projectively P Y) [LindelofSpace (X × Y)] : Projectively P (X × Y) := by
  intro Z _ _ _ f hf hs
  let := metrizableSpaceMetric Z
  obtain ⟨e, he⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := Z)
  let g (n : ℕ) (q : X × Y) : ℝ := e (f q) n
  have hg (n) : Continuous (g n) :=
    continuous_subtypeVal.comp ((continuous_apply n).comp (he.continuous.comp hf))
  choose D hd ht using fun n ↦ FunctionallyCountable.distinguish_sections (hg n)
  have hD (n) : Countable (D n) := (hd n).to_subtype
  let p (x : X) (n : ℕ) (d : D n) := g n (x, d.val)
  have hp : Continuous p := continuous_pi fun n ↦ continuous_pi fun d ↦
    (hg n).comp (continuous_id.prodMk continuous_const)
  refine hst.of_sections hx h hf hs hp fun x x' hh y ↦ he.injective ?_
  funext n
  exact Subtype.ext (ht n x x' (fun d hd ↦ congrFun (congrFun hh n) ⟨d, hd⟩) y)

end TopologyByExample.Projectively.Stable
