/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Names
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Covering a ground family by an invariant name

The collection of images of a set of names under every permitted automorphism
is itself a set in the ground model. If the original names are hereditarily
symmetric, the new family has an empty support and still consists of
hereditarily symmetric names. This is the covering step needed for ZF.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Symmetric.System

open TransitiveModel PosetAutomorphism

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M} {S : System P}
  {a x B : ZFSet.{u}}

/-- To establish support, it suffices to send entries to entries. Invariance
in the other direction then follows by applying the same rule to the inverse. -/
theorem supports_of_entries (ha : a ∈ S.basis.sets) (hn : IsName P.P x)
    (he : ∀ π : PosetAutomorphism P, S.Preserves π → Fixes π a →
      ∀ t p, ZFSet.pair t p ∈ x → ZFSet.pair (π.autName t) (apply π.fn p) ∈ x) :
    S.Supports a x := by
  intro π hp hf
  ext z
  rw [π.mem_autName]
  constructor
  · rintro ⟨t, p, ht, _, rfl⟩
    exact he π hp hf t p ht
  · intro hz
    obtain ⟨t, p, rfl, hq, ht⟩ := isName_iff.mp hn _ hz
    have hi := hf.symm (S.basis.subset ha)
    refine ⟨_, _, he π.symm hp.symm hi _ _ hz, π.symm.apply_mem_P hq, ?_⟩
    rw [π.autName_autName_symm ht, π.apply_apply_symm hq]

theorem supported_of_entries (ha : a ∈ S.basis.sets) (hn : IsName P.P x)
    (he : ∀ π : PosetAutomorphism P, S.Preserves π → Fixes π a →
      ∀ t p, ZFSet.pair t p ∈ x → ZFSet.pair (π.autName t) (apply π.fn p) ∈ x) :
    S.Supported x :=
  ⟨a, ha, supports_of_entries ha hn he⟩

/-- Bundle a ground family of names with a common support into one name. -/
theorem hs_family (hb : B ∈ M) (hn : ∀ t ∈ B, S.HS t)
    (ha : a ∈ S.basis.sets)
    (hi : ∀ π : PosetAutomorphism P, S.Preserves π → Fixes π a →
      ∀ t ∈ B, π.autName t ∈ B) : S.HS (ZFSet.prod B {P.one}) := by
  have he : ∀ z ∈ ZFSet.prod B {P.one}, ∃ t p, z = ZFSet.pair t p ∧ p ∈ P.P ∧ S.HS t := by
    intro z hz
    obtain ⟨t, ht, _, hp, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain rfl := ZFSet.mem_singleton.mp hp
    exact ⟨t, _, rfl, P.one_mem_P, hn t ht⟩
  have hn' : IsName P.P (ZFSet.prod B {P.one}) := isName_iff.mpr fun z hz ↦ by
    obtain ⟨t, p, rfl, hp, ht⟩ := he z hz
    exact ⟨t, p, rfl, hp, ht.name⟩
  refine HS.intro (prod_mem hb (singleton_mem P.one_mem)) (supported_of_entries ha hn' ?_) he
  intro π hp hf t q ht
  obtain ⟨ht, hq⟩ := ZFSet.pair_mem_prod.mp ht
  rw [ZFSet.mem_singleton.mp hq, π.map_one]
  exact ZFSet.pair_mem_prod.mpr ⟨hi π hp hf t ht, ZFSet.mem_singleton.mpr rfl⟩

/-- The permitted orbit of a set of names exists in the ground. -/
theorem orbit (S : System P) (hb : B ∈ M) :
    ∃ D ∈ M, ∀ y, y ∈ D ↔ ∃ π : PosetAutomorphism P, S.Preserves π ∧
      ∃ t ∈ B, y = π.autName t := by
  let R := fun z y ↦ ∃ f ∈ S.codes, ∃ t ∈ B, z = ZFSet.pair f t ∧ Renames M P.P f t y
  have hc := S.codes_mem
  have hr : Definable2 M R := by
    unfold R
    zfdef [definable_renames P]
  have hu : ∀ z ∈ ZFSet.prod S.codes B, ∃! y, y ∈ M ∧ R z y := by
    intro z hz
    obtain ⟨f, hf, t, ht, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨π, hp, rfl⟩ := S.mem_codes.mp hf
    have hm := trans hb ht
    refine ⟨_, ⟨π.autName_mem hm, _, hp.code, t, ht, rfl, (π.renames_iff hm).mpr rfl⟩, ?_⟩
    rintro y ⟨_, f, _, t', _, he, hy⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (π.renames_iff hm).mp hy
  obtain ⟨D, hd, he⟩ := replacement_of_definable hr (prod_mem hc hb) hu
  refine ⟨D, hd, fun y ↦ ?_⟩
  rw [he]
  constructor
  · rintro ⟨_, _, _, f, hf, t, ht, _, hy⟩
    obtain ⟨π, hp, rfl⟩ := S.mem_codes.mp hf
    exact ⟨π, hp, t, ht, (π.renames_iff (trans hb ht)).mp hy⟩
  · rintro ⟨π, hp, t, ht, rfl⟩
    have hm := trans hb ht
    exact ⟨π.autName_mem hm, _, ZFSet.pair_mem_prod.mpr ⟨hp.code, ht⟩,
      _, hp.code, t, ht, rfl, (π.renames_iff hm).mpr rfl⟩

/-- Covering does not require that the family `B` itself have a support. -/
theorem cover (hb : B ∈ M) (hn : ∀ t ∈ B, S.HS t) :
    ∃ τ ∈ M, S.HS τ ∧ ∀ t ∈ B, ZFSet.pair t P.one ∈ τ := by
  obtain ⟨D, hd, he⟩ := S.orbit hb
  have hh : ∀ t ∈ D, S.HS t := by
    intro t ht
    obtain ⟨π, hp, s, hs, rfl⟩ := (he t).mp ht
    exact (hn s hs).rename hp
  have h := hs_family hd hh S.basis.empty fun π hp _ t ht ↦ by
    obtain ⟨σ, hσ, s, hs, rfl⟩ := (he t).mp ht
    exact (he _).mpr ⟨_, hp.comp hσ, s, hs, (comp_autName _ _ _).symm⟩
  refine ⟨_, h.mem, h, fun t ht ↦ ZFSet.pair_mem_prod.mpr ⟨(he t).mpr ?_,
    ZFSet.mem_singleton.mpr rfl⟩⟩
  exact ⟨ident P, S.preserves_ident, t, ht, (ident_autName (hn t ht).name).symm⟩

end TopologyByExample.Forcing.Symmetric.System
