/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.Resolved.PerfectPiBase
import TopologyByExample.Theorems.ExtensionTransfers
import TopologyByExample.Theorems.PairVectors
import TopologyByExample.Theorems.PiCharacterTransfers
import TopologyByExample.Theorems.TriageBatch7Theorems

/-!
# TBE-OP-1500. Cross-complementary subsets and metrizability

A. V. Arhangel'skii, *Perfect mappings in topological groups,
cross-complementary subsets and quotients*, Comment. Math. Univ.
Carolin. **44** (2003), 701–709, Corollaries 5 and 12 and the question
following Corollary 12, uses the perfect multiplication map from the
product of a compact subspace and a closed subspace. His Corollary 12
assumes both factors first countable. We allow the compact factor to
have countable tightness.

On every closed subspace of the product, projection onto the second
factor is closed and has compact fibres of countable tightness.
Šapirovskiĭ's inequality gives countable π-character on these fibres.
The transfer lemmas in `PerfectPiBase` now give countable π-character
on the group, hence metrizability.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CrossComplement

open ArhangelskiiTkachenkoGroups1

/-- A perfect image of the product of a countably tight compactum with
a T₃ first-countable space has countable π-character. -/
public theorem pi_image {K M Y : Type} [TopologicalSpace K] [TopologicalSpace M]
    [TopologicalSpace Y] [T2Space K] [CompactSpace K] [CountablyTightSpace K]
    [T3Space M] [FirstCountableTopology M] [T1Space Y]
    {f : K × M → Y} (hf : IsProperMap f) (hs : Function.Surjective f) :
    CountablePiCharacter Y := by
  apply PerfectPiBase.of_proper hf hs
  intro S hS
  let r : S → M := fun z ↦ z.val.2
  have hr : IsProperMap r := isProperMap_snd_of_compactSpace.restrict hS
  apply PerfectPiBase.of_fibres r hr.continuous hr.isClosedMap
  intro y
  let T := r ⁻¹' {y}
  have : CompactSpace T := isCompact_iff_compactSpace.mp
    (hr.isCompact_preimage isCompact_singleton)
  let p : T → K := fun z ↦ z.val.val.1
  have hp : Continuous p := continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal)
  have hi : Function.Injective p := by
    intro z w e
    exact Subtype.ext (Subtype.ext (Prod.ext e ((show r z.val = y from z.property).trans
      (show r w.val = y from w.property).symm)))
  have : CountablyTightSpace T := PointExtension.tightness (hp.isClosedEmbedding hi).isEmbedding
  exact CountablePiCharacter.of_compact

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- Arhangel'skii's perfect multiplication map, factored as a closed
embedding, a homeomorphism and projection along a compact factor. -/
public theorem proper_mul {F M : Set G} (hf : IsCompact F) (hm : IsClosed M) :
    IsProperMap (fun z : F × M ↦ z.1.val * z.2.val) := by
  have : CompactSpace F := isCompact_iff_compactSpace.mp hf
  let e : F × G ≃ₜ F × G :=
    { toFun := fun z ↦ (z.1, z.1.val * z.2)
      invFun := fun z ↦ (z.1, z.1.val⁻¹ * z.2)
      left_inv := fun z ↦ by simp
      right_inv := fun z ↦ by simp
      continuous_toFun := continuous_fst.prodMk
        ((continuous_subtypeVal.comp continuous_fst).mul continuous_snd)
      continuous_invFun := continuous_fst.prodMk
        ((continuous_subtypeVal.comp continuous_fst).inv.mul continuous_snd) }
  have h : IsProperMap (Prod.map (id : F → F) (Subtype.val : M → G)) :=
    isProperMap_id.prodMap hm.isProperMap_subtypeVal
  exact isProperMap_snd_of_compactSpace.comp (e.isProperMap.comp h)

/-- Arhangel'skii and Tkachenko, Open Problem 4.6.1. -/
public theorem op1500 :
    At461GroupProductCountablyTightCompactAndFirstCountableClosedMetrizable := by
  intro H _ _ F M hg ht hf hct hm hfc hprod
  have : CompactSpace F := isCompact_iff_compactSpace.mp hf
  have : CountablePiCharacter H := by
    apply pi_image (proper_mul hf hm)
    intro g
    obtain ⟨a, ha, b, hb, he⟩ := hprod g
    exact ⟨(⟨a, ha⟩, ⟨b, hb⟩), he⟩
  have : AdmitsTopologicalGroupStructure H := ⟨inferInstance, hg⟩
  have : FirstCountableTopology H := firstCountable_of_group_piCharacter
  exact firstCountable_t0_admitsGroup_metrizable

end TopologyByExample.OpenProblems.Resolved.CrossComplement
