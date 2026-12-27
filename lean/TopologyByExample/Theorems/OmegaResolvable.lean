/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.LocalProperties
import Mathlib.Tactic.TypeStar

/-!
# Countably many disjoint dense subsets

Open maps pull back disjoint dense sets. Continuous injections with
dense image push them forward. A sequence of disjoint dense sets forces
all nonempty open sets to be infinite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- A space is ω-resolvable if it admits countably many pairwise disjoint dense sets. -/
def OmegaResolvableSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ D : ℕ → Set X, (∀ n, Dense (D n)) ∧ Pairwise (fun i j ↦ Disjoint (D i) (D j))

namespace OmegaResolvableSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Open maps pull ω-resolvability back. -/
theorem of_isOpenMap {f : X → Y} (hf : IsOpenMap f) (h : OmegaResolvableSpace Y) :
    OmegaResolvableSpace X := by
  obtain ⟨D, hd, hp⟩ := h
  exact ⟨fun n ↦ f ⁻¹' D n, fun n ↦ (hd n).preimage hf,
    fun _ _ hij ↦ (hp hij).preimage f⟩

/-- The homeomorphism invariant associated to countable resolvability. -/
theorem invariant (e : X ≃ₜ Y) : OmegaResolvableSpace X ↔ OmegaResolvableSpace Y :=
  ⟨of_isOpenMap e.symm.isOpenMap, of_isOpenMap e.isOpenMap⟩

/-- Push forward disjoint dense sets along a dense continuous injection. -/
theorem map {f : X → Y} (hc : Continuous f) (hi : Function.Injective f)
    (hd : DenseRange f) (h : OmegaResolvableSpace X) : OmegaResolvableSpace Y := by
  obtain ⟨D, he, hp⟩ := h
  refine ⟨fun n ↦ f '' D n, fun n ↦ hd.dense_image hc (he n), fun i j hij ↦ ?_⟩
  refine disjoint_left.mpr ?_
  rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
  exact disjoint_left.mp (hp hij) hx (hi he ▸ hy)

/-- A dense ω-resolvable subspace suffices. -/
theorem of_dense {S : Set X} (hs : Dense S) (h : OmegaResolvableSpace S) :
    OmegaResolvableSpace X :=
  map continuous_subtypeVal Subtype.val_injective hs.denseRange_subtypeVal h

/-- The empty space is ω-resolvable. -/
theorem of_empty [IsEmpty X] : OmegaResolvableSpace X :=
  ⟨fun _ ↦ ∅, fun _ x ↦ isEmptyElim x, fun _ _ _ ↦ disjoint_empty _⟩

/-- The first two layers witness resolvability. -/
theorem resolvable (h : OmegaResolvableSpace X) : ResolvableSpace X := by
  obtain ⟨D, hd, hp⟩ := h
  exact ⟨D 0, D 1, hd 0, hd 1, hp zero_ne_one⟩

/-- Every nonempty open set contains a different point from each layer. -/
theorem infinite_open (h : OmegaResolvableSpace X) {U : Set X} (hu : IsOpen U)
    (hn : U.Nonempty) : U.Infinite := by
  obtain ⟨D, hd, hp⟩ := h
  choose f hf hfd using fun n ↦ (hd n).inter_open_nonempty U hu hn
  have hi : Function.Injective f := by
    intro m n he
    by_contra hne
    exact disjoint_left.mp (hp hne) (hfd m) (he.symm ▸ hfd n)
  exact (infinite_range_of_injective hi).mono (range_subset_iff.mpr hf)

/-- A locally finite ω-resolvable space is empty. -/
theorem empty [hl : LocallyFiniteSpace X] (h : OmegaResolvableSpace X) : IsEmpty X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨V, hv, hf⟩ := hl.out x
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hv
  exact h.infinite_open ho ⟨x, hx⟩ (hf.subset hu)

end OmegaResolvableSpace

end TopologyByExample
