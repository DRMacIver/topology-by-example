/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformAttachment
public import TopologyByExample.Spaces.KnasterKuratowskiFan
import Mathlib.Topology.Baire.BaireMeasurable

/-!
# Attaching punctured fans along their upper bands

Clopen sets in each punctured fan contain whole legs. Marking the upper bands
therefore ensures connectedness of the ultrafilter attachment. The lower bands
remain disjoint open Baire spaces and admit arbitrarily large continuous
functions vanishing on the marked region.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.KnasterKuratowski

namespace TopologyByExample.UltrafilterAttachment

/-- A family of punctured fans with one copy for each real number. -/
abbrev Fans := WithDiscreteTopology ℝ × params

/-- The upper half of each fan and the entire remaining summand. -/
def bands : Set (Fans ⊕ Base) :=
  {x | Sum.elim (fun q ↦ (1 : ℝ) / 4 ≤ q.2.val.2) (fun _ ↦ True) x}

/-- Every clopen part of a punctured fan contains the upper segment of some leg. -/
theorem hits_bands (S : Set (Fans ⊕ Base)) (hs : IsClopen S) (hne : S.Nonempty) :
    (S ∩ bands).Nonempty := by
  obtain ⟨⟨i, q⟩ | x, hx⟩ := hne
  · let f : params → Fans ⊕ Base := fun p ↦ Sum.inl (i, p)
    have hf : Continuous f := continuous_inl.comp (continuous_const.prodMk continuous_id)
    obtain ⟨y, hy, h₁, h₂, _⟩ := exists_height_gt (q.val.1 ∈ endpoints)
      (y := (1 : ℝ) / 4) (by norm_num) one_pos
    let p : params := ⟨(q.val.1, y), q.property.1, ⟨by linarith, h₂⟩, hy.symm⟩
    exact ⟨f p, mem_of_isClopen (hs.preimage hf) (a := q) (b := p) rfl hx, h₁.le⟩
  · exact ⟨Sum.inr x, hx, trivial⟩

variable {A : Type} {F : Ultrafilter A}

/-- With a free ultrafilter or with a single point, the same upper bands suffice. -/
theorem bands_biconnected : BiconnectedSpace (UltrafilterAttachment F bands) :=
  biconnectedSpace hits_bands

/-- The two-limit summand persists as a closed subspace. -/
theorem bands_not_coherent : ¬ CoherentSpace (UltrafilterAttachment F bands) :=
  not_coherent (isClosedEmbedding_base.comp IsClosedEmbedding.inr)

/-- The real index times a truncated height is unbounded over all lower bands. -/
theorem bands_not_pseudocompact : ¬ PseudocompactSpace (UltrafilterAttachment F bands) := by
  let scale := WithTopology.equiv ℝ (⊥ : TopologicalSpace ℝ)
  let g : Fans → ℝ := fun p ↦ scale p.1 * max 0 (1 / 4 - p.2.val.2)
  have hg : Continuous g :=
    ((continuous_of_discreteTopology (f := scale)).comp continuous_fst).mul
      (continuous_const.max (continuous_const.sub
        (continuous_snd.comp (continuous_subtypeVal.comp continuous_snd))))
  let h : Fans ⊕ Base → ℝ := Sum.elim g (fun _ ↦ 0)
  have hh : Continuous h := continuous_sum_dom.mpr ⟨hg, continuous_const⟩
  let f : UltrafilterAttachment F bands → ℝ := Sum.elim (fun _ ↦ 0) h
  have hf : Continuous f := by
    apply continuous_def.mpr
    intro U hu
    refine ⟨hu.preimage hh, fun x hx hm ↦ ?_⟩
    have hz : (0 : ℝ) ∈ U := by
      rcases x with a | (p | y)
      · exact hx
      · change (1 : ℝ) / 4 ≤ p.2.val.2 at hm
        change scale p.1 * max 0 (1 / 4 - p.2.val.2) ∈ U at hx
        rwa [max_eq_left (sub_nonpos.mpr hm), mul_zero] at hx
      · exact hx
    exact mem_of_superset univ_mem fun _ _ ↦ hz
  intro hp
  obtain ⟨b, hb⟩ := (hp.bddAbove_and_bddBelow_range ⟨f, hf⟩).1
  let i := scale.symm (4 * (b + 1))
  have hle : f (base (Sum.inl (i, baseParam))) ≤ b :=
    hb ⟨base (Sum.inl (i, baseParam)), rfl⟩
  change scale (scale.symm (4 * (b + 1))) * max 0 (1 / 4 - 0) ≤ b at hle
  rw [scale.apply_symm_apply] at hle
  norm_num at hle
  linarith

/-- The unmarked lower band of a punctured fan. -/
def low : Set params := {q | q.val.2 < (1 : ℝ) / 4}

private theorem low_open : IsOpen low :=
  isOpen_lt (continuous_snd.comp continuous_subtypeVal) continuous_const

private theorem foot : baseParam ∈ low := by
  change (0 : ℝ) < 1 / 4
  norm_num

