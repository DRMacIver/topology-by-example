/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.IrrationalCoordinateArcs
public import TopologyByExample.Spaces.IrrationalCoordinateCategory
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesClassic3

/-!
# The irrational-coordinate plane has covering dimension at most one

The plane with the rational pairs removed (points with at least one irrational coordinate) is the
union of two zero-dimensional subspaces: the points with both coordinates irrational, and the
points with exactly one rational coordinate. The second piece is a countable union of closed
zero-dimensional pieces (one for each rational value of one coordinate), hence zero-dimensional.
A separable metric space covered by two zero-dimensional subspaces has covering dimension at most
one. This is the planar case of the classical Nöbeling-type decomposition; a short argument, not
claimed as new.

The file also collects, under uniform names, the properties of the space used by the solutions of
this sweep.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.Sweep29FIrrationalPlane

open TopologyByExample TopologyByExample.PolishSpaces

/-- Any space embedding into a product `A ×ˢ B ⊆ ℝ × ℝ` where `Aᶜ` and `Bᶜ` are dense in `ℝ`
is zero-dimensional (small rectangles with sides avoiding `A` and `B` are clopen). -/
private theorem zeroDimensional_of_embedding_plane {X : Type*} [TopologicalSpace X]
    {f : X → ℝ × ℝ} {A B : Set ℝ} (hf : Topology.IsEmbedding f) (hA : Dense Aᶜ) (hB : Dense Bᶜ)
    (hsub : range f ⊆ A ×ˢ B) : ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun s (hs : IsClopen s) ↦ hs.isOpen)
    fun x U hxU hUo ↦ ?_
  obtain ⟨W, hWo, hWpre⟩ := hf.isInducing.isOpen_iff.1 hUo
  have hfxW : f x ∈ W := by
    have : x ∈ f ⁻¹' W := hWpre.symm ▸ hxU
    exact this
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hWo (f x) hfxW
  obtain ⟨a₁, ha₁_int, ha₁_c⟩ := hA.inter_open_nonempty (Ioo ((f x).1 - ε) (f x).1) isOpen_Ioo
    ⟨(f x).1 - ε / 2, by linarith, by linarith⟩
  obtain ⟨b₁, hb₁_int, hb₁_c⟩ := hA.inter_open_nonempty (Ioo (f x).1 ((f x).1 + ε)) isOpen_Ioo
    ⟨(f x).1 + ε / 2, by linarith, by linarith⟩
  obtain ⟨a₂, ha₂_int, ha₂_c⟩ := hB.inter_open_nonempty (Ioo ((f x).2 - ε) (f x).2) isOpen_Ioo
    ⟨(f x).2 - ε / 2, by linarith, by linarith⟩
  obtain ⟨b₂, hb₂_int, hb₂_c⟩ := hB.inter_open_nonempty (Ioo (f x).2 ((f x).2 + ε)) isOpen_Ioo
    ⟨(f x).2 + ε / 2, by linarith, by linarith⟩
  refine ⟨f ⁻¹' (Ioo a₁ b₁ ×ˢ Ioo a₂ b₂), ⟨?_, (isOpen_Ioo.prod isOpen_Ioo).preimage hf.continuous⟩,
    ⟨⟨ha₁_int.2, hb₁_int.1⟩, ⟨ha₂_int.2, hb₂_int.1⟩⟩, ?_⟩
  · have heq : f ⁻¹' (Ioo a₁ b₁ ×ˢ Ioo a₂ b₂) = f ⁻¹' (Icc a₁ b₁ ×ˢ Icc a₂ b₂) := by
      ext z
      have hzAB : f z ∈ A ×ˢ B := hsub ⟨z, rfl⟩
      simp only [mem_preimage, mem_prod, mem_Ioo, mem_Icc]
      refine ⟨fun ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩ ↦ ⟨⟨h1.le, h2.le⟩, ⟨h3.le, h4.le⟩⟩,
        fun ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩ ↦ ⟨⟨lt_of_le_of_ne h1 fun h ↦ ha₁_c (h ▸ hzAB.1),
          lt_of_le_of_ne h2 fun h ↦ hb₁_c (h.symm ▸ hzAB.1)⟩,
          ⟨lt_of_le_of_ne h3 fun h ↦ ha₂_c (h ▸ hzAB.2),
          lt_of_le_of_ne h4 fun h ↦ hb₂_c (h.symm ▸ hzAB.2)⟩⟩⟩
    rw [heq]
    exact (isClosed_Icc.prod isClosed_Icc).preimage hf.continuous
  · intro z hz
    rw [← hWpre]
    apply hball
    rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq, max_lt_iff, abs_lt, abs_lt]
    exact ⟨⟨by linarith [ha₁_int.1, hz.1.1], by linarith [hb₁_int.2, hz.1.2]⟩,
      ⟨by linarith [ha₂_int.1, hz.2.1], by linarith [hb₂_int.2, hz.2.2]⟩⟩

