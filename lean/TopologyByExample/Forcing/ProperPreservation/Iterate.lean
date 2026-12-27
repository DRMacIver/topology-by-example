/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.Limit
public import TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.Iteration.Succ

/-!
# The Laver property is preserved by countable support iterations

Consider a countable support iteration of proper posets, each of which adds only functions which,
when their values lie in given finite sets of the preceding model, are captured by slaloms of
that model. Then for all stages `d ⊆ β` the extension at stage `β` has the Laver property over
the extension at stage `d`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel PPointLimit PartitionForcing

/-- The widths and the sets of values may be taken from a smaller model. -/
theorem Localizes.of_subset {M M' V W : Set ZFSet.{u}} (hM : M ⊆ M') (h : Localizes M' V W) :
    Localizes M V W := fun c γ hc hg h1 X hX ↦
  h c γ ⟨hM hc.mem, hc.func, hc.val⟩ hg h1 X (hM hX)

/-- Every extension by the poset has the Laver property over the model. -/
@[expose] def HasLaverProperty {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) :
    Prop :=
  ∀ H, IsGeneric Q H → Localizes V V (genericExtension V Q.P H)

/-- Finitely decisive posets have the Laver property. -/
theorem hasLaverProperty_of_finitelyDecisive {V : Set ZFSet.{u}} [TransitiveModel V]
    {Q : ForcingPoset V} (h : FinitelyDecisive V Q) : HasLaverProperty Q :=
  fun _ hH c γ hc hg h1 X hX _ _ _ _ f hf hff _ ↦ h.slalom hH c γ hc hg h1 X hX f hf hff

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}

/-- The extension at a successor stage is a generic extension by the iterand, with the previous
extension given by the restricted filter. -/
theorem exists_split_restrict {γ : ZFSet.{u}} (hγ : γ ∈ κ) (hs : insert γ γ ∈ insert κ κ)
    {J : Set ZFSet.{u}} (hJ : IsGeneric (P S hs) J) :
    ∃ hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ))
        {p | p ∈ (P S (ZFSet.mem_insert_of_mem κ hγ)).P ∧ p ∈ J},
      ∃ H, ∃ hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H,
        (M.extend _ hJ).carrier = ((M.extend _ hK).extend _ hH).carrier := by
  let s : CSIterSucc.Stage := ⟨M, _, S, γ, hγ, hs, _, hJ⟩
  have hK : IsGeneric s.pre s.K :=
    csIter_generic_restrict S (ZFSet.mem_insert_of_mem κ hγ) hs s.lo_subset hJ
  obtain ⟨H, hH, h, -⟩ := split_full s hK rfl rfl
  exact ⟨hK, H, hH, h⟩

theorem extend_congr {R : ForcingPoset M.carrier} {G G' : Set ZFSet.{u}}
    (hG : IsGeneric R G) (hG' : IsGeneric R G') (h : G = G') :
    (M.extend _ hG).carrier = (M.extend _ hG').carrier := by
  subst h; rfl

private theorem laver_refl {β : ZFSet.{u}} (hβ hβ' : β ∈ insert κ κ) (h : β ⊆ β) :
    LaverBetween S hβ' hβ h := fun G hG ↦ by
  have he := extend_congr (csIter_generic_restrict S hβ' hβ h hG) hG
    (Set.ext fun p ↦ ⟨fun hp ↦ hp.2, fun hp ↦ ⟨hG.subset hp, hp⟩⟩)
  rw [he]
  exact .refl

theorem restrict_restrict_filter {d k : ZFSet.{u}} {hd : d ∈ insert κ κ}
    {hk : k ∈ insert κ κ} (hdk : d ⊆ k) (G : Set ZFSet.{u}) :
    {p | p ∈ (P S hd).P ∧ p ∈ G} =
      {p | p ∈ (P S hd).P ∧ p ∈ {p | p ∈ (P S hk).P ∧ p ∈ G}} :=
  Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1, (lift_le hk hdk (.refl h.1)).mem_left, h.2⟩,
    fun h ↦ ⟨h.1, h.2.2⟩⟩

/-- **The Laver property in iterations.** In a proper countable support iteration whose iterands
have the Laver property, the extension at any stage has the Laver property over the extension at
any earlier stage. -/
theorem laver_iteration (hprop : CSIterAllProper M S)
    (hS : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K),
      HasLaverProperty ((csIterStageQ M S hγ).eval hK)) :
    ∀ β (hβ : β ∈ insert κ κ) d (hd : d ∈ insert κ κ) (hdb : d ⊆ β),
      LaverBetween S hd hβ hdb := by
  refine stage_induction (fun h d hd hdb ↦ ?_) (fun γ hγ h ih d hd hdb ↦ ?_)
    (fun β hβ hne hl ih d hd hdb ↦ ?_) S
  · obtain rfl : d = ∅ := ZFSet.ext fun z ↦ ⟨fun hz ↦ hdb hz, fun hz ↦
      (ZFSet.notMem_empty z hz).elim⟩
    exact laver_refl _ _ _
  · have hγ' := ZFSet.mem_insert_of_mem κ hγ
    rcases (csIter_isOrdinal S hd).mem_trichotomous (csIter_isOrdinal S h) with h' | rfl | h'
    · have hdγ : d ⊆ γ := by
        rcases ZFSet.mem_insert_iff.mp h' with rfl | h'
        · exact fun _ h ↦ h
        · exact (csIter_isOrdinal S hγ').isTransitive _ h'
      intro J hJ
      obtain ⟨hK, H, hH, he⟩ := exists_split_restrict hγ h hJ
      rw [he, extend_congr _ (csIter_generic_restrict S hd hγ' hdγ hK)
        (restrict_restrict_filter hdγ J)]
      have hV := (M.extend _ (csIter_generic_restrict S hd hγ' hdγ hK)).model
      have hW := (M.extend _ hK).model
      exact Localizes.trans (V := (M.extend _ (csIter_generic_restrict S hd hγ' hdγ hK)).carrier)
        (W := (M.extend _ hK).carrier)
        (subset_genericExtension _ (csIter_generic_restrict S hd hγ' hdγ hK).one_mem)
        (restrict_extension_subset hdγ hK) (ih d hd hdγ _ hK)
        ((hS γ hγ _ hK H hH).of_subset (subset_genericExtension _ hK.one_mem))
    · exact laver_refl _ _ _
    · exact (ZFSet.mem_irrefl _ (hdb h')).elim
  · rcases (csIter_isOrdinal S hd).mem_trichotomous (csIter_isOrdinal S hβ) with h' | rfl | h'
    · exact laver_limit hprop h' hdb hl fun k hk hk' hdk ↦ ih k hk hk' d hd hdk
    · exact laver_refl _ _ _
    · exact (ZFSet.mem_irrefl _ (hdb h')).elim

end TopologyByExample.Forcing.ProperPreservation
