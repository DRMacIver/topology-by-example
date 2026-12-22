/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureModel.Instance
public import TopologyByExample.Forcing.FiniteNorm.AlternateModel
import TopologyByExample.Forcing.CreatureTower.Facts
import TopologyByExample.Forcing.CreatureQSet.Proper
import all TopologyByExample.Forcing.CreatureQSet.Params
import all TopologyByExample.Forcing.CreatureTower.Described

/-!
# Posets of trees and iterands which add unsplit reals

The posets of trees split the graphs of a family of functions and localize functions for explicit
classes of widths and bounds. If over each model of GCH there is an iteration for these classes
whose iterands add unsplit reals, then `𝔟 = cov(ℳ) = ℵ₁ < 𝔰` is consistent with an uncountable
`Q`-set, both with and without Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FiniteNorm

open TransitiveModel PartitionForcing PartitionForcing.Different BoundedQSet ProperIteration
open CreatureTower CreatureQSet CreatureModel

/-- The posets of trees are splitting posets which localize functions for the widths and bounds of
their parameters. -/
theorem exists_splittingPoset_widths {M : CTM.{u}} (D : Params M.carrier) :
    ∃ F : SplittingPoset M, F.𝒲 = widths M.carrier ∧ F.𝓑 = CreatureQSet.Bound M.carrier := by
  have h := treeFacts D
  obtain ⟨s, hs⟩ := exists_width_of_primrec (V := M.carrier) Num.primrec_s'
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hF := finSeqs_mem_of_mem (M := M.carrier) hω
  have hI (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) {c g : ZFSet.{u}} (hc : c ∈ N.carrier)
      (hg : g ∈ N.carrier) : target (aleph1In M.carrier) c g ∈ N.carrier :=
    target_mem (hN aleph1In_mem) hc hg
  have hωi : IsInfiniteSubOmega ZFSet.omega.{u} := ⟨fun _ h ↦ h, fun n hn ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨_, zfNat_mem_omega (n + 1), zfNat_mem_iff.mpr (Nat.lt_succ_self n)⟩⟩
  have h1 (n : ℕ) : 1 ≤ Num.s' n := (Nat.le_add_left 1 n).trans (Num.lt_s' n)
  exact ⟨{
    E := fullDescribed D hs
    𝒲 := widths M.carrier
    𝓑 := CreatureQSet.Bound M.carrier
    P := Num.P
    s := Num.s
    s' := Num.s'
    c := Num.s'
    x := D.x
    small := fun t ht ↦ small_trans (finSeqs_mem_heredCardLtIn aleph2In_mem aleph2_regular
      omega_mem_aleph2 omega_small) (Params.full_sub ht)
    size := hasInjectionIn_trans Params.full_mem hF aleph1In_mem
      (hasInjectionIn_of_subset Params.full_mem Params.full_sub)
        (hasInjectionIn_trans hF hω aleph1In_mem isCountableIn_finSeqs_omega
          (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1)))
    bound_width := fun _ hb ↦ hb.1
    bound_pow := fun _ hb ↦ hb.pow
    bound_P := bound_P
    width_s' := ⟨s, hs⟩
    width_c := ⟨s, hs⟩
    grows := grows_s'
    one_le_c := h1
    wide := wide_s'
    one_le_s' := h1
    mul_le := fun n ↦ (Num.s'_mul n).le
    family := D.family
    avoiding := D.avoiding
    isPicIn := fun N hN _ _ hc hg ↦ h.isPicIn N hN omega_mem (hI N hN hc hg)
    bounding := fun N hN _ _ hc hg ↦ Params.poset_bounding hN omega_mem (hI N hN hc hg)
    souslin := fun N hN _ _ hc hg ↦ h.souslin N hN omega_mem (hI N hN hc hg)
    localizes := fun N hN _ _ hc hg ↦ h.localizes N hN omega_mem (hI N hN hc hg) _
      fun _ hb ↦ hb.prod_le.mono fun _ h _ ↦ h
    meagre := fun N hN _ _ hc hg h1 hx ↦
      h.meagre N hN omega_mem (hI N hN hc hg) ⟨h1, hx⟩ hωi
    splits := fun N hN _ _ hc hg h1 hx H hH ↦ by
      obtain ⟨Δ, hΔ, h'⟩ := h.splits N hN omega_mem (hI N hN hc hg) ⟨h1, hx⟩ hωi H hH
      exact ⟨Δ, hΔ, fun l hl ↦ (h'.2 l hl).mono fun j hj ↦ hj (zfNat_mem_omega j)⟩ }, rfl, rfl⟩

private theorem exists_pair (hU : ∀ M : CTM.{u}, GCHIn M.carrier →
    Nonempty (UnsplitIteration M (widths M.carrier) (CreatureQSet.Bound M.carrier))) (M : CTM.{u})
    (hGCH : GCHIn M.carrier) : ∃ F : SplittingPoset M, Nonempty (UnsplitIteration M F.𝒲 F.𝓑) := by
  obtain ⟨D⟩ := exists_params (gchIn_implies_chIn hGCH)
  obtain ⟨F, h1, h2⟩ := exists_splittingPoset_widths D
  exact ⟨F, h1 ▸ h2 ▸ hU M hGCH⟩

/-- If iterands which add unsplit reals exist over models of GCH, then it is consistent that
`𝔟 = cov(ℳ) = ℵ₁ < 𝔰` with `2^ℵ₁ = 𝔠`, and that there are an uncountable `Q`-set and a Souslin
tree. -/
theorem _root_.TopologyByExample.Forcing.UniverseProfile.realised_qSet_unsplit_of_iterands
    (hU : ∀ M : CTM.{u}, GCHIn M.carrier →
      Nonempty (UnsplitIteration M (widths M.carrier) (CreatureQSet.Bound M.carrier))) :
    (UniverseProfile.withQSet false false true false true false false false).Realised.{u} :=
  UniverseProfile.realised_qSet_unsplit_of (exists_pair hU)

/-- If iterands which add unsplit reals exist over models of GCH, then it is consistent that
`𝔟 = cov(ℳ) = ℵ₁ < 𝔰` with `2^ℵ₁ = 𝔠`, and that there is an uncountable `Q`-set and there are no
Souslin trees. -/
theorem _root_.TopologyByExample.Forcing.UniverseProfile.realised_qSet_unsplit_noSouslin_of_iterands
    (hU : ∀ M : CTM.{u}, GCHIn M.carrier →
      Nonempty (UnsplitIteration M (widths M.carrier) (CreatureQSet.Bound M.carrier))) :
    (UniverseProfile.withQSet false false true false true false false true).Realised.{u} :=
  UniverseProfile.realised_qSet_unsplit_noSouslin_of (exists_pair hU)

end TopologyByExample.Forcing.FiniteNorm
