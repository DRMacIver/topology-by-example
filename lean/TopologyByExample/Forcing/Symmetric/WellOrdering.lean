/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Pointwise
public import TopologyByExample.Forcing.Preservation.Choice

/-!
# Pointwise support and well-orderability

A set in a symmetric extension of a choice model is well-orderable
exactly when it is covered by names with a common support. One direction
uses an ordinal enumeration and local support, the other names the
valuation of the entire ground set of representatives.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Symmetric.System

open TransitiveModel PosetAutomorphism

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M} {S : System P}
  {G : Set ZFSet.{u}}
  {a X D τ : ZFSet.{u}}

/-- The valuation on a pointwise supported ground domain is a set in
the symmetric model. Pick the first representative of each value. -/
theorem supported_injection (hG : IsGeneric P G) (ha : a ∈ S.basis.sets)
    (hx : X ∈ S.extension G) (hd : D ∈ M) (hw : WellOrderableIn M D)
    (hn : ∀ t ∈ D, S.HS t) (hs : ∀ t ∈ D, S.Supports a t)
    (he : ∀ x ∈ X, ∃ t ∈ D, val G t = x) : HasInjectionIn (S.extension G) X D := by
  let inst := S.model hG
  have h := hs_graphName hd (idFunc_mem hd)
    (fun i hi ↦ by rw [apply_idFunc hi]; exact hn i hi) ha
    (fun i hi ↦ by rw [apply_idFunc hi]; exact hs i hi)
  let f := val G (graphName P.one D (apply (idFunc D)))
  have hf : f ∈ S.extension G := h.val_mem G
  have hg (t x) (ht : t ∈ D) : ZFSet.pair t x ∈ f ↔ val G t = x := by
    rw [mem_val_graphName hG.one_mem]
    constructor
    · rintro ⟨y, hy, e⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
      rw [apply_idFunc hy]
    · intro e
      exact ⟨t, ht, by rw [apply_idFunc ht, e]⟩
  refine (hw.mono (S.subset hG)).injection hx (S.subset hG hd)
    (P := fun x t ↦ ZFSet.pair t x ∈ f) (by zfdef) ?_ ?_
  · intro x h
    obtain ⟨t, ht, ht'⟩ := he x h
    exact ⟨t, ht, (hg _ _ ht).mpr ht'⟩
  exact fun _ _ _ _ _ ht h₀ h₁ ↦ ((hg _ _ ht).mp h₀).symm.trans ((hg _ _ ht).mp h₁)

/-- An enumeration by an ordinal produces one support for all elements. -/
theorem pointwise_of_wellOrderable (hG : IsGeneric P G) (hx : X ∈ S.extension G)
    (hw : WellOrderableIn (S.extension G) X) : ∃ a, S.Pointwise G a X := by
  obtain ⟨I, hi, ho, f, hf, hfn, he⟩ := hw
  have him := (isOrdinal_mem_genericExtension_iff hG ho).mp (S.subset_generic G hi)
  obtain ⟨φ, hφ, rfl⟩ := mem_extension.mp hf
  obtain ⟨a, ha, hs⟩ := hφ.supported
  refine ⟨a, pointwise_of_local hG ha hx ?_⟩
  intro t ht ht'
  obtain ⟨i, hi', h⟩ := he _ ht'
  have hfunc := isFunction_of_isFunc hfn
  obtain ⟨p, hp, hr⟩ := hφ.read hG (trans him hi') ht hfunc h
  refine ⟨p, hp, fun π hπ hfix hp' ↦ ?_⟩
  have hk := (hr π hπ G hG hp').2
  rw [hs _ hπ hfix] at hk
  exact hfunc.2 _ _ _ hk h

section

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M} {S : System P}

theorem Pointwise.wellOrderable (h : S.Pointwise G a X) (hG : IsGeneric P G)
    (hx : X ∈ S.extension G) : WellOrderableIn (S.extension G) X := by
  let inst := S.model hG
  rcases ZFSet.eq_empty_or_nonempty X with rfl | ⟨x, hx'⟩
  · exact isCountableIn_empty.wellOrderable hx
  obtain ⟨ha, τ, ht, hs, hsup⟩ := h
  have hd := dom_mem ht.mem
  have hw := wellOrderableIn hd
  have hi := supported_injection hG ha hx hd hw (fun _ h ↦ ht.child h) hsup fun y hy ↦ by
    obtain ⟨t, p, he, _, rfl⟩ := mem_val.mp (hs hy)
    exact ⟨t, mem_dom.mpr ⟨p, he⟩, rfl⟩
  have hd' := S.subset hG hd
  obtain ⟨α, hα, ho, h⟩ := hw.mono (S.subset hG)
  exact ⟨α, hα, ho, hasSurjectionIn_trans hα hd' hx h
    (hasSurjectionIn_of_hasInjectionIn hx hd' hx' hi)⟩

theorem wellOrderable_iff (hG : IsGeneric P G) (hx : X ∈ S.extension G) :
    WellOrderableIn (S.extension G) X ↔ ∃ a, S.Pointwise G a X :=
  ⟨pointwise_of_wellOrderable hG hx, fun ⟨_, h⟩ ↦ h.wellOrderable hG hx⟩

end

end TopologyByExample.Forcing.Symmetric.System
