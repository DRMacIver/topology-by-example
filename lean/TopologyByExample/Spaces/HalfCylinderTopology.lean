/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HalfCylinderBasic
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Order.ProjIcc
import Mathlib.Topology.UnitInterval
import TopologyByExample.Theorems.IrreducibleBetween

/-!
# Tail closures in a compactified half-cylinder

For a compact cross section, the remainder is exactly the intersection of all
closed tail hulls. A preconnected cross section gives a preconnected remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology unitInterval

namespace TopologyByExample.HalfCylinder

variable (K : Type) [TopologicalSpace K] [CompactSpace K]

private theorem isCompact_strip (r : ℝ) :
    IsCompact {x : Base K | x.1.val ≤ r} := by
  have h : IsCompact (Subtype.val ⁻¹' Icc (0 : ℝ) r : Set (Ici (0 : ℝ))) :=
    isClosed_Ici.isClosedEmbedding_subtypeVal.isCompact_preimage isCompact_Icc
  have he : {x : Base K | x.1.val ≤ r} =
      (Subtype.val ⁻¹' Icc (0 : ℝ) r) ×ˢ univ := by
    ext x
    exact ⟨fun hx ↦ ⟨⟨x.1.property, hx⟩, trivial⟩, fun hx ↦ hx.1.2⟩
  rw [he]
  exact h.prod isCompact_univ

/-- Points of the remainder lie in the closure of the image of every tail. -/
theorem mem_tailClosure {p : StoneCech (Base K)} (hp : p ∈ (range stoneCechUnit)ᶜ)
    (r : ℝ) : p ∈ closure (stoneCechUnit '' {x : Base K | r ≤ x.1.val}) := by
  let S := {x : Base K | x.1.val ≤ r}
  have hs : IsClosed (stoneCechUnit '' S) :=
    ((isCompact_strip K r).image continuous_stoneCechUnit).isClosed
  have hps : p ∉ stoneCechUnit '' S := fun ⟨x, _, hx⟩ ↦ hp ⟨x, hx⟩
  refine mem_closure_iff.mpr fun U hU hpU ↦ ?_
  obtain ⟨_, ⟨hy, hn⟩, x, rfl⟩ := denseRange_stoneCechUnit.inter_open_nonempty
    (U ∩ (stoneCechUnit '' S)ᶜ) (hU.inter hs.isOpen_compl) ⟨p, hpU, hps⟩
  exact ⟨_, hy, x, show r ≤ x.1.val from le_of_not_ge fun h ↦ hn ⟨x, h, rfl⟩, rfl⟩

/-- The remainder is the intersection of the closed tail hulls. -/
theorem remainder_eq_iInter :
    (range (stoneCechUnit : Base K → StoneCech (Base K)))ᶜ =
      ⋂ r : ℝ, closure (stoneCechUnit '' {x : Base K | r ≤ x.1.val}) := by
  ext p
  rw [mem_iInter]
  refine ⟨fun hp ↦ mem_tailClosure K hp, fun h hp ↦ ?_⟩
  obtain ⟨x, rfl⟩ := hp
  let f : Base K → I := fun y ↦ projIcc 0 1 zero_le_one (y.1.val - x.1.val)
  have hf : Continuous f :=
    continuous_projIcc.comp ((continuous_subtypeVal.comp continuous_fst).sub continuous_const)
  have htail : EqOn (stoneCechExtend hf) (fun _ ↦ (1 : I))
      (stoneCechUnit '' {y : Base K | x.1.val + 1 ≤ y.1.val}) := by
    rintro _ ⟨y, hy, rfl⟩
    rw [stoneCechExtend_stoneCechUnit]
    exact projIcc_of_right_le zero_le_one (le_sub_iff_add_le'.mpr hy)
  have he := htail.closure (continuous_stoneCechExtend hf) continuous_const (h (x.1.val + 1))
  rw [stoneCechExtend_stoneCechUnit] at he
  have hzero : f x = 0 := by simp [f]
  exact zero_ne_one (hzero.symm.trans he)

/-- For a compact cross section the remainder is closed. -/
theorem isClosed_remainder :
    IsClosed (range (stoneCechUnit : Base K → StoneCech (Base K)))ᶜ := by
  rw [remainder_eq_iInter K]
  exact isClosed_iInter fun _ ↦ isClosed_closure

/-- The remainder is a closed subspace of the Stone–Čech compactification. -/
instance compactSpace : CompactSpace (Space K) :=
  isCompact_iff_compactSpace.mp (isClosed_remainder K).isCompact

omit [CompactSpace K] in
private theorem isPreconnected_tail [PreconnectedSpace K] (r : ℝ) :
    IsPreconnected {x : Base K | r ≤ x.1.val} := by
  let f (x : ℝ × K) : Base K := (⟨max x.1 0, le_max_right _ _⟩, x.2)
  have hf : Continuous f :=
    ((continuous_fst.max continuous_const).subtype_mk _).prodMk continuous_snd
  have he : {x : Base K | r ≤ x.1.val} = f '' (Ici r ×ˢ univ) := by
    ext x
    constructor
    · exact fun hx ↦ ⟨(x.1.val, x.2), ⟨hx, trivial⟩,
        Prod.ext (Subtype.ext (max_eq_left x.1.property)) rfl⟩
    · rintro ⟨y, hy, rfl⟩
      exact le_trans hy.1 (le_max_left _ _)
  rw [he]
  exact (isPreconnected_Ici.prod isPreconnected_univ).image f hf.continuousOn

/-- Preconnected tails have preconnected closures and hence preconnected intersection. -/
theorem preconnectedSpace [PreconnectedSpace K] : PreconnectedSpace (Space K) := by
  rw [← isPreconnected_iff_preconnectedSpace, remainder_eq_iInter K]
  refine isPreconnected_iInter_of_directed (fun _ ↦ isClosed_closure)
    (fun r ↦ ((isPreconnected_tail K r).image _ continuous_stoneCechUnit.continuousOn).closure) ?_
  have hanti : Antitone fun r : ℝ ↦ closure (stoneCechUnit '' {x : Base K | r ≤ x.1.val}) :=
    fun _ _ h ↦ closure_mono (image_mono fun _ hx ↦ h.trans hx)
  exact hanti.directed_ge

end TopologyByExample.HalfCylinder
