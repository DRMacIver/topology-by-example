/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Closure
public import TopologyByExample.Forcing.Internal.Separation
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Separating families of subsets by complete normality

Suppose every point of each member has a neighbourhood missing all the other
members. Then any internal partition of the indices gives two separated sets,
so a completely normal space supplies open neighbourhoods separating them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M]

/-- An indexed family of nonempty sets, each relatively open in the union and
disjoint from all the others. -/
structure IsolatedFamily (S : Space M) (I : ZFSet.{u}) where
  index_mem : I ∈ M
  /-- The defining relation between indices and points. -/
  rel : ZFSet.{u} → ZFSet.{u} → Prop
  definable : Definable2 M rel
  realize : ∀ i ∈ I, ∃ x ∈ S.carrier, rel i x
  isolates : ∀ {i x}, i ∈ I → x ∈ S.carrier → rel i x →
    ∃ U ∈ S.opens, x ∈ U ∧ ∀ j ∈ I, ∀ y ∈ U, rel j y → j = i

namespace IsolatedFamily

variable {S : Space M} {I x H J : ZFSet.{u}} (p : IsolatedFamily S I)

/-- The points in any of the classes with an index in the given set. -/
def over (p : IsolatedFamily S I) (H : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ η ∈ H, p.rel η x) S.carrier

theorem mem_over : x ∈ p.over H ↔ x ∈ S.carrier ∧
    ∃ η ∈ H, p.rel η x := ZFSet.mem_sep

theorem over_mem (hH : H ∈ M) : p.over H ∈ powersetIn M S.carrier :=
  (mem_powersetIn S.carrier_mem).mpr ⟨by
    unfold over
    have hx := S.carrier_mem
    exact sep_mem_of_definable (by zfdef [p.definable]) hx, ZFSet.sep_subset⟩

/-- Disjoint collections of indices yield separated sets. -/
theorem not_adherent_over (hH : H ⊆ I) (hJ : J ⊆ I)
    (hd : ∀ η ∈ H, η ∉ J) : ∀ x ∈ p.over H, ¬ Adherent S.opens (p.over J) x := by
  intro x hx ha
  obtain ⟨hx, η, hη, h⟩ := p.mem_over.mp hx
  obtain ⟨U, hu, hxu, he⟩ := p.isolates (hH hη) hx h
  obtain ⟨y, hy, hyu⟩ := ha U hu hxu
  obtain ⟨-, ξ, hξ, h⟩ := p.mem_over.mp hy
  exact hd η hη (he ξ (hJ hξ) y hyu h ▸ hξ)

/-- Separate an arbitrary set of indices from its complement. -/
theorem separates_over (hn : CompletelyNormal M S.carrier S.opens)
    (hH : H ∈ powersetIn M (I)) :
    Separates S.opens (p.over H) (p.over (I \ H)) := by
  obtain ⟨hH, hs⟩ := (mem_powersetIn p.index_mem).mp hH
  have hc : I \ H ⊆ I := fun _ h ↦ (ZFSet.mem_sdiff.mp h).1
  exact hn _ (p.over_mem hH) _ (p.over_mem (sdiff_mem p.index_mem hH))
    (p.not_adherent_over hc hs fun _ h ↦ (ZFSet.mem_sdiff.mp h).2)
    (p.not_adherent_over hs hc fun _ h h' ↦ (ZFSet.mem_sdiff.mp h').2 h)

end IsolatedFamily

end TopologyByExample.Forcing.Internal
