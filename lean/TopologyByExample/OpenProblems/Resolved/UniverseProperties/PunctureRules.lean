/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.PrefixRules
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.OpenProblems.CoveringBridges
import TopologyByExample.OpenProblems.Resolved.CorsonPiBase
import all TopologyByExample.OpenProblems.Resolved.CoherentNormality.UnpredictableHp
import TopologyByExample.Theorems.CompactCharacterCoherence
import TopologyByExample.Theorems.Subspaces.Compacta
import TopologyByExample.Theorems.UniverseProperties.Punctures.Decomposition

/-!
# First-countable separation and completely normal Corson compacta

For a completely normal Corson compactum, separation of small closed
discrete sets in open subspaces suffices by the Gruenhage–Koszmider
theorem and hereditary meta-Lindelöfness. Retractions reduce the
separation question to at most `ℵ₁` coordinates. When the bounding
number equals `ℵ₁`, apply the decomposition of punctured neighborhoods
and the scale argument. A larger bounding number is covered by the
finite prefix argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseRules

open Set Filter Cardinal Topology

open UniverseProperty CardinalCharacteristics CoherentNormality.Punctures

private theorem hasPoints_of_coordinates {X Γ : Type} [TopologicalSpace X] [T2Space X]
    {e : X → Γ → ℝ} (he : IsEmbedding e) (hs : ∀ x, {i | e x i ≠ 0}.Countable) :
    HasPoints X := by
  intro Z hz P hp hg hn
  have : CompactSpace Z := isCompact_iff_compactSpace.mp hz
  have hc : CorsonCompactSpace Z :=
    ⟨⟨inferInstance, inferInstance, Γ, e ∘ Subtype.val, he.comp .subtypeVal, fun z ↦ hs z.val⟩⟩
  obtain ⟨K⟩ := OpenProblems.Resolved.Retractions.nonempty_corsonCoordinates hc
  obtain ⟨x, hx, hx'⟩ := OpenProblems.Resolved.CorsonPiBase.exists_isGδ_singleton K hp hg hn
  exact ⟨x, hx, HasCountableTypeAt.firstCountableAt
    ⟨Set.univ, mem_univ _, isCompact_univ, by rw [nhdsSet_univ]; infer_instance⟩ hx'⟩

private theorem small_separation (hf : F) (hb : boundingNumber = ℵ₁)
    {X Γ : Type} [TopologicalSpace X] [T2Space X] [CompletelyNormalSpace X]
    [LocallyCompactSpace X] {e : X → Γ → ℝ} (he : IsEmbedding e)
    (hs : ∀ x, {i | e x i ≠ 0}.Countable) (hr : #Γ ≤ ℵ₁) (D : Set X)
    (hd : IsClosed D) (hi : DiscreteTopology D) (hc : #D ≤ ℵ₁) :
    ∃ O : D → Set X, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
      Pairwise (fun i j ↦ Disjoint (O i) (O j)) := by
  obtain ⟨V, hv⟩ := CoherentNormality.exists_family he hr
  have hv' (x : X) (U : Set X) (hu : U ∈ 𝓝 x) : ∃ a, V a ∈ 𝓝 x ∧ V a ⊆ U := by
    obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨K, hk, hxk, hkw⟩ := exists_compact_subset ho hx
    obtain ⟨a, ha, ha'⟩ := hv K W hk ho hkw
    exact ⟨a, mem_of_superset (mem_interior_iff_mem_nhds.mp hxk) ha, ha'.trans hw⟩
  have hcl (A : Set D) : IsClosed (Subtype.val '' A) :=
    isClosed_of_subset_discrete_closed (Subtype.coe_image_subset _ _) ⟨hi⟩ hd
  obtain ⟨O, ho, hdis⟩ := separated_of_splits hf hb he hs V hv' Subtype.val_injective hcl hc
    (fun d _ _ hk ↦ splits hf (hasPoints_of_coordinates he hs) he hs hr d.val hk)
  exact ⟨O, fun d ↦ (ho d).1, fun d ↦ (ho d).2, hdis⟩

/-- If every normal first countable `T₁` space is `ℵ₁`-collectionwise Hausdorff,
then every completely normal Corson compactum is hereditarily paracompact. -/
theorem F_imp_Hp (hf : F) : Hp := by
  rcases aleph_one_le_boundingNumber.eq_or_lt with hb | hb
  · intro X _ _ _ _ _
    have hsep := CompactHausdorff.corsonCompact_open_alephOneCWH_of_weightLeAlephOne (X := X)
      fun Y _ _ _ _ Γ e he hs hr V hv D hd hi hc ↦ by
        have : LocallyCompactSpace V := hv.locallyCompactSpace
        exact small_separation hf hb.symm (he.comp .subtypeVal) (fun x ↦ hs x.val)
          (by simpa using hr) D hd hi (by simpa using hc)
    rw [CompactHausdorff.hereditarilyParacompactSpace_iff_open_paracompact]
    intro U hu
    have : LocallyCompactSpace U := hu.locallyCompactSpace
    exact MaMetaLindelof.paracompactSpace_of_alephOneCWH U
      (OpenProblems.isMetaLindelof_iff_metaLindelofSpace.mpr
        (Subspaces.metaLindelof_of_corson IsEmbedding.subtypeVal))
      (fun D hd hi hc ↦ hsep U hu D hd hi (by simpa using hc))
  exact F_and_Hu_imp_Hp hf (Hu_iff.mpr hb)

assert_standard_axioms F_imp_Hp

end TopologyByExample.UniverseRules
