/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LongMixedTower.WideNames
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.PPoint.CH

/-!
# A schedule of ω₂ blocks of size ℵ₃

Enumerate the pairs of a block number and an index by repeatedly taking an unused pair
in the first incomplete block. There must be a first stage at which no pair is left.
This gives a length of size ℵ₃ and cofinality ℵ₂ in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PaddedMartin

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- The block and index of each stage in an iteration. -/
structure Blocks (N : Set ZFSet.{u}) [TransitiveModel N] where
  /-- Length. -/
  L : ZFSet.{u}
  /-- Graph of the enumeration. -/
  f : ZFSet.{u}
  mem : L ∈ N
  ord : ZFSet.IsOrdinal L
  size : HasInjectionIn N L (aleph3In N)
  graph : f ∈ N
  func : ZFSet.IsFunc L (ZFSet.prod (aleph2In N) (aleph3In N)) f
  onto : ∀ i ∈ aleph2In N, ∀ j ∈ aleph3In N, ∃ α ∈ L, ZFSet.pair α (ZFSet.pair i j) ∈ f
  mono : ∀ α ∈ L, ∀ β ∈ L, ∀ i j k l : ZFSet.{u}, ZFSet.pair α (ZFSet.pair i j) ∈ f →
    ZFSet.pair β (ZFSet.pair k l) ∈ f → i ∈ k → α ∈ β

private def NextPair (a b α r x : ZFSet.{u}) : Prop :=
  (∀ ξ ∈ α, ZFSet.pair ξ x ∉ r) ∧
    ∃ i ∈ a, ∃ j ∈ b, x = ZFSet.pair i j ∧
      ∀ k ∈ i, ∀ l ∈ b, ∃ ξ ∈ α, ZFSet.pair ξ (ZFSet.pair k l) ∈ r

