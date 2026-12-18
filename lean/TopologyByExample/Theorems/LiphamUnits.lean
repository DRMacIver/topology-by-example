/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.UniformAttachment
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.RadialMore

/-!
# Single-property facts about biconnected spaces without dispersion points

* An infinite biconnected space is never Toronto: split it into two halves of full
  cardinality; both would be homeomorphic to the whole space, hence connected and
  nondegenerate.
* A connected P-space is σ-connected: each fibre of an integer labelling with closed fibres
  is also open, as the complement of a countable union of closed fibres.
* In the countably incomplete uniform ultrafilter topology on `ω₁ × ℕ` every countable set
  is closed.
* The base of a uniform ultrafilter attachment is a closed subspace, so each α-property
  and countable dimensionality of the attachment descend to the base.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A piece of `X` that is a bijective copy of `X` is preconnected and nondegenerate in a
Toronto space. -/
private theorem toronto_piece [PreconnectedSpace X] [TorontoSpace X] [Infinite X] {f : X → X}
    (hf : Injective f) : IsPreconnected (range f) ∧ ¬(range f).Subsingleton := by
  obtain ⟨h⟩ := TorontoSpace.out (range f) ⟨Equiv.ofInjective f hf⟩
  refine ⟨?_, fun hs ↦ ?_⟩
  · have hr : range (Subtype.val ∘ h) = range f := by
      rw [range_comp, h.surjective.range_eq, image_univ, Subtype.range_coe]
    rw [← hr]
    exact isPreconnected_range (continuous_subtypeVal.comp h.continuous)
  · have : Finite (range f) := hs.finite.to_subtype
    have : Finite X := Finite.of_equiv _ (Equiv.ofInjective f hf).symm
    exact not_finite X

/-- A biconnected Toronto space is finite. -/
theorem BiconnectedSpace.finite_of_torontoSpace [BiconnectedSpace X] [TorontoSpace X] :
    Finite X := by
  by_contra hfin
  have : Infinite X := not_finite_iff_infinite.mp hfin
  obtain ⟨e⟩ : Nonempty (X ⊕ X ≃ X) := by
    rw [← Cardinal.eq, Cardinal.mk_sum, Cardinal.lift_id,
      Cardinal.add_eq_self (Cardinal.aleph0_le_mk X)]
  have hl := toronto_piece (X := X) (e.injective.comp Sum.inl_injective)
  have hr := toronto_piece (X := X) (e.injective.comp Sum.inr_injective)
  have hd : Disjoint (range (e ∘ Sum.inl)) (range (e ∘ Sum.inr)) := by
    rw [disjoint_iff_forall_ne]
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hab
    exact Sum.inl_ne_inr (e.injective hab)
  have hu : range (e ∘ Sum.inl) ∪ range (e ∘ Sum.inr) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨y, rfl⟩ := e.surjective x
    rcases y with a | b
    · exact Or.inl ⟨a, rfl⟩
    · exact Or.inr ⟨b, rfl⟩
  rcases BiconnectedSpace.partition_subsingleton _ _ hl.1 hr.1 hd hu with h | h
  · exact hl.2 h
  · exact hr.2 h

/-- A preconnected P-space is σ-connected. -/
theorem PSpace.sigmaConnected [PSpace X] [PreconnectedSpace X] : RadialMore.SigmaConnected X := by
  refine ⟨fun f hf x y ↦ ?_⟩
  have ho : IsOpen {z | f z = f x} := by
    have he : {z | f z = f x} = ⋂ n : {n : ℕ // n ≠ f x}, {z | f z = n.val}ᶜ := by
      ext z
      simp only [mem_ofPred_eq, mem_iInter, mem_compl_iff, Subtype.forall]
      exact ⟨fun h n hn hz ↦ hn (hz ▸ h), fun h ↦ by_contra fun hz ↦ h _ hz rfl⟩
    rw [he]
    exact PSpace.isOpen_iInter _ fun n ↦ (hf n.val).isOpen_compl
  have hu := (isClopen_iff.mp ⟨hf (f x), ho⟩).resolve_left
    (Set.ne_empty_iff_nonempty.mpr ⟨x, rfl⟩)
  have hy : y ∈ {z | f z = f x} := hu ▸ mem_univ y
  exact hy.symm

/-- Every countable subset of the countably incomplete uniform ultrafilter topology is closed,
since its complement is cocountable and hence large. -/
theorem UniformUltrafilterOmegaOne.countableSetsClosed :
    CountableSetsClosed UniformUltrafilterOmegaOne :=
  ⟨fun _ hA ↦ isOpen_compl_iff.mp
    (Or.inl (UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl (by rwa [compl_compl])))⟩

namespace UniformAttachment

open UltrafilterAttachment UniformUltrafilterOmegaOne

/-- Each α-property of a uniform ultrafilter attachment descends to the closed copy of
the base. -/
theorem alpha_of_attachment {k : Alpha.Kind} [Alpha.Space k (UniformAttachment X)] :
    Alpha.Space k X :=
  Alpha.of_embedding (isClosedEmbedding_base (F := ultra) (K := (univ : Set X))).isEmbedding

/-- Countable dimensionality of a uniform ultrafilter attachment descends to the base. -/
theorem countableDimensional_of_attachment
    [CountableDimensionalSpace (UniformAttachment X)] : CountableDimensionalSpace X := by
  have hf := (isClosedEmbedding_base (F := ultra) (K := (univ : Set X))).isEmbedding
  obtain ⟨A, hAcov, hAzd⟩ := CountableDimensionalSpace.out (X := UniformAttachment X)
  refine ⟨fun n ↦ base ⁻¹' A n, ?_, fun n ↦ ?_⟩
  · rw [← preimage_iUnion, hAcov, preimage_univ]
  · have _ : ZeroDimensionalSpace (A n) := hAzd n
    let fn : (base (F := ultra) (K := (univ : Set X)) ⁻¹' A n) → A n :=
      fun x ↦ ⟨base x.val, x.property⟩
    have hfn : IsInducing fn := by
      rw [← IsInducing.subtypeVal.of_comp_iff]
      exact (hf.comp IsEmbedding.subtypeVal).isInducing
    exact zeroDimensionalSpace_of_isInducing hfn

end UniformAttachment

end TopologyByExample
