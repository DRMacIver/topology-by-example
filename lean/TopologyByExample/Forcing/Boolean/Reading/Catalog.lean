/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Choice
public import TopologyByExample.Forcing.Boolean.Definable
public import TopologyByExample.Forcing.Boolean.Language
public import TopologyByExample.Forcing.FormulaMeta.Apply
public import TopologyByExample.Forcing.FormulaMeta.ElemTactic
public import TopologyByExample.Forcing.FormulaMeta.Forcing

/-!
# Ground-model catalogs of names

A catalog of a name σ lists names for members of σ. Each entry works
in every generic extension. Each name for a member has an index that
works simultaneously in every extension. In particular this is stronger
than a surjection evaluated separately in each extension.

`CatalogCode` is the internal predicate used to choose many catalogs at
once. For a fixed order, work with `Name.Catalog` instead.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open TransitiveModel


/-- A table of names covering σ up to forced equality, expressed on codes. -/
def CatalogCode (V : Set ZFSet.{u}) (A L o σ I T : ZFSet.{u}) : Prop :=
  (∀ i ∈ I, IsName A (apply T i) ∧ UniformForcesMem V A L o (apply T i) σ) ∧
  ∀ y ∈ V, IsName A y → UniformForcesMem V A L o y σ →
    ∃ i ∈ I, UniformForcesEq V A L o (apply T i) y

theorem catalogCode_def {V : Set ZFSet.{u}} [TransitiveModel V] :
    DefinablePred V fun ρ ↦ CatalogCode V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  have hn : Definable2 V IsName := DefinablePred.isName 0 1
  have hd : Definable3 V fun y f i ↦ y = apply f i :=
    DefinablePred.eq' (.var 0) (DefTerm.apply (.var 1) (.var 2))
  have hm : ∀ f ∈ V, ∀ i ∈ V, apply f i ∈ V := fun _ h _ hi ↦ apply_mem h hi
  unfold CatalogCode
  zfdef [hn, hd, hm]
  all_goals
    first
    | zfapp (definable5_uniformForcesMem (M := V))
    | zfapp (definable5_uniformForcesEq (M := V))
  all_goals zfdef [hd, hm]

namespace Name

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {σ τ : P.Name} {I T i : ZFSet.{u}}

theorem uniformMem_iff (σ τ : P.Name) :
    UniformForcesMem M.carrier P.P P.le P.one σ.code τ.code ↔
      ∀ G, ∀ hg : IsGeneric P G, σ.eval hg ∈ τ.eval hg := by
  rw [uniformForcesMem_iff_forcesMem P P.one_mem σ.mem τ.mem,
    forcesMem_iff_forall_generic M P P.one_mem_P σ.mem τ.mem σ.isName τ.isName]
  exact forall₂_congr fun _ hg ↦ imp_iff_right hg.one_mem

theorem uniformEq_iff (σ τ : P.Name) :
    UniformForcesEq M.carrier P.P P.le P.one σ.code τ.code ↔
      ∀ G, ∀ hg : IsGeneric P G, σ.eval hg = τ.eval hg := by
  rw [uniformForcesEq_iff_forcesEq P P.one_mem σ.mem τ.mem,
    forcesEq_iff_forall_generic M P P.one_mem_P σ.mem τ.mem σ.isName τ.isName]
  exact forall₂_congr fun _ hg ↦ imp_iff_right hg.one_mem

/-- A ground-model table enumerating names for members of σ. -/
structure Catalog (σ : P.Name) (I T : ZFSet.{u}) : Prop where
  indices : I ∈ M.carrier
  mem : T ∈ M.carrier
  covers : CatalogCode M.carrier P.P P.le P.one σ.code I T

namespace Catalog

variable (c : σ.Catalog I T)

/-- The name at a given entry of the table. -/
def entry (hi : i ∈ I) : P.Name :=
  ⟨apply T i, apply_mem c.mem (trans c.indices hi), (c.covers.1 i hi).1⟩

include c

theorem sound (hi : i ∈ I) {G} (hg : IsGeneric P G) :
    (c.entry hi).eval hg ∈ σ.eval hg :=
  ((c.entry hi).uniformMem_iff σ).mp (c.covers.1 i hi).2 G hg

theorem complete (τ : P.Name) (h : ∀ G, ∀ hg : IsGeneric P G, τ.eval hg ∈ σ.eval hg) :
    ∃ i, ∃ hi : i ∈ I, ∀ G, ∀ hg : IsGeneric P G, (c.entry hi).eval hg = τ.eval hg := by
  obtain ⟨i, hi, he⟩ := c.covers.2 τ.code τ.mem τ.isName ((τ.uniformMem_iff σ).mpr h)
  exact ⟨i, hi, ((c.entry hi).uniformEq_iff τ).mp he⟩

/-- Any member at one generic is read by some index. -/
theorem tag (hne : ∃ i, i ∈ I) {G} (hg : IsGeneric P G) {x : ZFSet.{u}} (hx : x ∈ σ.eval hg) :
    ∃ i, ∃ hi : i ∈ I, (c.entry hi).eval hg = x := by
  obtain ⟨a, ha, hn, rfl⟩ := trans (σ.mem_extend hg) hx
  let τ : P.Name := ⟨a, ha, hn⟩
  have pick := witness% P [x := τ, s := σ] in _V for y => y ∈ s ∧ (x ∈ s → y = x)
  obtain ⟨i, hi⟩ := hne
  obtain ⟨μ, hμ⟩ := pick fun _ hk ↦ by
    by_cases hy : τ.eval hk ∈ σ.eval hk
    · exact ⟨_, τ.mem_extend hk, hy, fun _ ↦ rfl⟩
    exact ⟨_, (c.entry hi).mem_extend hk, c.sound hi hk, fun he ↦ (hy he).elim⟩
  obtain ⟨j, hj, he⟩ := c.complete μ fun G hg ↦ (hμ G hg).1
  exact ⟨j, hj, (he G hg).trans ((hμ G hg).2 hx)⟩

end Catalog

end Name

end TopologyByExample.Forcing.ForcingPoset
