/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionMeagreCuts
public import TopologyByExample.Theorems.ProjectionTagTopology
public import TopologyByExample.Theorems.PiBases
import all TopologyByExample.Theorems.ProjectionMeagreWeak
import all TopologyByExample.Theorems.ProjectionMeagreStages
import all TopologyByExample.Spaces.RigidDendrite
import TopologyByExample.Theorems.Category

/-!
# Category and local π-bases for the weak trees

In the full tree the complement of the root is an open copy of the punctured
compact dendrite. It is dense, Baire and second countable. In the tree of
finite edges every stage is nowhere dense. From any countable family of
nonempty open sets we can select one point in each, escaping the stages, so
the selected set is closed. This defeats a countable local π-base even on
the open side of a sphere attachment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IndependentProjection.WeakTree

open RigidDendriteConstruction WedgeAt

/-- Tag either tree by attaching the sphere at the root. -/
abbrev W (b : Bool) (s : Tag.S) := WedgeAt Tag.S (Tree b) s (root b)

private abbrev D := ({rootPt}ᶜ : Set RigidDendrite)

private def away (x : D) : Tree true := by
  refine ⟨x.val, ?_⟩
  obtain ⟨n, hn⟩ := cutoff_small (coord_zero_pos_of_ne_root (x := x.val) x.property)
  exact ⟨n, Or.inr hn.le⟩

private theorem away_range : range away = ({root true}ᶜ : Set (Tree true)) := by
  ext x
  constructor
  · rintro ⟨y, rfl⟩ h
    exact y.property (congrArg Tree.val h)
  exact fun h ↦ ⟨⟨x.val, fun he ↦ h (Tree.ext he)⟩, rfl⟩

private theorem away_open : IsOpenEmbedding away := by
  have h : Continuous away := by
    apply continuous_iff_continuousAt.mpr
    intro x
    obtain ⟨n, hn⟩ := cutoff_small (coord_zero_pos_of_ne_root (x := x.val) x.property)
    let U := {y : D | cutoff n < coord y.val 0}
    have hu : IsOpen U :=
      isOpen_lt continuous_const ((continuous_coord 0).comp continuous_subtypeVal)
    have hc : ContinuousOn away U := by
      rw [continuousOn_iff_continuous_domRestrict]
      exact continuous_of_piece n (fun y ↦ Or.inr
        (show cutoff n ≤ coord y.val.val 0 from le_of_lt y.property))
        (continuous_subtypeVal.comp continuous_subtypeVal)
    exact (hc x hn).continuousAt (hu.mem_nhds hn)
  exact ⟨IsEmbedding.of_comp h continuous_val IsEmbedding.subtypeVal,
    by rw [away_range]; exact isOpen_compl_singleton⟩

private theorem baire_full : BaireSpace (Tree true) := by
  have := RigidDendrite.compactSpace
  have : LocallyCompactSpace D := isOpen_compl_singleton.locallyCompactSpace
  apply baireSpace_of_isInducing_of_denseRange away_open.isEmbedding.isInducing
  change Dense (range away)
  rw [away_range]
  exact dense_compl_singleton _

private theorem pi_full : CountablePiCharacter (Tree true) := by
  have := RigidDendrite.secondCountableTopology
  have : CountablePiWeight D := CountablePiWeight.of_second
  have : CountablePiWeight (Tree true) :=
    CountablePiWeight.extend away_open (root true) fun x ↦ by
      rw [away_range]
      exact em _
  exact CountablePiWeight.character

private theorem meagre : IsMeagre (univ : Set (Tree false)) := by
  rw [← cover false]
  refine isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre ?_
  rw [(compact_piece false n).isClosed.isNowhereDense_iff, eq_empty_iff_forall_notMem]
  intro x hx
  obtain ⟨y, hy, h⟩ := escape n isOpen_interior ⟨x, hx⟩
  exact h (show y ∈ piece false n from interior_subset hy)

