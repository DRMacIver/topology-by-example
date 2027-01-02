/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Rows.Align

/-!
# Separating supports inside a given generic

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Symmetric.RowForcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {G : Set ZFSet.{u}}
  {D f B : ZFSet.{u}} {R : RowForcing M}

open PosetAutomorphism

variable (R : RowForcing M) {i j l x p t : ZFSet.{u}}
  {μ ν : PosetAutomorphism R.poset} {A C F : Set ZFSet.{u}}

variable {a b : ZFSet.{u}}

/-- Given a condition in the generic, move a second support off itself
outside the first. The translated condition is in the same generic. -/
theorem separate (hs : R.FiniteSupports) (hG : IsGeneric R.poset G)
    (ha : a ∈ R.system.basis.sets) (hb : b ∈ R.system.basis.sets) (hp : p ∈ G) :
    ∃ π : PosetAutomorphism R.poset, R.system.Preserves π ∧ System.Fixes π a ∧
      (∀ x ∈ b, π.autName x ∈ b → π.autName x ∈ a) ∧ apply π.fn p ∈ G := by
  have ham := trans R.system.basis.mem ha
  have hbm := trans R.system.basis.mem hb
  have hc := R.system.codes_mem
  have hl := R.poset.le_mem
  have hpp := hG.subset hp
  have hpm := trans R.poset.P_mem hpp
  obtain ⟨t, ht, ⟨f, hf, he, hn, hm⟩, -⟩ := hG.meets_definable_denseBelow hp
    (Q := fun t ↦ ∃ f ∈ R.system.codes, (∀ x ∈ a, Renames M R.poset.P f x x) ∧
      (∀ x ∈ b, ∀ y ∈ b, Renames M R.poset.P f x y → y ∈ a) ∧
      ZFSet.pair t (apply f p) ∈ R.poset.le)
    (by zfdef [definable_renames R.poset]) (by
      intro q hq hqp
      obtain ⟨π, hπ, hfix, hmove, t, ht, h₀, h₁⟩ := R.displace hG hq
        (hs _ ha) (fun _ hx ↦ R.system.basis.subset ha hx)
        (hs _ hb) (fun _ hx ↦ R.system.basis.subset hb hx) (hs _ hb)
      refine ⟨t, ht, h₀, π.fn, hπ.code, fun x hx ↦
        (π.renames_iff (trans ham hx)).mpr (hfix x hx).symm, ?_,
        R.poset.le_trans h₁ ((π.le_iff _ hq _ hpp).mp hqp)⟩
      intro x hx y hy hey
      have e := (π.renames_iff (trans hbm hx)).mp hey
      subst y
      have hxa := hmove x hx hy
      rw [hfix _ hxa]
      exact hxa)
  obtain ⟨π, hπ, rfl⟩ := R.system.mem_codes.mp hf
  exact ⟨π, hπ, fun x hx ↦ ((π.renames_iff (trans ham hx)).mp (he _ hx)).symm,
    fun x hx hy ↦ hn _ hx _ hy ((π.renames_iff (trans hbm hx)).mpr rfl),
    hG.upward ht (π.apply_mem_P hpp) hm⟩


end TopologyByExample.Forcing.Symmetric.RowForcing