/-- There is such a schedule in every transitive model. -/
theorem exists_blocks : Nonempty (Blocks N) := by
  let a := aleph2In N
  let b := aleph3In N
  let X := ZFSet.prod a b
  let κ := cardSuccIn N b
  have ha : a ∈ N := aleph2In_mem
  have hb : b ∈ N := aleph3In_mem
  have hX := prod_mem ha hb
  have hκ := cardSuccIn_mem hb
  have ho := isOrdinal_cardSuccIn hb
  have ha0 : ∅ ∈ a := omega_subset_alephNatIn 2 ZFSet.omega_zero
  have hb0 : ∅ ∈ b := omega_subset_alephNatIn 3 ZFSet.omega_zero
  have hdef : Definable3 N (NextPair a b) := by
    unfold NextPair
    zfdef
  obtain ⟨f, hf, hff, hr⟩ := exists_recursion_of_definable hκ ho hX
    (ZFSet.pair_mem_prod.mpr ⟨ha0, hb0⟩) hdef
  have hfn := isFunction_of_isFunc hff
  let Done := fun (α : ZFSet.{u}) ↦ ∀ x ∈ X, ∃ ξ ∈ α, ZFSet.pair ξ x ∈ f
  have hnext (α) (hα : α ∈ κ) (hn : ¬ Done α) :
      NextPair a b α (restrict f α) (apply f α) := by
    apply hr _ hα
    let S := ZFSet.sep (fun i ↦ ∃ j ∈ b, ∀ ξ ∈ α, ZFSet.pair ξ (ZFSet.pair i j) ∉ f) a
    have hne : S ≠ ∅ := by
      unfold Done at hn
      push Not at hn
      obtain ⟨x, hx, h⟩ := hn
      obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp hx
      exact fun he ↦ ZFSet.notMem_empty i (he ▸ ZFSet.mem_sep.mpr ⟨hi, j, hj, h⟩)
    obtain ⟨i, hi, hmin⟩ := ZFSet.regularity S hne
    obtain ⟨hia, j, hj, h⟩ := ZFSet.mem_sep.mp hi
    refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hia, hj⟩, fun ξ hξ he ↦
      h ξ hξ (pair_mem_restrict.mp he).1, i, hia, j, hj, rfl, fun k hk l hl ↦ ?_⟩
    by_contra! he
    have hk' := isOrdinal_aleph2In.isTransitive _ hia hk
    have hks : k ∈ S := ZFSet.mem_sep.mpr ⟨hk', l, hl, fun ξ hξ hx ↦
      he ξ hξ (pair_mem_restrict.mpr ⟨hx, hξ⟩)⟩
    exact ZFSet.notMem_empty k (hmin ▸ ZFSet.mem_inter.mpr ⟨hks, hk⟩)
  have hne : ZFSet.sep Done κ ≠ ∅ := by
    intro he
    have hdiff {α β x} (hα : α ∈ κ) (hβα : β ∈ α) (hαx : ZFSet.pair α x ∈ f)
        (hβx : ZFSet.pair β x ∈ f) : False := by
      have hn : ¬ Done α := fun h ↦ ZFSet.notMem_empty α (he ▸ ZFSet.mem_sep.mpr ⟨hα, h⟩)
      exact (hnext α hα hn).1 β hβα (pair_mem_restrict.mpr
        ⟨(apply_eq_of_mem hfn hαx).symm ▸ hβx, hβα⟩)
    have hi : HasInjectionIn N κ X := by
      refine ⟨f, hf, hff, fun α hα β hβ x _ hx hy ↦ ?_⟩
      rcases (ho.mem hα).mem_trichotomous (ho.mem hβ) with h | h | h
      · exact (hdiff hβ h hy hx).elim
      · exact h
      · exact (hdiff hα h hx hy).elim
    have hab : a ⊆ b := isOrdinal_aleph3In.isTransitive _
      (mem_cardSuccIn_of_isOrdinal ha isOrdinal_aleph2In)
    exact not_hasInjectionIn_cardSuccIn hb (hasInjectionIn_trans hκ hX hb hi
      (hasInjectionIn_trans hX (prod_mem hb hb) hb (hasInjectionIn_prod_map ha hb hb hb
        (hasInjectionIn_of_subset ha hab) (hasInjectionIn_refl hb))
        (hasInjectionIn_card_prod_self hb isCardinalIn_aleph3In (omega_subset_alephNatIn 3))))
  obtain ⟨L, hL, hmin⟩ := ZFSet.regularity _ hne
  obtain ⟨hL, hd⟩ := ZFSet.mem_sep.mp hL
  have hsub := ho.isTransitive L hL
  have hf' := PPointConstruction.restrict_function hff hsub
  refine ⟨L, restrict f L, trans hκ hL, ho.mem hL,
    hasInjectionIn_of_mem_cardSuccIn hb hL, restrict_mem hf (trans hκ hL), hf',
    fun i hi j hj ↦ ?_, fun α hα β hβ i j k l hx hy hik ↦ ?_⟩
  · obtain ⟨α, hα, hp⟩ := hd _ (ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩)
    exact ⟨_, hα, pair_mem_restrict.mpr ⟨hp, hα⟩⟩
  · have aux {α} (h : α ∈ L) := hnext α (hsub h) fun hd ↦
      ZFSet.notMem_empty α (hmin ▸ ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr ⟨hsub h, hd⟩, h⟩)
    have hx := (pair_mem_restrict.mp hx).1
    have hy := (pair_mem_restrict.mp hy).1
    obtain ⟨k', _, l', _, he, hall⟩ := (aux hβ).2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((apply_eq_of_mem hfn hy).symm.trans he)
    obtain ⟨γ, hγ, hγx⟩ := hall i hik j (ZFSet.pair_mem_prod.mp
      (ZFSet.pair_mem_prod.mp (hff.1 hx)).2).2
    rcases ((ho.mem hL).mem hα).mem_trichotomous (((ho.mem hL).mem hβ).mem hγ) with h | rfl | h
    · exact (ho.mem (hsub hβ)).isTransitive.mem_trans h hγ
    · exact hγ
    · exact ((aux hα).1 γ h (pair_mem_restrict.mpr ⟨(apply_eq_of_mem hfn hx).symm ▸
        (pair_mem_restrict.mp hγx).1, h⟩)).elim

end TopologyByExample.Forcing.PaddedMartin
