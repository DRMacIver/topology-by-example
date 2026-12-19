/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RSWPol
import Mathlib.Topology.MetricSpace.HausdorffAlexandroff

/-!
# Joining a compact metrizable space to a common tip

Choose a continuous surjection from the Cantor set onto the space and embed
the space in the Hilbert cube. A segment parameter runs from each image point
to a common tip. In the interior, an extra coordinate records the Cantor
parameter multiplied by the height and the remaining distance to the tip.
Thus the height and the extra coordinate distinguish all points above the base.
Bounding the reciprocal height between successive integers gives a point-finite
closed cover of the complement of the base by compact subspaces of the plane.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

open Set TopologicalSpace Topology Function

namespace TopologyByExample.ArclessPol

/-- Two coordinates separating the positive-height part give a point-finite cover
by countable-dimensional closed sets, by bounding the reciprocal height. -/
public theorem height_bands {Y : Type} [TopologicalSpace Y] [CompactSpace Y]
    (h g : C(Y, ℝ)) (A : Set Y) (ha : ∀ y, y ∈ A ↔ 0 < h y)
    (hi : InjOn (fun y ↦ (h y, g y)) A) :
    ∃ F : ℕ → Set Y, (∀ n, IsClosed (F n)) ∧ (⋃ n, F n) = A ∧
      (∀ y, {n | y ∈ F n}.Finite) ∧ (∀ n, CountableDimensionalSpace (F n)) ∧
      ∀ n, ∃ (k : ℕ) (f : Fin k → C(Y, ℝ)), InjOn (fun y i ↦ f i y) (F n) := by
  let F (n : ℕ) := {y | (n : ℝ) * h y ≤ 1} ∩ {y | 1 ≤ ((n : ℝ) + 1) * h y}
  have hc (n : ℕ) : IsClosed (F n) :=
    (isClosed_le (continuous_const.mul h.continuous) continuous_const).inter
      (isClosed_le continuous_const (continuous_const.mul h.continuous))
  have hs (n : ℕ) : F n ⊆ A := by
    intro y hy
    apply (ha y).mpr
    have hh : 0 < ((n : ℝ) + 1) * h y := zero_lt_one.trans_le hy.2
    exact pos_of_mul_pos_right hh (by positivity)
  refine ⟨F, hc, Subset.antisymm (iUnion_subset hs) ?_, ?_, ?_, ?_⟩
  · intro y hy
    have hp := (ha y).mp hy
    exact mem_iUnion.mpr ⟨⌊1 / h y⌋₊, (le_div_iff₀ hp).mp
      (Nat.floor_le (one_div_nonneg.mpr hp.le)), (div_le_iff₀ hp).mp (Nat.lt_floor_add_one _).le⟩
  · intro y
    refine (finite_Iic ⌊1 / h y⌋₊).subset fun n hn ↦ Nat.le_floor ?_
    exact (le_div_iff₀ ((ha y).mp (hs n hn))).mpr hn.1
  · intro n
    have : CompactSpace (F n) := isCompact_iff_compactSpace.mp (hc n).isCompact
    have : EmbeddableInRealLine ℝ := ⟨id, IsEmbedding.id⟩
    have : CountableDimensionalSpace ℝ := PolishSpaces.embeddableInRealLine_countableDimensional
    have : CountableDimensionalSpace (ℝ × ℝ) := PolishSpaces.prod_countableDimensional
    let f (z : F n) := (h z, g z)
    have hf : Continuous f := (h.continuous.prodMk g.continuous).comp continuous_subtypeVal
    have hinj : Injective f :=
      fun x y hxy ↦ Subtype.ext (hi (hs n x.property) (hs n y.property) hxy)
    exact PolishSpaces.countableDimensionalSpace_of_isEmbedding
      (hf.isClosedEmbedding hinj).isEmbedding
  · intro n
    refine ⟨2, ![h, g], ?_⟩
    exact fun _ hx _ hy he ↦ hi (hs n hx) (hs n hy) (Prod.ext (congrFun he 0) (congrFun he 1))

private abbrev Ambient := ℝ × ℝ × (ℕ → ℝ)

