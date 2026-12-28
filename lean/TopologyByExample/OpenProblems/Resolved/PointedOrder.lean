/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
import all TopologyByExample.OpenProblems.Resolved.Pointed
import TopologyByExample.Theorems.FactorTransfers
import TopologyByExample.Theorems.GoSpaceAndStronglyParacompact

/-!
# Hereditarily separable Lindelöf spaces without uncountable GO-subspaces

Consider the row space used for the pointed ccc. Suppose an uncountable
subspace has a basis of convex open sets. In a choice of one such
neighbourhood per point, the points minimal in their own neighbourhood
form a weakly separated set, hence are countable. The same holds for
maxima. For all remaining points, choose two members of a countable
dense set bracketing the point in its neighbourhood. A common pair of
endpoints gives a large family of points in one another's neighbourhoods.
This is impossible for neighbourhoods refining the diagonal tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.Pointed

open Set Topology TopologicalSpace Order
open Cardinal hiding univ
open CardinalCharacteristics TodorcevicPairs Solutions.MooreLSpace

local notation "Γ" => BoundingIndex
attribute [local instance] Scale.nonempty

private theorem large {Y : Type} {s : Set Y} (h : CardinalCharacteristics.boundingNumber = ℵ₁)
    (hs : ¬ s.Countable) : Nonempty (Γ ↪ s) := by
  change #Γ ≤ #s
  rw [cardinal_boundingIndex, h, aleph_one_le_iff]
  exact lt_of_not_ge (hs ∘ le_aleph0_iff_set_countable.mp)

