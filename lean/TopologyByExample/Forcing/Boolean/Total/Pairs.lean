/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Total.RoundTrip
public import TopologyByExample.Forcing.Boolean.Factorization.Split

/-!
# Combining generics by ordinary pairs

The combined generic of a Boolean stage consists literally of the pairs
of conditions in the given generics. The first generic is recovered by
the first embedding. The second is read with the first coordinate fixed
at its weakest condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BooleanStage

open CompleteEmbedding

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {L : GroundLabels M.carrier}
  (F : BooleanStage P L) {G H K : Set ZFSet.{u}} {p x : ZFSet.{u}}
  (hG : IsGeneric P G)

/-- Combine by restricting the named iteration generic to pairs with check labels. -/
def combine (hG : IsGeneric P G) (H : Set ZFSet.{u}) : Set ZFSet.{u} :=
  F.embedding.preimage (TwoStep.combine F.name hG H)

/-- Take the second coordinate, testing it at the weakest first condition. -/
def second (_F : BooleanStage P L) (K : Set ZFSet.{u}) : Set ZFSet.{u} :=
  {x | ZFSet.pair P.one x ∈ K}

variable (hH : IsGeneric (F.eval hG) H)

include hH

theorem mem_combine :
    ZFSet.pair p x ∈ F.combine hG H ↔ p ∈ G ∧ x ∈ H := by
  have h := F.mem_roundTrip_combine (H := H) (p := p) (x := x) hG
  rw [← preimage_comp, F.roundTrip_inclusion] at h
  exact h.trans (and_congr_right fun _ ↦ ⟨And.right, fun hx ↦ ⟨hH.subset hx, hx⟩⟩)

theorem combine_first : F.first.preimage (F.combine hG H) = G := by
  ext p
  change p ∈ P.P ∧ apply F.first.fn p ∈ F.combine hG H ↔ p ∈ G
  constructor
  · rintro ⟨hp, h⟩
    rw [F.first_apply hp, F.mem_combine hG hH] at h
    exact h.1
  · intro hp
    refine ⟨hG.subset hp, ?_⟩
    rw [F.first_apply (hG.subset hp), F.mem_combine hG hH]
    exact ⟨hp, hH.one_mem⟩

theorem combine_second : F.second (F.combine hG H) = H := by
  ext x
  change ZFSet.pair P.one x ∈ F.combine hG H ↔ _
  rw [F.mem_combine hG hH, and_iff_right hG.one_mem]

theorem combine_isGeneric : IsGeneric F.total (F.combine hG H) :=
  F.embedding.preimage_isGeneric
    (TwoStep.combine_isGeneric hG (D := F.name) (by rwa [F.name_eval]))

theorem combine_extend :
    M.extend F.total (F.combine_isGeneric hG hH) = (M.extend P hG).extend _ hH := by
  have ht : IsGeneric (F.name.eval hG) H := by rwa [F.name_eval]
  refine (F.embedding_dense.extend_preimage (TwoStep.combine_isGeneric hG ht)).trans
    ((TwoStep.combine_extend hG ht).trans ?_)
  exact CTM.eq_of_carrier_eq (congrArg
    (fun Q : ForcingPoset (M.extend P hG).carrier ↦
      genericExtension (M.extend P hG).carrier Q.P H) (F.name_eval hG))

omit hH in
theorem exists_combine (hK : IsGeneric F.total K) :
    ∃ G, ∃ hg : IsGeneric P G, ∃ H, IsGeneric (F.eval hg) H ∧ F.combine hg H = K := by
  have hk := F.embedding_dense.push_isGeneric hK
  have hg := (twoStepFstEmbedding M P F.name).preimage_isGeneric hk
  have hh := TwoStep.readSecond_isGeneric F.name hk
  rw [F.name_eval] at hh
  refine ⟨_, hg, _, hh, ?_⟩
  unfold combine
  rw [TwoStep.combine_readSecond hg hk rfl, F.embedding_dense.preimage_push hK]

end TopologyByExample.Forcing.BooleanStage