/-- The rational numbers inside `ℝ`. -/
private abbrev Q : Set ℝ := range ((↑) : ℚ → ℝ)

private theorem dense_Q : Dense Q := Rat.denseRange_cast

private theorem dense_compl_Q : Dense Qᶜ := by
  have : Qᶜ = {x : ℝ | Irrational x} := rfl
  rw [this]
  exact dense_irrational

/-- The points of the plane with both coordinates irrational. -/
private def S₁ : Set IrrationalCoordinatePlane := {p | p.val.1 ∉ Q ∧ p.val.2 ∉ Q}

/-- The points of the plane with exactly one rational coordinate. -/
private def S₂ : Set IrrationalCoordinatePlane :=
  {p | (p.val.1 ∈ Q ∧ p.val.2 ∉ Q) ∨ (p.val.1 ∉ Q ∧ p.val.2 ∈ Q)}

private theorem zeroDimensional_S₁ : ZeroDimensionalSpace S₁ :=
  zeroDimensional_of_embedding_plane (A := Qᶜ) (B := Qᶜ)
    (Topology.IsEmbedding.subtypeVal.comp Topology.IsEmbedding.subtypeVal)
    (by simpa using dense_Q) (by simpa using dense_Q)
    (by rintro _ ⟨x, rfl⟩; exact x.property)

/-- The closed pieces of `S₂`: a rational first coordinate (even indices) or a rational second
coordinate (odd indices), with the rational value given by an enumeration of `ℚ`. -/
private def piece (n : ℕ) : Set S₂ :=
  if n % 2 = 0 then {p | p.val.val.1 = ((Denumerable.eqv ℚ).symm (n / 2) : ℝ)}
  else {p | p.val.val.2 = ((Denumerable.eqv ℚ).symm (n / 2) : ℝ)}

private theorem isClosed_piece (n : ℕ) : IsClosed (piece n) := by
  unfold piece
  split_ifs
  · exact isClosed_eq (continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal))
      continuous_const
  · exact isClosed_eq (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal))
      continuous_const

private theorem iUnion_piece : (⋃ n, piece n) = univ := by
  ext p
  simp only [mem_iUnion, mem_univ, iff_true]
  rcases p.property with ⟨⟨q, hq⟩, _⟩ | ⟨_, ⟨q, hq⟩⟩
  · refine ⟨2 * Denumerable.eqv ℚ q, ?_⟩
    have h1 : 2 * Denumerable.eqv ℚ q % 2 = 0 := by omega
    have h2 : 2 * Denumerable.eqv ℚ q / 2 = Denumerable.eqv ℚ q := by omega
    simp only [piece, h1, h2, ite_true, mem_ofPred_eq]
    rw [Equiv.symm_apply_apply]
    exact hq.symm
  · refine ⟨2 * Denumerable.eqv ℚ q + 1, ?_⟩
    have h1 : (2 * Denumerable.eqv ℚ q + 1) % 2 ≠ 0 := by omega
    have h2 : (2 * Denumerable.eqv ℚ q + 1) / 2 = Denumerable.eqv ℚ q := by omega
    simp only [piece, h1, h2, ite_false, mem_ofPred_eq]
    rw [Equiv.symm_apply_apply]
    exact hq.symm

