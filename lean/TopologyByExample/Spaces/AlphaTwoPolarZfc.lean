/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoPolarAmalgam
public import TopologyByExample.Spaces.TwoSidedGapConstruction
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Spaces.WideDiscreteBounds
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The second alpha property for both polar ideals in ZFC

The complement of each tower level splits into the two sides of a gap.
If the tower number is small these layers suffice for the selection.
Otherwise the bounding number handles the second ideal directly.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.PolarGap

open TwoSidedGap

open Cardinal CardinalCharacteristics

variable (G : Data)

theorem first_two : Amalgam (dual (orth G)) .two := by
  refine two_by_layers G false _ (first G) ?_
  intro S hi hs
  by_contra he
  have ho : (orth G).Small S := fun a ↦ by_contra fun hh ↦ he ⟨a,hh⟩
  have hf := hs _ ho
  exact hi (by simpa using hf)

theorem second_two (h : G.Captures) : Amalgam (orth G) .two := by
  refine two_by_layers G true _ (second G) ?_
  intro S hi hs
  obtain ⟨i,a,ha⟩ := h S hi
  cases i with
  | false => exact (ha ((hs a).subset fun _ hx ↦ ⟨hx.1,hx.2.1⟩)).elim
  | true => exact ⟨a,Set.Infinite.mono (inter_subset_inter_right _ sdiff_subset) ha⟩

theorem second_one (hb : ℵ₁ < boundingNumber) : Amalgam (orth G) .one := by
  intro S hs
  have hw : #OmegaOne < boundingNumber := by simpa [OmegaOne] using hb
  have hf (a n) : (S n \ (G.layer false a)ᶜ).Finite := by
    simpa using (hs n).2 a
  obtain ⟨A,ha,he,ht⟩ := WideDiscrete.thin (s := S) (fun n ↦ to_countable _)
    (fun a ↦ (G.layer false a)ᶜ) hf hw
  refine ⟨A,ha,?_,fun a ↦ by simpa using ht a,he⟩
  exact ((hs 0).1.inter_of_finite_sdiff (he 0)).mono inter_subset_right

theorem partitions_two (h : G.Partitions) : Amalgam (orth G) .two := by
  rcases aleph_one_le_towerNumber.eq_or_lt with ht | ht
  · exact second_two G (G.captures_of_partitions h ht.symm)
  · exact (second_one G (ht.trans_le towerNumber_le_boundingNumber)).two

end TopologyByExample.Alpha.PolarGap
