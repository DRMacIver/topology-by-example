/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Ready
public import TopologyByExample.Slices.Dispersion.Prism
import TopologyByExample.Theorems.TinyBundle050

/-!
# Marked square, finite-support space and corner cubes

The vertex of the finite-support space stays fixed throughout its
contraction. In either single-exception corner cube the opposite corner
has an ordinary neighbourhood contracting onto it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.Pilot

open WedgeAt CWComplexes

variable {X : Type} [TopologicalSpace X] {b l m c A : Prop}

/-- Mark any Gδ point with a pointed neighbourhood in a piece without cuts. -/
theorem Piece.ready [T1Space X] (u : Piece X b l m c A False) {x : X}
    (hs : IsGδ ({x} : Set X)) (hx : Pointed x) :
    Ready True b True True True l m True c True True True A True := by
  obtain ⟨ha, hb, hz, hp, hd, hl, hm, hs', hc, hsc, hh, hw, hA, hf, hn⟩ := u
  exact ⟨X, inferInstance, x,
    ⟨⟨inferInstance, ⟨x, isClosed_singleton⟩, iff_true_intro ha, hb, iff_true_intro hz,
      iff_true_intro hp, iff_true_intro acyclic_finitelyGeneratedHomology, iff_false_intro hd,
      hm, iff_true_intro hs', hc, iff_true_intro simplyConnected_torsionFreeFundamentalGroup,
      iff_true_intro acyclic_trivialFirstHomology, iff_true_intro hw, iff_true_intro hf⟩,
      inferInstance, hs, fun p _ ↦ puncture hn.mp p, hl, hA⟩, hx⟩

