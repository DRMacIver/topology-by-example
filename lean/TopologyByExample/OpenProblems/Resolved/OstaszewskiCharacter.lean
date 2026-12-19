/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Spaces.CompactHausdorffOstaszewski
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer008

/-!
# Character at infinity in the Ostaszewski compactification

Under diamond the one-point compactification of Ostaszewski's space is compact,
hereditarily normal and hereditarily separable. Its only point of uncountable
character is the point at infinity. We compute its character as the continuum.
This gives the negative consistency direction of Nyikos's Problem 11
(TBE-OP-0788), leaving the positive consistency question open.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

namespace TopologyByExample.OpenProblems.Resolved.OstaszewskiCharacter

open Set Cardinal TopologicalSpace Topology _root_.OnePoint Ostaszewski OrdinalCombinatorics
open Solutions.TbeOp4634

private theorem character_le {X : Type} [TopologicalSpace X] [Nonempty X]
    (h : WeightAtMostContinuum X) : topCharacter X ≤ 𝔠 := by
  obtain ⟨B, hb, hc⟩ := h.out
  refine ciSup_le fun x => ?_
  let C := {U ∈ B | x ∈ U}
  have hsmall : #C ≤ 𝔠 := (mk_le_mk_of_subset (sep_subset _ _)).trans hc
  refine le_trans (b := #C) ?_ hsmall
  apply csInf_le'
  refine ⟨C, fun U hu => ⟨hb.isOpen hu.1, hu.2⟩, ?_, rfl⟩
  intro U hu hx
  obtain ⟨V, hv, hxv, hsub⟩ := hb.exists_subset_of_mem_open hx hu
  exact ⟨V, ⟨hv, hxv⟩, hsub⟩

/-- The character is continuum at the added point and at most countable elsewhere. -/
public theorem character_at_infty (h : Diamond) :
    topCharacterAt (OstaszewskiCompact h) ∞ = 𝔠 ∧
      ∀ x : OstaszewskiSpace h, topCharacterAt (OstaszewskiCompact h) ↑x ≤ ℵ₀ := by
  have hc (x : OstaszewskiSpace h) : (𝓝 (x : OstaszewskiCompact h)).IsCountablyGenerated := by
    rw [nhds_coe_eq]
    infer_instance
  refine ⟨le_antisymm ?_ ?_, fun x => topCharacterAt_le_aleph0_iff.mpr (hc x)⟩
  · exact (le_ciSup Cardinal.bddAbove_of_small (∞ : OstaszewskiCompact h)).trans
      (character_le (weightAtMostContinuum_ostaszewskiCompact h))
  · rw [Diamond.continuum_hypothesis h]
    by_contra! hlt
    apply not_firstCountableTopology_ostaszewskiCompact h
    refine ⟨fun x => ?_⟩
    induction x using _root_.OnePoint.rec with
    | infty => exact topCharacterAt_le_aleph0_iff.mp (lt_aleph_one_iff.mp hlt)
    | coe x => exact hc x

/-- The character of the whole compactification is exactly the continuum. -/
public theorem character_eq (h : Diamond) : topCharacter (OstaszewskiCompact h) = 𝔠 :=
  le_antisymm (character_le (weightAtMostContinuum_ostaszewskiCompact h))
    ((character_at_infty h).1.ge.trans (le_ciSup Cardinal.bddAbove_of_small _))

/-- Negative consistency direction of TBE-OP-0788 under Jensen's diamond. -/
public theorem not_small_character (h : Diamond) :
    ¬ PearlTopologyProceedings1.PearlNewClassicNyikosSepCompactT5CharLtC := by
  have := t2Space_ostaszewskiCompact h
  have := completelyNormalSpace_ostaszewskiCompact h
  exact fun he => (character_eq h).not_lt (he (OstaszewskiCompact h)
    (compactSpace_ostaszewskiCompact h) T5Space.mk (separableSpace_ostaszewskiCompact h))

end TopologyByExample.OpenProblems.Resolved.OstaszewskiCharacter
