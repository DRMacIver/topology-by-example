/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PromiseSeparation.Tail
public import TopologyByExample.Forcing.Unpredictable.Values
import TopologyByExample.Forcing.Boolean.Minimality
import TopologyByExample.Forcing.Unpredictable.Relation

/-!
# Stability under changes at a single coordinate

Consider a family of generic filters indexed by the countable ordinals, coded in the extension
by `G`. Suppose each condition in `G` belongs to all sufficiently late filters. The same is then
true for every bounded assertion about the values of names. In particular, if a name evaluates
to a subset of a fixed countable ground set, it takes exactly that value on a tail.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PromiseSeparation

open TransitiveModel Unpredictable

/-- The indexed family of sets is represented by a function in the model. -/
@[expose] def HasTable (V : Set ZFSet.{u}) (W : ZFSet.{u}) (K : ZFSet.{u} → Set ZFSet.{u}) :
    Prop := ∃ Z ∈ V, ∀ e ∈ W, ∀ p, p ∈ apply Z e ↔ p ∈ K e

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W τ C : ZFSet.{u}}
  {K : ZFSet.{u} → Set ZFSet.{u}}

/-- The evaluations of a fixed name in all the filters form an internal function. -/
theorem HasTable.values (h : HasTable V W K) (hW : W ∈ V) (hτ : τ ∈ V) :
    ∃ f ∈ V, ∀ e ∈ W, apply f e = val (K e) τ := by
  obtain ⟨Z, hZ, hz⟩ := h
  have hm (e) (he : e ∈ W) :
      val {p | p ∈ apply Z e} τ ∈ V :=
    val_mem_of_transitiveModel (apply_mem hZ (trans hW he)) (fun _ ↦ Iff.rfl) hτ
  obtain ⟨f, hf, -, -, h⟩ := mkFuncIn_mem hW hm (by zfdef [definable_valSet (V := V)])
  refine ⟨f, hf, fun e he ↦ (h _ he).trans ?_⟩
  rw [show {p | p ∈ apply Z e} = K e from Set.ext (hz e he)]

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- A family of generic filters in the extension by `G`, with each condition of `G` in all
sufficiently late filters. -/
structure Stable (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (W : ZFSet.{u})
    (K : ZFSet.{u} → Set ZFSet.{u}) : Prop where
  generic : IsGeneric P G
  height : W = aleph1In (M.extend _ generic).carrier
  table : HasTable (M.extend _ generic).carrier W K
  filters : ∀ e ∈ W, IsGeneric P (K e)
  tail : ∀ p ∈ G, OnTail W fun e ↦ p ∈ K e

namespace Stable

/-- A bounded statement true in the extension is true on a tail of the family. -/
theorem truth (h : Stable P G W K) {T : (ℕ → ZFSet.{u}) → Prop} (hT : PureDelta0 T)
    {names consts : List ZFSet.{u}} (hn : ∀ σ ∈ names, σ ∈ M.carrier ∧ IsName P.P σ)
    (hc : ∀ c ∈ consts, c ∈ M.carrier)
    (ht : T (envOfList (names.map (val G) ++ consts))) :
    OnTail W fun e ↦ T (envOfList (names.map (val (K e)) ++ consts)) := by
  obtain ⟨p, hp, hf⟩ := exists_forcing_condition hT hn hc h.generic ht
  exact (h.tail p hp).mono fun e he hpe ↦ hf _ (h.filters e he) hpe

/-- Any subset of a countable ground set has the same value on a tail. -/
theorem fixed (h : Stable P G W K) (hτ : τ ∈ M.carrier) (hn : IsName P.P τ)
    (hC : C ∈ M.carrier) (hc : IsCountableIn M.carrier C) (hs : val G τ ⊆ C) :
    OnTail W fun e ↦ val (K e) τ = val G τ := by
  let N := M.extend _ h.generic
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension P h.generic.one_mem
  have hW : W ∈ N.carrier := h.height ▸ aleph1In_mem
  have hval : val G τ ∈ N.carrier := ⟨τ, hτ, hn, rfl⟩
  obtain ⟨f, hf, hv⟩ := h.table.values hW (hMN hτ)
  have hn' : ∀ σ ∈ [τ], σ ∈ M.carrier ∧ IsName P.P σ := by
    simp only [List.mem_singleton]
    rintro _ rfl
    exact ⟨hτ, hn⟩
  have hsub : OnTail W fun e ↦ val (K e) τ ⊆ C :=
    h.truth (PureDelta0.subset 0 1) hn' (consts := [C]) (by simpa using hC) hs
  have hmem : OnTail W fun e ↦ ∀ x ∈ C, x ∈ apply f e ↔ x ∈ val G τ := by
    refine OnTail.all h.height (hMN hC) (hc.mono hMN)
      (R := fun x e ↦ x ∈ apply f e ↔ x ∈ val G τ) (by zfdef) fun x hx ↦ ?_
    have hxM : ∀ c ∈ [x], c ∈ M.carrier := by simpa using trans hC hx
    by_cases hx' : x ∈ val G τ
    · have ht : OnTail W fun e ↦ x ∈ val (K e) τ :=
        h.truth (PureDelta0.mem 1 0) hn' hxM hx'
      exact ht.mono fun e he hxe ↦ (hv e he).symm ▸ iff_of_true hxe hx'
    · have ht : OnTail W fun e ↦ x ∉ val (K e) τ :=
        h.truth (PureDelta0.mem 1 0).not hn' hxM hx'
      exact ht.mono fun e he hxe ↦ (hv e he).symm ▸ iff_of_false hxe hx'
  refine (hsub.and hmem (h.height ▸ isOrdinal_aleph1In)).mono fun e he h ↦ ?_
  rw [hv e he] at h
  ext x
  exact ⟨fun hx ↦ (h.2 _ (h.1 hx)).mp hx, fun hx ↦ (h.2 _ (hs hx)).mpr hx⟩

end Stable

end TopologyByExample.Forcing.PromiseSeparation
