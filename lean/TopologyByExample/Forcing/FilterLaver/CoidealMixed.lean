/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterLaver.CoidealReal
public import TopologyByExample.Forcing.FilterLaver.CoidealSequential
public import TopologyByExample.Forcing.FilterLaver.CoidealLaver
public import TopologyByExample.Forcing.FilterLaver.CoidealSouslin
public import TopologyByExample.Forcing.Model.Sections
public import TopologyByExample.Forcing.ProperIteration.Alternate

/-!
# One forcing for two selective coideals

Two selective coideals give a family of coideals: the first is used at the finite sequences of
even length, and the second at those of odd length. The values of the generic real at the even
places are then almost contained in each set which meets the members of the first coideal in
members, and the values at the odd places in each set which does so for the second. In particular
one forcing with the Laver property, which satisfies the isomorphism condition and preserves
Souslin trees, can fill a sequential family and prolong a tower with a given selective coideal at
the same time.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CoidealTree

open TransitiveModel Mathias ProperPreservation CreatureTower ProperIteration

section Family

variable {N : Set ZFSet.{u}} [TransitiveModel N] {A H H' t : ZFSet.{u}}

/-- The family with the coideal `H` at the sequences of even length and `H'` at the others. -/
noncomputable def mixed (N : Set ZFSet.{u}) [TransitiveModel N] (H H' : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun t A ↦ (dom t ∈ evens ZFSet.omega → A ∈ H) ∧
    (dom t ∉ evens ZFSet.omega → A ∈ H')) (finSeqs ZFSet.omega) (powersetIn N ZFSet.omega)

/-- The members of the coideals of the mixed family. -/
theorem mem_sec_mixed (hH : Coideal N H) (hH' : Coideal N H') (ht : t ∈ finSeqs ZFSet.omega) :
    A ∈ sectionOf (mixed N H H') t ↔ (dom t ∈ evens ZFSet.omega → A ∈ H) ∧
      (dom t ∉ evens ZFSet.omega → A ∈ H') := by
  refine mem_sectionOf.trans (ZFSet.mem_pairSep.trans ⟨?_, fun h ↦ ⟨t, ht, A, ?_, rfl, h⟩⟩)
  · rintro ⟨_, -, _, -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  · by_cases he : dom t ∈ evens ZFSet.omega
    · exact (mem_powersetIn omega_mem).mpr ⟨trans hH.mem (h.1 he), (hH.inf A (h.1 he)).1⟩
    · exact (mem_powersetIn omega_mem).mpr ⟨trans hH'.mem (h.2 he), (hH'.inf A (h.2 he)).1⟩

/-- The coideal at a sequence of even length is the first one. -/
theorem sec_mixed_even (hH : Coideal N H) (hH' : Coideal N H') (ht : t ∈ finSeqs ZFSet.omega)
    (he : dom t ∈ evens ZFSet.omega) : sectionOf (mixed N H H') t = H :=
  ZFSet.ext fun _ ↦ (mem_sec_mixed hH hH' ht).trans
    ⟨fun h ↦ h.1 he, fun h ↦ ⟨fun _ ↦ h, fun h ↦ (h he).elim⟩⟩

/-- The coideal at a sequence of odd length is the second one. -/
theorem sec_mixed_odd (hH : Coideal N H) (hH' : Coideal N H') (ht : t ∈ finSeqs ZFSet.omega)
    (he : dom t ∉ evens ZFSet.omega) : sectionOf (mixed N H H') t = H' :=
  ZFSet.ext fun _ ↦ (mem_sec_mixed hH hH' ht).trans
    ⟨fun h ↦ h.2 he, fun h ↦ ⟨fun h ↦ (he h).elim, fun _ ↦ h⟩⟩

/-- Two selective coideals give a family of selective coideals. -/
theorem family_mixed (hH : Coideal N H) (hH' : Coideal N H') : Family N (mixed N H H') where
  mem := by
    have h1 := hH.mem
    have h2 := hH'.mem
    have h3 : evens ZFSet.omega.{u} ∈ N := evens_mem omega_mem
    exact pairSep_mem (by zfdef) (finSeqs_mem_of_mem omega_mem) (powersetIn_mem omega_mem)
  coideal t ht := by
    by_cases he : dom t ∈ evens ZFSet.omega
    · exact (sec_mixed_even hH hH' ht he).symm ▸ hH
    · exact (sec_mixed_odd hH hH' ht he).symm ▸ hH'

/-- There are infinitely many even numbers. -/
theorem evens_inf : IsInfiniteSubOmega (evens ZFSet.omega.{u}) := by
  refine ⟨ZFSet.sep_subset, fun k hk ↦ ?_⟩
  have hk1 := ZFSet.omega_succ hk
  by_cases h : insert k k ∈ evens ZFSet.omega
  · exact ⟨_, h, ZFSet.mem_insert _ _⟩
  · exact ⟨_, (succ_mem_evens hk1 (ZFSet.omega_succ hk1)).mpr h,
      ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)⟩

/-- There are infinitely many odd numbers. -/
theorem odds_inf : IsInfiniteSubOmega (ZFSet.omega.{u} \ evens ZFSet.omega) := by
  refine ⟨fun _ h ↦ (ZFSet.mem_sdiff.mp h).1, fun k hk ↦ ?_⟩
  have hk1 := ZFSet.omega_succ hk
  by_cases h : insert k k ∈ evens ZFSet.omega
  · exact ⟨_, ZFSet.mem_sdiff.mpr ⟨ZFSet.omega_succ hk1, fun h' ↦
      (succ_mem_evens hk1 (ZFSet.omega_succ hk1)).mp h' h⟩,
      ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)⟩
  · exact ⟨_, ZFSet.mem_sdiff.mpr ⟨hk1, h⟩, ZFSet.mem_insert _ _⟩

end Family

variable (M : CTM.{u}) {H o v : ZFSet.{u}}

/-- **One step for a sequential family and a selective coideal.** For a sequential family `v` and a
selective coideal `H` there is a forcing with the Laver property which satisfies the isomorphism
condition and preserves Souslin trees. It fills `v`, and it adds an infinite set which is almost
contained in each set of the ground model which meets the members of `H` in members. -/
theorem exists_step (hs : IsSequentialIn M.carrier o v) (ho : o ∈ M.carrier) (hv : v ∈ M.carrier)
    (hne : o.Nonempty) (hH : Coideal M.carrier H) :
    ∃ P : ForcingPoset M.carrier, IsPicIn M.carrier P ∧ HasLaverProperty P ∧
      ∀ {G : Set ZFSet.{u}} (hG : IsGeneric P G),
        (∀ T ∈ M.carrier, IsBinarySouslinTreeIn M.carrier T →
          IsBinarySouslinTreeIn (M.extend P hG).carrier T) ∧
        IsFilledIn (M.extend P hG).carrier o v ∧
        ∃ X ∈ (M.extend P hG).carrier, IsInfiniteSubOmega X ∧
          ∀ Y ∈ M.carrier, (∀ A ∈ H, A ∩ Y ∈ H) → ∃ l ∈ ZFSet.omega, ∀ k ∈ X, l ∈ k → k ∈ Y := by
  have hP := coideal_positives hs ho hv hne
  have hC := family_mixed hP hH
  have hE : evens ZFSet.omega.{u} ∈ M.carrier := evens_mem omega_mem
  refine ⟨poset hC, poset_isPicIn hC, hasLaverProperty_poset hC, fun {G} hG ↦
    ⟨fun T hT hTS ↦ poset_preserves_souslin M hC hT hTS hG, ?_,
      values G (ZFSet.omega \ evens ZFSet.omega), values_mem M hG (sdiff_mem omega_mem hE),
      values_inf hG odds_inf, fun Y hY h ↦ ?_⟩⟩
  · refine isFilledIn_extend M hG hE evens_inf ho hv fun t ht htE a ha A hA ↦ ?_
    rw [sec_mixed_even hP hH ht htE] at hA ⊢
    exact inter_positives hs ha hA (sectionOf_mem hv (trans ho ha)) fun n _ ↦ mem_sectionOf
  · refine values_almostSubset hG (sdiff_mem omega_mem hE) odds_inf.1 hY fun t ht htE A hA ↦ ?_
    rw [sec_mixed_odd hP hH ht (ZFSet.mem_sdiff.mp htE).2] at hA ⊢
    exact h A hA

end TopologyByExample.Forcing.CoidealTree
