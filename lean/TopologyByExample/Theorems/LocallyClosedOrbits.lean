/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GenericFixedPoints
public import TopologyByExample.Theorems.MinimalCoverRefinements
public import TopologyByExample.Theorems.StickyKernels
import all TopologyByExample.Theorems.OrbitHeight

/-!
# Orbits in a monotone convergence space with locally closed points

A directed set contains its supremum when that point is locally closed. Applying
this to increasing iterates of a homeomorphism shows that its orbit contains no
distinct comparable points. Finitely many orbits then give finite height in the
specialisation order and closed specialisations of all points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.LocallyClosedOrbits

variable {X : Type*} [TopologicalSpace X] [TDSpace X] [DSpace X]

/-- A nonempty directed set contains a greatest element. -/
theorem greatest {D : Set X} (hn : D.Nonempty) (hd : DirectedOn SpecLE D) :
    ∃ s ∈ D, ∀ x ∈ D, SpecLE x s := by
  obtain ⟨s, hs, hc⟩ := DSpace.exists_lub_and_mem_closure D hn hd
  obtain ⟨U, F, hu, hf, he⟩ := TDSpace.isLocallyClosed_singleton s
  have hsf : s ∈ U ∩ F := he ▸ mem_singleton s
  obtain ⟨x, hx, hxd⟩ := mem_closure_iff.mp hc U hu hsf.1
  have hxf := closure_minimal (singleton_subset_iff.mpr hsf.2) hf (hs.1 x hxd)
  have hxs : x = s := mem_singleton_iff.mp (he.symm ▸ (show x ∈ U ∩ F from ⟨hx, hxf⟩))
  exact ⟨s, hxs ▸ hxd, hs.1⟩

/-- Any homeomorphism moving a point weakly upwards in fact fixes it. -/
theorem fixed {x : X} (e : X ≃ₜ X) (h : SpecLE x (e x)) : e x = x := by
  let u (n : ℕ) := (e : X → X)^[n] x
  have step (i : ℕ) : SpecLE (u i) (u (i + 1)) :=
    h.map (e.continuous.iterate i)
  have mono (i j : ℕ) (hij : i ≤ j) : SpecLE (u i) (u j) := by
    induction j, hij using Nat.le_induction with
    | base => exact specLE_refl _
    | succ n _ ih => exact ih.trans (step n)
  have hd : DirectedOn SpecLE (range u) := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    exact ⟨_, mem_range_self (max i j), mono i _ (le_max_left _ _), mono j _ (le_max_right _ _)⟩
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := greatest (range_nonempty u) hd
  have : T0Space X := DSpace.t0
  exact e.injective.iterate n ((hn _ (mem_range_self (n + 1))).antisymm (step n))

variable [FinitelyManyOrbitsSpace X]

/-- The finitely many orbits give a colouring of the specialisation order by antichains. -/
theorem minimal {s : Set X} (hs : s.Nonempty) :
    ∃ x ∈ s, ∀ y ∈ s, SpecLE y x → y = x := by
  have := FinitelyManyOrbitsSpace.out (X := X)
  have : T0Space X := DSpace.t0
  have same {x y : X} (h : SpecLE y x)
      (he : Quotient.mk (homeoOrbitSetoid X) x = Quotient.mk (homeoOrbitSetoid X) y) :
      SpecLE x y := by
    obtain ⟨e, rfl⟩ := Quotient.exact he.symm
    rw [fixed e h]
    exact specLE_refl _
  obtain ⟨x, hx, hmin⟩ := exists_maximal_of_finite_colouring
    (Quotient.mk (homeoOrbitSetoid X)) (fun x y ↦ SpecLE y x) specLE_refl
    (fun h₁ h₂ ↦ h₂.trans h₁) same hs
  exact ⟨x, hx, fun y hy h ↦ h.antisymm (hmin y hy h)⟩

/-- A minimal element of a singleton closure is a closed specialisation. -/
theorem points (x : X) : ∃ y ∈ closedPoints X, x ⤳ y := by
  obtain ⟨y, hy, hmin⟩ := minimal (singleton_nonempty x).closure
  refine ⟨y, isClosed_of_closure_subset fun z hz ↦ ?_, specializes_iff_mem_closure.mpr hy⟩
  exact hmin z (closure_minimal (singleton_subset_iff.mpr hy) isClosed_closure hz) hz

private theorem closed (x : X) : ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X) := by
  obtain ⟨y, hy, hxy⟩ := points x
  exact ⟨y, specializes_iff_mem_closure.mp hxy, hy⟩

/-- A nonempty space with these orbit hypotheses has a closed point. -/
theorem hasClosedPoint [Nonempty X] : HasClosedPoint X := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y, hy, -⟩ := points x
  exact ⟨y, hy⟩

/-- A generic point ensures the fixed point property. -/
theorem fixedPointProperty [HasGenericPoint X] : FixedPointProperty X :=
  fixedPointProperty_of_generic_exists_specMinimal fun _ hs ↦ minimal hs

/-- The Menger property gives closed discrete kernels. -/
theorem vanDouwen_of_menger (h : CoverGames.Wins .point .fin .sequence X) : VanDouwenDSpace X :=
  VanDouwenDSpace.of_menger_closedPoints points h

/-- A σ-locally finite network gives closed discrete kernels. -/
theorem vanDouwen_of_network [SigmaLocallyFiniteNetwork X] : VanDouwenDSpace X :=
  VanDouwenDSpace.of_network_closedPoints points

/-- Core-compactness and point-countable refinements give closed discrete kernels. -/
theorem vanDouwen_of_meta_core [MetaLindelofSpace X] [CoreCompactSpace X] : VanDouwenDSpace X :=
  VanDouwenDSpace.of_meta_core closed

/-- Compact neighbourhoods and point-countable refinements give closed discrete kernels. -/
theorem vanDouwen_of_meta_weak [MetaLindelofSpace X] [WeaklyLocallyCompactSpace X] :
    VanDouwenDSpace X :=
  VanDouwenDSpace.of_meta_weak closed

private theorem test (x : X) : ∃ y ∈ closure ({x} : Set X),
    IsClosed ({y} : Set X) ∨ y ∈ (∅ : Set X) := by
  obtain ⟨y, hy, hc⟩ := closed x
  exact ⟨y, hy, .inl hc⟩

/-- Limit point compactness yields countable compactness. -/
theorem countablyCompact (h : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    CountablyCompactSpace X :=
  countablyCompact_of_limitPointCompact_closedPoints finite_empty test h

/-- Countable extent suffices for the Lindelöf property in meta-Lindelöf spaces. -/
theorem lindelof [MetaLindelofSpace X]
    (h : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X :=
  lindelof_of_meta_countableExtent_closedPoints countable_empty test h

/-- Closed specialisations allow shrinking covers in pseudonormal Lindelöf spaces. -/
theorem paracompact [PseudonormalSpace X] [LindelofSpace X] : ParacompactSpace X := by
  apply MinimalSeparation.paracompact_of_closedPoints
  intro x
  obtain ⟨y, hy, hxy⟩ := points x
  exact ⟨y, hxy, hy⟩

end TopologyByExample.LocallyClosedOrbits
