/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
import Mathlib.Tactic.TypeStar

/-!
# The number of open sets

We use the usual infinite floor. On an infinite T₀ space the floor has
no effect. Network weight bounds the amount of information needed to
specify an open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal Function

namespace TopologyByExample

universe u v

/-- The topology itself is at most countable. -/
abbrev CountablyManyOpenSets (X : Type*) [TopologicalSpace X] : Prop :=
  Countable (Opens X)

/-- A homeomorphism induces an order isomorphism of the two topologies. -/
theorem CountablyManyOpenSets.invariant {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) : CountablyManyOpenSets X ↔ CountablyManyOpenSets Y :=
  e.opensCongr.toEquiv.countable_iff

namespace Cardinals

/-- The number of open subsets, with the infinite floor. -/
noncomputable def openSetCount (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  max ℵ₀ #(Opens X)

/-- The infinite floor. -/
theorem aleph0_le_openSetCount (X : Type u) [TopologicalSpace X] :
    (ℵ₀ : Cardinal.{u}) ≤ openSetCount X := le_max_left _ _

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- The bundled and unbundled counts agree. -/
theorem mk_opens (X : Type u) [TopologicalSpace X] :
    #(Opens X) = #{U : Set X | IsOpen U} :=
  Cardinal.mk_congr ⟨fun U ↦ ⟨U, U.isOpen⟩, fun U ↦ ⟨U.val, U.property⟩,
    fun _ ↦ rfl, fun _ ↦ rfl⟩

/-- The countable threshold is countability of the topology. -/
theorem openSetCount_eq_aleph0_iff :
    openSetCount X = ℵ₀ ↔ CountablyManyOpenSets X := by
  rw [openSetCount, max_eq_left_iff, Cardinal.mk_le_aleph0_iff]

/-- The whole topology is a base. -/
theorem weight_le_openSetCount (X : Type u) [TopologicalSpace X] :
    weight X ≤ openSetCount X := by
  rw [weight_le_iff (aleph0_le_openSetCount X)]
  exact ⟨_, isTopologicalBasis_opens, (mk_opens X).symm.le.trans (le_max_right _ _)⟩

/-- A point of a T₀ space is determined by the complement of its closure. -/
theorem mk_le_mk_opens (X : Type u) [TopologicalSpace X] [T0Space X] : #X ≤ #(Opens X) := by
  let f : X → Opens X := fun x ↦ ⟨(closure ({x} : Set X))ᶜ, isClosed_closure.isOpen_compl⟩
  apply Cardinal.mk_le_of_injective (f := f)
  intro x y h
  have he : closure ({x} : Set X) = closure ({y} : Set X) :=
    compl_injective (congrArg (fun U : Opens X ↦ (U : Set X)) h)
  exact (inseparable_iff_mem_closure.mpr
    ⟨he ▸ subset_closure (mem_singleton x), he.symm ▸ subset_closure (mem_singleton y)⟩).eq

/-- In a T₀ space cardinality is bounded by the number of open sets. -/
theorem card_le_openSetCount (X : Type u) [TopologicalSpace X] [T0Space X] :
    card X ≤ openSetCount X :=
  max_le_max le_rfl (mk_le_mk_opens X)

/-- On infinite T₀ spaces the count agrees with the raw cardinality of the topology. -/
theorem openSetCount_eq_mk (X : Type u) [TopologicalSpace X] [T0Space X] [Infinite X] :
    openSetCount X = #{U : Set X | IsOpen U} :=
  (max_eq_right ((aleph0_le_mk X).trans (mk_le_mk_opens X))).trans (mk_opens X)

/-- An open set is the union of all network elements contained in it. -/
theorem openSetCount_le_two_pow_networkWeight (X : Type u) [TopologicalSpace X] :
    openSetCount X ≤ 2 ^ networkWeight X := by
  obtain ⟨N, hn, hc⟩ := exists_network_mk_le_networkWeight X
  let code : Opens X → Set N := fun U ↦ {s | s.val ⊆ U}
  have mono (U V : Opens X) (h : code U ⊆ code V) : U ≤ V := by
    intro x hx
    obtain ⟨S, hs, hxs, hsub⟩ := hn x U U.isOpen hx
    exact (h (show (⟨S, hs⟩ : N) ∈ code U from hsub)) hxs
  have hi : Injective code := fun U V h ↦ le_antisymm (mono U V h.le) (mono V U h.ge)
  refine max_le ((aleph0_le_networkWeight X).trans (Cardinal.cantor _).le) ?_
  calc
    #(Opens X) ≤ #(Set N) := Cardinal.mk_le_of_injective hi
    _ = 2 ^ #N := Cardinal.mk_set
    _ ≤ 2 ^ networkWeight X := Cardinal.power_le_power_left (by norm_num) hc

/-- There are at most as many open sets as subsets. -/
theorem mk_opens_le (X : Type u) [TopologicalSpace X] : #(Opens X) ≤ 2 ^ #X := by
  rw [mk_opens, ← Cardinal.mk_set]
  exact Cardinal.mk_set_le _

/-- Every subset of a discrete space is open. -/
theorem mk_opens_of_discrete (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    #(Opens X) = 2 ^ #X := by
  refine le_antisymm (mk_opens_le X) ?_
  rw [← Cardinal.mk_set]
  exact Cardinal.mk_le_of_surjective (f := fun U : Opens X ↦ (U : Set X))
    (fun s ↦ ⟨⟨s, isOpen_discrete s⟩, rfl⟩)

/-- An inducing map realizes each open set as a trace. -/
theorem mk_opens_le_of_inducing {f : X → Y} (hf : IsInducing f) :
    #(Opens X) ≤ #(Opens Y) := by
  let p : Opens Y → Opens X := fun V ↦ ⟨f ⁻¹' V, V.isOpen.preimage hf.continuous⟩
  apply Cardinal.mk_le_of_surjective (f := p)
  intro U
  obtain ⟨V, ho, he⟩ := hf.isOpen_iff.mp U.isOpen
  exact ⟨⟨V, ho⟩, SetLike.coe_injective he⟩

/-- Open set count is monotone under inducing maps. -/
theorem openSetCount_le_of_inducing {f : X → Y} (hf : IsInducing f) :
    openSetCount X ≤ openSetCount Y :=
  max_le_max le_rfl (mk_opens_le_of_inducing hf)

/-- Surjectivity makes inverse image injective on open sets. -/
theorem openSetCount_le_of_surjective {f : X → Y} (hf : Continuous f) (hs : Surjective f) :
    openSetCount Y ≤ openSetCount X := by
  let p : Opens Y → Opens X := fun V ↦ ⟨f ⁻¹' V, V.isOpen.preimage hf⟩
  refine max_le_max le_rfl (Cardinal.mk_le_of_injective (f := p) ?_)
  exact fun U V h ↦ SetLike.coe_injective
    (preimage_injective.mpr hs (congrArg (fun W : Opens X ↦ (W : Set X)) h))

/-- Homeomorphisms preserve the number of open sets. -/
theorem openSetCount_homeomorph (e : X ≃ₜ Y) : openSetCount X = openSetCount Y :=
  congrArg (max ℵ₀) (Cardinal.mk_congr e.opensCongr.toEquiv)

end Cardinals

end TopologyByExample