private theorem small (h : CardinalCharacteristics.boundingNumber = ℵ₁)
    {Y : Set (X 0)} {U : Y → Set Y}
    (ho : ∀ x, IsOpen (U x)) (hu : ∀ x, x ∈ U x) (S : Set Y)
    (hs : ∀ x ∈ S, ∀ y ∈ S, x ∈ U y → y ∈ U x → x = y) :
    S.Countable := by
  by_contra hS
  obtain ⟨e⟩ := large h hS
  choose V hv he using fun x ↦ isOpen_induced_iff.mp (ho x)
  have hv' (x y : Y) : x.val ∈ V y ↔ x ∈ U y := by
    change x ∈ Subtype.val ⁻¹' V y ↔ _
    rw [he]
  obtain ⟨a, b, hab, ha, hb⟩ := mutual_pair (fun a (_ : Unit) ↦ (e a).val.val)
    (fun a ↦ (fun y : Unit → X 0 ↦ y ()) ⁻¹' V (e a).val)
    (fun a ↦ ((hv _).preimage (continuous_apply ())).mem_nhds
      ((hv' _ _).mpr (hu (e a).val)))
  exact hab (e.injective (Subtype.ext (hs _ (e a).property _ (e b).property
    ((hv' _ _).mp ha) ((hv' _ _).mp hb))))

private theorem clique (h : CardinalCharacteristics.boundingNumber = ℵ₁)
    {Y : Type} [TopologicalSpace Y] [T1Space Y] (hy : ¬ Countable Y)
    [SeparableSpace Y] [LinearOrder Y]
    (B : Set (Set Y)) (hb : IsTopologicalBasis B) (hc : ∀ U ∈ B, OrdConnected U)
    (U : Y → Set Y) (hU : ∀ x, U x ∈ B)
    (hsmall : ∀ S : Set Y,
      (∀ x ∈ S, ∀ y ∈ S, x ∈ U y → y ∈ U x → x = y) → S.Countable) :
    ∃ (f : Γ ↪ Y) (s : Set Γ), IsCofinal s ∧ ∀ a ∈ s, ∀ b ∈ s, f a ∈ U (f b) := by
  have hn (x : Y) (V : Set Y) (hv : V ∈ 𝓝 x) :
      ∃ W ∈ 𝓝 x, OrdConnected W ∧ W ⊆ V := by
    obtain ⟨W, hw, hm, hs⟩ := hb.mem_nhds_iff.mp hv
    exact ⟨W, (hb.isOpen hw).mem_nhds hm, hc _ hw, hs⟩
  have ho (x : Y) := hb.isOpen (hU x)
  let L := {x : Y | ∀ z ∈ U x, x ≤ z}
  let R := {x : Y | ∀ z ∈ U x, z ≤ x}
  have hL : L.Countable := hsmall L fun x h1 y h2 ha hb ↦ le_antisymm (h1 y hb) (h2 x ha)
  have hR : R.Countable := hsmall R fun x h1 y h2 ha hb ↦ le_antisymm (h2 x ha) (h1 y hb)
  have hlarge : ¬ (L ∪ R)ᶜ.Countable := by
    intro hbad
    have hY : (univ : Set Y).Countable := (hbad.union (hL.union hR)).mono
      fun _ _ ↦ or_iff_not_imp_left.mpr not_not.mp
    exact hy (countable_univ_iff.mp hY)
  obtain ⟨g⟩ := large h hlarge
  let f : Γ ↪ Y := g.trans (Function.Embedding.subtype _)
  obtain ⟨D, hd, hD⟩ := exists_countable_dense Y
  have endpoints (a : Γ) : ∃ p : D × D, p.1.val ∈ U (f a) ∧ p.2.val ∈ U (f a) ∧
      f a ∈ Icc p.1.val p.2.val := by
    have ha : f a ∉ L ∪ R := (g a).property
    have hl : (U (f a) ∩ Iio (f a)).Nonempty := by
      by_contra hl
      exact ha (Or.inl fun z hz ↦ le_of_not_gt fun h ↦ hl ⟨z, hz, h⟩)
    have hr : (U (f a) ∩ Ioi (f a)).Nonempty := by
      by_contra hr
      exact ha (Or.inr fun z hz ↦ le_of_not_gt fun h ↦ hr ⟨z, hz, h⟩)
    obtain ⟨p, ⟨hp, hp'⟩, hd₁⟩ := hD.inter_open_nonempty _
      ((ho _).inter (SatV1.isOpen_Iio_of_convex_nhds hn _)) hl
    obtain ⟨q, ⟨hq, hq'⟩, hd₂⟩ := hD.inter_open_nonempty _
      ((ho _).inter (SatV1.isOpen_Ioi_of_convex_nhds hn _)) hr
    exact ⟨(⟨p, hd₁⟩, ⟨q, hd₂⟩), hp, hq, hp'.le, hq'.le⟩
  choose p hp hq hm using endpoints
  have := hd.to_subtype
  obtain ⟨s, _, hs, c, he⟩ := stabilize Scale.uncountable_cof IsCofinal.univ p
  refine ⟨f, s, hs, fun a ha b hb ↦ (hc _ (hU _)).out (hp b) (hq b) ?_⟩
  rw [(he b hb).trans (he a ha).symm]
  exact hm a

/-- Negative consistency for Statement (β) restricted to HS and HL spaces, TBE-OP-2554. -/
public theorem no_go (h : CardinalCharacteristics.boundingNumber = ℵ₁) :
    ¬ Opit1SetTheoretic.GruenhageHsHlSuborderableSubspace := by
  intro H
  have hw : #Γ = #OmegaOne := by
    change #Γ = #((Ordinal.omega 1 : Ordinal.{0}).ToType)
    rw [cardinal_boundingIndex, h, mk_toType, Ordinal.card_omega]
  obtain ⟨e⟩ := Cardinal.eq.mp hw
  have := countable_power_separable e
  have := countable_power_lindelof e
  have hs : HereditarilySeparableSpace (X 0) := Factors.Power.hereditarySeparable
  have hl : HereditarilyLindelofSpace (X 0) := Factors.Power.hereditaryLindelof
  have hu : ¬ Countable (X 0) := by
    intro hc
    exact not_cosmic ⟨inferInstance, inferInstance, range (fun x ↦ {x}), countable_range _,
      fun U _ x hx ↦ ⟨{x}, mem_range_self x, rfl, singleton_subset_iff.mpr hx⟩⟩
  obtain ⟨Y, hy, _, o, B, hb, hc⟩ := H (X 0) hu inferInstance inferInstance hs hl
  have := hs.out Y
  choose r hr using fun x : Y ↦ x.val.property
  have hrow (x : Y) : x.val = row 0 (r x) := Subtype.ext (hr x).symm
  have hi : Function.Injective r := fun x y he ↦ Subtype.ext (by rw [hrow x, hrow y, he])
  have htest (x : Y) : Subtype.val ⁻¹' test 0 (r x) ∈ 𝓝 x := by
    refine ((open_test 0 _).preimage continuous_subtypeVal).mem_nhds ?_
    change x.val ∈ test 0 _
    rw [hrow x]
    exact row_mem _ _
  choose U hu hx ht using fun x ↦ hb.mem_nhds_iff.mp (htest x)
  obtain ⟨f, s, hco, hall⟩ := clique h (Y := Y) hy B hb hc U hu
    (small h (fun x ↦ hb.isOpen (hu x)) hx)
  obtain ⟨a, ha, b, hb, hne, hm⟩ := Scale.matching hco (fun a (_ : Unit) ↦ r (f a)) 1
  have hn : r (f a) ≠ r (f b) := hi.ne (f.injective.ne hne)
  have h0 : (f a).val.val (r (f b)) = 0 := ht _ (hall a ha b hb)
  rw [hrow] at h0
  change Scale.shade 0 (r (f a)) (r (f b)) = 0 at h0
  have h1 : Scale.shade 1 (r (f a)) (r (f b)) = Scale.shade 1 (r (f a)) (r (f a)) :=
    (hm () ()).1
  simp only [Scale.shade, ite_eq_right hn, ite_true] at h0 h1
  exact zero_ne_one (h0.symm.trans h1)

end TopologyByExample.OpenProblems.Resolved.Pointed
