/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0555.WriteGroup

/-!
# The ambient interpretation of the group sentence

An arbitrary group of cardinality ℵ₁ can be labeled by the ordinals below ω₁.
In the opposite direction, relabel the elements of the carrier by a small type
and recover the structure and all its required properties from the relations.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555

open Forcing

private theorem card_labels (X : ZFSet.{0}) : #(Shrink.{0} X) = X.card := by
  apply Cardinal.lift_inj.{0, 1}.mp
  have h := (Cardinal.lift_mk_eq.{0, 1, 0}).mpr
    (show Nonempty (Shrink.{0} X ≃ X) from ⟨(equivShrink X).symm⟩)
  simpa only [ZFSet.cardinalMk_coe_sort, Cardinal.lift_id, Cardinal.lift_lift] using h

/-- In the ambient universe the internal existence assertion is equivalent to the
stated problem, including cardinality, separation and nondiscreteness. -/
theorem faithful : ExistsGroup Set.univ ↔
    SetTheoreticFlagship.SimonExtremallyDisconnectedGroupAlephOne := by
  classical
  constructor
  · rintro ⟨X, _, e, _, P, _, U, _, R, _, hle, hge, dg, hb, hc, hs⟩
    let G := Shrink.{0} X
    let l : G ≃ X := (equivShrink X).symm
    obtain ⟨g, hr⟩ := dg.read l
    obtain ⟨t, hp⟩ := hb.topology l
    have ht := (hr.continuity hb hp).mp hc
    rw [← hr.1] at hs
    obtain ⟨h2, hd, he⟩ := (hb.space hp 1).mp hs
    refine ⟨G, g, t, ht, h2, he, fun h ↦ hd (discreteTopology_iff_isOpen_singleton_one.mp h),
      (card_labels X).trans ?_⟩
    rw [← card_aleph1In_univ]
    exact le_antisymm (hasInjectionIn_univ_iff.mp hle) (hasInjectionIn_univ_iff.mp hge)
  · rintro ⟨G, g, t, ht, h2, he, hd, hcard⟩
    let X := aleph1In (Set.univ : Set ZFSet.{0})
    have hc : #G = #(Shrink.{0} X) := hcard.trans
      ((card_labels X).trans card_aleph1In_univ).symm
    obtain ⟨k⟩ := Cardinal.eq.mp hc
    let l : G ≃ X := k.trans (equivShrink X).symm
    obtain ⟨P, U, R, hr, hb, hp⟩ := write l
    have hi : HasInjectionIn Set.univ X X := hasInjectionIn_univ_iff.mpr le_rfl
    exact ⟨X, trivial, _, trivial, P, trivial, U, trivial, R, trivial, hi, hi, hr.data, hb,
      (hr.continuity hb hp).mpr ht, (hb.space hp 1).mpr
        ⟨h2, fun h ↦ hd (discreteTopology_iff_isOpen_singleton_one.mpr h), he⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0555