private theorem not_baire (s : Tag.S) : ¬ BaireSpace (W false s) := by
  intro _
  have he : IsClosedEmbedding (inr : Tree false → W false s) :=
    isClosedEmbedding_inr isClosed_singleton
  have ho : IsOpen ((inr : Tree false → W false s) '' {root false}ᶜ) :=
    isOpen_image_inr_of_notMem isOpen_compl_singleton (by simp)
  obtain ⟨x, hx⟩ := exists_ne (root false)
  exact not_isMeagre_of_isOpen ho ⟨_, x, hx, rfl⟩
    (he.isEmbedding.isInducing.isMeagre_image (meagre.mono (subset_univ _)))

private theorem not_pi (s : Tag.S) : ¬ CountablePiCharacter (W false s) := by
  intro _
  obtain ⟨x, hx⟩ := exists_ne (root false)
  obtain ⟨m, hm⟩ := x.mem
  let f := (inr : Tree false → W false s)
  have hf : Continuous f := WedgeAt.continuous_inr
  obtain ⟨B, ⟨hB, hb⟩, hc⟩ := CountablePiCharacter.out (f x)
  have := hc.to_subtype
  obtain ⟨code, hcode⟩ := Countable.exists_injective_nat B
  have sel (V : B) : ∃ y, y ∉ piece false (max m (code V)) ∧
      ((f ⁻¹' V.val).Nonempty → f y ∈ V.val) := by
    by_cases h : (f ⁻¹' V.val).Nonempty
    · obtain ⟨y, hy, hy'⟩ := escape (max m (code V)) ((hB V.val V.property).1.preimage hf) h
      exact ⟨y, hy', fun _ ↦ hy⟩
    obtain ⟨y, -, hy⟩ := escape (max m (code V)) isOpen_univ ⟨x, trivial⟩
    exact ⟨y, hy, fun h' ↦ (h h').elim⟩
  choose y hy hy' using sel
  have hclosed : IsClosed (range y) := by
    apply tests
    intro n
    apply Set.Finite.isClosed
    refine ((((finite_Iio n).preimage hcode.injOn).image y).preimage
      Subtype.val_injective.injOn).subset ?_
    rintro ⟨z, hz⟩ ⟨V, hV⟩
    refine ⟨V, lt_of_not_ge (fun hn ↦ hy V (piece_mono false (hn.trans (le_max_right _ _)) ?_)),
      hV⟩
    exact (show y V = z from hV).symm ▸ hz
  have hx' : x ∉ range y := by
    rintro ⟨V, rfl⟩
    exact hy V (piece_mono false (le_max_left _ _) hm)
  have ho : IsOpen (f '' ((range y)ᶜ \ {root false})) :=
    isOpen_image_inr_of_notMem (hclosed.isOpen_compl.sdiff isClosed_singleton) (by simp)
  obtain ⟨V, hv, hsub⟩ := hb _ ho (mem_image_of_mem _ (show x ∈ (range y)ᶜ \ {root false}
    from ⟨hx', hx⟩))
  obtain ⟨w, hw⟩ := (hB V hv).2
  obtain ⟨z, -, rfl⟩ := hsub hw
  obtain ⟨p, hp, he⟩ := hsub (hy' ⟨V, hv⟩ ⟨z, hw⟩)
  exact hp.1 ⟨⟨V, hv⟩, (WedgeAt.inr_injective he).symm⟩

/-- The sphere attachment is Baire precisely in the full model. -/
theorem baire (b : Bool) (s : Tag.S) : BaireSpace (W b s) ↔ b = true := by
  cases b
  · exact iff_of_false (not_baire s) (by decide)
  have := baire_full
  exact iff_of_true Tag.baire rfl

/-- Countable π-character holds precisely in the full model. -/
theorem pi (b : Bool) (s : Tag.S) : CountablePiCharacter (W b s) ↔ b = true := by
  cases b
  · exact iff_of_false (not_pi s) (by decide)
  have := pi_full
  exact iff_of_true Tag.pi rfl

end TopologyByExample.IndependentProjection.WeakTree
