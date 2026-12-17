/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.NoetherianSpace
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.SparseTwin021

/-!
# `TopologyByExample.Theorems.TinyBundle060`

Antichain bundle of 2 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CorsonCompactGroups
section _Consolidated_001

/-!
# Corson compact groups have weight and cardinality at most the continuum

A Corson compact space admitting a compatible topological group structure satisfies the countable
chain condition, since it carries a Haar measure. It is also Fréchet–Urysohn, hence countably
tight, and a compact Hausdorff countably tight space with the countable chain condition has
weight at most `𝔠`. A Corson compact space of weight at most `𝔠` has at most `𝔠` points.

## Main results

* `TopologyByExample.CorsonCompactGroups.weightAtMostContinuum`: a Corson compact space admitting
  a topological group structure has weight at most `𝔠`.
* `TopologyByExample.CorsonCompactGroups.mk_le_continuum`: such a space has at most `𝔠` points.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.CorsonCompactGroups

open CompactHausdorff

universe u

variable {X : Type u} [TopologicalSpace X] [AdmitsTopologicalGroupStructure X]
  [CorsonCompactSpace X]

/-- A Corson compact space admitting a topological group structure has weight at most `𝔠`. -/
theorem weightAtMostContinuum : WeightAtMostContinuum X := by
  have := corsonCompact_compact (X := X)
  have := corsonCompact_t2 (X := X)
  have := corsonCompact_frechetUrysohn (X := X)
  have := sequential_countablyTight (X := X)
  exact compact_t2_countablyTight_ccc_weightAtMostContinuum compact_admitsGroup_implies_ccc

/-- A Corson compact space admitting a topological group structure has at most `𝔠` points. -/
theorem mk_le_continuum : Cardinal.mk X ≤ Cardinal.continuum := by
  have := weightAtMostContinuum (X := X)
  exact corsonCompact_weightAtMostContinuum_cardAtMostContinuum

end TopologyByExample.CorsonCompactGroups
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.NoetherianGroups
section _Consolidated_002

/-!
# `TopologyByExample.Theorems.NoetherianGroups`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.NoetherianAction
section _Consolidated_001

/-!
# Sharp transitivity on Noetherian spaces

In a Noetherian T₁ space the complement of a point is both compact and open.
It follows that stabilisers are open in the compact-open topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T1Space X] [NoetherianSpace X]
  [UniquelyHomogeneousSpace X]

/-- A sharply transitive action has discrete compact-open topology in this case. -/
theorem discreteHomeo_of_noetherian_unique :
    let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
    DiscreteTopology (X ≃ₜ X) := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  refine discreteTopology_iff_isOpen_singleton.mpr fun f ↦ ?_
  cases isEmpty_or_nonempty X with
  | inl h =>
    have he : ({f} : Set (X ≃ₜ X)) = univ := eq_univ_of_forall fun g ↦
      Homeomorph.ext fun x ↦ isEmptyElim x
    rw [he]
    exact isOpen_univ
  | inr h =>
    let x := Classical.arbitrary X
    have he : ({f} : Set (X ≃ₜ X)) =
        {g : X ≃ₜ X | MapsTo g ({x}ᶜ) ({f x}ᶜ)} := by
      ext g
      constructor
      · rintro (rfl : g = f) y hy
        exact fun e ↦ hy (g.injective e)
      · intro hg
        apply (UniquelyHomogeneousSpace.out x (f x)).unique _ rfl
        by_contra hn
        have hh : g.symm (f x) ≠ x := fun e ↦ hn ((congrArg g e.symm).trans (g.apply_symm_apply _))
        exact hg hh (g.apply_symm_apply _)
    rw [he]
    exact isOpen_induced (ContinuousMap.isOpen_setOfPred_mapsTo
      (NoetherianSpace.isCompact ({x}ᶜ)) isClosed_singleton.isOpen_compl)