private theorem zeroDimensional_piece (n : ℕ) : ZeroDimensionalSpace (piece n) := by
  let r : ℝ := ((Denumerable.eqv ℚ).symm (n / 2) : ℝ)
  have hrQ : r ∈ Q := ⟨_, rfl⟩
  have hemb : Topology.IsEmbedding
      (fun p : piece n ↦ p.val.val.val) :=
    Topology.IsEmbedding.subtypeVal.comp
      (Topology.IsEmbedding.subtypeVal.comp Topology.IsEmbedding.subtypeVal)
  by_cases hn : n % 2 = 0
  · refine zeroDimensional_of_embedding_plane (A := {r}) (B := Qᶜ) hemb
      (dense_compl_singleton r) (by simpa using dense_Q) ?_
    rintro _ ⟨p, rfl⟩
    have hp : p.val.val.val.1 = r := by
      have := p.property
      simp only [piece, hn, ite_true, mem_ofPred_eq] at this
      exact this
    refine ⟨hp, ?_⟩
    rcases p.val.property with ⟨_, h⟩ | ⟨h, _⟩
    · exact h
    · exact absurd (hp ▸ hrQ) h
  · refine zeroDimensional_of_embedding_plane (A := Qᶜ) (B := {r}) hemb
      (by simpa using dense_Q) (dense_compl_singleton r) ?_
    rintro _ ⟨p, rfl⟩
    have hp : p.val.val.val.2 = r := by
      have := p.property
      simp only [piece, hn, ite_false, mem_ofPred_eq] at this
      exact this
    refine ⟨?_, hp⟩
    rcases p.val.property with ⟨_, h⟩ | ⟨h, _⟩
    · exact absurd (hp ▸ hrQ) h
    · exact h

private theorem zeroDimensional_S₂ : ZeroDimensionalSpace S₂ :=
  zeroDimensionalSpace_of_countable_isClosed_union piece isClosed_piece iUnion_piece
    zeroDimensional_piece

/-- The irrational-coordinate plane has covering dimension at most one. -/
theorem dimAtMostOne : DimAtMostOneSpace IrrationalCoordinatePlane := by
  have _ := zeroDimensional_S₁
  have _ := zeroDimensional_S₂
  refine dimAtMostOne_of_union_two_zeroDimensional S₁ S₂ ?_
  ext p
  simp only [S₁, S₂, mem_union, mem_ofPred_eq, mem_univ, iff_true]
  have hp := p.property
  have h1 : Irrational p.val.1 ↔ p.val.1 ∉ Q := Iff.rfl
  have h2 : Irrational p.val.2 ↔ p.val.2 ∉ Q := Iff.rfl
  rcases hp with h | h <;> by_cases hq1 : p.val.1 ∈ Q <;> by_cases hq2 : p.val.2 ∈ Q <;>
    simp_all

/-- The irrational-coordinate plane is finite-dimensional. -/
theorem finiteDimensional : FiniteDimensionalSpace IrrationalCoordinatePlane :=
  ⟨⟨1, dimAtMostOne.out⟩⟩

/-- The irrational-coordinate plane is path connected. -/
theorem pathPreconnected : PathPreconnectedSpace IrrationalCoordinatePlane := inferInstance

/-- The irrational-coordinate plane is connected. -/
theorem preconnected : PreconnectedSpace IrrationalCoordinatePlane := inferInstance

/-- The irrational-coordinate plane is locally connected. -/
theorem locallyConnected : LocallyConnectedSpace IrrationalCoordinatePlane := inferInstance

/-- The irrational-coordinate plane is not compact. -/
theorem not_compact : ¬CompactSpace IrrationalCoordinatePlane := fun _ ↦
  IrrationalCoordinatePlane.not_sigmaCompactSpace inferInstance

/-- The irrational-coordinate plane is not biconnected (it is locally arc connected and not
discrete). -/
theorem not_biconnected : ¬BiconnectedSpace IrrationalCoordinatePlane := fun _ ↦ by
  have _ : DiscreteTopology IrrationalCoordinatePlane :=
    BiconnectedSpace.discreteTopology_of_locallyInjectivelyPathConnectedSpace
  exact irrationalCoordinatePlane_not_hasIsolatedPoint
    ⟨⟨⟨(√2, 0), Or.inl irrational_sqrt_two⟩, isOpen_discrete _⟩⟩

end TopologyByExample.OpenProblems.Solutions.Sweep29FIrrationalPlane
