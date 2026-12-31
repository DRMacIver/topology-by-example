/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SelfTree.Names
public import TopologyByExample.Forcing.SouslinExtension.Cardinals

/-!
# A Souslin tree in the branch extension

Decisions about membership in an antichain of the quotient determine a family
of possible labels in the ground model. Extend a node to lift a condition
deciding its even half into the antichain. Thus each actual member is among
the countably many possible labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SelfTree

open TransitiveModel SouslinPair


open CoherentTree

variable {M : CTM.{u}} {S E A : ZFSet.{u}} (hS : S ∈ M.carrier)
  (hT : IsBinarySouslinTreeIn M.carrier S) (H : Projects M.carrier S)
  {G : Set ZFSet.{u}} (hG : IsGeneric (souslinTreePoset S hS hT) G)

include hG in
private theorem sound_below (hE : E ∈ M.carrier)
    (h : ∀ w ∈ G, Sound (binSeqsIn M.carrier) E w) :
    ∃ p ∈ G, ∀ w ∈ S, p ⊆ w → Sound (binSeqsIn M.carrier) E w := by
  have hX := binSeqsIn_mem (M := M.carrier)
  have hd : Definable1 M.carrier (Sound (binSeqsIn M.carrier) E) := by unfold Sound; zfdef
  have hle := @souslinTreePoset_le_iff _ _ S hS hT
  obtain ⟨p, hp, hor, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun p ↦ ¬ Sound (binSeqsIn M.carrier) E p ∨
      ∀ w ∈ S, p ⊆ w → Sound (binSeqsIn M.carrier) E w) (by zfdef [hd]) fun q hq _ ↦ by
      by_cases hh : ∀ w ∈ S, q ⊆ w → Sound (binSeqsIn M.carrier) E w
      · exact ⟨q, hq, hle.mpr ⟨hq, hq, subset_rfl⟩, .inr hh⟩
      push Not at hh
      obtain ⟨w, hw, hqw, hn⟩ := hh
      exact ⟨w, hw, hle.mpr ⟨hw, hq, hqw⟩, .inl hn⟩
  exact ⟨p, hp, hor.resolve_left (not_not_intro (h _ hp))⟩

include H hG in
/-- An antichain in the fibre over a generic branch is countable. -/
theorem fibre_countable (hA : A ∈ (M.extend _ hG).carrier) (ha : A ⊆ fibre M.carrier S G)
    (hanti : ∀ u ∈ A, ∀ v ∈ A, u ≠ v → ¬ u ⊆ v) :
    IsCountableIn (M.extend _ hG).carrier A := by
  have hX := binSeqsIn_mem (M := M.carrier)
  obtain ⟨E, hE, hm, he⟩ := exists_decisions M _ hG hA hX
  have hle := @souslinTreePoset_le_iff _ _ S hS hT
  obtain ⟨p, hp, hs⟩ := sound_below hS hT hG hE fun w hw u hu v hv hwu hwv huv ↦ by
    have huA := (he u hu).mpr ⟨w, hw, hwu⟩
    have hvA := (he v hv).mpr ⟨w, hw, hwv⟩
    exact Classical.byContradiction fun hn ↦ hanti u huA v hvA hn huv
  obtain ⟨hL, hc⟩ := labels_countable hS hT hE (hG.subset hp) hs fun w hw t ht hwt x ↦
    hm w t x (hle.mpr ⟨ht, hw, hwt⟩)
  have hsub := subset_genericExtension _ hG.one_mem
  apply isCountableIn_of_subset hA (hsub hL) _ (HasInjectionIn.mono hc hsub)
  intro u hu
  obtain ⟨hux, y, hy, huy, a, has, hag, hay⟩ := ZFSet.mem_sep.mp (ha hu)
  obtain ⟨t, ht, htu⟩ := (he u hux).mp hu
  obtain ⟨s, hsg, hsp, hst⟩ := hG.directed hp ht
  obtain ⟨w, hwg, hws, hwa⟩ := hG.directed hsg hag
  have hw := hG.subset hwg
  have hsw := (hle.mp hws).2.2
  obtain ⟨z, hz, hyz, hwz⟩ := H.lift a has y hy hay w hw (hle.mp hwa).2.2
  obtain ⟨α, hα, hwb⟩ := hT.1 _ hw
  obtain ⟨v, hvm, hvb, hvp⟩ := exists_half track_even hα (trans hS hz) (hwz.length' hwb)
  have hv : Half M.carrier (double M.carrier) v z := ⟨α, hα, hvb, hwz.length' hwb, hvp⟩
  exact ZFSet.mem_sep.mpr ⟨hux, z, hz, w, hw, hwz, (hle.mp hsp).2.2.trans hsw,
    hm s w u hws (hm t s u hst htu), v, mem_binSeqsIn.mpr ⟨hvm, α, hα, hvb⟩, hv,
    huy.mono hv hyz⟩

include H in
/-- The tree of even halves is Souslin after forcing with the tree. -/
theorem fibre_souslin :
    IsBinarySouslinTreeIn (M.extend _ hG).carrier (fibre M.carrier S G) := by
  have hn := fibre_normal hS hT H (isBranch_of_isGeneric hS hT hG)
  rw [← souslinTree_aleph1In_eq M hS hT hG] at hn
  exact isBinarySouslinTreeIn_iff.mpr ⟨hn, fun _ ↦ fibre_countable hS hT H hG⟩

include H in
/-- Every branch extension by the tree has a Souslin tree. -/
theorem exists_souslin : ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
  ⟨_, fibre_mem (subset_genericExtension _ hG.one_mem) (souslinTree_aleph1In_eq M hS hT hG)
    hS ⟨_, genericSet_mem_genericExtension _ hG.toIsFilter, fun _ ↦ mem_genericSet hG.subset⟩,
    fibre_souslin hS hT H hG⟩

end TopologyByExample.Forcing.SelfTree
