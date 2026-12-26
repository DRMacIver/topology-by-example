/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LevelRefinementPrincipals
public import TopologyByExample.Theorems.TinyBundle033
import Mathlib.Topology.Separation.GDelta
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Open sets in the refined Stone–Čech remainder

The refined topology on free ultrafilters has a base of ordinary open sets
minus countable sets. The ordinary remainder has no nonempty G-delta of
empty interior. This ensures that every nonempty refined G-delta contains
a nonempty ordinary open set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LevelRefinement.Beta

variable {h : Ultrafilter ℕ → ℕ}

/-- The identity on free ultrafilters is one-to-one. -/
theorem forget_injective : Injective (forget (h := h)) :=
  fun _ _ he ↦ Subtype.ext (Space.ext (congrArg Subtype.val he))

/-- Each open neighbourhood in the refined remainder contains an ordinary
neighbourhood after deleting only countably many points. -/
theorem free_difference {U : Set (free h)} (hu : IsOpen U) {p : free h} (hp : p ∈ U) :
    ∃ V S : Set StoneCechRemainder, IsOpen V ∧ S.Countable ∧ forget p ∈ V \ S ∧
      forget ⁻¹' (V \ S) ⊆ U := by
  obtain ⟨A, ha, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨O, ho, hx, T, ht, hn, hs⟩ := isOpen_iff.mp ha p.val hp
  exact ⟨Subtype.val ⁻¹' O, Subtype.val ⁻¹' T, ho.preimage continuous_subtypeVal,
    ht.countable.preimage Subtype.val_injective, ⟨hx, hn⟩, fun _ hy ↦ hs hy⟩

/-- A refined open neighbourhood contains the pullback of an ordinary G-delta
through its given point. -/
theorem free_gdelta {U : Set (free h)} (hu : IsOpen U) {p : free h} (hp : p ∈ U) :
    ∃ T : Set StoneCechRemainder, IsGδ T ∧ forget p ∈ T ∧ forget ⁻¹' T ⊆ U := by
  obtain ⟨V, S, hv, hs, hx, ht⟩ := free_difference hu hp
  exact ⟨_, hv.isGδ.inter hs.isGδ_compl, hx, ht⟩

/-- Every nonempty G-delta of the refined remainder contains an infinite ordinary open set. -/
theorem ordinary_interior {A : Set (free h)} (ha : IsGδ A) (hn : A.Nonempty) :
    ∃ V : Set StoneCechRemainder, IsOpen V ∧ V.Infinite ∧ forget ⁻¹' V ⊆ A := by
  obtain ⟨U, hu, rfl⟩ := ha.eq_iInter_nat
  obtain ⟨p, hp⟩ := hn
  choose T hg hx ht using fun n ↦ free_gdelta (hu n) (mem_iInter.mp hp n)
  have hi := StoneCechRemainder.infiniteGdeltaInterior (⋂ n, T n)
    (IsGδ.iInter hg) ⟨forget p, mem_iInter.mpr hx⟩
  refine ⟨_, isOpen_interior, hi, fun q hq ↦ mem_iInter.mpr fun n ↦ ht n ?_⟩
  exact mem_iInter.mp (interior_subset hq) n

/-- The refined remainder has no isolated points, so no refinement here is scattered. -/
theorem not_scattered : ¬ScatteredSpace (Space h) := by
  intro hs
  have hne : (free h).Nonempty := by
    obtain ⟨p⟩ := (inferInstance : Nonempty StoneCechRemainder)
    exact ⟨⟨p.val⟩, p.property⟩
  obtain ⟨p, hp, U, hu, ht⟩ := ScatteredSpace.exists_isolated hne
  obtain ⟨O, ho, hv, hx⟩ := mem_nhds_iff.mp hu
  let A := (Subtype.val : free h → Space h) ⁻¹' O
  obtain ⟨V, _, hi, hi'⟩ := ordinary_interior
    (show IsOpen A from hv.preimage continuous_subtypeVal).isGδ ⟨⟨p, hp⟩, hx⟩
  refine hi ((finite_singleton (forget (h := h) ⟨p, hp⟩)).subset ?_)
  intro q hq
  obtain ⟨x, rfl⟩ := forget_surjective (h := h) q
  exact congrArg forget (Subtype.ext (ht ⟨ho (hi' hq), x.property⟩))

/-- In the ordinary topology a nonempty open set cannot be countable. -/
theorem uncountable_open {O : Set StoneCechRemainder} (ho : IsOpen O) (hn : O.Nonempty) :
    ¬O.Countable := by
  intro hc
  obtain ⟨p, hp⟩ := hn
  have hi := StoneCechRemainder.infiniteGdeltaInterior _
    (ho.isGδ.inter (hc.mono (sdiff_subset (t := {p}))).isGδ_compl)
    ⟨p, hp, fun h ↦ h.2 rfl⟩
  refine hi ((finite_singleton p).subset fun _ hx ↦ ?_)
  obtain ⟨hx', hn'⟩ := interior_subset hx
  exact by_contra fun h ↦ hn' ⟨hx', h⟩

end TopologyByExample.LevelRefinement.Beta
