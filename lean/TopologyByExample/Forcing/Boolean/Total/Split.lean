/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Total.Pairs

/-!
# Splitting a Boolean stage into its two generic filters

The first generic is the pullback along the prefix and the second is
the section at its weakest condition. Their pairwise product reconstructs
the given filter, with equality of the final transitive models.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BooleanStage

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {L : GroundLabels M.carrier}
  (F : BooleanStage P L) {K : Set ZFSet.{u}} {p x : ZFSet.{u}}

theorem mem_split (hK : IsGeneric F.total K) :
    ZFSet.pair p x ∈ K ↔ p ∈ F.first.preimage K ∧ x ∈ F.second K := by
  obtain ⟨_, hg, _, hh, rfl⟩ := F.exists_combine hK
  rw [F.combine_first hg hh, F.combine_second hg hh, F.mem_combine hg hh]

theorem second_isGeneric (hK : IsGeneric F.total K) :
    IsGeneric (F.eval (F.first.preimage_isGeneric hK)) (F.second K) := by
  obtain ⟨G, hg, H, hh, rfl⟩ := F.exists_combine hK
  have transport {G' : Set ZFSet.{u}} (h' : IsGeneric P G') (he : G' = G) :
      IsGeneric (F.eval h') H := by
    subst G'
    exact hh
  rw [F.combine_second hg hh]
  exact transport _ (F.combine_first hg hh)

theorem combine_coordinates (hK : IsGeneric F.total K) :
    F.combine (F.first.preimage_isGeneric hK) (F.second K) = K := by
  have ht := F.combine_isGeneric _ (F.second_isGeneric hK)
  ext s
  by_cases hs : s ∈ F.total.P
  · obtain ⟨p, _, x, _, rfl⟩ := ZFSet.mem_prod.mp hs
    rw [F.mem_combine _ (F.second_isGeneric hK), F.mem_split hK]
  exact ⟨fun h ↦ (hs (ht.subset h)).elim, fun h ↦ (hs (hK.subset h)).elim⟩

/-- A first generic and a second generic for the evaluated order. -/
abbrev Generics :=
  Σ G : {G : Set ZFSet.{u} // IsGeneric P G},
    {H : Set ZFSet.{u} // IsGeneric (F.eval G.property) H}

theorem generics_ext {X Y : F.Generics} (he : X.1.val = Y.1.val) (hf : X.2.val = Y.2.val) :
    X = Y := by
  obtain ⟨⟨G, _⟩, ⟨H, _⟩⟩ := X
  obtain ⟨⟨G', _⟩, ⟨H', _⟩⟩ := Y
  change G = G' at he
  change H = H' at hf
  subst G'
  subst H'
  rfl

/-- Splitting and joining by ordinary pairs are inverse. -/
def split : {K : Set ZFSet.{u} // IsGeneric F.total K} ≃ F.Generics where
  toFun K := ⟨⟨_, F.first.preimage_isGeneric K.property⟩, ⟨_, F.second_isGeneric K.property⟩⟩
  invFun X := ⟨_, F.combine_isGeneric X.1.property X.2.property⟩
  left_inv K := Subtype.ext (F.combine_coordinates K.property)
  right_inv X := F.generics_ext (F.combine_first X.1.property X.2.property)
    (F.combine_second X.1.property X.2.property)

theorem split_extend (hK : IsGeneric F.total K) :
    M.extend F.total hK = (M.extend P (F.first.preimage_isGeneric hK)).extend _
      (F.second_isGeneric hK) := by
  refine Eq.trans ?_ (F.combine_extend _ (F.second_isGeneric hK))
  exact CTM.eq_of_carrier_eq (congrArg (genericExtension M.carrier F.total.P)
    (F.combine_coordinates hK).symm)

end TopologyByExample.Forcing.BooleanStage
