/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Factorization.Join

/-!
# A bijection of generics for every named two-step forcing

The first generic and the second generic over its extension together
determine the generic of the ground iteration. They also give the same
final transitive model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TwoStep

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (D : ForcedPosetData M P)
  {K : Set ZFSet.{u}}

/-- A generic on `P` and a generic for the evaluated second order over the extension. -/
abbrev Generics :=
  Σ G : {G : Set ZFSet.{u} // IsGeneric P G},
    {H : Set ZFSet.{u} // IsGeneric (D.eval G.property) H}

private theorem generics_ext {X Y : Generics D} (h : X.1.val = Y.1.val)
    (k : X.2.val = Y.2.val) : X = Y := by
  obtain ⟨⟨G, hg⟩, ⟨H, hh⟩⟩ := X
  obtain ⟨⟨G', hg'⟩, ⟨H', hh'⟩⟩ := Y
  change G = G' at h
  change H = H' at k
  subst G'
  subst H'
  rfl

theorem readSecond_isGeneric (hK : IsGeneric (twoStepPoset M P D) K) :
    IsGeneric (D.eval ((twoStepFstEmbedding M P D).preimage_isGeneric hK))
      (readSecond ((twoStepFstEmbedding M P D).preimage K) K) := by
  obtain ⟨_, hH⟩ := twoStep_generic_split M P D hK
  exact hH

/-- The two-step generic and the pair of generics determine each other. -/
def split :
    {K : Set ZFSet.{u} // IsGeneric (twoStepPoset M P D) K} ≃ Generics D where
  toFun K := ⟨⟨_, (twoStepFstEmbedding M P D).preimage_isGeneric K.property⟩,
    ⟨_, readSecond_isGeneric D K.property⟩⟩
  invFun X := ⟨_, combine_isGeneric X.1.property X.2.property⟩
  left_inv K := Subtype.ext (combine_readSecond _ K.property rfl)
  right_inv X := by
    apply generics_ext D (combine_first X.1.property X.2.property)
    change readSecond ((twoStepFstEmbedding M P D).preimage
      (combine D X.1.property X.2.val)) _ = X.2.val
    rw [combine_first X.1.property X.2.property]
    exact combine_second X.1.property X.2.property

theorem split_extend (hK : IsGeneric (twoStepPoset M P D) K) :
    M.extend _ hK = (M.extend P ((twoStepFstEmbedding M P D).preimage_isGeneric hK)).extend _
      (readSecond_isGeneric D hK) := by
  have hG := (twoStepFstEmbedding M P D).preimage_isGeneric hK
  refine Eq.trans ?_ (combine_extend hG (readSecond_isGeneric D hK))
  exact CTM.eq_of_carrier_eq (congrArg (genericExtension M.carrier (twoStepPoset M P D).P)
    (combine_readSecond hG hK rfl).symm)

/-- Interpret any joint assertion about both generics and both extensions. -/
theorem forall_generic_iff
    (φ : Set ZFSet.{u} → Set ZFSet.{u} → CTM.{u} → CTM.{u} → Prop) :
    (∀ K, ∀ hK : IsGeneric (twoStepPoset M P D) K,
      φ ((twoStepFstEmbedding M P D).preimage K)
        (readSecond ((twoStepFstEmbedding M P D).preimage K) K)
        (M.extend P ((twoStepFstEmbedding M P D).preimage_isGeneric hK)) (M.extend _ hK)) ↔
      ∀ G (hG : IsGeneric P G) H (hH : IsGeneric (D.eval hG) H),
        φ G H (M.extend P hG) ((M.extend P hG).extend _ hH) := by
  let F (X : Generics D) :=
    φ X.1.val X.2.val (M.extend P X.1.property) ((M.extend P X.1.property).extend _ X.2.property)
  constructor
  · intro h G hG H hH
    obtain ⟨K, he⟩ := (split D).surjective ⟨⟨G, hG⟩, ⟨H, hH⟩⟩
    change F ⟨⟨G, hG⟩, ⟨H, hH⟩⟩
    rw [← he]
    have hh := h _ K.property
    rw [split_extend D K.property] at hh
    exact hh
  · intro h K hK
    rw [split_extend D hK]
    exact h _ _ _ (readSecond_isGeneric D hK)

end TopologyByExample.Forcing.TwoStep
