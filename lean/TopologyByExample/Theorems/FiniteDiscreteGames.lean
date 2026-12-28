/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoInfiniteDiscreteSubspace
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.ChoquetWinningStrategies

/-!
# Winning the Rothberger game when discrete subspaces are finite

In a Lindelöf space, a target that cannot be covered by a strategy lets us
pick a point and a smaller such target, separated from each other by open
neighbourhoods in both directions. Iteration gives a discrete subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X] [LindelofSpace X]

private theorem smaller_target {S : Set X} (h : ¬Winnable .one S) :
    ∃ x ∈ S, ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ x ∉ U ∧ x ∈ V ∧
      ¬Winnable .one ((S ∩ U) \ V) := by
  have hs : S.Nonempty := ne_empty_iff_nonempty.mp fun he ↦
    h (he.symm ▸ winnable_empty)
  have hx (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∃ y ∈ S, y ∉ U := by
    by_contra! hn
    apply h
    apply winnable_step
    intro C hc
    obtain ⟨V, hv, hxv⟩ := hc.2.2.2 {x} ⟨x, rfl⟩
    refine ⟨{V}, singleton_subset_iff.mpr hv, ⟨V, rfl⟩, ?_⟩
    rw [sUnion_singleton, sdiff_eq_empty.mpr
      (show S ⊆ V from fun y hy ↦ hn V (hc.2.1 _ hv) (hxv rfl) y hy)]
    exact winnable_empty
  choose U ho hu y hy hmiss using hx
  obtain ⟨t, ht, hcov⟩ := isLindelof_univ.elim_countable_subcover U ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hu x⟩)
  obtain ⟨a, ha⟩ := hs
  obtain ⟨b, hb, _⟩ := mem_iUnion₂.mp (hcov (mem_univ a))
  obtain ⟨f, rfl⟩ := ht.exists_eq_range ⟨b, hb⟩
  have hn : ∃ i, ¬Winnable .one (S ∩ U (f i)) := by
    by_contra! he
    apply h
    refine winnable_union he fun z hz ↦ ?_
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := mem_iUnion₂.mp (hcov (mem_univ z))
    exact ⟨i, hz, hi⟩
  obtain ⟨i, hi⟩ := hn
  by_contra! he
  apply hi
  apply winnable_step
  intro C hc
  obtain ⟨V, hv, hxv⟩ := hc.2.2.2 {y (f i)} ⟨_, rfl⟩
  refine ⟨{V}, singleton_subset_iff.mpr hv, ⟨V, rfl⟩, ?_⟩
  rw [sUnion_singleton]
  exact he (y (f i)) (hy _) (U (f i)) V (ho _) (hc.2.1 _ hv) (hmiss _) (hxv rfl)

/-- A loss for every strategy would let us construct an infinite discrete subspace. -/
theorem strategic_of_noInfiniteDiscrete [h : NoInfiniteDiscreteSubspace X] :
    Wins .point .one .history X := by
  suffices Winnable .one (univ : Set X) by
    obtain ⟨F, he, hw⟩ := this
    refine ⟨F, he, fun U hu ↦ ⟨(hw U hu).1, ?_⟩⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨n, V, hv, hx⟩ := (hw U hu).2 x (mem_univ _)
    exact ⟨V, mem_iUnion_of_mem n hv, singleton_subset_iff.mpr hx⟩
  by_contra hn
  let Bad := {S : Set X // ¬Winnable .one S}
  choose x hx U V hu hv hxu hxv hw using fun s : Bad ↦ smaller_target s.property
  let next : Bad → Bad := fun s ↦ ⟨_, hw s⟩
  let S : ℕ → Bad := Nat.rec ⟨univ, hn⟩ fun _ s ↦ next s
  have hs : Antitone (fun n ↦ (S n).val) :=
    antitone_nat_of_succ_le fun _ _ hz ↦ hz.1.1
  let f : ℕ → X := fun n ↦ x (S n)
  have ha {i j : ℕ} (hij : i < j) : f j ∈ U (S i) ∧ f j ∉ V (S i) := by
    have hz : f j ∈ (S (i + 1)).val := hs hij (hx (S j))
    exact ⟨hz.1.2, hz.2⟩
  have hd {i j : ℕ} (hij : i < j) : f i ≠ f j := fun he ↦
    hxu (S i) (show f i ∈ U (S i) from he.symm ▸ (ha hij).1)
  have hi : Injective f := fun _ _ he ↦ le_antisymm
    (le_of_not_gt fun h ↦ hd h he.symm) (le_of_not_gt fun h ↦ hd h he)
  refine infinite_range_of_injective hi (h.out _ ?_)
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨n, rfl⟩
  have ho := (hv (S n)).inter ((finite_Iio n).isOpen_biInter
    (f := fun i ↦ U (S i)) (fun i _ ↦ hu (S i)))
  refine ⟨_, ho, Subset.antisymm ?_ (singleton_subset_iff.mpr ?_)⟩
  · rintro _ ⟨⟨hy, hy'⟩, i, rfl⟩
    rcases lt_trichotomy i n with hl | rfl | hg
    · exact (hxu (S i) (mem_iInter₂.mp hy' i hl)).elim
    · rfl
    exact ((ha hg).2 hy).elim
  exact ⟨⟨hxv (S n), mem_iInter₂.mpr fun _ hlt ↦ (ha hlt).1⟩, mem_range_self n⟩

end TopologyByExample.CoverGames