variable {K : Type} (q : cantorSet → K) (e : K → ℕ → unitInterval)

private def fanMap (p : cantorSet × unitInterval) : Ambient :=
  (p.2, (p.2 : ℝ) * (1 - p.2) * p.1, fun i ↦ (1 - (p.2 : ℝ)) * (e (q p.1) i : ℝ))

private theorem fanMap_top (c : cantorSet) : fanMap q e (c, 1) = (1, 0, 0) := by
  ext i <;> simp [fanMap]

private theorem fanMap_bot (c : cantorSet) :
    fanMap q e (c, 0) = (0, 0, fun i ↦ (e (q c) i : ℝ)) := by
  ext i <;> simp [fanMap]

private theorem fanMap_separated {x y : range (fanMap q e)} (hp : 0 < x.val.1)
    (hh : x.val.1 = y.val.1) (hg : x.val.2.1 = y.val.2.1) : x = y := by
  obtain ⟨⟨c, t⟩, hx⟩ := x.property
  obtain ⟨⟨d, u⟩, hy⟩ := y.property
  apply Subtype.ext
  rw [← hx, ← hy] at hh hg ⊢
  rw [← hx] at hp
  have htu : t = u := Subtype.ext hh
  subst u
  by_cases ht : t = 1
  · subst t
    rw [fanMap_top, fanMap_top]
  have hlt : (t : ℝ) < 1 := lt_of_le_of_ne t.property.2 (fun h ↦ ht (Subtype.ext h))
  have hne : (t : ℝ) * (1 - t) ≠ 0 := (mul_pos hp (sub_pos.mpr hlt)).ne'
  have hcd : c = d := Subtype.ext (mul_left_cancel₀ hne hg)
  rw [hcd]

variable [TopologicalSpace K]

private theorem fanMap_continuous (hq : Continuous q) (he : Continuous e) :
    Continuous (fanMap q e) := by
  have ht : Continuous (fun p : cantorSet × unitInterval ↦ (p.2 : ℝ)) :=
    continuous_subtypeVal.comp continuous_snd
  exact ht.prodMk (((ht.mul (continuous_const.sub ht)).mul
    (continuous_subtypeVal.comp continuous_fst)).prodMk (continuous_pi fun i ↦
      (continuous_const.sub ht).mul (continuous_subtypeVal.comp
        ((continuous_apply i).comp (he.comp (hq.comp continuous_fst))))))

private theorem fanMap_connected (hq : Continuous q) (he : Continuous e) :
    ConnectedSpace (range (fanMap q e)) := by
  have : Nonempty cantorSet := ⟨⟨0, zero_mem_cantorSet⟩⟩
  refine isConnected_iff_connectedSpace.mp
    ⟨range_nonempty _, isPreconnected_of_forall (1, 0, 0) ?_⟩
  rintro _ ⟨⟨c, t⟩, rfl⟩
  refine ⟨range (fun u ↦ fanMap q e (c, u)), ?_, ⟨1, fanMap_top q e c⟩, ⟨t, rfl⟩,
    isPreconnected_range ((fanMap_continuous q e hq he).comp
      (continuous_const.prodMk continuous_id))⟩
  rintro _ ⟨u, rfl⟩
  exact ⟨(c, u), rfl⟩

