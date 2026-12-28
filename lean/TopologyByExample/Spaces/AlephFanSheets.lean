/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlephFans
public import TopologyByExample.Spaces.JoinedGolomb
public import TopologyByExample.Operators.KatetovExtension

/-!
# Labelling the Golomb sheets by fans of increasing cardinality

At an odd point, the least size of an open neighbourhood in the label
space gives the same invariant in the joined sheets whenever it is
infinite. The Katětov extension preserves each of the resulting sizes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample.AlephFans

open ArithProgSpace GolombSpace JoinedGolomb

/-- Joined Golomb sheets with one sheet per fan point. -/
abbrev Sheets := JoinedGolomb.Space Space

theorem sheets_closedPseudocharacter : CountableClosedPseudocharacter Sheets :=
  JoinedGolomb.closedPseudocharacter regularDiagonal.closedPoints

private theorem size_layer {Y : Type} [Nonempty Y] [TopologicalSpace Y]
    {x : Y} {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (h : NeighbourhoodSize x κ) :
    NeighbourhoodSize (layer one x) κ := by
  obtain ⟨U, ho, hx, hu⟩ := h.1
  refine ⟨⟨_, isOpen_strip ho, ?_, ?_⟩, ?_⟩
  · change x ∈ layer one ⁻¹' strip U
    rwa [preimage_layer (mem_prog_self _ _)]
  · let f : strip U → GolombSpace × U :=
      fun z ↦ (z.val.num, ⟨z.val.label, z.property.2⟩)
    have hi : Function.Injective f := fun _ _ e ↦
      Subtype.ext (JoinedGolomb.Space.ext (congrArg Prod.fst e)
        (congrArg (fun w : GolombSpace × U ↦ w.2.val) e))
    apply (mk_le_of_injective hi).trans
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' ((mk_le_aleph0 (α := GolombSpace)).trans hκ) hu).trans_eq
      (Cardinal.mul_eq_self hκ)
  intro V hv hm
  refine (h.2 _ (hv.preimage (continuous_layer one)) hm).trans ?_
  exact mk_le_of_injective (f := fun z : layer one ⁻¹' V ↦
    (⟨layer one z.val, z.property⟩ : V)) fun _ _ e ↦
      Subtype.ext (JoinedGolomb.closedEmbedding.injective (congrArg Subtype.val e))

theorem sheets_size (n : ℕ) : NeighbourhoodSize (layer one (Space.root n)) (aleph n) :=
  size_layer (aleph0_le_aleph _) (size n)

theorem sheets_not_finite_orbits : ¬ FinitelyManyOrbitsSpace Sheets :=
  NeighbourhoodSize.infinite_orbits aleph_injective sheets_size

theorem extension_not_finite_orbits : ¬ FinitelyManyOrbitsSpace (KatetovExtension Sheets) :=
  NeighbourhoodSize.infinite_orbits aleph_injective
    (fun n ↦ (sheets_size n).map KatetovExtension.embedding)

theorem extension_nonempty : Nonempty (KatetovExtension Sheets) :=
  ⟨KatetovExtension.base (Classical.arbitrary Sheets)⟩

theorem extension_nontrivial : Nontrivial (KatetovExtension Sheets) :=
  KatetovExtension.embedding.injective.nontrivial

end TopologyByExample.AlephFans
