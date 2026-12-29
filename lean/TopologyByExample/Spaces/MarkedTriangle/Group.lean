/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Subgroup

/-!
# The fibre product using the marked sheet

The new group embeds in the original triangle fibre product. In
turn it contains the product of the two kernels of the label maps,
which will provide the cover for computing Lefschetz numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function Subgroup

namespace TopologyByExample.TriangleGroups.Marked

open Signature

/-- The fibre product with the first coordinate fixing the marked sheet. -/
abbrev Gamma := fibre markedLabels secondLabels

/-- First projection. -/
abbrev fst : Gamma →* H := fibre.left markedLabels secondLabels

/-- Second projection. -/
abbrev snd : Gamma →* second.D := fibre.right markedLabels secondLabels

/-- First projection followed by inclusion into the first triangle group. -/
abbrev firstProj : Gamma →* first.D := H.subtype.comp fst

theorem match_labels (z : Gamma) : labels (firstProj z) = secondLabels (snd z) :=
  fibre.agree z

theorem labels_equal : markedLabels.range = secondLabels.range :=
  range_marked.trans Letters.range_second.symm

theorem fst_onto : Surjective fst := fibre.left_surj labels_equal.le

theorem snd_onto : Surjective snd := fibre.right_surj labels_equal.ge

/-- Inclusion in the original triangle fibre product. -/
def into : Gamma →* Letters.Gamma where
  toFun z := ⟨(firstProj z, snd z), match_labels z⟩
  map_one' := fibre.ext rfl rfl
  map_mul' _ _ := fibre.ext rfl rfl

theorem into_injective : Injective into :=
  fun _ _ h ↦ fibre.ext (Subtype.ext (congrArg (fun z : Letters.Gamma ↦ z.val.1) h))
    (congrArg (fun z : Letters.Gamma ↦ z.val.2) h)

/-- The kernel of the restricted label map, viewed in the whole triangle group. -/
def K : Subgroup first.D := H ⊓ labels.ker

/-- The kernel of the second label map. -/
abbrev J : Subgroup second.D := secondLabels.ker

instance : K.FiniteIndex := by unfold K; infer_instance

/-- Inclusion of the direct product of kernels. -/
def product : K × J →* Gamma where
  toFun z := ⟨(⟨z.1.val, z.1.property.1⟩, z.2.val), by
    exact (MonoidHom.mem_ker.mp z.1.property.2).trans (MonoidHom.mem_ker.mp z.2.property).symm⟩
  map_one' := fibre.ext rfl rfl
  map_mul' _ _ := fibre.ext rfl rfl

theorem product_injective : Injective product :=
  fun _ _ h ↦ Prod.ext (Subtype.ext (congrArg firstProj h)) (Subtype.ext (congrArg snd h))

theorem product_fst (z : K × J) : firstProj (product z) = z.1.val := rfl

theorem product_snd (z : K × J) : snd (product z) = z.2.val := rfl

end TopologyByExample.TriangleGroups.Marked
