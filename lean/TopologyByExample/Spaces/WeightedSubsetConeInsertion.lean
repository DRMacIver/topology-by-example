/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeightedSubsetCone
public import TopologyByExample.Theorems.PseudoAvoidance

/-!
# Inserting one point in the weighted subset cone

On the cone with lower level zero, adjoining a point to the support
and raising the height by its distance to the basepoint gives a
continuous family of self-maps. Heights reaching one all give the
apex. Apart from the initial map, the entire family misses the spine
below the apex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WeightedSubsetCone

open WeightedSets UnstablePoint

variable {X : Type*} [MetricSpace X] [CompactSpace X] {p : X}

private def raise (p c : X) (a : ℝ × Compacts X) : Ambient :=
  encode (min 1 (a.1 + dist c p), ({c} : Compacts X) ⊔ a.2)

private theorem raise_mem (x : Space p 0) (c : X) :
    raise p c (height x, support x) ∈ encode '' domain p 0 := by
  by_cases h : 1 ≤ height x + dist c p
  · refine ⟨(1, {p}), ⟨right_mem_Icc.mpr zero_le_one, by simp, fits_singleton p 1⟩, ?_⟩
    simp [raise, encode, min_eq_left h]
  have hd := data x
  refine ⟨(height x + dist c p, ({c} : Compacts X) ⊔ support x),
    ⟨⟨add_nonneg hd.1.1 dist_nonneg, le_of_not_ge h⟩, Or.inr hd.2.1, ?_⟩, ?_⟩
  · simpa only [Compacts.coe_sup, Compacts.coe_singleton, singleton_union] using
      hd.2.2.1.insert hd.1.1 c
  simp only [raise, min_eq_right (le_of_not_ge h)]

/-- Adjoin one point and increase the height by its distance to the basepoint,
stopping at the apex. -/
def adjoin (z : Space p 0 × X) : Space p 0 := ⟨_, raise_mem z.1 z.2⟩

private theorem adjoin_place (a : domain p 0) (c : X) :
    (adjoin (place a, c)).val = raise p c a.val := by
  rcases (a.property.1.2).eq_or_lt with h | h
  · have hle : 1 ≤ a.val.1 + dist c p := h ▸ le_add_of_nonneg_right dist_nonneg
    change raise p c (a.val.1, support (place a)) = _
    simp [raise, encode, min_eq_left hle]
  · change raise p c (a.val.1, support (place a)) = _
    rw [support_eq (x := place a) (K := a.val.2) h rfl]

/-- The family is continuous, including at the collapsed upper level. -/
theorem continuous_adjoin : Continuous (adjoin (p := p)) := by
  have : CompactSpace (domain p 0) := isCompact_iff_compactSpace.mp (compact_domain p 0)
  let q (z : domain p 0 × X) := (place z.1, z.2)
  have hq : IsQuotientMap q := .of_surjective_continuous (by
    rintro ⟨x, c⟩
    obtain ⟨a, rfl⟩ := surjective_place x
    exact ⟨(a, c), rfl⟩) ((continuous_place.comp continuous_fst).prodMk continuous_snd)
  apply hq.continuous_iff.mpr
  apply IsEmbedding.subtypeVal.continuous_iff.mpr
  have he : (Subtype.val ∘ (adjoin ∘ q)) =
      fun z : domain p 0 × X ↦ raise p z.2 z.1.val :=
    funext fun z ↦ adjoin_place z.1 z.2
  rw [he]
  have ha : Continuous (fun z : domain p 0 × X ↦ z.1.val) :=
    continuous_subtypeVal.comp continuous_fst
  exact continuous_encode.comp
    ((continuous_const.min ((continuous_fst.comp ha).add
      (continuous_snd.dist continuous_const))).prodMk
      ((Compacts.continuous_singleton.comp continuous_snd).sup (continuous_snd.comp ha)))

/-- Inserting the basepoint fixes every point. -/
theorem adjoin_base (x : Space p 0) : adjoin (x, p) = x := by
  have h : ({p} : Compacts X) ≤ support x := singleton_subset_iff.mpr (data x).2.1
  apply Subtype.ext
  change raise p p (height x, support x) = x.val
  simp only [raise, dist_self, add_zero, min_eq_right (data x).1.2, sup_eq_right.mpr h]
  exact Prod.ext rfl (data x).2.2.2.symm

/-- Below the apex an inserted point belongs to the resulting support. -/
theorem mem_support_adjoin (x : Space p 0) (c : X) (h : height (adjoin (x, c)) < 1) :
    c ∈ support (adjoin (x, c)) := by
  rw [support_eq (K := ({c} : Compacts X) ⊔ support x) h rfl]
  exact Or.inl rfl

/-- The spine below the apex can be avoided simultaneously by a
continuum of self-maps through the identity. -/
theorem pseudoAvoids_spine {X : Type} [MetricSpace X] [CompactSpace X]
    [ConnectedSpace X] [Nontrivial X] (p : X) :
    PseudoAvoids {x : Space p 0 | height x < 1 ∧ support x = {p}} := by
  refine ⟨X, inferInstance, p, adjoin, inferInstance, inferInstance,
    inferInstance, continuous_adjoin, adjoin_base, ?_⟩
  rintro c hc x ⟨ht, h⟩
  have hm := mem_support_adjoin x c ht
  rw [h] at hm
  exact hc hm

/-- Every point of the spine below the apex is pseudo-unstable. -/
theorem pseudoAvoids_point {X : Type} [MetricSpace X] [CompactSpace X]
    [ConnectedSpace X] [Nontrivial X] (p : X) {t : ℝ}
    (ht : 0 ≤ t) (ht' : t < 1) : PseudoAvoids {spine p t ⟨ht, ht'.le⟩} := by
  obtain ⟨C, d, a, H, hk, hc, hn, hh, hi, he⟩ := pseudoAvoids_spine p
  refine ⟨C, d, a, H, hk, hc, hn, hh, hi, fun c h x hx ↦ he c h x ?_⟩
  rw [show H (x, c) = _ from hx]
  exact ⟨ht', support_spine _ _ _ ht'⟩

end TopologyByExample.WeightedSubsetCone