/-- Every nonempty compact metrizable space embeds as the closed base of a compact
connected metrizable space. Outside the base, a point-finite closed cover consists
of countable-dimensional sets on which finitely many real coordinates suffice. -/
public theorem exists_fan_countableDimensional (K : Type) [TopologicalSpace K] [CompactSpace K]
    [MetrizableSpace K] [Nonempty K] :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (j : K → Y), CompactSpace Y ∧ MetrizableSpace Y ∧
      ConnectedSpace Y ∧ IsClosedEmbedding j ∧
      ∃ F : ℕ → Set Y, (∀ n, IsClosed (F n)) ∧ (⋃ n, F n) = (range j)ᶜ ∧
        (∀ y, {n | y ∈ F n}.Finite) ∧ (∀ n, CountableDimensionalSpace (F n)) ∧
        ∀ n, ∃ (k : ℕ) (f : Fin k → C(Y, ℝ)), InjOn (fun y i ↦ f i y) (F n) := by
  let := metrizableSpaceMetric K
  have : CompactSpace cantorSet := isCompact_iff_compactSpace.mp isCompact_cantorSet
  obtain ⟨p, hp, hps⟩ := exists_nat_bool_continuous_surjective_of_compact K
  let q := p ∘ cantorSetHomeomorphNatToBool
  have hq : Continuous q := hp.comp cantorSetHomeomorphNatToBool.continuous
  have hqs : Surjective q := hps.comp cantorSetHomeomorphNatToBool.surjective
  obtain ⟨e, he⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := K)
  let Y := range (fanMap q e)
  have : CompactSpace Y := isCompact_iff_compactSpace.mp
    (isCompact_range (fanMap_continuous q e hq he.continuous))
  let j : K → Y := fun x ↦ ⟨(0, 0, fun i ↦ (e x i : ℝ)), by
    obtain ⟨c, rfl⟩ := hqs x
    exact ⟨(c, 0), fanMap_bot q e c⟩⟩
  have hj : Continuous j := by
    refine Continuous.subtype_mk (continuous_const.prodMk
      (continuous_const.prodMk (continuous_pi fun i ↦ ?_))) _
    exact continuous_subtypeVal.comp ((continuous_apply i).comp he.continuous)
  have hji : Injective j := by
    intro x y hxy
    exact he.injective (funext fun i ↦ Subtype.ext
      (congrArg (fun z : Y ↦ z.val.2.2 i) hxy))
  let h : C(Y, ℝ) := ⟨fun y ↦ y.val.1, continuous_fst.comp continuous_subtypeVal⟩
  let g : C(Y, ℝ) :=
    ⟨fun y ↦ y.val.2.1, continuous_fst.comp (continuous_snd.comp continuous_subtypeVal)⟩
  have hbase (y : Y) : y ∈ (range j)ᶜ ↔ 0 < h y := by
    constructor
    · intro hy
      obtain ⟨⟨c, t⟩, ht⟩ := y.property
      change 0 < y.val.1
      rw [← ht]
      refine lt_of_le_of_ne t.property.1 fun heq ↦ hy ⟨q c, Subtype.ext ?_⟩
      have ht0 : t = 0 := Subtype.ext heq.symm
      rw [← ht, ht0, fanMap_bot]
    · rintro hp ⟨x, rfl⟩
      exact lt_irrefl (0 : ℝ) hp
  refine ⟨Y, inferInstance, j, inferInstance, inferInstance, fanMap_connected q e hq he.continuous,
    hj.isClosedEmbedding hji, height_bands h g _ hbase ?_⟩
  exact fun x hx y _ hxy ↦ fanMap_separated q e ((hbase x).mp hx)
    (Prod.mk.inj hxy).1 (Prod.mk.inj hxy).2

/-- Pol's compactum embeds as the base of a compact connected metrizable fan whose
complement has a point-finite closed cover with finite coordinate projections. -/
public theorem exists_fan :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (j : PolCompactum → Y), CompactSpace Y ∧
      MetrizableSpace Y ∧ ConnectedSpace Y ∧ IsClosedEmbedding j ∧
      ∃ F : ℕ → Set Y, (∀ n, IsClosed (F n)) ∧ (⋃ n, F n) = (range j)ᶜ ∧
        (∀ y, {n | y ∈ F n}.Finite) ∧
        ∀ n, ∃ (k : ℕ) (f : Fin k → C(Y, ℝ)), InjOn (fun y i ↦ f i y) (F n) := by
  have : CompactSpace PolCompactum := polCompactum_compact
  have : HasIsolatedPoint PolCompactum := polCompactum_hasIsolatedPoint
  obtain ⟨x, -⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := PolCompactum)
  have : Nonempty PolCompactum := ⟨x⟩
  obtain ⟨Y, t, j, hc, hm, hp, hj, F, hf, hu, hpf, -, hi⟩ :=
    exists_fan_countableDimensional PolCompactum
  exact ⟨Y, t, j, hc, hm, hp, hj, F, hf, hu, hpf, hi⟩

end TopologyByExample.ArclessPol
