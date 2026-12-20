/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWStar
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Slices.Dispersion.Alpha
public import TopologyByExample.Slices.Dispersion.BridgeCover
public import TopologyByExample.Slices.Dispersion.BridgeTransfers
public import TopologyByExample.Slices.Dispersion.TailCover
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The countable weak star

One convergent sequence on each spoke witnesses failure of α₁ at the common vertex.
The open punctured spokes suffice to prove Baireness, and the closed spokes supply
a countable cover by compact intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.PilotStar

open CWStar

/-- Each spoke is a closed copy of the unit interval. -/
theorem closed_spoke (n : ℕ) : IsClosedEmbedding (spoke n) :=
  (continuous_spoke n).isClosedEmbedding (spoke_injective n)

/-- The closed spokes cover the star. -/
theorem cover (x : CountableStar) : ∃ n, x ∈ range (spoke n) := by
  cases x with
  | center => exact ⟨0, 0, spoke_zero _⟩
  | pt n t => exact ⟨n, ⟨t.val, t.property.1.le, t.property.2⟩, spoke_of_pos _ t.property.1⟩

/-- The star is σ-compact. -/
theorem sigmaCompactSpace : SigmaCompactSpace CountableStar :=
  ⟨fun n : ℕ ↦ range (spoke n), fun n ↦ isCompact_range (continuous_spoke n),
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr (cover x)⟩

/-- Countably many zero-dimensional covers of the spokes give one on the star. -/
theorem countableDimensionalSpace : CountableDimensionalSpace CountableStar := by
  have := PolishSpaces.unitInterval_embeddableInRealLine
  obtain ⟨Z, hz, h₀⟩ := (PolishSpaces.embeddableInRealLine_countableDimensional (X := I)).out
  refine ⟨fun k ↦ spoke (Nat.unpair k).1 '' Z (Nat.unpair k).2,
    eq_univ_of_forall fun x ↦ ?_, fun k ↦ ?_⟩
  · obtain ⟨n, t, rfl⟩ := cover x
    obtain ⟨m, hm⟩ := mem_iUnion.mp (hz.symm.subset (mem_univ t))
    refine mem_iUnion.mpr ⟨Nat.pair n m, ?_⟩
    rw [Nat.unpair_pair]
    exact mem_image_of_mem _ hm
  · exact (Homeomorph.zeroDimensionalSpace_iff
      ((closed_spoke _).isEmbedding.homeomorphImage _)).mp (h₀ _)

/-- Use a sequence of order-one refinements on each closed spoke. -/
theorem subparacompact : SubparacompactSpace CountableStar :=
  Pilot.subparacompact_of_closed_cover (M := fun _ ↦ I) spoke closed_spoke cover
    (fun _ ↦ PilotBridge.interval_subpara)

private theorem open_spoke (n : ℕ) :
    IsOpenEmbedding (spoke n ∘ (Subtype.val : ({0}ᶜ : Set I) → I)) where
  toIsEmbedding := (closed_spoke n).isEmbedding.comp IsEmbedding.subtypeVal
  isOpen_range := by
    have he : range (spoke n ∘ (Subtype.val : ({0}ᶜ : Set I) → I)) =
        {x : CountableStar | ∃ t, x = pt n t} := by
      ext x
      constructor
      · rintro ⟨⟨t, ht⟩, rfl⟩
        have hpos : 0 < t.val := lt_of_le_of_ne t.property.1
          (fun he ↦ ht (Subtype.ext he.symm))
        exact ⟨_, spoke_of_pos n hpos⟩
      · rintro ⟨t, rfl⟩
        let u : I := ⟨t.val, t.property.1.le, t.property.2⟩
        have hu : u ≠ 0 := fun he ↦ t.property.1.ne' (congrArg Subtype.val he)
        exact ⟨⟨u, hu⟩, spoke_of_pos n t.property.1⟩
    rw [he]
    exact isOpen_openSpoke n

/-- Every nonempty open set meets a Baire open spoke. -/
theorem baireSpace : BaireSpace CountableStar := by
  refine ⟨fun U ho hd ↦ dense_iff_inter_open.mpr fun V hv hn ↦ ?_⟩
  obtain ⟨x, hx⟩ := hn
  obtain ⟨n, t, rfl⟩ := cover x
  obtain ⟨u, hu, hne⟩ := (dense_compl_singleton (0 : I)).inter_open_nonempty _
    (hv.preimage (continuous_spoke n)) ⟨t, hx⟩
  let f := spoke n ∘ (Subtype.val : ({0}ᶜ : Set I) → I)
  have hf : IsOpenEmbedding f := open_spoke n
  have : BaireSpace ({0}ᶜ : Set I) := isClosed_singleton.isOpen_compl.baireSpace
  have h := dense_iInter_of_isOpen_nat (f := fun k ↦ f ⁻¹' U k)
    (fun k ↦ (ho k).preimage hf.continuous) (fun k ↦ (hd k).preimage hf.isOpenMap)
  obtain ⟨y, hy, hy'⟩ := h.inter_open_nonempty _ (hv.preimage hf.continuous) ⟨⟨u, hne⟩, hu⟩
  exact ⟨f y, hy, mem_iInter.mpr fun k ↦ mem_iInter.mp hy' k⟩

/-- Each proposed diagonal misses an entire neighbourhood of the vertex. -/
theorem not_alphaFour : ¬ Alpha.Space .four CountableStar := by
  let t (k : ℕ) : I := ⟨((k : ℝ) + 1)⁻¹, by positivity, inv_le_one_of_one_le₀ (by simp)⟩
  have hp (k : ℕ) : 0 < (t k).val := by simp only [t]; positivity
  refine Alpha.not_four_of_fan center (fun n k ↦ spoke n (t k)) ?_ ?_ ?_
  · intro i j m n he
    rw [spoke_of_pos _ (hp m), spoke_of_pos _ (hp n)] at he
    refine ⟨(pt.inj he).1, ?_⟩
    simpa [t] using congrArg Subtype.val (pt.inj he).2
  · intro n
    have ht : Tendsto t atTop (𝓝 0) := tendsto_subtype_rng.mpr
      ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).congr'
        (Eventually.of_forall fun _ ↦ one_div _))
    have h := ((continuous_spoke n).tendsto _).comp ht
    rwa [spoke_zero] at h
  · intro d
    refine ⟨starNbhd (fun i ↦ (t (d i)).val),
      (isOpen_starNbhd (fun i ↦ hp (d i))).mem_nhds (show True from trivial), fun n ↦ ?_⟩
    rw [spoke_of_pos _ (hp (d n))]
    exact lt_irrefl (t (d n)).val

/-- Failure of the canonical α₁ property. -/
theorem not_alphaOne : ¬ Alpha.Space .one CountableStar :=
  fun h ↦ not_alphaFour (Alpha.three_four (Alpha.two_three (Alpha.one_two h)))

/-- Failure of α₁ in the expanded pilot definition. -/
theorem not_alpha : ¬ Pilot.AlphaOne CountableStar :=
  fun h ↦ not_alphaOne ⟨fun x s hs _ ↦ h x s hs⟩

end TopologyByExample.PilotStar
