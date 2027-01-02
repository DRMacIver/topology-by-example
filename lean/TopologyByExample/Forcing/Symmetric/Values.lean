/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Extension
public import TopologyByExample.Forcing.Definability.PurePairs

/-!
# Comparing values in symmetric extensions

A bounded statement true of a tuple of names stays true of the renamed tuple
whenever the new generic contains the renamed condition. For a functional
graph and a ground argument, a compatible renaming that fixes the graph
therefore cannot move the output to a uniformly different name.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Symmetric.System

open TransitiveModel PosetAutomorphism

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M} {S : System P}
  {G : Set ZFSet.{u}}

/-- Localize a bounded fact once, then transport it along any permitted symmetry. -/
theorem move_bounded (hG : IsGeneric P G) {R : (ℕ → ZFSet.{u}) → Prop}
    (hd : PureDelta0 R) {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, S.HS (ρ i))
    (hr : R (val G ∘ ρ)) :
    ∃ p ∈ G, ∀ π : PosetAutomorphism P, S.Preserves π →
      ∀ K, IsGeneric P K → apply π.fn p ∈ K → R (val K ∘ (π.autName ∘ ρ)) := by
  obtain ⟨φ, _, hφ⟩ := hd.exists_formula
  have h := (hφ _ (S.domain.transitive G) (val G ∘ ρ) (fun i ↦ (hρ i).val_mem G)).mpr hr
  obtain ⟨p, hp, hf⟩ := (S.truth hG φ hρ).mp h
  refine ⟨p, hp, fun π hπ K hk hpk ↦ ?_⟩
  have hh : ∀ i, S.HS ((π.autName ∘ ρ) i) := fun i ↦ (hρ i).rename hπ
  exact (hφ _ (S.domain.transitive K) _ (fun i ↦ (hh i).val_mem K)).mp
    ((S.truth hk φ hh).mpr ⟨_, hpk, hπ.forces hρ hf⟩)

variable {a f x y p : ZFSet.{u}} {π σ : PosetAutomorphism P}

/-- Agreement on a support suffices to agree on the supported name. -/
theorem Supports.agree (h : S.Supports a x) (ha : a ∈ S.basis.sets) (hx : S.HS x)
    (hπ : S.Preserves π) (hσ : S.Preserves σ)
    (he : ∀ t ∈ a, π.autName t = σ.autName t) : π.autName x = σ.autName x := by
  have hk := h (σ.symm.comp π) (hσ.symm.comp hπ) fun t ht ↦ by
    rw [comp_autName, he _ ht, σ.autName_symm_autName (S.name (S.basis.subset ha ht))]
  have h' := congrArg σ.autName hk
  rwa [comp_autName, σ.autName_autName_symm (π.isName_autName hx.name)] at h'

/-- Local support only controls the value when both conditions belong to
the given generic. It will be turned into a globally supported name. -/
def LocalSupport (S : System P) (G : Set ZFSet.{u}) (a x : ZFSet.{u}) : Prop :=
  ∃ p ∈ G, ∀ π : PosetAutomorphism P, S.Preserves π → Fixes π a →
    apply π.fn p ∈ G → val G (π.autName x) = val G x

/-- Localize the identity `f(x) = y` at a ground argument. -/
theorem HS.read (hf : S.HS f) (hG : IsGeneric P G) (hx : x ∈ M) (hy : S.HS y)
    (hfn : IsFunction (val G f)) (he : ZFSet.pair x (val G y) ∈ val G f) :
    ∃ p ∈ G, ∀ π : PosetAutomorphism P, S.Preserves π →
      ∀ K, IsGeneric P K → apply π.fn p ∈ K →
      IsFunction (val K (π.autName f)) ∧
        ZFSet.pair x (val K (π.autName y)) ∈ val K (π.autName f) := by
  let ρ := envCons f (envCons (check P.one x) fun _ ↦ y)
  have hρ : ∀ i, S.HS (ρ i) := fun | 0 => hf | 1 => S.hs_check hx | _+2 => hy
  have hd := (pureDelta0_isFunction.{u} 0).and (PureDelta0.pair_mem 1 2 0)
  have hr : ZFSet.pair (val G (check P.one x)) (val G y) ∈ val G f := by
    rwa [val_check hG.one_mem]
  obtain ⟨p, hp, h⟩ := move_bounded hG hd hρ ⟨hfn, hr⟩
  refine ⟨p, hp, fun π hπ K hk hp' ↦ ?_⟩
  have hm := h π hπ K hk hp'
  change IsFunction (val K (π.autName f)) ∧
    ZFSet.pair (val K (π.autName (check P.one x))) (val K (π.autName y)) ∈
      val K (π.autName f) at hm
  rwa [π.autName_check, val_check hk.one_mem] at hm

/-- Distinct values remain distinct in every generic through some condition. -/
theorem HS.separates (hx : S.HS x) (hy : S.HS y) (hG : IsGeneric P G)
    (he : val G x ≠ val G y) :
    ∃ p ∈ G, ∀ K, IsGeneric P K → p ∈ K → val K x ≠ val K y := by
  let ρ := envCons x fun _ ↦ y
  have hρ : ∀ i, S.HS (ρ i) := fun | 0 => hx | _+1 => hy
  obtain ⟨p, hp, h⟩ := move_bounded hG (PureDelta0.eq 0 1).not hρ he
  refine ⟨p, hp, fun K hk hpk ↦ ?_⟩
  have hm : val K ((ident P).autName x) ≠ val K ((ident P).autName y) :=
    h _ S.preserves_ident K hk (by
      rw [show apply (ident P).fn p = p from apply_idFunc (hG.subset hp)]
      exact hpk)
  rwa [ident_autName hx.name, ident_autName hy.name] at hm

/-- A name for a function cannot send a ground argument to a value that
can always be moved, keeping its support and compatibility with a condition. -/
theorem HS.agree_at_ground (hf : S.HS f) (hM : M.Countable)
    (hG : IsGeneric P G) (hx : x ∈ M) (hy : S.HS y)
    (hfn : IsFunction (val G f)) (he : ZFSet.pair x (val G y) ∈ val G f) :
    ∃ p ∈ G, ∀ π : PosetAutomorphism P, S.Preserves π →
      π.autName f = f → P.Compat (apply π.fn p) p →
      ∃ K, IsGeneric P K ∧ val K (π.autName y) = val K y := by
  obtain ⟨p, hp, h⟩ := hf.read hG hx hy hfn he
  refine ⟨p, hp, fun π hπ hfix hc ↦ ?_⟩
  obtain ⟨r, hr, hi, hj⟩ := hc
  obtain ⟨K, hk, hrk⟩ := exists_generic_of_countable hM P hr
  have hm := h π hπ K hk (hk.upward hrk hi.mem_right hi)
  have ho := h (ident P) S.preserves_ident K hk (by
    rw [show apply (ident P).fn p = p from apply_idFunc (hG.subset hp)]
    exact hk.upward hrk hj.mem_right hj)
  rw [hfix] at hm
  rw [ident_autName hf.name, ident_autName hy.name] at ho
  exact ⟨K, hk, hm.1.2 _ _ _ hm.2 ho.2⟩

end TopologyByExample.Forcing.Symmetric.System