/-- A marked square supplies the neutral choice. -/
theorem readySquare :
    Ready True True True True True True True True True True True True True True := by
  apply squarePiece.ready (IsGδ.singleton ((0 : I), (0 : I)))
  apply PilotDirect.good_of_contraction
  exact {
    toFun := fun p ↦ (min p.1 p.2.1, min p.1 p.2.2)
    continuous_toFun := (continuous_fst.min (continuous_fst.comp continuous_snd)).prodMk
      (continuous_fst.min (continuous_snd.comp continuous_snd))
    map_zero_left := fun x ↦ Prod.ext (min_eq_left unitInterval.nonneg')
      (min_eq_left unitInterval.nonneg')
    map_one_left := fun x ↦ Prod.ext (min_eq_right unitInterval.le_one')
      (min_eq_right unitInterval.le_one')
    prop' := by
      rintro t x (rfl : x = (0, 0))
      exact Prod.ext (min_eq_right unitInterval.nonneg') (min_eq_right unitInterval.nonneg') }

open PilotTail PilotTail.Space in
/-- The strongly contractible finite-support space loses Baireness. -/
theorem readyTail :
    Ready True False True True True True True True True True True True True True := by
  apply tailPiece.ready (IsGδ.singleton vertex)
  apply PilotDirect.good_of_contraction
  exact {
    toFun := fun p ↦ escape 0 (unitInterval.symm p.1) p.2
    continuous_toFun := (continuous_escape 0).comp
      ((unitInterval.continuous_symm.comp continuous_fst).prodMk continuous_snd)
    map_zero_left := fun x ↦ by simpa using escape_one 0 x
    map_one_left := fun x ↦ by simpa using escape_zero 0 x
    prop' := by rintro t x (rfl : x = vertex); rfl }

end TopologyByExample.Pilot

namespace TopologyByExample.PilotCorner

open WedgeAt

variable {r : Rule}

private def patch (r : Rule) : Set (Space r) := {p | 0 < down p 0}

private theorem open_patch (hr : r ≠ .double) {U : Set Cube} (hu : IsOpen U) :
    IsOpen (patch r ∩ down ⁻¹' U) := by
  refine isOpen_iff.mpr ⟨(isOpen_lt continuous_const (continuous_apply 0)).inter hu, ?_⟩
  intro p hp h
  rcases hp with rfl | h'
  · exact (lt_irrefl (0 : I) h.1).elim
  exact (hr h'.1).elim

private def chart (r : Rule) (p : patch r) : Cube := down p.val

private theorem continuous_chart (hr : r ≠ .double) : Continuous (chart r) := by
  rw [continuous_def]
  intro U hu
  have he : chart r ⁻¹' U = Subtype.val ⁻¹' (patch r ∩ down ⁻¹' U) :=
    Set.ext fun p ↦ ⟨fun h ↦ ⟨p.property, h⟩, fun h ↦ h.2⟩
  rw [he]
  exact (open_patch hr hu).preimage continuous_subtypeVal

private theorem one_mem_patch (r : Rule) : up r 1 ∈ patch r :=
  (show (0 : I) < 1 from zero_lt_one)

private theorem patch_open (hr : r ≠ .double) : IsOpen (patch r) := by
  simpa only [preimage_univ, inter_univ] using open_patch hr isOpen_univ

/-- The opposite corner is a Gδ point in both single-exception cubes. -/
theorem isGδ_one (hr : r ≠ .double) : IsGδ ({up r 1} : Set (Space r)) := by
  have he : Subtype.val '' (chart r ⁻¹' {1}) = {up r 1} := by
    ext p
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact WithTopology.ofTopology_injective (topology r) hz
    rintro rfl
    exact ⟨⟨_, one_mem_patch r⟩, rfl, rfl⟩
  rw [← he]
  exact ClopenPatterns.isGδ_image_of_isOpenEmbedding
    (patch_open hr).isOpenEmbedding_subtypeVal ((IsGδ.singleton _).preimage (continuous_chart hr))

/-- Raising every coordinate to a common level contracts the patch to the
opposite corner, which remains stationary throughout. -/
theorem pointed_one (hr : r ≠ .double) : Pilot.Pointed (up r 1) := by
  let f (p : I × patch r) (i : Fin 3) := max (unitInterval.symm p.1) (chart r p.2 i)
  have hf : Continuous f := continuous_pi fun i ↦
    (unitInterval.continuous_symm.comp continuous_fst).max
      ((continuous_apply i).comp ((continuous_chart hr).comp continuous_snd))
  have hm (p : I × patch r) : up r (f p) ∈ patch r :=
    lt_of_lt_of_le (show 0 < chart r p.2 0 from p.2.property) (le_max_right _ _)
  refine ⟨_, patch_open hr, one_mem_patch r, ⟨⟨⟨fun p ↦ ⟨_, hm p⟩,
    (continuous_up.comp hf).subtype_mk _⟩, ?_, ?_, ?_⟩⟩⟩
  · intro p
    exact Subtype.ext (congrArg (up r) (show f (0, p) = 1 by
      funext i; simp only [f, unitInterval.symm_zero]; exact max_eq_left unitInterval.le_one'))
  · intro p
    exact Subtype.ext (congrArg (up r) (show f (1, p) = chart r p by
      funext i; simp only [f, unitInterval.symm_one]; exact max_eq_right unitInterval.nonneg'))
  intro t
  exact Subtype.ext (congrArg (up r) (show f (t, ⟨_, one_mem_patch r⟩) = 1 by
    funext i; exact max_eq_right unitInterval.le_one'))

end TopologyByExample.PilotCorner

namespace TopologyByExample.Pilot

open PilotCorner

/-- A single-exception corner cube loses semilocal contractibility, and
the restricted rule also loses global arc connectedness. -/
theorem readyCorner {r : Rule} (hr : r ≠ .double) :
    Ready True True True True True True False True True True True True (r ≠ .restricted) True := by
  have h := (cornerPiece r).ready (isGδ_one hr) (pointed_one hr)
  rw [propext (iff_true_intro hr)] at h
  exact h

end TopologyByExample.Pilot
