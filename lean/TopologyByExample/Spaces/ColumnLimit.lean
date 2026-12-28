/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnRefinementExamples
public import TopologyByExample.Theorems.Pracompactness
public import TopologyByExample.Theorems.PiBases
public import Mathlib.Topology.Compactification.OnePoint.Basic
import TopologyByExample.Cardinals.StandardCompact
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Cantor levels with the column refinement at the limit

Keep traces of product neighbourhoods on a fixed countable dense set on
the finite levels of a convergent sequence of Cantor sets. Elsewhere on
the finite levels allow countable deletions. The limit level receives
the column refinement. The resulting space is countably pracompact but
fails countable π-character, countable tightness and countable metacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace OnePoint

namespace TopologyByExample.ColumnLimit

open ColumnRefinement ColumnRefinementExamples

/-- The points of the Cantor levels. -/
structure Space where
  /-- Coordinates in the compact product. -/
  val : C × OnePoint ℕ

open Space

/-- The copy of the column refinement at infinity. -/
def topLevel (x : CantorColumn) : Space := mk (x, ∞)

/-- The finite levels. -/
def finiteLevels : Set Space := {x | x.val.2 ≠ ∞}

/-- A countable dense set of coordinates protected from deletion. -/
def marked : Set C := range (denseSeq C)

/-- Neighbourhoods contain all finite levels in a product open set,
except for at most countably many unmarked coordinates. -/
def traces (W : Set Space) (x : Space) : Prop :=
  ∃ U : Set (C × OnePoint ℕ), IsOpen U ∧ x.val ∈ U ∧ ∃ E : Set C,
    E.Countable ∧ Disjoint E marked ∧
    ∀ y : Space, y.val ∈ U → y ∈ finiteLevels → y.val.1 ∉ E → y ∈ W

