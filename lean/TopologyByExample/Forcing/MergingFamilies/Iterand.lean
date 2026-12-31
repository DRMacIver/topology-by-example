/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.Alternate
public import TopologyByExample.Forcing.Iteration.Iterand.Book
public import TopologyByExample.Forcing.MergingFamilies.Bounding
public import TopologyByExample.Forcing.MergingFamilies.Laver
public import TopologyByExample.Forcing.MergingFamilies.Order
public import TopologyByExample.Forcing.MergingFamilies.Rows
public import TopologyByExample.Forcing.MergingFamilies.Souslin

/-!
# An iterand for pointed families

A bookkeeping entry gives a list of closed-set traces indexed by the ground
`ω₁`. At each stage the iterand is the tree order of a point family respecting
this list whenever possible. It can be mixed with the splitting posets, with
Miller forcing and with the unsplitting iterands.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MergeTree

open TransitiveModel Iterand PartitionForcing ProperIteration CreatureModel

variable {M : CTM.{u}} {I : Iterand M} {b : ZFSet.{u}}

/-- At each stage the poset belongs to a family respecting the guessed
list whenever there is such a family in the extension. -/
structure IsMerger (I : Iterand M) (b : ZFSet.{u}) : Prop where
  /-- Nice names keep the conditions of the iteration small. -/
  names : I.names = niceN M.carrier (checkN ZFSet.omega)
  /-- Interpretation in an arbitrary prefix extension. -/
  step : ∀ {β} (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier) (ht : P.one = ∅)
    {G} (hG : IsGeneric P G), ∃ v ∈ (M.extend P hG).carrier,
      (∀ z ∈ ZFSet.prod (aleph1In M.carrier) ZFSet.omega,
        z ∈ v ↔ ∃ q ∈ G, ZFSet.pair q z ∈ entry b β) ∧
      ∃ H, ∃ h : Selected (M.extend P hG).carrier (aleph1In M.carrier) v H,
        I.poset hβ P ht hG = poset h.1.merging

/-- The iterand uses no restriction on the size of the family of points.
Only the conditions need small names. -/
theorem exists_isMerger (hC : HasDefinableChoice M.carrier) (hb : b ∈ M.carrier) :
    ∃ I : Iterand M, IsMerger I b := by
  let D := StageNames.family (M := M) aleph1In_mem hb
  obtain ⟨E, hE⟩ := D.chooseOver hC over_selected fun _ _ _ _ _ _ ↦ exists_selected _ _
  let Q {β} (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier) (ht : P.one = ∅)
      {G} (hG : IsGeneric P G) := poset (hE β hβ P ht G hG).1.1.merging
  have hr : Over M.carrier fun _ ρ ↦ Allowed (ρ 2) (ρ 0) ∧ Allowed (ρ 2) (ρ 1) ∧ ρ 0 ⊆ ρ 1 :=
    (over_allowed 2 0).and ((over_allowed 2 1).and (.bounded (.subset 0 1)))
  have ht : FilterMiller.st {_s : Finset ℕ | True} ∈ M.carrier :=
    FilterMiller.STerm.real (.setOf (.prop' _))
  obtain ⟨I, hi, hn⟩ := E.exists_iterand omega_mem ht (FilterMiller.st_subset _) Q
    (fun _ P ho _ hG ↦ ⟨rfl, fun x hx ↦ by
      obtain ⟨p, -, -, -, rfl⟩ := mem_poset.mp hx
      exact FilterMiller.st_subset p⟩) hr fun hβ P ho _ hG _ hx _ hy ↦ by
      have h := (hE _ hβ P ho _ hG).1.1.merging
      exact (and_congr (allowed_iff h hx) (and_congr (allowed_iff h hy) Iff.rfl)).trans
        le_iff.symm
  refine ⟨I, hn, ?_⟩
  intro β hβ P h G hG
  obtain ⟨hs, he⟩ := hE β hβ P h G hG
  have ho : E.value β P G 1 = aleph1In M.carrier :=
    (he 0).trans (StageNames.value_family aleph1In_mem hb _ h hG)
  have hv : E.value β P G 2 = D.value β P G 1 := he 1
  refine ⟨_, D.value_mem hβ h hG 1, fun _ hz ↦ StageNames.mem_family aleph1In_mem hb _ h hG hz,
    E.value β P G 0, ?_, ?_⟩
  · rwa [ho, hv] at hs
  · rw [hi]

namespace IsMerger

/-- An assertion about all tree orders holds at every such stage. -/
theorem supplies (h : IsMerger I b) {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (hΦ : ∀ (N : CTM.{u}), M.carrier ⊆ N.carrier →
      ∀ {H} (hH : Merging N.carrier H), Φ N (poset hH)) :
    Supplies (I.spec aleph2In_mem isOrdinal_aleph2In) Φ := by
  refine I.supplies_spec _ _ ?_
  intro β hβ P ho G hG
  obtain ⟨_, -, -, _, hs, he⟩ := h.step hβ P ho hG
  rw [he]
  exact hΦ _ (subset_genericExtension P hG.one_mem) hs.1.merging

theorem small (h : IsMerger I b) :
    HasSmallNames (I.spec aleph2In_mem isOrdinal_aleph2In) := by
  intro _ P hcc hs
  change I.names P.P P.le ⊆ _
  rw [h.names]
  have hw := omega_mem (M := M.carrier)
  have h := checkN_small hw (fun _ hx ↦ small_trans omega_small hx)
    (hasInjectionIn_of_subset hw (omega_subset_alephNatIn 1))
  exact niceN_small hcc hs (checkN_mem hw) h.1 h.2

/-- The merging order satisfies the isomorphism condition at each stage. -/
theorem pic (h : IsMerger I b) :
    Supplies (I.spec aleph2In_mem isOrdinal_aleph2In) fun N Q ↦ IsPicIn N.carrier Q :=
  h.supplies fun _ _ _ hH ↦ isPicIn_of_countable (poset_isProper hH) fun _ hx ↦
    subset_mem_heredCardLtIn_of_mem aleph1In_mem isCardinalIn_aleph1In
      (trans (poset hH).P_mem hx)
      (omega_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In omega_mem_aleph1In)
      ((allowed_iff hH (trans (poset hH).P_mem hx)).mpr hx).1

theorem isPartner (h : IsMerger I b) (F : SplittingPoset M) :
    F.IsPartner (I.spec aleph2In_mem isOrdinal_aleph2In) where
  pic := h.pic
  localizes := h.supplies fun _ hN _ hH _ hG ↦ (poset_localizes hN hH hG).localizesIn _ _
  small := h.small
  rows := fun _ _ _ ↦ h.supplies fun _ _ _ hH ↦ RowHitting.RowPreservingFor.on
    (poset_rowPreserving hH _)

theorem isCompanion (h : IsMerger I b) (F : SplittingPoset M) :
    FiniteNorm.IsCompanion F (I.spec aleph2In_mem isOrdinal_aleph2In) where
  toIsLocalizing := (h.isPartner F).toIsLocalizing
  almostBounding := h.supplies fun _ _ _ hH ↦ poset_almostBounding hH

end IsMerger

end TopologyByExample.Forcing.MergeTree
