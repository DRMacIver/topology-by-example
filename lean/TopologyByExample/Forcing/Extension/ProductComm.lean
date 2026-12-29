/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Product.Extension
public import TopologyByExample.Forcing.Cardinals.FiniteMaps
public import TopologyByExample.Forcing.Iteration.FiniteSupport.SigmaCentred
public import TopologyByExample.Forcing.Preservation.CCCClubs

/-!
# Exchanging the factors of a product

Let `P` and `Q` be posets of a countable transitive model `M`, let `G` be generic for `P` over `M`,
and let `H` be generic for `Q` over `M[G]`. Then `H` is generic for `Q` over `M`, `G` is generic for
`P` over `M[H]`, and `M[G][H] = M[H][G]`.

This file was written by Gemini (Google's AI model) and revised by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

open TransitiveModel

/-- The Cohen forcing with a ground set of coordinates is absolute. -/
theorem cohenPoset_eq_of_subset {V W : Set ZFSet.{u}} [TransitiveModel V]
    [TransitiveModel W] (hs : V ⊆ W) {A : ZFSet.{u}} (ha : A ∈ V) :
    cohenPoset W A (hs ha) = (cohenPoset V A ha).lift hs := by
  have he := finPartialFunsIn_eq_of_subset hs (prod_mem ha omega_mem) zfNat_two_mem
  exact ForcingPoset.ext he (congrArg (fun X ↦ ZFSet.pairSep (fun p q ↦ q ⊆ p) X X) he) rfl

/-- `Add(ω, 1)` is absolute between transitive models `M₀ ⊆ M₀'`. -/
theorem cohenPoset_one_eq_of_subset {M₀ M₀' : Set ZFSet.{u}}
    [TransitiveModel M₀] [TransitiveModel M₀'] (hSub : M₀ ⊆ M₀') :
    let h1₀ : zfNat.{u} 1 ∈ M₀ :=
      TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
    let h1' : zfNat.{u} 1 ∈ M₀' :=
      TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
    (cohenPoset M₀ (zfNat 1) h1₀).P = (cohenPoset M₀' (zfNat 1) h1').P ∧
    (cohenPoset M₀ (zfNat 1) h1₀).le = (cohenPoset M₀' (zfNat 1) h1').le ∧
    (cohenPoset M₀ (zfNat 1) h1₀).one = (cohenPoset M₀' (zfNat 1) h1').one := by
  intro h1₀ h1'
  rw [cohenPoset_eq_of_subset hSub h1₀]
  exact ⟨rfl, rfl, rfl⟩

/-- Let `P` and `Q` be posets of `M₀`, let `G₁` be generic for `P` over `M₀`, and let `G₂` be
generic over `M₀[G₁]` for a poset `Q₁` of `M₀[G₁]` with the same `P`, `le` and `one` as `Q`. Then
`G₂` is generic for `Q` over `M₀`. If `P'` is a poset of `M₀[G₂]` with the same `P`, `le` and `one`
as `P`, then `G₁` is generic for `P'` over `M₀[G₂]`, and `M₀[G₁][G₂] = M₀[G₂][G₁]`. -/
theorem prod_generic_comm (M₀ : CTM.{u})
    (P Q : ForcingPoset M₀.carrier)
    {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric P G₁)
    (Q₁ : ForcingPoset (M₀.extend P hG₁).carrier)
    (hQ₁P : Q₁.P = Q.P) (hQ₁le : Q₁.le = Q.le) (hQ₁one : Q₁.one = Q.one)
    {G₂ : Set ZFSet.{u}} (hG₂ : IsGeneric Q₁ G₂) :
    ∃ (hG₂₀ : IsGeneric Q G₂),
      ∀ (P' : ForcingPoset (M₀.extend Q hG₂₀).carrier),
        P'.P = P.P → P'.le = P.le → P'.one = P.one →
        ∃ (hG₁' : IsGeneric P' G₁),
          ((M₀.extend P hG₁).extend Q₁ hG₂).carrier =
            ((M₀.extend Q hG₂₀).extend P' hG₁').carrier := by
  have he : Q₁ = Q.after hG₁ := ForcingPoset.ext hQ₁P hQ₁le hQ₁one
  subst Q₁
  obtain ⟨hG₂₀, hG₁', he⟩ := Product.commute hG₁ hG₂
  refine ⟨hG₂₀, fun P' hp hl ho ↦ ?_⟩
  have he' : P' = P.after hG₂₀ := ForcingPoset.ext hp hl ho
  subst P'
  exact ⟨hG₁', he⟩

end

end TopologyByExample.Forcing
