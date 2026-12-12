/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Contractible
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Contractions and fixed points from specialisation extrema

A least or a greatest point in the specialisation preorder gives a contraction.
When the space is a d-space, a least point also gives fixed points of all continuous
endomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.SpecializationContractions

variable {X : Type*} [TopologicalSpace X]

/-- If one continuous map specialises pointwise to another then they are homotopic. -/
theorem homotopic_of_specializes {Y : Type*} [TopologicalSpace Y] {f g : C(X, Y)}
    (h : ∀ x, f x ⤳ g x) : f.Homotopic g := by
  classical
  let S : Set (I × X) := Prod.fst ⁻¹' ({1} : Set I)
  have hs : IsClosed S := isClosed_singleton.preimage continuous_fst
  exact ⟨{
    toFun := S.piecewise (g ∘ Prod.snd) (f ∘ Prod.snd)
    continuous_toFun := hs.continuous_piecewise_of_specializes
      (g.continuous.comp continuous_snd) (f.continuous.comp continuous_snd) (fun p ↦ h p.2)
    map_zero_left := fun x ↦ by simp [S, Set.piecewise]
    map_one_left := fun x ↦ by simp [S, Set.piecewise] }⟩

/-- Either extremum in the specialisation preorder witnesses contractibility. -/
theorem contractible_of_extremum (x : X) (h : (∀ y, y ⤳ x) ∨ (∀ y, x ⤳ y)) :
    ContractibleSpace X := by
  refine (contractible_iff_id_nullhomotopic X).mpr ⟨x, ?_⟩
  exact h.elim (fun hs ↦ homotopic_of_specializes hs)
    fun hs ↦ (homotopic_of_specializes (f := ContinuousMap.const X x)
      (g := ContinuousMap.id X) hs).symm

/-- A nonempty compact ultraconnected space is contractible. -/
theorem compact_ultraconnected_contractible [CompactSpace X] [UltraconnectedSpace X]
    [Nonempty X] : ContractibleSpace X := by
  obtain ⟨x, hx⟩ := exists_forall_specializes_of_compactSpace_of_ultraconnectedSpace (X := X)
  exact contractible_of_extremum x (.inl hx)

private theorem exists_least [UltraconnectedSpace X] [HasClosedPoint X] :
    ∃ x : X, ∀ y, SpecLE x y := by
  obtain ⟨x, hx⟩ := HasClosedPoint.exists_isClosed (X := X)
  refine ⟨x, fun y ↦ ?_⟩
  obtain ⟨z, hz, hy⟩ := UltraconnectedSpace.closure_inter_closure_nonempty x y
  rw [hx.closure_eq, mem_singleton_iff] at hz
  exact hz ▸ hy

/-- A nonempty sober hyperconnected space has a dense point, hence is contractible. -/
theorem sober_hyperconnected_contractible [SoberSpace X] [PreirreducibleSpace X]
    [Nonempty X] : ContractibleSpace X := by
  have hi : IsIrreducible (univ : Set X) :=
    ⟨univ_nonempty, PreirreducibleSpace.isPreirreducible_univ⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hi isClosed_univ
  refine contractible_of_extremum x (.inr fun y ↦ specializes_iff_mem_closure.mpr ?_)
  rw [isGenericPoint_def] at hx
  rw [hx]
  exact mem_univ _

/-- A hyperconnected space with an isolated point is contractible. -/
theorem hyperconnected_isolated_contractible [PreirreducibleSpace X] [HasIsolatedPoint X] :
    ContractibleSpace X := by
  obtain ⟨x, hx⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  exact contractible_of_extremum x
    (.inr (specializes_of_preirreducibleSpace_of_isOpen_singleton hx))

/-- A dense isolated point witnesses the Baire property. -/
theorem hyperconnected_isolated_baire [PreirreducibleSpace X] [HasIsolatedPoint X] :
    BaireSpace X where
  baire_property _ _ hd := by
    obtain ⟨x, hx⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
    apply (hx.dense (singleton_nonempty x)).mono
    refine singleton_subset_iff.mpr (mem_iInter.mpr fun n ↦ ?_)
    obtain ⟨y, rfl, hy⟩ := dense_iff_inter_open.mp (hd n) {x} hx (singleton_nonempty x)
    exact hy

/-- A continuous self-map of a d-space with a least point has a fixed point. -/
theorem fixedPointProperty_of_least [DSpace X] (x : X) (hx : ∀ y, SpecLE x y) :
    FixedPointProperty X where
  out f hf := by
    let : Preorder X := specializationPreorder X
    have he (a b : X) : a ≤ b ↔ SpecLE a b := specializes_iff_mem_closure
    have hm : Monotone f := fun a b h ↦ (he _ _).mpr (((he a b).mp h).map hf)
    let A := {a : X | a ≤ f a}
    have hub : ∀ D ⊆ A, IsChain (· ≤ ·) D → ∀ y ∈ D, ∃ s ∈ A, ∀ z ∈ D, z ≤ s := by
      intro D hD hch y hy
      have hd : DirectedOn SpecLE D := by
        simpa only [← funext fun a ↦ funext fun b ↦ propext (he a b)] using hch.directedOn
      obtain ⟨s, hs, _⟩ := DSpace.exists_lub_and_mem_closure D ⟨y, hy⟩ hd
      have hb (z : X) (hz : z ∈ D) : z ≤ s := (he _ _).mpr (hs.1 _ hz)
      refine ⟨s, (he _ _).mpr (hs.2 _ ?_), hb⟩
      exact fun z hz ↦ (he _ _).mp (le_trans (hD hz) (hm (hb z hz)))
    obtain ⟨a, _, ha⟩ := zorn_le_nonempty₀ A hub x ((he _ _).mpr (hx _))
    have := DSpace.t0 (X := X)
    exact ⟨a, SpecLE.antisymm ((he _ _).mp (ha.2 (hm ha.1) ha.1)) ((he _ _).mp ha.1)⟩

/-- Every ultraconnected d-space with a closed point has the fixed point property. -/
theorem ultraconnected_closedPoint_fixedPoint [UltraconnectedSpace X] [HasClosedPoint X]
    [DSpace X] : FixedPointProperty X := by
  obtain ⟨x, hx⟩ := exists_least (X := X)
  exact fixedPointProperty_of_least x hx

/-- Every dense open set contains the generic point of a nonempty sober
hyperconnected space. -/
theorem sober_hyperconnected_baire [SoberSpace X] [PreirreducibleSpace X] :
    BaireSpace X where
  baire_property _ ho hd := by
    apply dense_iff_inter_open.mpr
    intro U hu hn
    have hi : IsIrreducible (univ : Set X) :=
      ⟨hn.mono (subset_univ _), PreirreducibleSpace.isPreirreducible_univ⟩
    obtain ⟨x, hx⟩ := QuasiSober.sober hi isClosed_univ
    have mem {V : Set X} (hv : IsOpen V) (hne : V.Nonempty) : x ∈ V := by
      obtain ⟨y, hy⟩ := hne
      have h : y ∈ closure {x} := (isGenericPoint_def.mp hx).symm ▸ mem_univ y
      exact specLE_iff_forall_isOpen.mp h V hv hy
    have : Nonempty X := ⟨x⟩
    exact ⟨x, mem hu hn, mem_iInter.mpr fun i ↦ mem (ho i) (hd i).nonempty⟩

end TopologyByExample.SpecializationContractions