instance : TopologicalSpace Space where
  IsOpen W := IsOpen (topLevel ⁻¹' W) ∧ ∀ x ∈ W, traces W x
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨univ, isOpen_univ, trivial, ∅, countable_empty,
    disjoint_bot_left, fun _ _ _ _ ↦ trivial⟩⟩
  isOpen_inter _ _ hw hv := by
    refine ⟨hw.1.inter hv.1, fun x hx ↦ ?_⟩
    obtain ⟨U, hu, hm, A, ha, hda, hs⟩ := hw.2 x hx.1
    obtain ⟨V, hv, hn, B, hb, hdb, ht⟩ := hv.2 x hx.2
    exact ⟨U ∩ V, hu.inter hv, ⟨hm, hn⟩, A ∪ B, ha.union hb, disjoint_union_left.mpr ⟨hda, hdb⟩,
      fun y hy hf he ↦ ⟨hs y hy.1 hf (fun h ↦ he (.inl h)),
        ht y hy.2 hf (fun h ↦ he (.inr h))⟩⟩
  isOpen_sUnion S h := by
    refine ⟨?_, fun x hx ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun W hw ↦ (h W hw).1
    obtain ⟨W, hw, hm⟩ := mem_sUnion.mp hx
    obtain ⟨U, hu, hn, E, hc, hd, hs⟩ := (h W hw).2 x hm
    exact ⟨U, hu, hn, E, hc, hd, fun y hy hf he ↦ mem_sUnion_of_mem (hs y hy hf he) hw⟩

instance : Nontrivial Space :=
  ⟨mk (default, ∞), mk (default, ↑(0 : ℕ)), fun h ↦ infty_ne_coe 0 (congrArg (fun x ↦ x.val.2) h)⟩

private theorem continuous_val : Continuous val := by
  let f : CantorColumn → C := fun x ↦ x
  have hf : Continuous f := @continuous_id_of_le C cantorFrame.topology
    (inferInstanceAs (TopologicalSpace (ℕ → Bool))) cantorFrame.finer
  have hc : Continuous (val ∘ topLevel) := hf.prodMk continuous_const
  exact continuous_def.mpr fun U hu ↦ ⟨hu.preimage hc,
    fun _ hx ↦ ⟨U, hu, hx, ∅, countable_empty, disjoint_bot_left, fun _ h _ _ ↦ h⟩⟩

/-- The product topology supplies a coarser metrizable topology. -/
theorem submetrizable : SubmetrizableSpace Space := by
  have : SecondCountableTopology (OnePoint ℕ) := by
    rw [← Cardinals.weight_eq_aleph0_iff, Cardinals.Standard.weight_onePoint,
      Cardinals.weight_eq_aleph0_iff]
    infer_instance
  refine ⟨_, continuous_iff_le_induced.mp continuous_val, ?_⟩
  let : TopologicalSpace Space := induced val inferInstance
  exact (IsEmbedding.induced (show Injective val from
    fun ⟨_⟩ ⟨_⟩ h ↦ congrArg mk h)).metrizableSpace

/-- Every sequence on finite levels retains its product cluster points. -/
theorem countablyPracompact : CountablyPracompactSpace Space := by
  let D := {x : Space | x ∈ finiteLevels ∧ x.val.1 ∈ marked}
  have hD : Dense (marked ×ˢ range ((↑) : ℕ → OnePoint ℕ)) :=
    (show Dense marked from denseRange_denseSeq C).prod denseRange_coe
  refine ⟨D, fun x ↦ mem_closure_iff.mpr fun W hw hx ↦ ?_, fun u hu ↦ ?_⟩
  · obtain ⟨U, ho, hm, E, _, hd, hs⟩ := hw.2 x hx
    obtain ⟨⟨c, t⟩, ht, hc, n, hn⟩ := hD.inter_open_nonempty _ ho ⟨_, hm⟩
    change (n : OnePoint ℕ) = t at hn
    subst t
    exact ⟨mk (c, ↑n), hs _ ht (coe_ne_infty _) (fun h ↦ disjoint_left.mp hd h hc),
      coe_ne_infty _, hc⟩
  obtain ⟨x, hx⟩ := exists_clusterPt_of_compactSpace (map (val ∘ u) atTop)
  have hc : MapClusterPt x atTop (val ∘ u) := hx
  refine ⟨mk x, mapClusterPt_iff_frequently.mpr fun W hw ↦ ?_⟩
  obtain ⟨V, hv, ho, hm⟩ := mem_nhds_iff.mp hw
  obtain ⟨U, hU, hxU, E, _, hd, hs⟩ := ho.2 _ hm
  exact (mapClusterPt_iff_frequently.mp hc _ (hU.mem_nhds hxU)).mono fun n hn ↦
    hv (hs _ hn (hu n).1 (fun h ↦ disjoint_left.mp hd h (hu n).2))

/-- The column refinement embeds as the closed limit level. -/
theorem closedEmbedding : IsClosedEmbedding topLevel := by
  have hi : Injective topLevel := fun _ _ h ↦ congrArg (fun z ↦ z.val.1) h
  refine .of_continuous_injective_isClosedMap (continuous_def.mpr (fun U hu ↦ hu.1)) hi
    fun A ha ↦ isOpen_compl_iff.mp ⟨?_, fun _ _ ↦ ⟨univ, isOpen_univ, trivial, ∅,
      countable_empty, disjoint_bot_left, ?_⟩⟩
  · rw [preimage_compl, preimage_image_eq _ hi]
    exact ha.isOpen_compl
  rintro _ _ h _ ⟨x, _, rfl⟩
  exact h rfl

/-- Countable tightness would pass to the column refinement. -/
theorem not_countablyTight : ¬ CountablyTightSpace Space :=
  fun _ ↦ not_countablyTight_cantorColumn
    (CompactHausdorff.countablyTight_of_isEmbedding closedEmbedding.isEmbedding)

/-- Countable metacompactness would pass to the column refinement. -/
theorem not_countablyMetacompact : ¬ CountablyMetacompactSpace Space :=
  fun _ ↦ not_countablyMetacompact_cantorColumn closedEmbedding.countablyMetacompactSpace

/-- The weight already exceeds the continuum on the closed last level. -/
theorem not_weightAtMostContinuum : ¬ WeightAtMostContinuum Space :=
  fun h ↦ not_weightAtMostContinuum_cantorColumn (Cardinals.weight_le_continuum_iff.mp
    ((Cardinals.Standard.weight_le_of_embedding closedEmbedding.isEmbedding).trans
      (Cardinals.weight_le_continuum_iff.mpr h)))

private theorem unmarked {W : Set Space} (ho : IsOpen W) (hn : W.Nonempty) :
    ∃ y ∈ W, y ∈ finiteLevels ∧ y.val.1 ∉ marked := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨U, hu, hm, E, hc, _, hs⟩ := ho.2 x hx
  have hd : Dense (E ∪ marked)ᶜ := by
    refine (dense_biInter_of_isOpen (f := fun s : C ↦ {s}ᶜ) (fun _ _ ↦ isOpen_compl_singleton)
      (hc.union (countable_range (denseSeq C))) (fun s _ ↦ dense_compl_singleton s)).mono ?_
    exact fun s h he ↦ mem_iInter₂.mp h s he rfl
  obtain ⟨⟨c, t⟩, ht, he, n, hn⟩ :=
    (hd.prod (denseRange_coe (X := ℕ))).inter_open_nonempty _ hu ⟨_, hm⟩
  change (n : OnePoint ℕ) = t at hn
  subst t
  exact ⟨mk (c, ↑n), hs _ ht (coe_ne_infty _) (fun h ↦ he (.inl h)),
    coe_ne_infty _, fun h ↦ he (.inr h)⟩

/-- Deleting one unmarked coordinate per proposed member defeats any countable local
π-base at a limit point. -/
theorem not_countablePiCharacter : ¬ CountablePiCharacter Space := by
  intro h
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := h.out (mk (default, ∞))
  choose y hy hf he using fun b : B ↦ unmarked (ho _ b.property).1 (ho _ b.property).2
  let E := range fun b ↦ (y b).val.1
  have : Countable B := hc.to_subtype
  have hd : Disjoint E marked := disjoint_left.mpr <| by
    rintro _ ⟨b, rfl⟩ hm
    exact he b hm
  let W := {x : Space | x ∈ finiteLevels → x.val.1 ∉ E}
  have hw : IsOpen W := by
    refine ⟨?_, fun _ _ ↦ ⟨univ, isOpen_univ, trivial, E, countable_range _, hd,
      fun _ _ _ hn _ ↦ hn⟩⟩
    rw [eq_univ_of_forall (s := topLevel ⁻¹' W) (fun _ h ↦ (h rfl).elim)]
    exact isOpen_univ
  obtain ⟨b, hb, hs⟩ := hr W hw (fun h ↦ (h rfl).elim)
  exact hs (hy ⟨b, hb⟩) (hf _) (mem_range_self _)

end TopologyByExample.ColumnLimit
