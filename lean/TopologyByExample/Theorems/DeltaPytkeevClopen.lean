/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaPytkeev
public import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.OmegaLindelofPowers
import all TopologyByExample.Theorems.CoverGames

/-!
# A clopen cover criterion for the Pytkeev property

Use two-valued functions for necessity. On a zero-dimensional domain
the cover condition gives the Lindelöf property and hence clopen
interpolation. This gives sufficiency for metrizable targets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample

open SelectionPrinciples CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The Pytkeev property of pointwise convergence into a nontrivial T₁ space
implies the intersection condition for clopen ω-covers. -/
theorem PointwiseFunctionSpace.clopen_refinement_of_pytkeev [T1Space Y] [Nontrivial Y]
    (h : PytkeevSpace (PointwiseFunctionSpace X Y)) (𝒰 : Set (Set X))
    (hu : 𝒰 ∈ omegaCovers X) (ho : ∀ U ∈ 𝒰, IsClopen U) :
    HasPytkeevRefinement 𝒰 univ := by
  classical
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  let f : PointwiseFunctionSpace X Y := ⟨ContinuousMap.const X a⟩
  let g (U : 𝒰) : PointwiseFunctionSpace X Y :=
    ⟨⟨fun x ↦ if x ∈ U.val then a else b, continuous_if
      (fun _ hx ↦ by simp [(ho _ U.property).frontier_eq] at hx)
      continuousOn_const continuousOn_const⟩⟩
  have hc : f ∈ closure (range g) := by
    refine mem_closure_iff.mpr fun W hw hW ↦ ?_
    obtain ⟨F, V, hv, hF⟩ := exists_finset_nhds (hw.mem_nhds hW)
    obtain ⟨U, hm, hs⟩ := hu.2.finite_subset F
    refine ⟨_, hF (g ⟨U, hm⟩) (fun x hx ↦ ?_), mem_range_self _⟩
    change (if x ∈ U then a else b) ∈ V x
    rw [ite_eq_left (hs hx)]
    exact mem_of_mem_nhds (hv x)
  have hn : f ∉ range g := by
    rintro ⟨U, he⟩
    have hU : U.val = univ := by
      refine eq_univ_of_forall fun x ↦ ?_
      by_contra hx
      have hh := congrArg (fun p : PointwiseFunctionSpace X Y ↦ p.toFun x) he
      change (if x ∈ U.val then a else b) = a at hh
      rw [ite_eq_right hx] at hh
      exact hab hh.symm
    exact hu.1.not_univ (hU ▸ U.property)
  obtain ⟨B, hb, hp⟩ := h.out _ f hc hn
  refine ⟨fun n ↦ Subtype.val '' (g ⁻¹' B n), fun n ↦
    ⟨image_subset_iff.mpr fun U _ ↦ U.property,
      ((hb n).2.preimage (hb n).1).image Subtype.val_injective.injOn⟩, fun F _ ↦ ?_⟩
  let W (x : X) := {p : PointwiseFunctionSpace X Y | p.toFun x ∈ ({b}ᶜ : Set Y)}
  have hw : IsOpen (⋂ x ∈ (F : Set X), W x) :=
    F.finite_toSet.isOpen_biInter fun x _ ↦
      isClosed_singleton.isOpen_compl.preimage (continuous_eval x)
  obtain ⟨n, hn⟩ := hp _ hw (mem_iInter₂.mpr fun _ _ ↦ hab)
  refine ⟨n, ?_⟩
  rintro _ ⟨U, hU, rfl⟩ x hx
  have hh : (if x ∈ U.val then a else b) ≠ b := mem_iInter₂.mp (hn hU) x hx
  exact by_contra fun e ↦ hh (ite_eq_right e)

private theorem clopen_omega_lindelof [ZeroDimensionalSpace X]
    (h : ∀ 𝒰 ∈ omegaCovers X, (∀ U ∈ 𝒰, IsClopen U) → HasPytkeevRefinement 𝒰 univ) :
    CountableSubcover .omega X := by
  constructor
  intro 𝒰 hu
  let 𝒱 := {V : Set X | IsClopen V ∧ ∃ U ∈ 𝒰, V ⊆ U}
  have hv : 𝒱 ∈ omegaCovers X := by
    refine mem_omegaCovers_of_forall_finset_subset (fun _ e ↦ e.1.isOpen) ?_ fun F ↦ ?_
    · rintro ⟨_, U, hU, he⟩
      exact hu.2.2.1 (by intro e; cases e) ((univ_subset_iff.mp he) ▸ hU)
    obtain ⟨U, hm, hs⟩ := hu.2.2.2 F F.finite_toSet
    choose W hw hx hU using fun x : F ↦
      exists_isClopen_mem_of_isOpen (hu.2.1 _ hm) (hs x.property)
    refine ⟨⋃ x, W x, ⟨isClopen_iUnion_of_finite hw, U, hm, iUnion_subset hU⟩, ?_⟩
    exact fun x hx' ↦ mem_iUnion.mpr ⟨⟨x, hx'⟩, hx ⟨x, hx'⟩⟩
  obtain ⟨B, hb, hp⟩ := h 𝒱 hv (fun _ e ↦ e.1)
  choose V hV using fun n ↦ (hb n).2.nonempty
  choose U hU huV using fun n ↦ ((hb n).1 (hV n)).2
  refine ⟨range U, range_subset_iff.mpr hU, countable_range _, fun S hs ↦ ?_⟩
  obtain ⟨n, hn⟩ := hp hs.toFinset (subset_univ _)
  refine ⟨_, mem_range_self n, ?_⟩
  simpa only [hs.coe_toFinset] using (hn (V n) (hV n)).trans (huV n)

/-- In an ultraparacompact space each closed subset has a clopen neighbourhood
inside any given open neighbourhood. -/
theorem UltraparacompactSpace.clopen_interpolation [h : UltraparacompactSpace X]
    (C U : Set X) (hc : IsClosed C) (ho : IsOpen U) (hs : C ⊆ U) :
    ∃ W, IsClopen W ∧ C ⊆ W ∧ W ⊆ U := by
  have h₁ : ∀ u ∈ ({U, Cᶜ} : Set (Set X)), IsOpen u := by
    rintro u (rfl | rfl)
    · exact ho
    exact hc.isOpen_compl
  have h₂ : ⋃₀ ({U, Cᶜ} : Set (Set X)) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ C
    · exact ⟨U, Or.inl rfl, hs hx⟩
    exact ⟨_, Or.inr rfl, hx⟩
  obtain ⟨V, hv, hd⟩ := h.refineCover _ h₁ h₂
  let W := {v ∈ V 0 | v ⊆ U}
  refine ⟨⋃₀ W, ⟨isOpen_compl_iff.mp ?_, isOpen_sUnion fun v e ↦
    (hv 0).isOpen v e.1⟩, ?_, sUnion_subset fun _ e ↦ e.2⟩
  · apply isOpen_iff_forall_mem_open.mpr
    intro x hx
    obtain ⟨v, hm, hxv⟩ := Refinements.member (hv 0).cover x
    refine ⟨v, ?_, (hv 0).isOpen _ hm, hxv⟩
    rintro y hy ⟨w, hw, hyw⟩
    exact hx ⟨w, hw, (hd y ⟨hm, hy⟩ ⟨hw.1, hyw⟩ : v = w) ▸ hxv⟩
  intro x hx
  obtain ⟨v, hm, hxv⟩ := Refinements.member (hv 0).cover x
  obtain ⟨u, hu, hu'⟩ := (hv 0).refines v hm
  rcases hu with rfl | rfl
  · exact ⟨v, ⟨hm, hu'⟩, hxv⟩
  exact (hu' hxv hx).elim

/-- On zero-dimensional domains, the Pytkeev property for a nontrivial
metrizable target is equivalent to the clopen intersection criterion. -/
theorem PointwiseFunctionSpace.pytkeev_iff_clopen [ZeroDimensionalSpace X]
    [MetrizableSpace Y] [Nontrivial Y] :
    PytkeevSpace (PointwiseFunctionSpace X Y) ↔
      ∀ 𝒰 ∈ omegaCovers X, (∀ U ∈ 𝒰, IsClopen U) → HasPytkeevRefinement 𝒰 univ := by
  refine ⟨clopen_refinement_of_pytkeev, fun h ↦ ?_⟩
  have : LindelofSpace X :=
    (Homeomorph.lindelofSpace_iff (_root_.Homeomorph.funUnique (Fin 1) X)).mp
      ((clopen_omega_lindelof h).lindelof_pi _)
  have := ultra_of_zero_lindelof (X := X)
  exact pytkeev_of_refinements IsClopen (fun _ e ↦ e.isOpen)
    UltraparacompactSpace.clopen_interpolation h

end TopologyByExample
