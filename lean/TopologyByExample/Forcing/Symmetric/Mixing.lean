/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Values

/-!
# Making local support uniform

Take the orbit of one entry under the stabilizer. When the value is
locally fixed, the orbit evaluates to a singleton. Union removes the
singleton and leaves the same support. Bounding all the possible names
in advance avoids choosing representatives outside the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Symmetric.System

open TransitiveModel PosetAutomorphism

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M} {S : System P}
  {G : Set ZFSet.{u}}
  {a x D X τ : ZFSet.{u}}

/-- Mix the translates of one name below a condition witnessing local support.
The bound D on the orbit can be shared by many such constructions. -/
theorem LocalSupport.mix (h : S.LocalSupport G a x) (hG : IsGeneric P G)
    (ha : a ∈ S.basis.sets) (hx : S.HS x) (hd : D ∈ M)
    (ho : ∀ π : PosetAutomorphism P, S.Preserves π → π.autName x ∈ D) :
    ∃ t, S.HS t ∧ S.Supports a t ∧ val G t = val G x ∧
      t ⊆ ZFSet.prod (dom (ZFSet.sUnion D)) P.P := by
  obtain ⟨p, hp, he⟩ := h
  let u := ZFSet.sep (fun z ↦ ∃ f ∈ S.codes, (∀ y ∈ a, Renames M P.P f y y) ∧
    ∃ t ∈ D, Renames M P.P f x t ∧ z = ZFSet.pair t (apply f p)) (ZFSet.prod D P.P)
  have ham := trans S.basis.mem ha
  have hpp := hG.subset hp
  have hpm := trans P.P_mem hpp
  have hxm := hx.mem
  have hc := S.codes_mem
  have hu : u ∈ M :=
    sep_mem_of_definable (by zfdef [definable_renames P]) (prod_mem hd P.P_mem)
  have hm (z) : z ∈ u ↔ ∃ π : PosetAutomorphism P, S.Preserves π ∧ Fixes π a ∧
      z = ZFSet.pair (π.autName x) (apply π.fn p) := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨_, f, hf, hfix, t, _, ht, rfl⟩
      obtain ⟨π, hπ, rfl⟩ := S.mem_codes.mp hf
      rw [(π.renames_iff hxm).mp ht]
      exact ⟨π, hπ, fun y hy ↦ ((π.renames_iff (trans ham hy)).mp (hfix _ hy)).symm, rfl⟩
    · rintro ⟨π, hπ, hfix, rfl⟩
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨ho π hπ, π.apply_mem_P hpp⟩, _, hπ.code,
        fun y hy ↦ (π.renames_iff (trans ham hy)).mpr (hfix _ hy).symm,
        _, ho π hπ, (π.renames_iff hxm).mpr rfl, rfl⟩
  have hu' : ∀ z ∈ u, ∃ t q, z = ZFSet.pair t q ∧ q ∈ P.P ∧ S.HS t := by
    intro z hz
    obtain ⟨π, hπ, _, rfl⟩ := (hm _).mp hz
    exact ⟨_, _, rfl, π.apply_mem_P hpp, hx.rename hπ⟩
  have hn : IsName P.P u := isName_iff.mpr fun z hz ↦ by
    obtain ⟨t, q, rfl, hq, ht⟩ := hu' z hz
    exact ⟨t, q, rfl, hq, ht.name⟩
  have hs : S.Supports a u := by
    refine supports_of_entries ha hn ?_
    intro π hπ hfix t q ht
    obtain ⟨σ, hσ, hfix', eq⟩ := (hm _).mp ht
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
    exact (hm _).mpr ⟨_, hπ.comp hσ, fun y hy ↦ by
      rw [comp_autName, hfix' _ hy, hfix _ hy], by rw [comp_autName, apply_comp _ _ hpp]⟩
  have hv : val G u = {val G x} := by
    ext z
    rw [mem_val, ZFSet.mem_singleton]
    constructor
    · rintro ⟨t, q, ht, hq, rfl⟩
      obtain ⟨π, hπ, hfix, eq⟩ := (hm _).mp ht
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
      exact he π hπ hfix hq
    · rintro rfl
      refine ⟨x, p, (hm _).mpr ⟨_, S.preserves_ident, fun y hy ↦
        ident_autName (S.name (S.basis.subset ha hy)), ?_⟩, hp, rfl⟩
      rw [ident_autName hx.name, show apply (ident P).fn p = p from apply_idFunc hpp]
  have hsu := HS.intro hu ⟨a, ha, hs⟩ hu'
  refine ⟨_, hsu.union, hs.union ha hsu, by
    rw [val_unionName hG.toIsFilter, hv, ZFSet.sUnion_singleton], ?_⟩
  intro z hz
  obtain ⟨t, q, rfl, hq, _⟩ := hsu.union.cases_entry hz
  obtain ⟨w, r, s, hw, ht, -, -⟩ := entry_unionName.mp hz
  have hwd := (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hw).1).1
  exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨s, ZFSet.mem_sUnion.mpr ⟨w, hwd, ht⟩⟩, hq⟩

