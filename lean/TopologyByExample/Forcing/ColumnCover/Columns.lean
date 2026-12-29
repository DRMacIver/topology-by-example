/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.Covering
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Model.Elements

/-!
# Covering rows by a stationary set of columns

For a fixed relation on countable ordinals, ask that any stationary set of columns can
be completed by a finite set to meet every row. In the application a row lists the levels
of a branch at which a given point is separated. Keeping just this relation fixed lets us
handle forcing notions with countable traces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel IndependentSplitting

/-- Some column from `K` contains the entry in row `d`. -/
def MeetsColumn (W d K : ZFSet.{u}) : Prop := ∃ γ ∈ K, ZFSet.pair d γ ∈ W

/-- Any stationary set of columns, supplemented by finitely many, meets every row. -/
def ColumnCover (N : Set ZFSet.{u}) [TransitiveModel N] (W : ZFSet.{u}) : Prop :=
  ∀ S ∈ N, IsStationaryIn N S → ∃ K ∈ finSubsetsIn N (aleph1In N),
    ∀ d ∈ aleph1In N, MeetsColumn W d K ∨ MeetsColumn W d S

/-- Each column containing `δ` contains the column with index `δ` except for rows
accounted for by finitely many earlier columns. -/
def LocalColumns (O W : ZFSet.{u}) : Prop :=
  ∀ δ ∈ O, ∀ γ ∈ O, ZFSet.pair δ γ ∈ W → ∃ L : Set ZFSet.{u}, L.Finite ∧
    (∀ x ∈ L, x ∈ δ) ∧ ∀ d ∈ O, ZFSet.pair d δ ∈ W →
      (∀ x ∈ L, ZFSet.pair d x ∉ W) → ZFSet.pair d γ ∈ W

variable {N : Set ZFSet.{u}} [TransitiveModel N] {O W S K d D V : ZFSet.{u}}

theorem MeetsColumn.mono (h : MeetsColumn W d K) (hs : K ⊆ S) : MeetsColumn W d S :=
  let ⟨γ, hγ, hp⟩ := h; ⟨γ, hs hγ, hp⟩

/-- For the covering property only the finite subsets of the stationary set matter. -/
theorem meetsColumn_finite (hO : O ∈ N) (hs : S ⊆ O) :
    (MeetsColumn W d K ∨ MeetsColumn W d S) ↔ ∃ T ∈ finSubsetsIn N O, T ⊆ S ∧
      (MeetsColumn W d K ∨ MeetsColumn W d T) := by
  constructor
  · rintro (h | ⟨γ, hγ, hp⟩)
    · exact ⟨∅, empty_mem_finSubsetsIn hO, ZFSet.empty_subset S, .inl h⟩
    exact ⟨{γ}, singleton_mem_finSubsetsIn hO (hs hγ),
      fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hγ, .inr ⟨γ, ZFSet.mem_singleton.mpr rfl, hp⟩⟩
  · exact fun ⟨_, _, h, ht⟩ ↦ ht.imp_right fun h' ↦ h'.mono h

/-- Every infinite sequence containing a row at each index has a column repeated infinitely
often. Only the matrix of the sequence has to belong to the model. -/
theorem ColumnCover.exists_often (hc : ColumnCover N W) (hD : D ∈ N) (hDω : D ⊆ ZFSet.omega)
    (hDi : {j | j ∈ D}.Infinite) (hV : V ∈ N)
    (hf : ∀ j ∈ D, ∃ d ∈ aleph1In N, ∀ γ ∈ aleph1In N, ZFSet.pair d γ ∈ W →
      ZFSet.pair j γ ∈ V) :
    ∃ β ∈ aleph1In N, {j | j ∈ D ∧ ZFSet.pair j β ∈ V}.Infinite := by
  refine exists_often_of_cover hD hDω hDi hV fun S hS hs ↦ ?_
  obtain ⟨K, hK, hk⟩ := hc S hS hs
  refine ⟨K, hK, fun j hj ↦ ?_⟩
  obtain ⟨d, hd, h⟩ := hf j hj
  rcases hk d hd with ⟨γ, hγ, hp⟩ | ⟨γ, hγ, hp⟩
  · exact .inl ⟨γ, hγ, h γ (subset_of_mem_finSubsetsIn aleph1In_mem hK hγ) hp⟩
  exact .inr ⟨γ, hγ, h γ (hs.1 hγ) hp⟩

end TopologyByExample.Forcing
