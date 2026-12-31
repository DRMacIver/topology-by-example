/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Ladders.MovingSpace

/-!
# Separating closed sets in the labelled ladder space

Separate the sets of labels of the upper points in the normal branch space.
Pull the neighbourhoods back to the ladder space, include any remaining isolated
points of the corresponding closed set and delete the opposite closed set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.MovingLadders

open OrdinalCombinatorics Opit2Ch01To17 Order
open MrowkaQSetConstruction FilterAttachment

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {E : Set Ω} (L : ∀ d : E, OrdinalCombinatorics.Ladder d.val) (e : E ↪ cantorQ)

open MrowkaQSet

/-- Forget the ordinal on the isolated points and keep the labels at the top. -/
def project : Y L e → MrowkaQSet cantorQ
  | .lower b => node b.2
  | .upper d => tip (e d)

/-- Labels of upper points in a set. -/
def labels (A : Set (Y L e)) : Set (MrowkaQSet cantorQ) :=
  (tip ∘ e) '' (Space.upper ⁻¹' A)

theorem labels_closed (A : Set (Y L e)) : IsClosed (labels L e A) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_tip]
  intro q hq
  refine ⟨0, fun x hx ↦ ?_⟩
  rcases hx with hx | ⟨n, _, rfl⟩
  · exact (mem_singleton_iff.mp hx).symm ▸ hq
  · rintro ⟨_, _, h⟩
    cases h

private theorem pull_open {A : Set (Y L e)} {U : Set (MrowkaQSet cantorQ)}
    (ho : IsOpen U) (ha : labels L e A ⊆ U) : IsOpen (project L e ⁻¹' U ∪ A) := by
  intro d hd
  have h : tip (e d) ∈ U := hd.elim id fun h ↦ ha ⟨d, h, rfl⟩
  obtain ⟨k, hk⟩ := isOpen_iff_forall_tip.mp ho (e d) h
  change ∀ᶠ n in atTop, Space.lower (seq L e d n) ∈ project L e ⁻¹' U ∪ A
  filter_upwards [eventually_ge_atTop k] with n hn
  exact Or.inl (hk (Or.inr ⟨n, hn, rfl⟩))

theorem normal (hn : NormalSpace (MrowkaQSet cantorQ)) : NormalSpace (Y L e) := by
  constructor
  intro A B hA hB h
  have hd : Disjoint (labels L e A) (labels L e B) := by
    apply disjoint_left.mpr
    rintro _ ⟨d, ha, rfl⟩ ⟨d', hb, he⟩
    obtain rfl : d' = d := e.injective (tip.inj he)
    exact disjoint_left.mp h ha hb
  obtain ⟨U, V, ho, hp, hu, hv, hdis⟩ :=
    normal_separation (labels_closed L e A) (labels_closed L e B) hd
  refine ⟨_, _, (pull_open L e ho hu).sdiff hB, (pull_open L e hp hv).sdiff hA,
    fun x hx ↦ ⟨Or.inr hx, disjoint_left.mp h hx⟩,
    fun x hx ↦ ⟨Or.inr hx, disjoint_left.mp h.symm hx⟩, ?_⟩
  exact disjoint_left.mpr fun x hx hy ↦
    disjoint_left.mp hdis (hx.1.resolve_right hy.2) (hy.1.resolve_right hx.2)

end TopologyByExample.OpenProblems.Resolved.MovingLadders
