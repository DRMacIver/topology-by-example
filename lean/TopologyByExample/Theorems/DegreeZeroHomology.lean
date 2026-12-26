/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteComponentRange
public import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.TightnessNetworkBounds

/-!
# Disjoint open sets and real images controlled by degree-zero homology

In an extremally disconnected space a connected component meets at most one
member of a disjoint open family. In a locally countable space continuous real
functions are constant on path components. Finite generation of degree-zero
homology over any nonzero commutative ring thus bounds the sizes of disjoint
open families in the first case and of real images in the second.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.DegreeZeroHomology

variable {X : Type*} [TopologicalSpace X]

section Disjoint

variable [ExtremallyDisconnected X]

/-- Choosing points in disjoint nonempty open sets gives distinct connected components. -/
theorem embeds_in_components (S : Set (Set X)) (ho : ∀ s ∈ S, IsOpen s ∧ s.Nonempty)
    (hd : S.PairwiseDisjoint id) : Nonempty (S ↪ ConnectedComponents X) := by
  choose p hp using fun s : S ↦ (ho s s.property).2
  refine ⟨fun s ↦ ConnectedComponents.mk (p s), ?_⟩
  intro s t h
  have ht : IsClopen (closure (t : Set X)) :=
    ⟨isClosed_closure, ExtremallyDisconnected.open_closure _ (ho t t.property).1⟩
  have hst := ht.connectedComponent_subset (subset_closure (hp t))
    (ConnectedComponents.coe_eq_coe'.mp h)
  apply Subtype.ext
  by_contra hne
  have dis : Disjoint (s : Set X) (t : Set X) := hd s.property t.property hne
  exact disjoint_left.mp (dis.closure_right (ho s s.property).1) (hp s) hst

/-- Finite generation of degree-zero homology bounds disjoint nonempty open families. -/
theorem finite_of_finiteH0 (R : Type) [CommRing R] [Nontrivial R]
    (h : Module.Finite R (SingularHomology R X 0))
    (S : Set (Set X)) (ho : ∀ s ∈ S, IsOpen s ∧ s.Nonempty)
    (hd : S.PairwiseDisjoint id) : S.Finite := by
  have := FiniteComponentRange.finite_of_finiteH0 R h
  have : Finite (ConnectedComponents X) :=
    Finite.of_surjective _ ZerothHomotopy.toConnectedComponents_surjective
  obtain ⟨e⟩ := embeds_in_components S ho hd
  exact finite_coe_iff.mp (Finite.of_injective e e.injective)

/-- The integral homology condition implies the countable chain condition. -/
theorem ccc_of_fg [h : FinitelyGeneratedHomologySpace X] (S : Set (Set X))
    (ho : ∀ s ∈ S, IsOpen s ∧ s.Nonempty) (hd : S.PairwiseDisjoint id) : S.Countable :=
  (finite_of_finiteH0 ℤ (h.fg 0) S ho hd).countable

/-- The finiteness required in the definition of the Euler characteristic suffices. -/
theorem ccc_of_euler [h : EulerCharacteristicZeroSpace X] (S : Set (Set X))
    (ho : ∀ s ∈ S, IsOpen s ∧ s.Nonempty) (hd : S.PairwiseDisjoint id) : S.Countable := by
  obtain ⟨_, _, hf, _⟩ := h.out
  exact (finite_of_finiteH0 ℚ (hf 0) S ho hd).countable

end Disjoint

section Real

variable [LocallyCountableSpace X]

/-- A path in a locally countable space has countable image, so its real image is a point. -/
theorem eq_of_path {f : X → ℝ} (hf : Continuous f) {x y : X} (p : Path x y) : f x = f y := by
  have hc := SatN.LocallyCountableSpace.countable_of_isCompact (isCompact_range p.continuous)
  exact (hc.image f).isTotallyDisconnected _ Subset.rfl
    ((isPreconnected_range p.continuous).image f hf.continuousOn)
    (mem_image_of_mem f ⟨0, p.source⟩) (mem_image_of_mem f ⟨1, p.target⟩)

/-- Each continuous real function has finite image if the zeroth homology is finite over
the coefficient ring. -/
theorem finite_range (R : Type) [CommRing R] [Nontrivial R]
    (h : Module.Finite R (SingularHomology R X 0)) {f : X → ℝ} (hf : Continuous f) :
    (range f).Finite :=
  FiniteComponentRange.finiteRange (FiniteComponentRange.finite_of_finiteH0 R h) f
    fun _ _ ↦ eq_of_path hf

/-- Finite real images make cozero sets clopen. -/
theorem basicallyDisconnected_of_finiteH0 (R : Type) [CommRing R] [Nontrivial R]
    (h : Module.Finite R (SingularHomology R X 0)) : BasicallyDisconnectedSpace X := by
  refine SatF.basicallyDisconnected_of_locallyConstant fun f hf s ↦ ?_
  have he : f ⁻¹' s = f ⁻¹' (range f \ s)ᶜ := by
    ext x
    exact ⟨fun hx hn ↦ hn.2 hx,
      fun hx ↦ Classical.byContradiction fun hn ↦ hx ⟨mem_range_self x, hn⟩⟩
  rw [he]
  exact (finite_range R h hf).sdiff.isClosed.isOpen_compl.preimage hf

/-- The integral version for locally countable spaces. -/
theorem basicallyDisconnected_of_fg [h : FinitelyGeneratedHomologySpace X] :
    BasicallyDisconnectedSpace X :=
  basicallyDisconnected_of_finiteH0 ℤ (h.fg 0)

/-- Finite rational Betti number in degree zero is enough, regardless of the alternating sum. -/
theorem basicallyDisconnected_of_euler [h : EulerCharacteristicZeroSpace X] :
    BasicallyDisconnectedSpace X := by
  obtain ⟨_, _, hf, _⟩ := h.out
  exact basicallyDisconnected_of_finiteH0 ℚ (hf 0)

end Real

end TopologyByExample.DegreeZeroHomology
