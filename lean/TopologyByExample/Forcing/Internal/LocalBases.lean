/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.SmallClosures

/-!
# Simultaneous local bases

A pointwise proof of first countability need not provide a simultaneous
assignment. Keep the assignment as data, and use Choice explicitly to
obtain one. Above a small set of points only a small family of opens
is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

/-- A whole assignment of countable neighbourhood bases in the model. -/
structure LocalBases {M : Set ZFSet.{u}} [TransitiveZF M] (S : Space M) where
  /-- The function taking a point to its base. -/
  bases : Map M S.carrier (powersetIn M S.opens)
  /-- The base at each point is countable. -/
  countable : ∀ x ∈ S.carrier, IsCountableIn M (apply bases.graph x)
  /-- Every member is a neighbourhood of the given point. -/
  contains : ∀ x ∈ S.carrier, ∀ U ∈ apply bases.graph x, x ∈ U
  /-- These neighbourhoods refine every open neighbourhood of the point. -/
  refines : ∀ x ∈ S.carrier, ∀ U ∈ S.opens, x ∈ U → ∃ V ∈ apply bases.graph x, V ⊆ U

namespace LocalBases

variable {M : Set ZFSet.{u}} [TransitiveZF M] {S : Space M} (b : LocalBases S)
  {x U C : ZFSet.{u}}

theorem open_mem (hx : x ∈ S.carrier) (hu : U ∈ apply b.bases.graph x) : U ∈ S.opens :=
  ((mem_powersetIn S.opens_mem).mp (b.bases.maps hx)).2 hu

include b in
theorem firstCountable : FirstCountable M S.carrier S.opens :=
  fun x hx ↦ ⟨_, b.bases.maps hx, b.countable x hx, b.contains x hx, b.refines x hx⟩

/-- The union of the chosen bases over a set of points. -/
def over (C : ZFSet.{u}) := ZFSet.sUnion (ran (restrict b.bases.graph C))

theorem mem_over (hc : C ⊆ S.carrier) :
    U ∈ b.over C ↔ ∃ x ∈ C, U ∈ apply b.bases.graph x :=
  mem_sUnion_ran_restrict b.bases.func hc

theorem over_mem (hc : C ∈ M) : b.over C ∈ M :=
  sUnion_mem (ran_mem (restrict_mem b.bases.mem hc))

theorem over_subset (hc : C ⊆ S.carrier) : b.over C ⊆ S.opens := by
  intro U hu
  obtain ⟨x, hx, hu⟩ := (b.mem_over hc).mp hu
  exact b.open_mem (hc hx) hu

theorem over_mono {D : ZFSet.{u}} (hc : C ⊆ D) (hd : D ⊆ S.carrier) : b.over C ⊆ b.over D := by
  intro U hu
  obtain ⟨x, hx, hu⟩ := (b.mem_over (fun _ h ↦ hd (hc h))).mp hu
  exact (b.mem_over hd).mpr ⟨x, hc hx, hu⟩

end LocalBases

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S : Space M} {C : ZFSet.{u}}

theorem FirstCountable.bases (h : FirstCountable M S.carrier S.opens) :
    Nonempty (LocalBases S) := by
  obtain ⟨b, hb⟩ := Map.select S.carrier_mem (powersetIn_mem S.opens_mem) h
  exact ⟨⟨b, fun x hx ↦ (hb x hx).1, fun x hx ↦ (hb x hx).2.1, fun x hx ↦ (hb x hx).2.2⟩⟩

theorem LocalBases.small_over (b : LocalBases S) (hc : C ∈ M) (hs : C ⊆ S.carrier)
    (h : Small M C) : Small M (b.over C) := by
  refine h.sUnion_ran hc (restrict_mem b.bases.mem hc)
    (isFunc_restrict_of_subset b.bases.func hs) fun x hx ↦ ?_
  rw [apply_restrict (isFunction_of_isFunc b.bases.func)
    ((dom_eq_of_isFunc b.bases.func).symm ▸ hs hx) hx]
  exact small_of_countable (trans (powersetIn_mem S.opens_mem) (b.bases.maps (hs hx)))
    (b.countable x (hs hx))

/-- The centres of any countable collection of these neighbourhoods
can all be found before a single stage. -/
theorem LocalBases.bounded (b : LocalBases S) (s : Stages M S.carrier)
    (hc : C ∈ M) (hs : C ⊆ b.over s.total) (h : IsCountableIn M C) :
    ∃ α ∈ aleph1In M, C ⊆ b.over (s.before α) := by
  have ht := ((mem_powersetIn S.carrier_mem).mp s.part).2
  obtain ⟨α, ha, he⟩ := exists_countable_bound hc h
    (R := fun U β ↦ ∃ x ∈ apply s.sets.graph β, U ∈ apply b.bases.graph x)
    (by in_model [s.sets.mem, b.bases.mem]) (by
      intro U hu
      obtain ⟨x, hx, hu⟩ := (b.mem_over ht).mp (hs hu)
      obtain ⟨β, hb, hx⟩ := s.mem_total.mp hx
      exact ⟨β, hb, x, hx, hu⟩)
  have hb : s.before α ⊆ S.carrier := by
    intro x hx
    obtain ⟨β, hβ, hx⟩ := (s.mem_before ha).mp hx
    exact ht (s.mem_total.mpr ⟨β, isOrdinal_aleph1In.mem_trans hβ ha, hx⟩)
  refine ⟨α, ha, fun U hu ↦ ?_⟩
  obtain ⟨β, hβ, x, hx, hu⟩ := he U hu
  exact (b.mem_over hb).mpr ⟨x, (s.mem_before ha).mpr ⟨β, hβ, hx⟩, hu⟩

end TopologyByExample.Forcing.Internal
