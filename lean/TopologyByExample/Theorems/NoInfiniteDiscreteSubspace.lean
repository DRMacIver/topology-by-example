/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Cardinals.OpenSetCount
import Mathlib.Tactic.TypeStar

/-!
# Spaces without infinite discrete subspaces

A discrete subspace gives all its subsets as traces of open sets.
In T₁ spaces a strictly increasing chain of opens gives an infinite
discrete subspace by taking a point in each successive difference.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample

/-- Every discrete subspace is finite. No uniform bound on the sizes is required. -/
class NoInfiniteDiscreteSubspace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Finiteness of discrete subsets. -/
  out : ∀ D : Set X, IsDiscrete D → D.Finite

namespace NoInfiniteDiscreteSubspace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A discrete subset of a subspace is discrete in the ambient space. -/
theorem of_embedding {f : X → Y} (hf : IsEmbedding f) [h : NoInfiniteDiscreteSubspace Y] :
    NoInfiniteDiscreteSubspace X :=
  ⟨fun _ hd ↦ (finite_image_iff hf.injective.injOn).mp (h.out _ (hd.image hf.isInducing))⟩

/-- Invariance under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    NoInfiniteDiscreteSubspace X ↔ NoInfiniteDiscreteSubspace Y :=
  ⟨fun _ ↦ of_embedding e.symm.isEmbedding, fun _ ↦ of_embedding e.isEmbedding⟩

/-- One lift of each point of a discrete subspace gives a discrete subspace. -/
theorem image {f : X → Y} (hf : Continuous f) (hs : Surjective f)
    [h : NoInfiniteDiscreteSubspace X] : NoInfiniteDiscreteSubspace Y := by
  obtain ⟨g, hg⟩ := hs.hasRightInverse
  constructor
  intro D hd
  refine (finite_image_iff hg.injective.injOn).mp (h.out _ ?_)
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
  refine ⟨_, hu.preimage hf, Subset.antisymm ?_ (singleton_subset_iff.mpr ?_)⟩
  · rintro _ ⟨hy, y, hyD, rfl⟩
    have hyU : y ∈ U := hg y ▸ (show f (g y) ∈ U from hy)
    exact congrArg g (show y = x from he.le ⟨hyU, hyD⟩)
  · refine ⟨?_, mem_image_of_mem g hx⟩
    rw [mem_preimage, hg x]
    exact (he.ge (mem_singleton x)).1

/-- A discrete subspace in an Artinian space has a finite dense subset. -/
theorem of_artinian [ArtinianSpace X] : NoInfiniteDiscreteSubspace X := by
  constructor
  intro D hd
  obtain ⟨F, hf, hfin, hcl⟩ := ArtinianSpace.finite_dense D
  refine hfin.subset fun x hx ↦ ?_
  obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
  have hxu : x ∈ U := (he.ge (mem_singleton x)).1
  obtain ⟨y, hy, hyf⟩ := mem_closure_iff_nhds.mp (hcl hx) U (hu.mem_nhds hxu)
  exact (show y = x from he.le ⟨hy, hf hyf⟩) ▸ hyf

/-- Every discrete subspace in a Noetherian space is compact. -/
theorem of_noetherian [NoetherianSpace X] : NoInfiniteDiscreteSubspace X :=
  ⟨fun D hd ↦ (NoetherianSpace.isCompact D).finite hd⟩

/-- In a hereditarily connected space, even a two-point discrete subspace is impossible. -/
theorem of_hereditarilyConnected [HereditarilyConnectedSpace X] :
    NoInfiniteDiscreteSubspace X :=
  ⟨fun D hd ↦ ((HereditarilyConnectedSpace.isPreconnected D).isDiscrete_iff_subsingleton.mp
    hd).finite⟩

/-- The finite subsets are countable. -/
theorem countableSpread [h : NoInfiniteDiscreteSubspace X] : CountableSpread X :=
  ⟨fun D hd ↦ (h.out D hd).countable⟩

/-- A space with at most countably many open sets admits no infinite discrete subspace. -/
theorem of_countablyManyOpenSets [CountablyManyOpenSets X] : NoInfiniteDiscreteSubspace X := by
  constructor
  intro D hd
  by_contra hinf
  have : Infinite D := Set.Infinite.to_subtype hinf
  have := hd.to_subtype
  exact (Cardinal.cantor #D).not_ge (calc
    2 ^ #D = #(Opens D) := (Cardinals.mk_opens_of_discrete D).symm
    _ ≤ #(Opens X) := Cardinals.mk_opens_le_of_inducing IsInducing.subtypeVal
    _ ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.mpr inferInstance
    _ ≤ #D := aleph0_le_mk D)

/-- The successive differences of an increasing chain of opens produce a discrete set
once earlier choices can be deleted. -/
theorem noetherian [T1Space X] [h : NoInfiniteDiscreteSubspace X] :
    NoetherianSpace X := by
  change WellFoundedGT (Opens X)
  rw [WellFoundedGT, RelEmbedding.wellFounded_iff_isEmpty]
  refine ⟨fun a ↦ ?_⟩
  let U : ℕ → Opens X := fun n ↦ a n
  have hu : StrictMono U := fun _ _ hlt ↦ a.map_rel_iff.2 hlt
  choose f hf hnot using fun n ↦
    Set.not_subset.mp (show ¬ (U (n + 1) : Set X) ⊆ U n from (hu n.lt_succ_self).not_ge)
  have hskip {n m : ℕ} (hlt : n < m) : f n ≠ f m := by
    intro he
    exact hnot m (he ▸ (show f n ∈ U m from hu.monotone hlt (hf n)))
  have hi : Injective f := fun _ _ he ↦ le_antisymm (le_of_not_gt fun h ↦ hskip h he.symm)
    (le_of_not_gt fun h ↦ hskip h he)
  refine (infinite_range_of_injective hi) (h.out _ ?_)
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨n, rfl⟩
  have ho := (U (n + 1)).isOpen.sdiff ((finite_Iio n).image f).isClosed
  refine ⟨_, ho, Subset.antisymm ?_ (singleton_subset_iff.mpr ?_)⟩
  · rintro _ ⟨⟨hx, hx'⟩, m, rfl⟩
    rcases lt_trichotomy m n with hlt | rfl | hgt
    · exact (hx' (mem_image_of_mem f hlt)).elim
    · rfl
    · exact (hnot m (hu.monotone hgt hx)).elim
  · refine ⟨⟨hf n, ?_⟩, mem_range_self _⟩
    rintro ⟨m, hm, he⟩
    exact hskip hm he

end NoInfiniteDiscreteSubspace

end TopologyByExample
