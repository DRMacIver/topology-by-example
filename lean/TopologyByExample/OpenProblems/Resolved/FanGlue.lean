/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.MetricSpace.Closeds
public import Mathlib.Topology.MetricSpace.Kuratowski
public import TopologyByExample.OpenProblems.Resolved.FanBound
public import TopologyByExample.OpenProblems.Resolved.FanLegs

/-!
# The fan of a countable compact family of arcs

Let `S` be a normed space and `Z` a countable compact set of pairs `(L, w)`, where `L` is an arc
in `S` from `0` to `w`. Gluing the arcs at `0` gives a fan that maps to `S`. If the point `w` of
the leg `L` is reached from the vertex in `n` steps of small oscillation, then `L` itself is a
union of `n` preconnected sets of small oscillation.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter unitInterval TopologicalSpace
open TopologyByExample.FanLegs TopologyByExample.FanBound TopologyByExample.FanChains
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch18To37

namespace TopologyByExample.FanGlue

/-- The total space of a continuous family of nonempty compact sets over a compact space is
compact. -/
theorem isCompact_total {Z S : Type} [TopologicalSpace Z] [CompactSpace Z] [MetricSpace S]
    {L : Z → NonemptyCompacts S} (hL : Continuous L) :
    IsCompact {p : Z × S | p.2 ∈ (L p.1 : Set S)} := by
  rw [isCompact_iff_ultrafilter_le_nhds']
  intro F hF
  have hF' : ∀ᶠ p : Z × S in F, p.2 ∈ L p.1 := hF
  obtain ⟨z, -, hz⟩ := isCompact_univ.ultrafilter_le_nhds (F.map Prod.fst) (by simp)
  have hz' : Tendsto (Prod.fst : Z × S → Z) F (𝓝 z) := hz
  have hex (p : Z × S) := (L z).isCompact.exists_infDist_eq_dist (L z).nonempty p.2
  choose y hyL hyd using hex
  obtain ⟨w, hw, hyw⟩ := (L z).isCompact.ultrafilter_le_nhds' (F.map y)
    (Ultrafilter.mem_map.mpr (Eventually.of_forall hyL))
  have hyw' : Tendsto y F (𝓝 w) := hyw
  have hd : Tendsto (fun p : Z × S ↦ dist p.2 (y p)) F (𝓝 0) := by
    have h1 : Tendsto (fun p : Z × S ↦ dist (L p.1) (L z)) F (𝓝 0) :=
      tendsto_iff_dist_tendsto_zero.mp ((hL.tendsto z).comp hz')
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds h1
      (Eventually.of_forall fun _ ↦ dist_nonneg) (hF'.mono fun p hp ↦ ?_)
    have h2 := Metric.infDist_le_infDist_add_hausdorffDist (x := p.2)
      (Metric.hausdorffEDist_ne_top_of_nonempty_of_bounded (L p.1).nonempty (L z).nonempty
        (L p.1).isCompact.isBounded (L z).isCompact.isBounded)
    rw [Metric.infDist_zero_of_mem hp, zero_add, hyd] at h2
    exact h2
  have hs : Tendsto (Prod.snd : Z × S → S) F (𝓝 w) := (tendsto_iff_of_dist hd).mpr hyw'
  refine ⟨(z, w), hw, ?_⟩
  have h : Tendsto (fun p : Z × S ↦ (p.1, p.2)) F (𝓝 (z, w)) := hz'.prodMk_nhds hs
  exact h

section Glue

/-- The bounded real sequences. -/
abbrev Linf : Type := lp (fun _ : ℕ ↦ ℝ) ⊤

variable {Z S : Type} [MetricSpace Z] [CompactSpace Z] [NormedAddCommGroup S]

/-- The map gluing the copies of the origin. -/
noncomputable def glue (p : Z × S) : S × Linf := (p.2, ‖p.2‖ • kuratowskiEmbedding Z p.1)

theorem continuous_glue : Continuous (glue : Z × S → S × Linf) :=
  continuous_snd.prodMk (continuous_snd.norm.smul
    ((kuratowskiEmbedding.isometry Z).continuous.comp continuous_fst))

theorem glue_inj {p q : Z × S} (h : glue p = glue q) : p.2 = q.2 ∧ (p.1 = q.1 ∨ p.2 = 0) := by
  have h1 : p.2 = q.2 := congrArg Prod.fst h
  refine ⟨h1, or_iff_not_imp_right.mpr fun h0 ↦ ?_⟩
  have h2 : ‖p.2‖ • kuratowskiEmbedding Z p.1 = ‖q.2‖ • kuratowskiEmbedding Z q.1 :=
    congrArg Prod.snd h
  rw [← h1] at h2
  exact (kuratowskiEmbedding.isometry Z).injective
    (smul_right_injective _ (norm_ne_zero_iff.mpr h0) h2)

/-- The space obtained from the total space `T` by gluing the copies of the origin. -/
abbrev Space (T : Set (Z × S)) : Type := ↥(glue '' T)

variable {T : Set (Z × S)} {γ : Z → I → S}

/-- The leg of index `z`. -/
noncomputable def leg (hT : T = {p | p.2 ∈ range (γ p.1)}) (z : Z) (s : I) : Space T :=
  ⟨glue (z, γ z s), mem_image_of_mem _ (by rw [hT]; exact mem_range_self s)⟩

theorem isLegSystem (hT : T = {p | p.2 ∈ range (γ p.1)}) (hTc : IsCompact T)
    (hc : ∀ z, Continuous (γ z)) (hi : ∀ z, Function.Injective (γ z)) (h0 : ∀ z, γ z 0 = 0)
    (z₀ : Z) : IsLegSystem (leg hT) (leg hT z₀ 0) where
  continuous z := Continuous.subtype_mk (continuous_glue.comp (continuous_const.prodMk (hc z))) _
  injective z s t h := hi z (glue_inj (congrArg Subtype.val h)).1
  zero z := by
    refine Subtype.ext ?_
    simp only [leg, h0, glue, norm_zero, zero_smul]
  cover x := by
    obtain ⟨_, ⟨z, y⟩, hy, rfl⟩ := x
    have hy' := hy
    rw [hT] at hy'
    obtain ⟨s, rfl⟩ : y ∈ range (γ z) := hy'
    exact ⟨z, s, rfl⟩
  disjoint {z w s t} h hzw := by
    have h1 := (glue_inj (congrArg Subtype.val h)).2.resolve_left hzw
    refine Subtype.ext ?_
    simp only at h1
    simp only [leg, h0, h1, glue, norm_zero, zero_smul]
  closed {W} hW := by
    have h : ⋃ z ∈ W, range (leg hT z) =
        Subtype.val ⁻¹' (glue '' (T ∩ Prod.fst ⁻¹' W) : Set (S × Linf)) := by
      ext x
      simp only [mem_iUnion, mem_range, mem_preimage, mem_image]
      constructor
      · rintro ⟨z, hz, s, rfl⟩
        exact ⟨(z, γ z s), ⟨by rw [hT]; exact mem_range_self s, hz⟩, rfl⟩
      · rintro ⟨⟨z, y⟩, ⟨hy, hz⟩, hx⟩
        rw [hT] at hy
        obtain ⟨s, rfl⟩ : y ∈ range (γ z) := hy
        exact ⟨z, hz, s, Subtype.ext hx⟩
    rw [h]
    exact ((hTc.inter_right (hW.preimage continuous_fst)).image continuous_glue).isClosed.preimage
      continuous_subtypeVal

end Glue

variable {H : Type} [NormedAddCommGroup H]

/-- The labels `(L, w)` for which `L` is an arc from the origin to `w`. -/
def IsArcLabel (z : NonemptyCompacts (ℝ × H) × (ℝ × H)) : Prop :=
  ∃ γ : I → ℝ × H, Continuous γ ∧ Function.Injective γ ∧ γ 0 = 0 ∧ γ 1 = z.2 ∧
    range γ = (z.1 : Set (ℝ × H))

/-- The labels `(L, w)` for which `L` is a union of `n` preconnected sets on each of which the
first coordinate oscillates by at most `1/2`. -/
def Coarse (H : Type) [NormedAddCommGroup H] (n : ℕ) :
    Set (NonemptyCompacts (ℝ × H) × (ℝ × H)) :=
  {z | ∃ A : Fin n → Set (ℝ × H),
    (∀ i, IsPreconnected (A i) ∧ ∀ x ∈ A i, ∀ y ∈ A i, |x.1 - y.1| ≤ 1 / 2) ∧
    (z.1 : Set (ℝ × H)) = ⋃ i, A i}

/-- The fan of a countable compact set of arcs, with its map to the line. -/
theorem exists_fan {Z : Set (NonemptyCompacts (ℝ × H) × (ℝ × H))} (hZ : IsCompact Z)
    (hZc : Z.Countable) (hne : Z.Nonempty) (hG : ∀ z ∈ Z, IsArcLabel z) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), CompactSpace Y ∧ T2Space Y ∧ PathConnectedSpace Y ∧
      IsFanSpace Y ∧ ∃ (q : Y → ℝ) (v : Y) (f : Z → Y), Continuous q ∧ Continuous f ∧
        ∀ n z, f z ∈ Steps q v n → (z : NonemptyCompacts (ℝ × H) × (ℝ × H)) ∈ Coarse H n := by
  have : CompactSpace Z := isCompact_iff_compactSpace.mp hZ
  have : ZeroDimensionalSpace Z := hZc.zeroDimensionalSpace
  have : Nonempty Z := hne.to_subtype
  obtain ⟨z₀⟩ := this
  choose γ hγc hγi hγ0 hγ1 hγr using fun z : Z ↦ hG z z.property
  let T : Set (Z × (ℝ × H)) := {p | p.2 ∈ range (γ p.1)}
  have hTc : IsCompact T := by
    have h := isCompact_total (Z := Z) (L := fun z ↦ z.val.1)
      (continuous_fst.comp continuous_subtypeVal)
    refine (congrArg IsCompact ?_).mp h
    ext p
    simp only [T, mem_ofPred_eq, hγr, SetLike.mem_coe]
  have hT : T = {p | p.2 ∈ range (γ p.1)} := rfl
  have HS := isLegSystem hT hTc hγc hγi hγ0 z₀
  have : CompactSpace (Space T) := isCompact_iff_compactSpace.mp (hTc.image continuous_glue)
  have hq : Continuous fun y : Space T ↦ y.val.1.1 :=
    continuous_fst.comp (continuous_fst.comp continuous_subtypeVal)
  refine ⟨Space T, inferInstance, inferInstance, inferInstance, HS.pathConnectedSpace,
    have : Nonempty Z := ⟨z₀⟩; HS.isFanSpace, fun y ↦ y.val.1.1, leg hT z₀ 0,
    fun z ↦ leg hT z 1, hq, ?_, ?_⟩
  · refine Continuous.subtype_mk (continuous_glue.comp (continuous_id.prodMk ?_)) _
    simp only [hγ1]
    exact continuous_snd.comp continuous_subtypeVal
  · rintro n z ⟨A, h1, h2, h3, h4⟩
    have hJ : leg hT z ⁻¹' (⋃ i, A i) = univ := by
      have hp := (HS.isPreconnected_preimage (isClosed_iUnion_of_finite fun i ↦ (h1 i).1)
        h2 z).ordConnected
      refine eq_univ_of_forall fun s ↦ hp.out (x := 0) (y := 1) ?_ h4 ⟨s.property.1, s.property.2⟩
      rw [mem_preimage, HS.zero z]
      exact h3
    refine ⟨fun i ↦ γ z '' (leg hT z ⁻¹' A i), fun i ↦ ⟨?_, ?_⟩, ?_⟩
    · exact (HS.isPreconnected_preimage (h1 i).1 (h1 i).2.1 z).image _ (hγc z).continuousOn
    · rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩
      exact (h1 i).2.2 _ hs _ ht
    · rw [← image_iUnion, ← preimage_iUnion, hJ, image_univ, hγr]

end TopologyByExample.FanGlue
