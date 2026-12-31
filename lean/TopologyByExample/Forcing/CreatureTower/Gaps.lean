/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureTower.Selective
public import TopologyByExample.Forcing.NoNewReals.Sequences
import TopologyByExample.Forcing.ProperPreservation.Stages

/-!
# Selective towers with gaps

Suppose that ordinary stages are cofinal below every limit. At a successor
where the tower no longer has a last member, the preceding iterand may
be any forcing adding no countable sets of ground-model elements. This
permits a string of stages before the first new member of the tower after
a limit. A countable base remains a base, and no new sequence of sets
of natural numbers needs deciding.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureTower

open TransitiveModel Mathias PPointLimit NoNewReals

variable {M : CTM.{u}} {κ E O : ZFSet.{u}} {S : CSIterSpec M κ} {γ ξ : ZFSet.{u}}
  {hγ : γ ∈ insert κ κ} {G : Set ZFSet.{u}}

/-- Both criteria persist if no countable subsets of old sets are added. -/
theorem BaseOrDecides.extend {Q : ForcingPoset M.carrier} {T : ZFSet.{u}}
    (h : BaseOrDecides M T) (ht : NoNew Q) (hG : IsGeneric Q G) :
    BaseOrDecides (M.extend _ hG) T := by
  rcases h with ⟨s, hs, h⟩ | hd
  · exact .inl ⟨s, subset_genericExtension Q hG.one_mem hs, h⟩
  refine .inr fun f hf hff ↦ ?_
  rw [ht.reals hG] at hff
  exact hd f (ht.sequence_mem hG (powersetIn_mem omega_mem) hf hff) hff

/-- Stages not in `E` leave the decoded family unchanged. -/
theorem UsesSteps.tower_restrict (hS : UsesSteps S E O)
    (hsel : ∀ ξ (hξ : ξ ∈ κ), ξ ∈ E → ξ ∈ γ → SelectiveAt S E hξ)
    (hG : IsGeneric (P S hγ) G) {δ : ZFSet.{u}} (hδ : δ ∈ insert κ κ) (hsub : δ ⊆ γ)
    (h : ∀ ξ ∈ γ, ξ ∈ E → ξ ∈ δ) :
    tower (M.extend _ hG).carrier E (genericSet (P S hγ) G) =
      tower (M.extend _ (csIter_generic_restrict S hδ hγ hsub hG)).carrier E
        (genericSet (P S hδ) {p | p ∈ (P S hδ).P ∧ p ∈ G}) := by
  have hK := csIter_generic_restrict S hδ hγ hsub hG
  ext T
  rw [mem_tower_iff hS hG hsel, mem_tower_iff hS hK
    (fun ξ hξ hξE hξδ ↦ hsel ξ hξ hξE (hsub hξδ))]
  refine or_congr_right ⟨?_, ?_⟩
  · rintro ⟨ξ, hξγ, hξE, rfl⟩
    exact ⟨ξ, h ξ hξγ hξE, hξE, (coordSet_restrict hS hsub hG
      (csIter_subset_kappa S hγ hξγ) hξE (h ξ hξγ hξE)).symm⟩
  · rintro ⟨ξ, hξδ, hξE, rfl⟩
    exact ⟨ξ, hsub hξδ, hξE, coordSet_restrict hS hsub hG
      (csIter_subset_kappa S hδ hξδ) hξE hξδ⟩

/-- Gaps in the tower are permitted if the ordinary stages are cofinal
below each limit and intervening stages add no countable sets of old elements, except
possibly the one immediately following a tower stage. -/
theorem UsesSteps.of_gaps (hS : UsesSteps S E O)
    (hl : ∀ γ ∈ κ, (∀ k ∈ γ, insert k k ∈ γ) → ∀ c ∈ γ, ∃ ξ ∈ γ, ξ ∈ O ∧ c ∈ ξ)
    (hg : ∀ β (hβ : β ∈ κ), β ∉ E → (∀ ξ ∈ E, β ≠ insert ξ ξ) →
      ∀ K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hβ)) K),
        NoNew ((csIterStageQ M S hβ).eval hK)) :
    SelectiveSteps S E O := by
  suffices hs : ∀ γ (hγ : γ ∈ κ), SelectiveAt S E hγ ∧
      ∀ G (hG : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) G),
        BaseOrDecides (M.extend _ hG) (tower (M.extend _ hG).carrier E
          (genericSet (P S (ZFSet.mem_insert_of_mem κ hγ)) G)) from
    ⟨hS, fun γ hγ _ ↦ (hs γ hγ).1⟩
  intro γ
  induction γ using ZFSet.inductionOn with
  | _ γ ih =>
    intro hγ
    have hsel ξ (hξ : ξ ∈ κ) (_ : ξ ∈ E) (hξγ : ξ ∈ γ) : SelectiveAt S E hξ :=
      (ih ξ hξγ hξ).1
    refine (and_iff_right_of_imp fun h G hG ↦
      coideal_positive (directed_tower hS hsel hG) (h G hG)).mpr ?_
    intro G hG
    by_cases hs : SpacedAt γ E O
    · exact hS.base_or_decides hsel hG hs
    obtain ⟨β, hβγ, rfl⟩ := PartitionForcing.eq_succ_of_not_limit (S.κ_ord.mem hγ)
      fun h ↦ hs (.inr (.inr (hl γ hγ h)))
    have hβ := S.κ_ord.isTransitive _ hγ hβγ
    have hsub := (S.κ_ord.mem hγ).isTransitive _ hβγ
    have hn : β ∉ E := by
      intro h
      refine hs (.inr (.inl ⟨β, hβγ, h, fun ξ hξ _ ↦ ?_⟩))
      rcases ZFSet.mem_insert_iff.mp hξ with rfl | hξ
      exacts [fun _ h ↦ h, (S.κ_ord.mem hβ).isTransitive _ hξ]
    have hn' : ∀ ξ ∈ E, β ≠ insert ξ ξ := by
      rintro ξ hξ rfl
      refine hs (.inr (.inl ⟨ξ, hsub (ZFSet.mem_insert _ _), hξ, fun δ hδ hδE ↦ ?_⟩))
      rcases ZFSet.mem_insert_iff.mp hδ with rfl | hδ
      · exact (hn hδE).elim
      rcases ZFSet.mem_insert_iff.mp hδ with rfl | hδ
      exacts [fun _ h ↦ h, ((S.κ_ord.mem hβ).mem (ZFSet.mem_insert _ _)).isTransitive _ hδ]
    let s : CSIterSucc.Stage := ⟨M, _, S, β, hβ, ZFSet.mem_insert_of_mem _ hγ, G, hG⟩
    have hK := csIter_generic_restrict S (ZFSet.mem_insert_of_mem κ hβ)
      (ZFSet.mem_insert_of_mem κ hγ) hsub hG
    obtain ⟨H, hH, he, -⟩ := PartitionForcing.split_full s hK rfl rfl
    rw [hS.tower_restrict hsel hG (ZFSet.mem_insert_of_mem κ hβ) hsub
      (fun ξ hξ hξE ↦ (ZFSet.mem_insert_iff.mp hξ).resolve_left fun e ↦ hn (e ▸ hξE))]
    have he' : M.extend _ hG = (M.extend _ hK).extend _ hH := CTM.eq_of_carrier_eq he
    rw [he']
    exact ((ih β hβγ hβ).2 _ hK).extend (hg β hβ hn hn' _ hK) hH

end TopologyByExample.Forcing.CreatureTower
