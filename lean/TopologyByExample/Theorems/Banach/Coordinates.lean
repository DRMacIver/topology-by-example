/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.FrechetSpace
public import Mathlib.Topology.Algebra.Module.FiniteDimension
import TopologyByExample.Theorems.Banach.Sequence.Cubes

/-!
# Countable products of separable real Fréchet spaces

Use finitely many real coordinates for each finite-dimensional factor and
a countable infinity of coordinates for each infinite-dimensional factor.
Zero factors cost no coordinates. This works for products of different
Fréchet spaces and for products indexed by types in arbitrary universes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Banach

/-- Topological real coordinates, recording when the coordinate set is
nonempty or infinite. No linearity is asserted in infinite dimension. -/
theorem exists_realCoordinates (E : Type*) [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]
    [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] [LocallyConvexSpace ℝ E]
    [SeparableSpace E] [IsCompletelyMetrizableSpace E] :
    ∃ J : Type, Countable J ∧ Nonempty (E ≃ₜ (J → ℝ)) ∧
      (Nontrivial E → Nonempty J) ∧ (¬ FiniteDimensional ℝ E → Infinite J) := by
  by_cases h : FiniteDimensional ℝ E
  · exact ⟨Fin (Module.finrank ℝ E), inferInstance,
      ⟨(Module.finBasis ℝ E).equivFun.toContinuousLinearEquiv.toHomeomorph⟩,
      fun _ ↦ ⟨⟨0, Module.finrank_pos⟩⟩, fun hn ↦ (hn h).elim⟩
  exact ⟨ℕ, inferInstance, frechet_homeomorph_realPower h,
    fun _ ↦ inferInstance, fun _ ↦ inferInstance⟩

/-- A countable product of separable Fréchet spaces is a countable product
of real lines if one factor is infinite-dimensional, or if infinitely
many factors are nontrivial. -/
theorem homeomorph_realPower_pi {ι : Type*} [Countable ι] {E : ι → Type*}
    [∀ i, AddCommGroup (E i)] [∀ i, Module ℝ (E i)] [∀ i, TopologicalSpace (E i)]
    [∀ i, IsTopologicalAddGroup (E i)] [∀ i, ContinuousSMul ℝ (E i)]
    [∀ i, LocallyConvexSpace ℝ (E i)] [∀ i, SeparableSpace (E i)]
    [∀ i, IsCompletelyMetrizableSpace (E i)]
    (h : (∃ i, ¬ FiniteDimensional ℝ (E i)) ∨ {i | Nontrivial (E i)}.Infinite) :
    Nonempty (((i : ι) → E i) ≃ₜ (ℕ → ℝ)) := by
  choose J hc he hn hi using fun i ↦ exists_realCoordinates (E i)
  have : Infinite (Σ i, J i) := by
    rcases h with ⟨i, hh⟩ | hs
    · have := hi i hh
      exact Infinite.of_injective (Sigma.mk i) sigma_mk_injective
    have : Infinite {i | Nontrivial (E i)} := hs.to_subtype
    exact Infinite.of_injective
      (fun i : {i | Nontrivial (E i)} ↦ (⟨i.val, (hn i.val i.property).some⟩ : Σ i, J i))
      (fun _ _ h ↦ Subtype.ext (congrArg Sigma.fst h))
  have : Countable (Σ i, J i) := inferInstance
  let e : (Σ i, J i) ≃ ℕ := Classical.choice nonempty_equiv_of_countable
  exact ⟨((Homeomorph.piCongrRight (fun i ↦ (he i).some)).trans
    (sigmaCoordinates J ℝ).symm).trans (Homeomorph.piCongrLeft (Y := fun _ ↦ ℝ) e)⟩

/-- A sum of nonempty countable sets indexed by an infinite type has
the cardinality of that type. -/
theorem nonempty_equiv_sigma_countable {ι : Type*} [Infinite ι] (J : ι → Type*)
    [∀ i, Countable (J i)] [∀ i, Nonempty (J i)] : Nonempty ((Σ i, J i) ≃ ι) := by
  choose c hc using fun i ↦ exists_injective_nat (J i)
  let f (s : Σ i, J i) := (c s.1 s.2, s.1)
  have hf : Function.Injective f := by
    rintro ⟨i, x⟩ ⟨j, y⟩ h
    have hij : i = j := congrArg Prod.snd h
    subst j
    exact congrArg (Sigma.mk i) (hc i (congrArg Prod.fst h))
  let e : ℕ × ι ≃ ι := Classical.choice nonempty_prod_equiv_of_countable
  let g (i : ι) : Σ i, J i := ⟨i, Classical.arbitrary _⟩
  have hg : Function.Injective g := fun _ _ h ↦ congrArg Sigma.fst h
  obtain ⟨u, hu⟩ := Function.Embedding.schroeder_bernstein (e.injective.comp hf) hg
  exact ⟨Equiv.ofBijective u hu⟩

/-- An arbitrary infinite product of nonzero separable Fréchet spaces
is homeomorphic to the corresponding power of the line. -/
theorem homeomorph_realPower_infinite_pi {ι : Type*} [Infinite ι] (E : ι → Type*)
    [∀ i, AddCommGroup (E i)] [∀ i, Module ℝ (E i)] [∀ i, TopologicalSpace (E i)]
    [∀ i, IsTopologicalAddGroup (E i)] [∀ i, ContinuousSMul ℝ (E i)]
    [∀ i, LocallyConvexSpace ℝ (E i)] [∀ i, SeparableSpace (E i)]
    [∀ i, IsCompletelyMetrizableSpace (E i)] [∀ i, Nontrivial (E i)] :
    Nonempty (((i : ι) → E i) ≃ₜ (ι → ℝ)) := by
  choose J hc he hn _ using fun i ↦ exists_realCoordinates (E i)
  have (i : ι) : Nonempty (J i) := hn i inferInstance
  obtain ⟨e⟩ := nonempty_equiv_sigma_countable J
  exact ⟨((Homeomorph.piCongrRight (fun i ↦ (he i).some)).trans
    (sigmaCoordinates J ℝ).symm).trans (Homeomorph.piCongrLeft (Y := fun _ ↦ ℝ) e)⟩

end TopologyByExample.Banach