/-- A lower band embeds as an open subset of the attachment. -/
def lowerBand (i : WithDiscreteTopology ℝ) (q : low) : UltrafilterAttachment F bands :=
  base (Sum.inl (i, q.val))

private theorem lowerBand_continuous (i : WithDiscreteTopology ℝ) :
    Continuous (lowerBand (F := F) i) :=
  isClosedEmbedding_base.continuous.comp
    (continuous_inl.comp (continuous_const.prodMk continuous_subtypeVal))

private theorem lowerBand_open (i : WithDiscreteTopology ℝ) :
    IsOpenMap (lowerBand (F := F) i) := by
  intro U hu
  have he : lowerBand (F := F) i '' U =
      base (K := bands) (F := F) '' (Sum.inl '' ({i} ×ˢ (Subtype.val '' U))) := by
    ext x
    constructor
    · rintro ⟨p, hp, rfl⟩
      exact ⟨Sum.inl (i, p.val), ⟨(i, p.val), ⟨rfl, p, hp, rfl⟩, rfl⟩, rfl⟩
    · rintro ⟨_, ⟨⟨j, _⟩, ⟨hij, p, hp, rfl⟩, rfl⟩, rfl⟩
      cases (show j = i from hij)
      exact ⟨p, hp, rfl⟩
  rw [he]
  refine ⟨?_, ?_⟩
  · rw [preimage_image_eq _ isClosedEmbedding_base.injective]
    exact isOpenMap_inl _ ((isOpen_discrete _).prod (low_open.isOpenMap_subtypeVal _ hu))
  · rintro _ ⟨_, ⟨⟨_, _⟩, ⟨_, p, _, rfl⟩, rfl⟩, rfl⟩ hm
    have hlt : p.val.val.2 < (1 : ℝ) / 4 := p.property
    exact (hlt.not_ge hm).elim

/-- An open lower band is a nonempty Baire space. -/
theorem bands_secondCategory : ¬ IsMeagre (univ : Set (UltrafilterAttachment F bands)) := by
  let i := WithTopology.toTopology ⊥ (0 : ℝ)
  let : BaireSpace low := low_open.baireSpace
  let : Nonempty low := ⟨⟨baseParam, foot⟩⟩
  exact fun h ↦ not_isMeagre_univ_of_baireSpace
    (h.preimage_of_isOpenMap (lowerBand_continuous i) (lowerBand_open i))

/-- The distinct lower bands form an uncountable disjoint open family. -/
theorem bands_not_ccc : ¬ ∀ S : Set (Set (UltrafilterAttachment F bands)),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  let B (i : WithDiscreteTopology ℝ) := range (lowerBand (F := F) i)
  have eq {i j : WithDiscreteTopology ℝ} {x} (hi : x ∈ B i) (hj : x ∈ B j) : i = j := by
    obtain ⟨q, rfl⟩ := hi
    obtain ⟨r, hr⟩ := hj
    exact (congrArg Prod.fst (Sum.inl.inj (Sum.inr.inj hr))).symm
  have ne (i) : (B i).Nonempty := ⟨_, mem_range_self (⟨baseParam, foot⟩ : low)⟩
  intro h
  have hc := h (range B) (forall_mem_range.mpr fun i ↦
    ⟨(lowerBand_open i).isOpen_range, ne i⟩) (by
      rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
      exact disjoint_left.mpr fun _ hi hj ↦ hne (congrArg B (eq hi hj)))
  apply DiscreteReals.not_countable
  apply countable_univ_iff.mp
  refine MapsTo.countable_of_injOn (f := B) (fun i _ ↦ mem_range_self i) ?_ hc
  intro i _ j _ hij
  obtain ⟨x, hx⟩ := ne i
  exact eq hx (hij ▸ hx)

/-- The uniform attachment to the punctured fans and the three summands. -/
abbrev UniformFans := UltrafilterAttachment UniformUltrafilterOmegaOne.ultra bands

/-- The closed diagonal sequence line prevents countable metacompactness. -/
theorem uniform_not_countablyMetacompact : ¬ CountablyMetacompactSpace UniformFans :=
  not_countablyMetacompact (isClosedEmbedding_base.comp IsClosedEmbedding.inr)

/-- The closed two-limit summand supplies a sequence with distinct limits. -/
theorem uniform_not_uniqueSequentialLimits : ¬ UniqueSequentialLimitsSpace UniformFans :=
  not_uniqueSequentialLimits (isClosedEmbedding_base.comp IsClosedEmbedding.inr)

/-- The discrete summand has more than the power of the continuum many points. -/
theorem uniform_large : ¬ Cardinal.mk UniformFans ≤ 2 ^ Cardinal.continuum :=
  large (isClosedEmbedding_base.comp IsClosedEmbedding.inr)

/-- The one-point attachment to the same marked subspace. -/
abbrev PointFans := UltrafilterAttachment (pure () : Ultrafilter Unit) bands

/-- Removing the single attached point leaves a totally disconnected space. -/
theorem pointFans_dispersion : HasDispersionPoint PointFans := hasDispersionPoint hits_bands

end TopologyByExample.UltrafilterAttachment
