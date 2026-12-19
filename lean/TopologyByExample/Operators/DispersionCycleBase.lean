/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.CoveringDimCountableSum
import TopologyByExample.Theorems.WeakDimensionUnion

/-!
# Two copies joined in a cycle

Identify two marked points of one copy with the opposite marks of the other.
Exchanging copies while keeping the parameter fixed respects these identifications.
The inverse image of any closed set under this involution is the union of the two
closed images obtained by taking its traces in the opposite copies. Distinct marks
ensure that no point is fixed.

Each point lies in a closed copy, so any compact neighbourhood pulls back to a compact
neighbourhood there. The closed sum theorem gives covering dimension bounds. For
countable dimension, transport the zero-dimensional pieces through both embeddings.
For weak infinite dimension apply the union theorem in the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.DispersionCycle

open PolishSpaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Two closed copies covering the ambient space, joined by identifying opposite marks. -/
public structure Pair (a b : X) (f g : X → Y) : Prop where
  /-- The first copy is closed and embedded. -/
  left : IsClosedEmbedding f
  /-- The second copy is closed and embedded. -/
  right : IsClosedEmbedding g
  /-- Every point belongs to at least one copy. -/
  cover : range f ∪ range g = univ
  /-- The two copies meet precisely at opposite marks. -/
  cross : ∀ x y, f x = g y ↔ x = a ∧ y = b ∨ x = b ∧ y = a

namespace Pair

variable {a b : X} {f g : X → Y}

private theorem mem_cover (h : Pair a b f g) (z : Y) : z ∈ range f ∪ range g :=
  h.cover.symm.subset (mem_univ z)

