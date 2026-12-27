/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Formula
public import TopologyByExample.Forcing.CreatureModel.Interface
public import TopologyByExample.Forcing.CreatureQSet.Class
public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
public import TopologyByExample.Forcing.PartitionForcing.Table

/-!
# Iterands which add an unsplit real and keep the ground reals unbounded

We list the properties of a poset which adds an infinite set of natural numbers that is not split
by any set in the ground model. For the iteration the poset has to satisfy the isomorphism
condition, preserve Souslin trees and localize functions. It also has to be almost bounding: for
each name of a function there is a function `g` in the ground model such that for every infinite set
`A` in the ground model some stronger condition forces that the named function is at most `g`
infinitely often in `A`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FiniteNorm

open TransitiveModel PartitionForcing PartitionForcing.Different BoundedQSet ProperIteration
open CreatureQSet hiding Avoiding

/-- For each name of a function there is a function `g` in the model such that for every infinite
set `A` in the model some stronger condition forces that the named function is at most `g`
infinitely often in `A`. -/
def AlmostBounding (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) : Prop :=
  ∀ p ∈ Q.P, ∀ D, Table Q p ZFSet.omega D → ∃ g ∈ omegaFunsIn V, ∀ A ∈ V, IsInfiniteSubOmega A →
    ∃ q, Q.Le q p ∧ ∀ m ∈ ZFSet.omega.{u}, ∀ s, Q.Le s q → ∃ t, Q.Le t s ∧
      ∃ n ∈ A, m ∈ n ∧ ∃ x, ZFSet.pair t (ZFSet.pair n x) ∈ D ∧ x ⊆ apply g n

/-- The extensions contain an infinite set of natural numbers which is almost contained in or almost
disjoint from each set of the model. -/
def AddsUnsplit (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H), ∃ R ∈ (N.extend Q hH).carrier, IsInfiniteSubOmega R ∧
    ∀ A ∈ N.carrier, AlmostSubset R A ∨ ∃ m ∈ ZFSet.omega.{u}, ∀ n ∈ R, m ∈ n → n ∉ A

/-- The properties of an iterand which adds an unsplit real. -/
structure IsUnsplitIterand {M : Set ZFSet.{u}} [TransitiveModel M] (𝒲 : WidthClass M)
    (𝓑 : (ℕ → ℕ) → Prop) (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop where
  isPicIn : IsPicIn N.carrier Q
  almostBounding : AlmostBounding N.carrier Q
  souslin : PreservesSouslin N Q
  localizes : ∀ H (hH : IsGeneric Q H), LocalizesIn 𝒲 𝓑 N.carrier (N.extend Q hH).carrier
  unsplit : AddsUnsplit N Q

/-- An iteration of length `ω₂` whose iterands add unsplit reals. -/
structure UnsplitIteration (M : CTM.{u}) (𝒲 : WidthClass M.carrier) (𝓑 : (ℕ → ℕ) → Prop) where
  /-- The iteration. -/
  T : CSIterSpec M (aleph2In M.carrier)
  supplies : Supplies T (IsUnsplitIterand 𝒲 𝓑)
  small : ∀ γ, ∀ P : ForcingPoset M.carrier, HasAleph2CC M.carrier P →
    P.P ⊆ PartitionForcing.Small M.carrier →
      T.stageB γ P.P P.le ⊆ PartitionForcing.Small M.carrier

/-- A poset given by one formula in all larger models can be iterated. -/
noncomputable def UnsplitIteration.ofDescribed {M : CTM.{u}} {𝒲 : WidthClass M.carrier}
    {𝓑 : (ℕ → ℕ) → Prop} (E : Described M.carrier) (hs : E.X ⊆ PartitionForcing.Small M.carrier)
    (hi : HasInjectionIn M.carrier E.X (aleph1In M.carrier))
    (h : ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) {d g : ZFSet.{u}} (hd : d ∈ N.carrier)
      (hg : g ∈ N.carrier), IsUnsplitIterand 𝒲 𝓑 N (E.poset N.carrier hN hd hg)) :
    UnsplitIteration M 𝒲 𝓑 where
  T := E.spec (empty_mem M.carrier)
  supplies := E.supplies_spec _ h
  small _ _ hcc hP := E.names_small hcc hP hs hi

end TopologyByExample.Forcing.FiniteNorm
