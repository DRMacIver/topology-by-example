/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Separation.Regular
import Mathlib.Tactic.TypeStar

/-!
# Regular Gδ sets and the diagonal

Pulling the open neighbourhoods back gives permanence under continuous
injections. Points are sections of the diagonal. A regular Gδ diagonal permits
separation by disjoint closed neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A regular Gδ set is an intersection of the closures of countably many of its
open neighbourhoods. -/
def IsRegularGDelta {X : Type*} [TopologicalSpace X] (s : Set X) : Prop :=
  ∃ U : Set (Set X), U.Countable ∧ (∀ u ∈ U, IsOpen u ∧ s ⊆ u) ∧
    (⋂ u ∈ U, closure u) = s

/-- Each point is isolated by the closures of countably many open neighbourhoods. -/
def CountableClosedPseudocharacter (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ x : X, IsRegularGDelta {x}

/-- The diagonal is a regular Gδ set in the square. -/
def RegularGDeltaDiagonal (X : Type*) [TopologicalSpace X] : Prop :=
  IsRegularGDelta (diagonal X)

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The original open sets also have the required intersection. -/
theorem IsRegularGDelta.isGdelta {s : Set X} (h : IsRegularGDelta s) : IsGδ s := by
  obtain ⟨U, hc, ho, he⟩ := h
  refine ⟨U, fun u hu ↦ (ho _ hu).1, hc, Subset.antisymm ?_ ?_⟩
  · exact subset_sInter fun u hu ↦ (ho _ hu).2
  exact fun x hx ↦ he.subset (mem_iInter₂.mpr fun u hu ↦ subset_closure (mem_sInter.mp hx u hu))

/-- Pull an isolating family back along a continuous map. -/
theorem IsRegularGDelta.preimage {s : Set Y} (h : IsRegularGDelta s) {f : X → Y}
    (hf : Continuous f) : IsRegularGDelta (f ⁻¹' s) := by
  obtain ⟨U, hc, ho, he⟩ := h
  refine ⟨Set.preimage f '' U, hc.image _, forall_mem_image.mpr (fun u hu ↦
    ⟨(ho _ hu).1.preimage hf, preimage_mono (ho _ hu).2⟩), Subset.antisymm ?_ ?_⟩
  · intro x hx
    refine he.subset (mem_iInter₂.mpr fun u hu ↦ ?_)
    exact closure_minimal (preimage_mono subset_closure) (isClosed_closure.preimage hf)
      (mem_iInter₂.mp hx _ (mem_image_of_mem _ hu))
  intro x hx
  refine mem_iInter₂.mpr ?_
  rintro _ ⟨u, hu, rfl⟩
  exact subset_closure ((ho _ hu).2 hx)

namespace CountableClosedPseudocharacter

/-- An injection pulls singletons back to singletons. -/
theorem of_injective (h : CountableClosedPseudocharacter Y) {f : X → Y}
    (hf : Continuous f) (hi : Function.Injective f) : CountableClosedPseudocharacter X := by
  intro x
  have he : f ⁻¹' {f x} = {x} := Set.ext fun _ ↦ hi.eq_iff
  exact he ▸ (h (f x)).preimage hf

/-- Countable closed pseudocharacter is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    CountableClosedPseudocharacter X ↔ CountableClosedPseudocharacter Y :=
  ⟨fun h ↦ of_injective h e.symm.continuous e.symm.injective,
    fun h ↦ of_injective h e.continuous e.injective⟩

/-- A point can be separated from every other point by a closed neighbourhood. -/
theorem t2 (h : CountableClosedPseudocharacter X) : T2Space X := by
  constructor
  intro x y hne
  obtain ⟨U, _, ho, he⟩ := h x
  have hy : y ∉ ⋂ u ∈ U, closure u := fun hy ↦ hne (show y = x from he.subset hy).symm
  simp only [mem_iInter, not_forall] at hy
  obtain ⟨u, hu, h⟩ := hy
  exact ⟨u, (closure u)ᶜ, (ho _ hu).1, isClosed_closure.isOpen_compl, (ho _ hu).2 rfl, h,
    disjoint_left.mpr fun _ hm hc ↦ hc (subset_closure hm)⟩

/-- Each singleton is Gδ. -/
theorem gdeltaPoints (h : CountableClosedPseudocharacter X) (x : X) : IsGδ ({x} : Set X) :=
  (h x).isGdelta

end CountableClosedPseudocharacter

namespace RegularGDeltaDiagonal

/-- Continuous injections preserve the regular Gδ diagonal in the reverse direction. -/
theorem of_injective (h : RegularGDeltaDiagonal Y) {f : X → Y}
    (hf : Continuous f) (hi : Function.Injective f) : RegularGDeltaDiagonal X := by
  have he : Prod.map f f ⁻¹' diagonal Y = diagonal X := Set.ext fun _ ↦ hi.eq_iff
  unfold RegularGDeltaDiagonal
  exact he ▸ IsRegularGDelta.preimage h (hf.prodMap hf)

/-- Invariance of the regular Gδ diagonal under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) : RegularGDeltaDiagonal X ↔ RegularGDeltaDiagonal Y :=
  ⟨fun h ↦ of_injective h e.symm.continuous e.symm.injective,
    fun h ↦ of_injective h e.continuous e.injective⟩

/-- Ignore the closures in the isolating family. -/
theorem gdelta (h : RegularGDeltaDiagonal X) : IsGδ (diagonal X) :=
  IsRegularGDelta.isGdelta h

/-- Sections of the diagonal isolate points by closed neighbourhoods. -/
theorem closedPoints (h : RegularGDeltaDiagonal X) : CountableClosedPseudocharacter X :=
  fun x ↦ IsRegularGDelta.preimage h (continuous_id.prodMk (continuous_const (y := x)))


/-- A rectangle missing a closed neighbourhood of the diagonal has factors
with disjoint closures. -/
theorem urysohn (h : RegularGDeltaDiagonal X) : T25Space X := by
  obtain ⟨U, _, ho, he⟩ := h
  constructor
  intro x y hn
  have hp : (x, y) ∉ ⋂ u ∈ U, closure u := fun h ↦ hn (he.subset h)
  simp only [mem_iInter, not_forall] at hp
  obtain ⟨u, hu, hxy⟩ := hp
  obtain ⟨s, hs, t, ht, hst⟩ := mem_nhds_prod_iff.mp
    (isClosed_closure.isOpen_compl.mem_nhds (show (x, y) ∈ (closure u)ᶜ from hxy))
  have hd : Disjoint (s ×ˢ t) u :=
    disjoint_left.mpr fun _ hz hv ↦ hst hz (subset_closure hv)
  have hc := hd.closure_left (ho _ hu).1
  rw [closure_prod_eq] at hc
  refine ((𝓝 x).basis_sets.lift'_closure.disjoint_iff
    (𝓝 y).basis_sets.lift'_closure).2 ⟨s, hs, t, ht, disjoint_left.mpr ?_⟩
  exact fun z hz hw ↦ disjoint_left.mp hc (show (z, z) ∈ closure s ×ˢ closure t from
    ⟨hz, hw⟩) ((ho _ hu).2 rfl)

end RegularGDeltaDiagonal

end TopologyByExample
