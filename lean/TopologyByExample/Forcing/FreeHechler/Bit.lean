/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Presentation

/-!
# One bit from any nontrivial iterand

Use membership of the least condition with an incompatible partner. This reads a bit
without requiring the enumeration of a forcing to follow any special convention.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel Hechler FreePoset

variable {N : CTM.{u}} {O R z i : ZFSet.{u}}

/-- The condition `i` has an incompatible partner. -/
@[expose] def HasIncompatible (O : ZFSet.{u}) (r : ZFSet.{u} → ZFSet.{u} → Prop) (i : ZFSet.{u}) :=
  ∃ j ∈ O, ¬ ∃ k ∈ O, r k i ∧ r k j

/-- The filter contains the least condition having an incompatible partner. -/
@[expose] def Bit (O : ZFSet.{u}) (r : ZFSet.{u} → ZFSet.{u} → Prop)
    (g : ZFSet.{u} → Prop) :=
  ∃ i ∈ O, g i ∧ HasIncompatible O r i ∧ ∀ j ∈ i, ¬ HasIncompatible O r j

/-- The bit read from the coded order `R` and filter `g`. -/
@[expose] def FilterBit (O R g : ZFSet.{u}) : Prop := Bit O (fun k i ↦ ZFSet.pair k i ∈ R) (· ∈ g)

