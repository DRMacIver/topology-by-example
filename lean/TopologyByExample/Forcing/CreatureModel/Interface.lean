/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Mixed
public import TopologyByExample.Forcing.CreatureModel.QSet
public import TopologyByExample.Forcing.Iteration.Iterand.SmallNames
public import TopologyByExample.Forcing.PartitionForcing.Different.Wide

/-!
# Posets which split the graphs of a family of functions

Let `x` be a sequence of `ω₁` functions which avoids the slaloms of a given width. We list the
properties of a poset which adds a set containing almost all points of the graphs of the functions
with index in a given set `Y`, and almost no points of the other graphs. The poset is uniformly
defined in all larger models. The preservation properties hold in all of them, and the splitting
property holds in the models in which `x` still avoids slaloms. It is enough that `x` avoids the
slaloms of a smaller width `s'` in the larger model; this follows if functions are localized.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CreatureModel

open TransitiveModel PartitionForcing PartitionForcing.Different BoundedQSet ProperIteration
open CreatureQSet hiding Avoiding

/-- A family of functions and a uniformly defined poset which splits the graphs of the functions
according to a set of indices. -/
structure SplittingPoset (M : CTM.{u}) where
  /-- The poset, for a set given by a bookkeeping function and a generic filter. -/
  E : Iterand.Described M.carrier
  /-- The class of the widths of slaloms. -/
  𝒲 : WidthClass M.carrier
  /-- The class of the bounds of functions. -/
  𝓑 : (ℕ → ℕ) → Prop
  /-- The bound of the functions in the family. -/
  P : ℕ → ℕ
  /-- The width of the slaloms which the family avoids in the first model. -/
  s : ℕ → ℕ
  /-- The width of the slaloms which the family avoids in the larger models. -/
  s' : ℕ → ℕ
  /-- The width used for localization. -/
  c : ℕ → ℕ
  /-- The family of functions. -/
  x : ZFSet.{u}
  small : E.X ⊆ PartitionForcing.Small M.carrier
  size : HasInjectionIn M.carrier E.X (aleph1In M.carrier)
  bound_width : ∀ b, 𝓑 b → ∃ φ, Width M.carrier b φ
  bound_pow : ∀ b, 𝓑 b → 𝓑 fun n ↦ 2 ^ b n
  bound_P : 𝓑 P
  width_s' : ∃ δ, Width M.carrier s' δ
  width_c : ∃ γ, Width M.carrier c γ
  grows : Grows c
  one_le_c : ∀ n, 1 ≤ c n
  wide : 𝒲.Wide c
  one_le_s' : ∀ n, 1 ≤ s' n
  mul_le : ∀ n, s' n * c n ≤ s n
  family : IsFamily M.carrier P x
  avoiding : CreatureQSet.Avoiding M.carrier s x
  isPicIn : ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) {d g : ZFSet.{u}} (hd : d ∈ N.carrier)
    (hg : g ∈ N.carrier), IsPicIn N.carrier (E.poset N.carrier hN hd hg)
  bounding : ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) {d g : ZFSet.{u}} (hd : d ∈ N.carrier)
    (hg : g ∈ N.carrier), GivesBounding N (E.poset N.carrier hN hd hg)
  souslin : ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) {d g : ZFSet.{u}} (hd : d ∈ N.carrier)
    (hg : g ∈ N.carrier), PreservesSouslin N (E.poset N.carrier hN hd hg)
  localizes : ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) {d g : ZFSet.{u}} (hd : d ∈ N.carrier)
    (hg : g ∈ N.carrier), ∀ H (hH : IsGeneric (E.poset N.carrier hN hd hg) H),
      LocalizesIn 𝒲 𝓑 N.carrier (N.extend _ hH).carrier
  meagre : ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) {d g : ZFSet.{u}} (hd : d ∈ N.carrier)
    (hg : g ∈ N.carrier), aleph1In N.carrier = aleph1In M.carrier →
      CreatureQSet.Avoiding N.carrier s' x → MakesMeagre N (E.poset N.carrier hN hd hg)
  splits : ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) {d g : ZFSet.{u}} (hd : d ∈ N.carrier)
    (hg : g ∈ N.carrier), aleph1In N.carrier = aleph1In M.carrier →
      CreatureQSet.Avoiding N.carrier s' x → ∀ H (hH : IsGeneric (E.poset N.carrier hN hd hg) H),
        ∃ D ∈ (N.extend _ hH).carrier,
          Splits (aleph1In M.carrier) x D (target (aleph1In M.carrier) d g)

namespace SplittingPoset

variable {M : CTM.{u}} (F : SplittingPoset M)

/-- The family still avoids slaloms in each larger model with the same `ω₁` over which functions are
localized by the first model. -/
theorem avoiding_extend {W : Set ZFSet.{u}} [TransitiveModel W] (hW : M.carrier ⊆ W)
    (h1 : aleph1In W = aleph1In M.carrier) (hL : LocalizesIn F.𝒲 F.𝓑 M.carrier W) :
    CreatureQSet.Avoiding W F.s' F.x := by
  obtain ⟨π, hπ⟩ := F.bound_width _ F.bound_P
  obtain ⟨γ, hγ⟩ := F.width_c
  obtain ⟨δ, hδ⟩ := F.width_s'
  exact F.avoiding.extend F.family hπ (fun _ h ↦ h) hW h1 hL F.bound_pow F.bound_P hγ F.grows
    F.one_le_c F.wide hδ F.mul_le

end SplittingPoset

end TopologyByExample.Forcing.CreatureModel