private theorem exists_free_swap (h : Pair a b f g) (hab : a ≠ b) :
    ∃ e : Y ≃ₜ Y, ∀ z, e z ≠ z := by
  have flip {x y : X} (he : f x = g y) : g x = f y := by
    apply Eq.symm
    rw [h.cross]
    rcases (h.cross x y).mp he with ⟨hx, hy⟩ | ⟨hx, hy⟩
    · exact Or.inr ⟨hy, hx⟩
    · exact Or.inl ⟨hy, hx⟩
  have hex (z : Y) : ∃ w, (∀ x, z = f x → w = g x) ∧ (∀ x, z = g x → w = f x) := by
    rcases h.mem_cover z with ⟨x, rfl⟩ | ⟨x, rfl⟩
    · exact ⟨g x, fun _ he ↦ congrArg g (h.left.injective he), fun _ he ↦ flip he⟩
    · exact ⟨f x, fun _ he ↦ (flip he.symm).symm, fun _ he ↦ congrArg f (h.right.injective he)⟩
  choose u hu using hex
  have hf (x : X) : u (f x) = g x := (hu _).1 x rfl
  have hg (x : X) : u (g x) = f x := (hu _).2 x rfl
  have hinv (z : Y) : u (u z) = z := by
    rcases h.mem_cover z with ⟨x, rfl⟩ | ⟨x, rfl⟩
    · rw [hf, hg]
    · rw [hg, hf]
  have hc : Continuous u := by
    refine continuous_iff_isClosed.mpr fun s hs ↦ ?_
    have he : u ⁻¹' s = f '' (g ⁻¹' s) ∪ g '' (f ⁻¹' s) := by
      apply Subset.antisymm
      · intro z hz
        rcases h.mem_cover z with ⟨x, rfl⟩ | ⟨x, rfl⟩
        · exact Or.inl ⟨x, by simpa only [mem_preimage, hf] using hz, rfl⟩
        · exact Or.inr ⟨x, by simpa only [mem_preimage, hg] using hz, rfl⟩
      · rintro _ (⟨x, hx, rfl⟩ | ⟨x, hx, rfl⟩)
        · simpa only [mem_preimage, hf] using hx
        · simpa only [mem_preimage, hg] using hx
    rw [he]
    exact (h.left.isClosedMap _ (hs.preimage h.right.continuous)).union
      (h.right.isClosedMap _ (hs.preimage h.left.continuous))
  have hne (x : X) : f x ≠ g x := by
    intro he
    rcases (h.cross x x).mp he with ⟨ha, hb⟩ | ⟨hb, ha⟩ <;> exact hab (ha.symm.trans hb)
  refine ⟨⟨⟨u, u, hinv, hinv⟩, hc, hc⟩, fun z ↦ ?_⟩
  change u z ≠ z
  rcases h.mem_cover z with ⟨x, rfl⟩ | ⟨x, rfl⟩
  · rw [hf]
    exact (hne x).symm
  · rw [hg]
    exact hne x

/-- Exchanging copies is a fixed-point-free continuous map when the marks are distinct. -/
public theorem not_fixed (h : Pair a b f g) (hab : a ≠ b) : ¬FixedPointProperty Y := by
  obtain ⟨e, he⟩ := h.exists_free_swap hab
  intro hfix
  obtain ⟨z, hz⟩ := hfix.out e e.continuous
  exact he z hz

/-- Exchanging copies gives a nonidentity homeomorphism when the marks are distinct. -/
public theorem not_rigid (h : Pair a b f g) (hab : a ≠ b) : ¬RigidSpace Y := by
  obtain ⟨e, he⟩ := h.exists_free_swap hab
  intro hr
  apply he (f a)
  rw [hr.out e]
  rfl

/-- The cycle of a separable space is separable. -/
public theorem separable (h : Pair a b f g) [SeparableSpace X] : SeparableSpace Y := by
  rw [← isSeparable_univ_iff, ← h.cover, isSeparable_union]
  exact ⟨isSeparable_range h.left.continuous, isSeparable_range h.right.continuous⟩

private theorem closed_cover (h : Pair a b f g) :
    ∃ p : ℕ → X → Y, (∀ i, IsClosedEmbedding (p i)) ∧ (⋃ i, range (p i)) = univ := by
  let p (i : ℕ) := if i = 0 then f else g
  refine ⟨p, fun i ↦ ?_, eq_univ_of_forall fun z ↦ ?_⟩
  · unfold p
    split
    · exact h.left
    · exact h.right
  · exact mem_iUnion.mpr ((h.mem_cover z).elim (fun hz ↦ ⟨0, hz⟩) (fun hz ↦ ⟨1, hz⟩))

/-- A cycle of two nowhere locally compact copies is nowhere locally compact. -/
public theorem nowhere (h : Pair a b f g) [NowhereLocallyCompactSpace X] :
    NowhereLocallyCompactSpace Y := by
  obtain ⟨p, hp, hcov⟩ := h.closed_cover
  rw [nowhereLocallyCompactSpace_iff_no_compact_nhds]
  rintro z ⟨K, hk, hc⟩
  obtain ⟨i, x, rfl⟩ := mem_iUnion.mp (hcov.symm.subset (mem_univ z))
  exact (nowhereLocallyCompactSpace_iff_no_compact_nhds.mp inferInstance) x
    ⟨p i ⁻¹' K, (hp i).continuous.continuousAt.preimage_mem_nhds hk,
      (hp i).isCompact_preimage hc⟩

/-- In a normal ambient space, the cycle preserves and reflects covering dimension bounds. -/
public theorem coveringDimLe (h : Pair a b f g) [NormalSpace Y] (n : ℕ) :
    CoveringDimLe Y n ↔ CoveringDimLe X n := by
  refine ⟨coveringDimLe_of_isClosedEmbedding h.left, fun hd ↦ ?_⟩
  obtain ⟨p, hp, hcov⟩ := h.closed_cover
  exact coveringDimLe_of_iUnion_isClosed _ (fun i ↦ (hp i).isClosed_range) hcov
    fun i ↦ coveringDimLe_range (hp i).isEmbedding hd

/-- In a normal ambient space, the cycle preserves and reflects dimension at most one. -/
public theorem dimAtMostOne (h : Pair a b f g) [NormalSpace Y] :
    DimAtMostOneSpace Y ↔ DimAtMostOneSpace X :=
  ⟨fun ⟨hd⟩ ↦ ⟨(h.coveringDimLe 1).mp hd⟩, fun ⟨hd⟩ ↦ ⟨(h.coveringDimLe 1).mpr hd⟩⟩

/-- In a normal ambient space, the cycle preserves and reflects finite dimensionality. -/
public theorem finiteDimensional (h : Pair a b f g) [NormalSpace Y] :
    FiniteDimensionalSpace Y ↔ FiniteDimensionalSpace X :=
  ⟨fun ⟨n, hd⟩ ↦ ⟨n, (h.coveringDimLe n).mp hd⟩,
   fun ⟨n, hd⟩ ↦ ⟨n, (h.coveringDimLe n).mpr hd⟩⟩

/-- The cycle preserves and reflects countable dimensionality. -/
public theorem countableDimensional (h : Pair a b f g) :
    CountableDimensionalSpace Y ↔ CountableDimensionalSpace X := by
  constructor
  · intro _
    exact countableDimensionalSpace_of_isEmbedding h.left.isEmbedding
  intro hd
  obtain ⟨p, hp, hcov⟩ := h.closed_cover
  obtain ⟨U, hu, hz⟩ := hd.out
  let V (q : ℕ × ℕ) := p q.1 '' U q.2
  refine ⟨fun k ↦ V (Nat.unpair k), eq_univ_of_forall fun z ↦ ?_, fun k ↦ ?_⟩
  · obtain ⟨i, x, rfl⟩ := mem_iUnion.mp (hcov.symm.subset (mem_univ z))
    obtain ⟨j, hx⟩ := mem_iUnion.mp (hu.symm.subset (mem_univ x))
    refine mem_iUnion.mpr ⟨Nat.pair i j, ?_⟩
    rw [Nat.unpair_pair]
    exact mem_image_of_mem _ hx
  · exact (Homeomorph.zeroDimensionalSpace_iff
      ((hp _).isEmbedding.homeomorphImage (U _))).mp (hz _)

/-- In a completely normal space, the cycle preserves and reflects weak infinite dimension. -/
public theorem weaklyInfiniteDimensional (h : Pair a b f g) [CompletelyNormalSpace Y] :
    WeaklyInfiniteDimensionalSpace Y ↔ WeaklyInfiniteDimensionalSpace X := by
  constructor
  · intro _
    exact weaklyInfiniteDimensionalSpace_of_isClosedEmbedding h.left
  intro hd
  obtain ⟨p, hp, hcov⟩ := h.closed_cover
  exact weaklyInfiniteDimensional_of_countable_union hcov fun n ↦
    (Homeomorph.weaklyInfiniteDimensionalSpace_iff (hp n).isEmbedding.toHomeomorph).mp hd

end Pair

end TopologyByExample.DispersionCycle