/-- A single support for a ground collection of names covering X pointwise.
The collection may have additional values. -/
def Pointwise (S : System P) (G : Set ZFSet.{u}) (a X : ZFSet.{u}) : Prop :=
  a ∈ S.basis.sets ∧ ∃ τ, S.HS τ ∧ X ⊆ val G τ ∧ ∀ t ∈ dom τ, S.Supports a t

/-- Local support of all members gives bounded representatives with common support. -/
theorem pointwise_of_local (hG : IsGeneric P G) (ha : a ∈ S.basis.sets) (hx : X ∈ S.extension G)
    (he : ∀ t, S.HS t → val G t ∈ X → S.LocalSupport G a t) : S.Pointwise G a X := by
  obtain ⟨τ, ht, rfl⟩ := mem_extension.mp hx
  obtain ⟨D, hd, ho⟩ := S.orbit (dom_mem ht.mem)
  have hbound := prod_mem (dom_mem (sUnion_mem hd)) P.P_mem
  let B := ZFSet.sep (fun t ↦ S.HS t ∧ S.Supports a t)
    (powersetIn M (ZFSet.prod (dom (ZFSet.sUnion D)) P.P))
  have ham := trans S.basis.mem ha
  have hb : B ∈ M := sep_mem_of_definable (by zfdef [S.definable_hs, S.definable_supports])
    (powersetIn_mem hbound)
  have hbs (t) (ht : t ∈ B) := (ZFSet.mem_sep.mp ht).2
  have hτ := hs_family hb (fun t ht ↦ (hbs t ht).1) ha fun π hπ hf t ht ↦
    ((hbs _ ht).2 π hπ hf).symm ▸ ht
  refine ⟨ha, _, hτ, ?_, ?_⟩
  · intro z hz
    obtain ⟨x, p, h, _, rfl⟩ := mem_val.mp hz
    have hm := ht.entry h
    obtain ⟨t, h₀, h₁, h₂, h₃⟩ := (he x hm hz).mix hG ha hm hd fun π hπ ↦
      (ho _).mpr ⟨π, hπ, x, mem_dom.mpr ⟨p, h⟩, rfl⟩
    have htb : t ∈ B := ZFSet.mem_sep.mpr ⟨(mem_powersetIn hbound).mpr ⟨h₀.mem, h₃⟩, h₀, h₁⟩
    exact mem_val.mpr ⟨t, _, ZFSet.pair_mem_prod.mpr
      ⟨htb, ZFSet.mem_singleton.mpr rfl⟩, hG.one_mem, h₂⟩
  · intro t h
    obtain ⟨q, hq⟩ := mem_dom.mp h
    exact (hbs _ (ZFSet.pair_mem_prod.mp hq).1).2

end TopologyByExample.Forcing.Symmetric.System
