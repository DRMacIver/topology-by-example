/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodDowkerClosure
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Normality of Good's ordinal Dowker space

Disjoint closed sets cannot both be uncountable. A countable one lies in a
countable clopen initial segment. That initial segment is regular Lindelöf and
hence normal, and its separation extends to the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Filter Topology

namespace TopologyByExample.GoodDowker

open OrdinalCombinatorics

variable (G : ClubGuessingStarSequence) (S : StationaryLevels)

/-- A countable closed set can be separated from every disjoint closed set. -/
theorem separatedNhds_of_countable {A B : Set (Space G S.level)}
    (hAc : IsClosed A) (hBc : IsClosed B) (hAB : Disjoint A B) (hA : A.Countable) :
    SeparatedNhds A B := by
  obtain ⟨b, hb⟩ := exists_bound_of_countable hA
  let H : Set (Space G S.level) := {a | (a : OmegaOne) ≤ b}
  have hH : IsClopen H := isClopen_initial G S.level b
  obtain ⟨c, hbc⟩ := exists_gt b
  let f : H → Iio c := fun a ↦ ⟨a.val,
    (show (a.val : OmegaOne) ≤ b from a.property).trans_lt hbc⟩
  have hf : Function.Injective f := fun x y h ↦ Subtype.ext (congrArg (fun z : Iio c ↦ z.val) h)
  let : Countable H := hf.countable
  have hAH : A ⊆ H := fun x hx ↦ (show (x : OmegaOne) < b from hb hx).le
  obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ :=
    normal_separation (hAc.preimage (continuous_subtypeVal (p := (· ∈ H))))
      (hBc.preimage continuous_subtypeVal) (hAB.preimage Subtype.val)
  refine ⟨Subtype.val '' U, (Subtype.val '' V) ∪ Hᶜ,
    hH.isOpen.isOpenMap_subtypeVal U hUo,
    (hH.isOpen.isOpenMap_subtypeVal V hVo).union hH.isClosed.isOpen_compl, ?_, ?_, ?_⟩
  · intro x hx
    exact ⟨⟨x, hAH hx⟩, hAU hx, rfl⟩
  · intro x hx
    by_cases hxH : x ∈ H
    · exact Or.inl ⟨⟨x, hxH⟩, hBV hx, rfl⟩
    · exact Or.inr hxH
  · apply disjoint_union_right.2
    refine ⟨hUV.image Subtype.val_injective.injOn (subset_univ _) (subset_univ _), ?_⟩
    apply disjoint_left.2
    rintro x ⟨y, _, rfl⟩ hx
    exact hx y.property

/-- The ordinal construction is normal. -/
instance : NormalSpace (Space G S.level) where
  normal A B hAc hBc hAB := by
    by_cases hA : A.Countable
    · exact separatedNhds_of_countable G S hAc hBc hAB hA
    · have hB : B.Countable := by
        by_contra hB
        obtain ⟨x, hxA, hxB⟩ := closed_inter_nonempty G S hAc hBc hA hB
        exact disjoint_left.1 hAB hxA hxB
      exact (separatedNhds_of_countable G S hBc hAc hAB.symm hB).symm

/-- Good's ordinal Dowker space using the fixed ZFC stationary partition. -/
abbrev OrdinalSpace (G : ClubGuessingStarSequence) := Space G stationaryLevels.level

end TopologyByExample.GoodDowker
