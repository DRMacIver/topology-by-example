/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveFree.Movement
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Rigidity on arbitrary crowded subspaces

Every continuous map from a subspace into the tree is locally
constant at any point it moves. In particular a continuous
injection fixes every nonisolated point of its domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveFree

open SuslinLine

open ProjectiveTree

variable {Y : Type} {D : Data Y} [TopologicalSpace Y] [SecondCountableTopology Y]

variable (ht : ReflectsPairs D.tree) {S : Set D.Space} {f : S → D.Space}

include ht

/-- At each point moved by a continuous map on a subspace, that map is
constant on an open neighbourhood. -/
theorem constant_near_moved (hf : Continuous f) {x : S} (hx : f x ≠ x.val) :
    ∃ U : Set S, IsOpen U ∧ x ∈ U ∧ ∀ z ∈ U, f z = f x := by
  let M : Set S := {z | f z ≠ z.val}
  let B := f '' M \ {f x}
  have hc : IsClosed B :=
    D.countable_closed.out B ((countable_moved_image ht hf).mono sdiff_subset)
  have ho : IsOpen M := isOpen_ne_fun hf continuous_subtypeVal
  refine ⟨M ∩ f ⁻¹' Bᶜ,ho.inter (hc.isOpen_compl.preimage hf),
    ⟨hx,fun h ↦ h.2 rfl⟩,fun z hz ↦ ?_⟩
  exact by_contra fun h ↦ hz.2 ⟨mem_image_of_mem _ hz.1,h⟩

/-- A continuous injection on a subspace fixes all its nonisolated points. -/
theorem fixes_nonisolated (hf : Continuous f) (hi : Injective f) {x : S}
    (hx : ¬ IsOpen {x}) : f x = x.val := by
  by_contra hn
  obtain ⟨U,hu,hm,hc⟩ := constant_near_moved ht hf hn
  have he : U = {x} := subset_antisymm (fun _ h ↦ hi (hc _ h))
    (singleton_subset_iff.mpr hm)
  exact hx (he ▸ hu)

/-- Each crowded subspace is rigid. -/
theorem rigid_subspace (S : Set D.Space) (h : ∀ x : S, ¬ IsOpen {x}) :
    RigidSpace S := by
  refine ⟨fun e ↦ Homeomorph.ext fun x ↦ Subtype.ext ?_⟩
  exact fixes_nonisolated ht (continuous_subtypeVal.comp e.continuous)
    (Subtype.val_injective.comp e.injective) (h x)

/-- Any continuous map between disjoint subspaces has countable range. -/
theorem countable_between {T : Set D.Space} (hd : Disjoint S T)
    {g : S → T} (hg : Continuous g) : (range g).Countable := by
  let F : S → D.Space := Subtype.val ∘ g
  have hc := countable_moved_image ht (continuous_subtypeVal.comp hg)
  refine (hc.preimage (show Injective (Subtype.val : T → D.Space)
    from Subtype.val_injective)).mono ?_
  rintro _ ⟨x,rfl⟩
  have he : F x ≠ x.val := fun h ↦ disjoint_left.mp hd x.property
    (h ▸ (show F x ∈ T from (g x).property))
  exact ⟨x,he,rfl⟩

end TopologyByExample.ProjectiveFree
