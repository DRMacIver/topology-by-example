/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.FusionMixOrder

/-!
# Countable mixing in the Laver iteration

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- Mix the continuations of an internal countable antichain over a prescribed prefix.
Predensity suffices even if some branches are incompatible with the prefix. Any later
active coordinate protected in every branch is protected in the mixture. -/
theorem laverIter_mix (M : CTM.{u}) {δ β p r A f : ZFSet.{u}}
    (hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hδβ : δ ⊆ β) (n : ℕ) (F : Finset ZFSet.{u})
    (hF : ∀ ξ ∈ F, ξ ∈ dom p ∧ ξ ∉ δ)
    (hp : p ∈ (csIterPoset M (laverIterSpec M) hβ).P)
    (hr : (csIterPoset M (laverIterSpec M) hδ).Le r (restrict p δ))
    (hA : A ∈ M.carrier) (hc : IsCountableIn M.carrier A)
    (ha : (csIterPoset M (laverIterSpec M) hδ).IsAntichain A)
    (hd : IsPredenseBelow (csIterPoset M (laverIterSpec M) hδ) A r)
    (hf : f ∈ M.carrier) (hfun : ZFSet.IsFunc A (csIterPoset M (laverIterSpec M) hβ).P f)
    (hres : ∀ a ∈ A, restrict (apply f a) δ = a)
    (hle : ∀ a ∈ A, (csIterPoset M (laverIterSpec M) hβ).Le (apply f a) p)
    (hkeep : ∀ a ∈ A, ∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ F →
      LaverIterKeep M hξ (zfNat n) (apply f a) p) :
    ∃ q, (csIterPoset M (laverIterSpec M) hβ).Le q p ∧ restrict q δ = r ∧
      (∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ F → LaverIterKeep M hξ (zfNat n) q p) ∧
      ∀ v, (csIterPoset M (laverIterSpec M) hβ).Le v q →
        ∃ a ∈ A, (csIterPoset M (laverIterSpec M) hβ).Compat v (apply f a) := by
  have H : LaverIterMix.Data M hδ hβ p r A f :=
    ⟨hδβ, hp, hr, hA, hc, ha, hd, hf, hfun, hres, hle⟩
  obtain ⟨q, Q⟩ := H.exists_selected
  refine ⟨q, H.le Q, Q.res, fun ξ hξ hξF => ?_, fun _ hv => H.compat Q hv⟩
  exact H.keep Q hξ (hF ξ hξF).1 (hF ξ hξF).2 (fun a h => hkeep a h ξ hξ hξF)

end TopologyByExample.Forcing