/-- Homeomorphism group operations are continuous because the group is discrete. -/
theorem compactOpen_of_noetherian_unique : CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have : DiscreteTopology (X ≃ₜ X) := discreteHomeo_of_noetherian_unique
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.NoetherianGroups
section _Consolidated_002

/-!
# Open sets, permutations and the compact-open topology

A homeomorphism of a Noetherian space cannot send an open set properly
inside itself. This makes inversion continuous in the compact-open topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem mapsBack [NoetherianSpace X] (f : X ≃ₜ X) {U : Set X}
    (ho : IsOpen U) (h : MapsTo f U U) : MapsTo f.symm U U := by
  let F (V : Opens X) : Opens X := ⟨f ⁻¹' V, V.isOpen.preimage f.continuous⟩
  have strict : StrictMono F := by
    intro A B hab
    refine lt_of_le_not_ge (fun _ hx ↦ hab.le hx) fun he ↦ hab.not_ge ?_
    intro x hx
    obtain ⟨y, rfl⟩ := f.surjective x
    exact he (show y ∈ F B from hx)
  have aux (V : Opens X) : ¬ V < F V := by
    intro hv
    obtain ⟨W, hw, hmax⟩ := wellFounded_gt.has_min {W | W < F W} ⟨V, hv⟩
    exact hmax (F W) (strict hw) hw
  have le : (⟨U, ho⟩ : Opens X) ≤ F ⟨U, ho⟩ := h
  have he := le.eq_of_not_lt (aux _)
  intro x hx
  exact (show F ⟨U, ho⟩ ≤ ⟨U, ho⟩ from he.ge) (show f.symm x ∈ f ⁻¹' U by simpa)

/-- Both composition and inversion are continuous on the compact-open group. -/
theorem compactOpen_of_noetherian [NoetherianSpace X] : CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have op (K U : Set X) (ho : IsOpen U) : IsOpen {g : X ≃ₜ X | MapsTo g K U} :=
    isOpen_induced (ContinuousMap.isOpen_setOfPred_mapsTo (NoetherianSpace.isCompact K) ho)
  refine ⟨?_, ?_⟩
  · rw [continuous_induced_rng]
    change Continuous (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ (p.1.trans p.2).toContinuousMap)
    rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, _, U, hU, rfl⟩
    apply isOpen_iff_forall_mem_open.mpr
    rintro ⟨f, g⟩ (h : MapsTo (f.trans g) K U)
    have hV := hU.preimage g.continuous
    refine ⟨_, ?_, (op K _ hV).prod (op (g ⁻¹' U) U hU), h, fun _ hx ↦ hx⟩
    exact fun p hp ↦ hp.2.comp hp.1
  · rw [continuous_induced_rng]
    change Continuous (fun f : X ≃ₜ X ↦ f.symm.toContinuousMap)
    rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, _, U, hU, rfl⟩
    apply isOpen_iff_forall_mem_open.mpr
    rintro f (h : MapsTo f.symm K U)
    refine ⟨_, ?_, op U (f.symm ⁻¹' U) (hU.preimage f.symm.continuous),
      fun x hx ↦ by simpa using hx⟩
    intro g hg x hx
    have hm : MapsTo (g.trans f.symm) U U := hg
    simpa using mapsBack _ hU hm (h hx)

private theorem finiteProfiles (h : Finite (Opens X)) :
    ∃ S : Set X, S.Finite ∧ ∀ x : X, ∃ y ∈ S, ∀ U : Set X, IsOpen U → (y ∈ U ↔ x ∈ U) := by
  let F (x : X) := {U : Opens X | x ∈ U}
  let g (r : range F) := r.property.choose
  refine ⟨range g, finite_range _, fun x ↦ ⟨_, mem_range_self (f := g) ⟨F x, x, rfl⟩, ?_⟩⟩
  intro U ho
  exact Set.ext_iff.mp (show F (g ⟨F x, x, rfl⟩) = F x from
    (show F x ∈ range F from mem_range_self x).choose_spec) ⟨U, ho⟩

private theorem swapInsep (x y : X) (h : ∀ U : Set X, IsOpen U → (x ∈ U ↔ y ∈ U)) :
    ∃ f : X ≃ₜ X, f x = y ∧ ∀ z, z ≠ x → z ≠ y → f z = z := by
  classical
  have hc : Continuous (Equiv.swap x y) := by
    refine ⟨fun U hu ↦ ?_⟩
    have he : Equiv.swap x y ⁻¹' U = U := by
      ext z
      by_cases hx : z = x
      · subst z
        simpa using (h U hu).symm
      by_cases hy : z = y
      · subst z
        simpa using h U hu
      simp [Equiv.swap_apply_of_ne_of_ne hx hy]
    rwa [he]
  exact ⟨⟨Equiv.swap x y, hc, hc⟩, Equiv.swap_apply_left x y,
    fun _ ha hb ↦ Equiv.swap_apply_of_ne_of_ne ha hb⟩

/-- Every class of topologically indistinguishable points lies in one orbit. -/
theorem FiniteOpens.orbits (h : Finite (Opens X)) : FinitelyManyOrbitsSpace X := by
  obtain ⟨S, hs, hS⟩ := finiteProfiles h
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr ⟨S, hs, fun x ↦ ?_⟩
  obtain ⟨y, hy, he⟩ := hS x
  obtain ⟨f, hf, _⟩ := swapInsep y x he
  exact ⟨y, hy, f, hf⟩

/-- A Markov strategy need only cover one representative of each class. -/
theorem FiniteOpens.markov (h : Finite (Opens X)) :
    CoverGames.Wins .point .one .current X := by
  cases isEmpty_or_nonempty X with
  | inl e => exact CoverGames.markov_of_countable
  | inr e =>
    obtain ⟨S, hs, hS⟩ := finiteProfiles h
    obtain ⟨y, hy, _⟩ := hS e.some
    have : Nonempty S := ⟨⟨y, hy⟩⟩
    have := hs.to_subtype
    obtain ⟨a, ha⟩ := exists_surjective_nat S
    apply CoverGames.markov_of_sequence fun n ↦ (a n).val
    intro x
    obtain ⟨z, hz, he⟩ := hS x
    obtain ⟨n, hn⟩ := ha ⟨z, hz⟩
    exact ⟨n, fun U hu hmem ↦ (he U hu).mp (by rwa [hn] at hmem)⟩

/-- Each block is an open set on which transpositions suffice. -/
theorem PartitionTopologySpace.stronglyLocal [PartitionTopologySpace X] :
    StronglyLocallyHomogeneousSpace X where
  out x W hw hx := by
    have : AlexandrovDiscrete X := alexandrov
    let S := {V : Set X | IsOpen V ∧ x ∈ V}
    refine ⟨⋂₀ S, isOpen_sInter fun _ hV ↦ hV.1, fun _ hV ↦ hV.2,
      fun _ hz ↦ hz W ⟨hw, hx⟩, fun a ha b hb ↦ ?_⟩
    have aux (z) (hz : z ∈ ⋂₀ S) (U : Set X) (hu : IsOpen U) : z ∈ U ↔ x ∈ U :=
      ⟨fun h ↦ by
        by_contra he
        exact hz Uᶜ ⟨(closed _ hu).isOpen_compl, he⟩ h, fun h ↦ hz U ⟨hu, h⟩⟩
    obtain ⟨f, hf, fix⟩ := swapInsep a b fun U hu ↦ (aux a ha U hu).trans (aux b hb U hu).symm
    exact ⟨f, hf, fun z hz ↦ fix z (fun h ↦ hz (h ▸ ha)) (fun h ↦ hz (h ▸ hb))⟩

end TopologyByExample

end
end _Consolidated_002

end _Consolidated_002