/-- Each presented order has two incompatible conditions. -/
theorem Presentation.hasIncompatible {V : Set ZFSet.{u}} [TransitiveModel V]
    (h : Presentation V R z) : ∃ i ∈ aleph1In V,
      HasIncompatible (aleph1In V) (fun k j ↦ ZFSet.pair k j ∈ R) i := by
  obtain ⟨S, hS, e, -, A, -, P, -, -, h⟩ := h
  rcases h with ⟨-, -, -, c⟩ | ⟨hs, hthin, rfl, rfl, c⟩
  · obtain ⟨f, hf, -⟩ := c.zero
    have h0 := snoc_mem_finSeqs empty_mem_finSeqs_omega (zfNat_mem_omega 0)
    have h1 := snoc_mem_finSeqs empty_mem_finSeqs_omega (zfNat_mem_omega 1)
    obtain ⟨i, hi, hI⟩ := c.surj _ h0 _ hf
    obtain ⟨j, hj, hJ⟩ := c.surj _ h1 _ hf
    refine ⟨i, hi, j, hj, ?_⟩
    rintro ⟨k, hk, hki, hkj⟩
    obtain ⟨t, ht, f', hf', hK⟩ := c.total _ hk
    have ha := ((c.le_iff _ hk _ hi _ ht _ h0 _ hf' _ hf hK hI).mp hki).1
    have hb := ((c.le_iff _ hk _ hj _ ht _ h1 _ hf' _ hf hK hJ).mp hkj).1
    exact Nat.zero_ne_one (zfNat_injective ((finSeqs_isFunction ht).2 _ _ _
      (ha (mem_snoc.mpr (.inl rfl))) (hb (mem_snoc.mpr (.inl rfl)))))
  · obtain ⟨u, hu⟩ := (ZFSet.eq_empty_or_nonempty S).resolve_left hs
    obtain ⟨x, hx, y, hy, rfl, hxy⟩ := hthin.sub _ hu
    have singleton (a) (ha : a ∈ aleph1In V) : ({a} : ZFSet.{u}) ∈ freeParts V S := by
      refine mem_freeParts.mpr ⟨singleton_mem (trans aleph1In_mem ha), ?_, ?_, ?_⟩
      · exact fun _ h ↦ ZFSet.mem_singleton.mp h ▸ ha
      · simp
      · simp [ZFSet.mem_irrefl]
    have h0 := empty_mem_promises hS
    obtain ⟨i, hi, hI⟩ := c.surj _ (singleton _ hx) _ h0
    obtain ⟨j, hj, hJ⟩ := c.surj _ (singleton _ hy) _ h0
    refine ⟨i, hi, j, hj, ?_⟩
    rintro ⟨k, hk, hki, hkj⟩
    obtain ⟨t, ht, f, hf, hK⟩ := c.total _ hk
    have ha := ((c.le_iff _ hk _ hi _ ht _ (singleton _ hx) _ hf _ h0 hK hI).mp hki).1
    have hb := ((c.le_iff _ hk _ hj _ ht _ (singleton _ hy) _ hf _ h0 hK hJ).mp hkj).1
    exact (mem_freeParts.mp ht).2.2.2 _ (ha (ZFSet.mem_singleton.mpr rfl)) _
      (hb (ZFSet.mem_singleton.mpr rfl)) hxy hu

/-- There is a generic filter through any condition of the coded order. -/
theorem exists_genericSet_mem (ho : O ∈ N.carrier) (hr : R ∈ N.carrier)
    (h : IsPre O R) (hi : i ∈ O) :
    ∃ g, IsGenericSet N.carrier O R g ∧ i ∈ g := by
  let P : ForcingPoset N.carrier := ⟨O, R, ∅, ho, hr, empty_mem _, h.zero, h.sub, h.refl,
    fun _ _ _ ↦ h.trans _ _ _, h.top⟩
  obtain ⟨G, hg, hi⟩ := exists_generic N P hi
  have iff {x} : x ∈ genericSet P G ↔ x ∈ G := mem_genericSet hg.subset
  refine ⟨genericSet P G, ⟨fun _ hx ↦ hg.subset (iff.mp hx), iff.mpr hg.one_mem,
    fun _ hx _ he ↦ iff.mpr (hg.upward (iff.mp hx) (h.right he) he), ?_, ?_⟩, iff.mpr hi⟩
  · intro x hx y hy
    obtain ⟨k, hk, hh⟩ := hg.directed (iff.mp hx) (iff.mp hy)
    exact ⟨k, iff.mpr hk, hh⟩
  · intro D hd hD
    obtain ⟨k, hk, hh⟩ := hg.meets_dense D hd hD
    exact ⟨k, iff.mpr hk, hh⟩

/-- The bit can take either prescribed value on a generic filter. -/
theorem choose_bit
    (hz : ∃ i ∈ aleph1In N.carrier,
      HasIncompatible (aleph1In N.carrier) (fun k j ↦ ZFSet.pair k j ∈ R) i)
    (hr : R ∈ N.carrier) (h : IsPre (aleph1In N.carrier) R) (b : Prop) :
    ∃ g, IsGenericSet N.carrier (aleph1In N.carrier) R g ∧
      (FilterBit (aleph1In N.carrier) R g ↔ b) := by
  let f := HasIncompatible (aleph1In N.carrier) (fun k j ↦ ZFSet.pair k j ∈ R)
  obtain ⟨i, ⟨hi, hf⟩, hm⟩ :=
    ZFSet.mem_wf.has_min {i | i ∈ aleph1In N.carrier ∧ f i} hz
  have min (j) (hj : j ∈ i) : ¬ f j :=
    fun hj' ↦ hm j ⟨isOrdinal_aleph1In.isTransitive _ hi hj, hj'⟩ hj
  by_cases hb : b
  · obtain ⟨g, hg, hi'⟩ := exists_genericSet_mem aleph1In_mem hr h hi
    exact ⟨g, hg, iff_of_true ⟨i, hi, hi', hf, min⟩ hb⟩
  obtain ⟨j, hj, hno⟩ := hf
  obtain ⟨g, hg, hj'⟩ := exists_genericSet_mem aleph1In_mem hr h hj
  refine ⟨g, hg, iff_of_false ?_ hb⟩
  rintro ⟨k, hk, hkg, hfk, min'⟩
  rcases (isOrdinal_aleph1In.mem hi).mem_trichotomous (isOrdinal_aleph1In.mem hk) with he | rfl | he
  · exact min' _ he ⟨j, hj, hno⟩
  · obtain ⟨t, ht, hl⟩ := hg.dir _ hkg _ hj'
    exact hno ⟨_, hg.sub ht, hl⟩
  · exact min _ he hfk

end TopologyByExample.Forcing.Book
