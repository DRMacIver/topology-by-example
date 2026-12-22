/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Theorems.CountableActionsThick
public import TopologyByExample.Spaces.RigidCubeQuotient.Properties
import TopologyByExample.Theorems.CompactHausdorffTransfers

/-!
# Attaching copies of a large rigid continuum along a closed set

Let `X` be a compact metrizable space and `S` a nonempty closed subset. Attach a copy of the large
rigid dyadic continuum at each point of `S`, as in `Thickening.Data.Space`. The result is dyadic
with more than `2 ^ 𝔠` points, inherits path connectedness from `X`, and has `X` as a retract.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Thickening.Attached

open RigidCubeQuotient (Continuum)

variable {X : Type} [TopologicalSpace X] {S : Set X}

/-- The points `(x, k)` of `X × K` with `x ∈ S` or `k` the root. For the sites of a
`Thickening.Data` this is its space. -/
abbrev Space (S : Set X) := {z : X × Continuum // z.1 ∈ S ∨ z.2 = root}

private theorem continuous_core : Continuous (fun x ↦ ⟨(x, root), Or.inr rfl⟩ : X → Space S) :=
  (continuous_id.prodMk continuous_const).subtype_mk _

private theorem continuous_fibre {s : X} (hs : s ∈ S) :
    Continuous (fun k ↦ ⟨(s, k), Or.inl hs⟩ : Continuum → Space S) :=
  (continuous_const.prodMk continuous_id).subtype_mk _

/-- The space is the union of the compact metrizable space `X` and the dyadic space `S × K`. -/
theorem dyadic [CompactSpace X] [MetrizableSpace X] (hc : IsClosed S) (hn : S.Nonempty) :
    DyadicSpace (Space S) := by
  have : CompactSpace S := isCompact_iff_compactSpace.mp hc.isCompact
  have : DyadicSpace Continuum := Continuum.dyadic
  have : DyadicSpace X := CompactHausdorff.compact_metrizable_dyadic
  have : DyadicSpace S := CompactHausdorff.compact_metrizable_dyadic
  have : DyadicSpace (S × Continuum) := CompactHausdorff.dyadicSpace_prod
  have h : DyadicSpace (X ⊕ (S × Continuum)) :=
    CompactHausdorff.dyadicSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  let g : X ⊕ (S × Continuum) → Space S :=
    Sum.elim (fun x ↦ ⟨(x, root), Or.inr rfl⟩) (fun z ↦ ⟨(z.1.val, z.2), Or.inl z.1.property⟩)
  have hg : Continuous g := continuous_sumElim.mpr ⟨continuous_core,
    ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd).subtype_mk _⟩
  have hs : Surjective g := by
    rintro ⟨⟨x, k⟩, hx | hk⟩
    · exact ⟨.inr (⟨x, hx⟩, k), rfl⟩
    · change k = root at hk
      subst k
      exact ⟨.inl x, rfl⟩
  have : CompactSpace (Space S) := hs.compactSpace hg
  obtain ⟨-, -, he | ⟨ι, f, hf, hs'⟩⟩ := h.out
  · exact (he.false (.inl hn.some)).elim
  · exact ⟨inferInstance, inferInstance, .inr ⟨ι, g ∘ f, hg.comp hf, hs.comp hs'⟩⟩

omit [TopologicalSpace X] in
/-- Each attached copy has more than `2 ^ 𝔠` points. -/
theorem not_cardinalityAtMostTwoToContinuum (hn : S.Nonempty) :
    ¬Cardinal.mk (Space S) ≤ 2 ^ Cardinal.continuum := by
  intro h
  obtain ⟨s, hs⟩ := hn
  refine Continuum.not_cardinalityAtMostTwoToContinuum (le_trans (Cardinal.mk_le_of_injective
    (f := fun k ↦ (⟨(s, k), Or.inl hs⟩ : Space S)) fun a b e ↦ ?_) h)
  exact congrArg (fun z : Space S ↦ z.val.2) e

/-- If `X` is path connected, then so is the space with the continua attached. -/
theorem pathPreconnected (h : PathPreconnectedSpace X) : PathPreconnectedSpace (Space S) := by
  have := Continuum.pathConnected
  have reach (z : Space S) : ∃ x, Joined (⟨(x, root), Or.inr rfl⟩ : Space S) z := by
    obtain ⟨⟨x, k⟩, hx | hk⟩ := z
    · exact ⟨x, (PathConnectedSpace.joined root k).map (continuous_fibre hx)⟩
    · change k = root at hk
      subst k
      exact ⟨x, .refl _⟩
  constructor
  intro y z
  obtain ⟨a, ha⟩ := reach y
  obtain ⟨b, hb⟩ := reach z
  exact ha.symm.trans (((PathPreconnectedSpace.joined a b).map continuous_core).trans hb)

/-- The space `X` is a retract, so it inherits local connectedness. -/
theorem locallyConnected (h : LocallyConnectedSpace (Space S)) : LocallyConnectedSpace X := by
  have hq : IsQuotientMap (fun z : Space S ↦ z.val.1) :=
    IsQuotientMap.of_inverse continuous_core (continuous_fst.comp continuous_subtypeVal)
      fun _ ↦ rfl
  exact hq.isCoinducing.locallyConnectedSpace

/-- Attaching copies of the large rigid continuum to a compact metrizable space along a nonempty
closed set gives a dyadic space with more than `2 ^ 𝔠` points. It is path connected if the
original space is, and only locally connected if the original space is. -/
theorem properties [CompactSpace X] [MetrizableSpace X] (hc : IsClosed S) (hn : S.Nonempty) :
    DyadicSpace (Space S) ∧ ¬Cardinal.mk (Space S) ≤ 2 ^ Cardinal.continuum ∧
      (PathPreconnectedSpace X → PathPreconnectedSpace (Space S)) ∧
      (LocallyConnectedSpace (Space S) → LocallyConnectedSpace X) :=
  ⟨dyadic hc hn, not_cardinalityAtMostTwoToContinuum hn, pathPreconnected, locallyConnected⟩

end TopologyByExample.Thickening.Attached
