/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Poset.Automorphism

/-!
# Automorphisms from involutions

This lemma, originally in `Cohen.Homogeneity`, also works over ZF.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues and generalized under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFSet

variable {M : Set ZFSet.{u}} [TransitiveZF M]

/-- A definable monotone involution fixing the top is an internal automorphism. -/
theorem PosetAutomorphism.exists_of_involution (P : ForcingPoset M) (f : ZFSet.{u} → ZFSet.{u})
    (hd : Definable2 M fun p q ↦ q = f p) (hm : ∀ p ∈ P.P, f p ∈ P.P)
    (hi : ∀ p ∈ P.P, f (f p) = p) (ho : f P.one = P.one)
    (hle : ∀ p q, P.Le p q → P.Le (f p) (f q)) :
    ∃ π : PosetAutomorphism P, ∀ p ∈ P.P, apply π.fn p = f p := by
  obtain ⟨g, hg, hf, hdom, h⟩ :=
    mkFuncIn_mem P.P_mem (fun p hp ↦ trans P.P_mem (hm p hp)) hd
  have he : IsFunc P.P P.P g :=
    isFunc_of_apply_mem hf hdom fun p hp ↦ (h p hp).symm ▸ hm p hp
  refine ⟨⟨g, hg, ⟨⟨he, ?_⟩, he, ?_⟩, (h _ P.one_mem_P).trans ho, ?_⟩, h⟩
  · intro p hp q hq r _ hpr hqr
    have e : f p = f q := by
      rw [← h p hp, ← h q hq, apply_eq_of_mem hf hpr, apply_eq_of_mem hf hqr]
    exact (hi p hp).symm.trans ((congrArg f e).trans (hi q hq))
  · intro p hp
    have hfp := hm p hp
    have H := pair_apply_mem hf (show f p ∈ dom g by rwa [hdom])
    rw [h _ hfp, hi _ hp] at H
    exact ⟨f p, hfp, H⟩
  · intro p hp q hq
    rw [h p hp, h q hq]
    exact ⟨hle p q, fun hl ↦ by
      simpa only [hi _ hp, hi _ hq] using hle _ _ hl⟩

end TopologyByExample.Forcing
