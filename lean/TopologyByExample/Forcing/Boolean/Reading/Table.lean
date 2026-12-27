/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Indexed
public import TopologyByExample.Forcing.Boolean.Reading.Catalog
public import TopologyByExample.Forcing.Definability.ChoiceTables

/-!
# Two-dimensional tables of names

A row of a name table is a catalog. The first coordinate can for
instance specify a guide, and the second enumerates names for the
conditions accepted by that guide. A subset of conditions can vary
with the generic. All the indices and names are in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {D I X d i : ZFSet.{u}}

/-- A table of catalogs, one for each ground index in D. The predicate
describes the desired members in an extension. -/
structure NameTable (P : ForcingPoset M.carrier) (D I X : ZFSet.{u})
    (R : ∀ G, IsGeneric P G → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  domain : D ∈ M.carrier
  indices : I ∈ M.carrier
  mem : X ∈ M.carrier
  rows : ∀ d ∈ D, ∃ σ : P.Name, ∃ T, σ.Catalog I T ∧
    (∀ i ∈ I, apply X (ZFSet.pair d i) = apply T i) ∧
    ∀ G, ∀ hg : IsGeneric P G, ∀ x ∈ (M.extend P hg).carrier, x ∈ σ.eval hg ↔ R G hg d x

namespace NameTable

variable {R : ∀ G, IsGeneric P G → ZFSet.{u} → ZFSet.{u} → Prop}
  (c : P.NameTable D I X R)

include c

theorem name {e} (he : e ∈ ZFSet.prod D I) : IsName P.P (apply X e) := by
  obtain ⟨d, hd, i, hi, rfl⟩ := ZFSet.mem_prod.mp he
  obtain ⟨_, _, h, hf, _⟩ := c.rows d hd
  rw [hf i hi]
  exact (h.entry hi).isName

theorem valid (hd : d ∈ D) (hi : i ∈ I) {G} (hg : IsGeneric P G) :
    R G hg d (val G (apply X (ZFSet.pair d i))) := by
  obtain ⟨_, _, h, hf, hr⟩ := c.rows d hd
  rw [hf i hi]
  exact (hr G hg _ ((h.entry hi).mem_extend hg)).mp (h.sound hi hg)

theorem complete (hd : d ∈ D) (τ : P.Name)
    (h : ∀ G, ∀ hg : IsGeneric P G, R G hg d (τ.eval hg)) :
    ∃ i ∈ I, ∀ G, ∀ hg : IsGeneric P G, val G (apply X (ZFSet.pair d i)) = τ.eval hg := by
  obtain ⟨_, _, r, hf, hr⟩ := c.rows d hd
  obtain ⟨i, hi, he⟩ := r.complete τ fun G hg ↦ (hr G hg _ (τ.mem_extend hg)).mpr (h G hg)
  exact ⟨i, hi, fun G hg ↦ by rw [hf i hi]; exact he G hg⟩

theorem tag (hne : ∃ i, i ∈ I) (hd : d ∈ D) {G} (hg : IsGeneric P G)
    {x} (hx : x ∈ (M.extend P hg).carrier) (h : R G hg d x) :
    ∃ i ∈ I, val G (apply X (ZFSet.pair d i)) = x := by
  obtain ⟨_, _, r, hf, hr⟩ := c.rows d hd
  obtain ⟨i, hi, he⟩ := r.tag hne hg ((hr G hg x hx).mpr h)
  exact ⟨i, hi, by rw [hf i hi]; exact he⟩

end NameTable

/-- Simultaneously choose catalogs for a definable family of names. -/
theorem IndexedName.catalogs {hd : D ∈ M.carrier} (σ : P.IndexedName hd)
    (hi : I ∈ M.carrier) (h : ∀ d, ∀ h : d ∈ D, ∃ T, (σ.entry h).Catalog I T)
    {R : ∀ G, IsGeneric P G → ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : ∀ d, ∀ h : d ∈ D, ∀ G, ∀ hg : IsGeneric P G, ∀ x ∈ (M.extend P hg).carrier,
      x ∈ (σ.entry h).eval hg ↔ R G hg d x) : ∃ X, P.NameTable D I X R := by
  let S d := CatalogCode M.carrier P.P P.le P.one (σ.code d) I
  have hs : Definable2 M.carrier S := catalogCode_def.substitute
    (.cons (.const P.P_mem) (.cons (.const P.le_mem) (.cons (.const P.one_mem)
      (.cons σ.term (.cons (.const hi) (.last (.var 1)))))))
  obtain ⟨T, ht, _, _, _, he⟩ := exists_selector_in_model hd hs fun d h' ↦ by
    obtain ⟨t, hc⟩ := h d h'
    exact ⟨t, hc.mem, hc.covers⟩
  obtain ⟨X, hx, hf⟩ := exists_uncurry_apply hd hi ht
  exact ⟨X, hd, hi, hx, fun d h ↦ ⟨σ.entry h, apply T d,
    ⟨hi, apply_mem ht (trans hd h), he d h⟩, hf d h, hr d h⟩⟩

end TopologyByExample.Forcing.ForcingPoset
