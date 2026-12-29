/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CpClopen
import Mathlib.Topology.NatEmbedding

/-!
# Clopen traces from an infinite image

In a strongly zero-dimensional F-space in the zero-set sense, an infinite
completely regular Hausdorff image supplies a sequence on which every subset
of the indices is a clopen trace. Conversely, finite real images make all
cozero sets clopen, and finiteness of the clopen image bounds the clopen algebra.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

open ZeroSets

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Separating two complementary parts of a sequence by zero sets realises
the corresponding trace by a clopen set. -/
theorem StronglyZeroDimensionalSpace.exists_clopen_trace [StronglyZeroDimensionalSpace X]
    {x : ℕ → X} {S : Set ℕ} {A B : Set X} (ha : IsZeroSet A) (hb : IsZeroSet B)
    (hd : Disjoint A B) (hA : ∀ n ∈ S, x n ∈ A) (hB : ∀ n ∉ S, x n ∈ B) :
    ∃ U : Set X, IsClopen U ∧ x ⁻¹' U = S := by
  obtain ⟨U, hu, h₁, h₂⟩ := StronglyZeroDimensionalSpace.out A B ha hb hd
  refine ⟨U, hu, ?_⟩
  ext n
  exact ⟨fun hn ↦ by_contra fun hs ↦ h₂ (hB n hs) hn, fun hn ↦ h₁ (hA n hn)⟩

/-- An infinite completely regular Hausdorff image supplies a sequence on
which the clopens realise every trace. -/
theorem ZeroSetFSpace.exists_separated_sequence [ZeroSetFSpace X]
    [StronglyZeroDimensionalSpace X] [CompletelyRegularSpace Y] [T2Space Y]
    {f : X → Y} (hf : Continuous f) (hi : (range f).Infinite) :
    ∃ x : ℕ → X, ∀ S : Set ℕ, ∃ U : Set X, IsClopen U ∧ x ⁻¹' U = S := by
  have : Infinite (range f) := hi.to_subtype
  obtain ⟨U, hU, ho, hd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint (range f)
  have aux (n : ℕ) : ∃ V : Set (range f), IsCozero V ∧ V ⊆ U n ∧ V.Nonempty := by
    obtain ⟨y, hy⟩ := (hU n).nonempty
    obtain ⟨g, hg, h₀, h₁⟩ := CompletelyRegularSpace.completely_regular y _
      (ho n).isClosed_compl (not_not.mpr hy)
    refine ⟨(g ⁻¹' {1})ᶜ, ?_, fun z hz ↦ by_contra fun h ↦ hz (h₁ h), y, ?_⟩
    · unfold IsCozero
      rw [compl_compl]
      exact (isZeroSet_of_closed_perfectlyNormal isClosed_singleton).preimage hg
    · simp [h₀]
  choose V hv hs hn using aux
  choose y hy using hn
  choose x hx using fun n ↦ rangeFactorization_surjective (f := f) (y n)
  let W (S : Set ℕ) := ⋃ n ∈ S, V n
  have hw (S) : IsCozero (rangeFactorization f ⁻¹' W S) := by
    apply IsCozero.preimage _ hf.rangeFactorization
    unfold W
    rw [← sUnion_image]
    exact isCozero_sUnion ((to_countable S).image V) (forall_mem_image.mpr fun n _ ↦ hv n)
  have hit {n : ℕ} {S} (h : n ∈ S) : rangeFactorization f (x n) ∈ W S :=
    mem_iUnion₂.mpr ⟨n, h, (hx n).symm ▸ hy n⟩
  refine ⟨x, fun S ↦ ?_⟩
  have hdisj : Disjoint (W S) (W Sᶜ) := by
    refine disjoint_left.mpr fun z hz hz' ↦ ?_
    obtain ⟨m, hm, hzm⟩ := mem_iUnion₂.mp hz
    obtain ⟨n, hn, hzn⟩ := mem_iUnion₂.mp hz'
    exact disjoint_left.mp (hd (show m ≠ n from fun he ↦ hn (he ▸ hm))) (hs m hzm) (hs n hzn)
  obtain ⟨A, B, ha, hb, hA, hB, h⟩ :=
    ZeroSetFSpace.out _ _ (hw S) (hw Sᶜ) (hdisj.preimage _)
  exact StronglyZeroDimensionalSpace.exists_clopen_trace ha hb h
    (fun _ h ↦ hA (hit h)) (fun _ h ↦ hB (hit h))

/-- When every continuous real image is finite, all cozero sets are clopen. -/
theorem IsCozero.isClopen_of_finite_images {U : Set X} (hU : IsCozero U)
    (hfin : ∀ f : X → ℝ, Continuous f → (range f).Finite) : IsClopen U := by
  refine ⟨?_, hU.isOpen⟩
  obtain ⟨f, hf, he⟩ := hU
  have h : U = f ⁻¹' (range f \ {0}) := by
    ext x
    have hx : f x = 0 ↔ x ∉ U := Set.ext_iff.mp he x
    exact ⟨fun hu ↦ ⟨mem_range_self _, fun hz ↦ hx.mp hz hu⟩,
      fun hu ↦ by_contra fun hn ↦ hu.2 (hx.mpr hn)⟩
  rw [h]
  exact (hfin f hf).sdiff.isClosed.preimage hf

/-- Finite real images imply basic disconnectedness. -/
theorem basicallyDisconnected_of_finite_real_images
    (hfin : ∀ f : X → ℝ, Continuous f → (range f).Finite) : BasicallyDisconnectedSpace X := by
  constructor
  intro U hU
  rw [(hU.isClopen_of_finite_images hfin).isClosed.closure_eq]
  exact hU.isOpen

namespace PointwiseFunctionSpace

/-- Every clopen set comes from a subset of the clopen image. -/
theorem finite_clopens_of_finite_clopenImage (h : (range (toClopenImage X)).Finite) :
    {U : Set X | IsClopen U}.Finite := by
  rw [surjective_toClopenImage.range_eq] at h
  have : Finite (ClopenImage X) := finite_univ_iff.mp h
  refine (finite_range (fun V : Set (ClopenImage X) ↦ toClopenImage X ⁻¹' V)).subset ?_
  intro U hu
  obtain ⟨V, _, he⟩ := clopenImage_preimage hu
  exact ⟨V, he⟩

end PointwiseFunctionSpace

end TopologyByExample
