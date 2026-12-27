/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.PsiAtoms
import TopologyByExample.Theorems.BanachCK.Restriction
import TopologyByExample.Theorems.DomainTheoryCore
import Mathlib.Topology.ContinuousMap.SecondCountableSpace

/-!
# Separable families of functions vanishing at infinity

A common countable support implies separability. For Ψ-spaces the
converse holds, since each individual function has countably many
nonzero branch values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open scoped ZeroAtInfty

namespace TopologyByExample

namespace BanachCK.C0

variable {X : Type*} [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X]

/-- On a countable locally compact Hausdorff space the functions vanishing
at infinity form a separable normed space. -/
theorem separableSpace_of_countable [Countable X] : SeparableSpace C₀(X, ℝ) := by
  have : Countable (OnePoint X) := inferInstanceAs (Countable (Option X))
  have : SecondCountableTopology (OnePoint X) :=
    secondCountableTopology_of_countable_of_locallyCompact_of_t2
  exact (extendOnePoint (X := X)).isometry.isEmbedding.separableSpace

/-- Any family supported in a common countable subset is separable. -/
theorem isSeparable_of_countable_support {D : Set X} (hd : D.Countable) {S : Set C₀(X, ℝ)}
    (h : ∀ f ∈ S, ∀ x, f x ≠ 0 → x ∈ D) : IsSeparable S := by
  let U := interior (((↑) : X → OnePoint X) '' D)
  let A := Uᶜ
  have ha : IsClosed A := isOpen_interior.isClosed_compl
  have : CompactSpace A := isCompact_iff_compactSpace.mp ha.isCompact
  have : LocallyCompactSpace (↥(Aᶜ)) := ha.isOpen_compl.locallyCompactSpace
  have : Countable (↥(Aᶜ)) := by
    have hu : U.Countable := (hd.image _).mono interior_subset
    simpa only [A, compl_compl] using hu.to_subtype
  have : SeparableSpace C₀(↥(Aᶜ), ℝ) := separableSpace_of_countable
  have : SeparableSpace (restrictionKernel A) :=
    (restrictionKernelEquiv ha).isometry.isEmbedding.separableSpace
  let p : C(OnePoint X, ℝ) → C₀(X, ℝ) := fun g ↦ (onePointEquiv g).2
  have hp : Continuous p := continuous_snd.comp onePointEquiv.continuous
  refine ((IsSeparable.of_subtype (restrictionKernel A : Set C(OnePoint X, ℝ))).image hp).mono ?_
  intro f hf
  refine ⟨extendOnePoint f, mem_restrictionKernel_iff.mpr ?_, ?_⟩
  · intro x hx
    by_contra hn
    apply hx
    refine mem_interior_iff_mem_nhds.mpr (Filter.mem_of_superset
      ((isOpen_ne_fun (extendOnePoint f).continuous (continuous_const (y := (0 : ℝ)))).mem_nhds
        hn) ?_)
    intro y hy
    change extendOnePoint f y ≠ 0 at hy
    induction y using OnePoint.rec with
    | infty => exact (hy (extendOnePoint_infty f)).elim
    | coe y => exact ⟨y, h f hf y (by simpa only [extendOnePoint_coe] using hy), rfl⟩
  refine ZeroAtInftyContinuousMap.ext fun x ↦ ?_
  change extendOnePoint f x - extendOnePoint f _root_.OnePoint.infty = f x
  simp

end BanachCK.C0

namespace PsiSpace

open BanachCK

variable {A : Set (Set ℕ)} [T2Space (PsiSpace A)]

/-- A family of functions is separable exactly when its combined branch
support is countable. -/
theorem isSeparable_iff_countable_branch_support {S : Set C₀(PsiSpace A, ℝ)} :
    IsSeparable S ↔ {a : A | ∃ f ∈ S, f (point a) ≠ 0}.Countable := by
  constructor
  · intro hs
    obtain ⟨D, hd, hD⟩ := hs
    refine (hd.biUnion fun f _ ↦ countable_branch_support f).mono ?_
    rintro a ⟨f, hf, ha⟩
    by_contra hn
    have hc : IsClosed {g : C₀(PsiSpace A, ℝ) | g (point a) = 0} :=
      isClosed_eq (C0.eval (point a)).continuous continuous_const
    exact ha (closure_minimal (fun g hg ↦ by_contra fun h ↦ hn (mem_biUnion hg h)) hc (hD hf))
  intro h
  refine C0.isSeparable_of_countable_support
    ((countable_range (nat (𝒜 := A))).union (h.image point)) ?_
  rintro f hf (n | a) hx
  · exact Or.inl ⟨n, rfl⟩
  exact Or.inr ⟨a, ⟨f, hf, hx⟩, rfl⟩

/-- Countably many branches are necessary and sufficient for separability. -/
theorem separableSpace_iff_countable :
    SeparableSpace C₀(PsiSpace A, ℝ) ↔ Countable A := by
  rw [← isSeparable_univ_iff, isSeparable_iff_countable_branch_support]
  constructor
  · intro h
    refine countable_univ_iff.mp (h.mono ?_)
    intro a _
    exact ⟨branchIndicator a, mem_univ _, (branchIndicator_self a).trans_ne one_ne_zero⟩
  intro h
  exact to_countable _

/-- The compactification has separable continuous function space
exactly for countable families. -/
theorem separableSpace_onePoint_iff_countable :
    SeparableSpace C(OnePoint (PsiSpace A), ℝ) ↔ Countable A := by
  let e := onePointEquiv (X := PsiSpace A)
  rw [← separableSpace_iff_countable]
  constructor
  · intro hs
    let p := fun f ↦ (e f).2
    have hp : Function.Surjective p :=
      fun g ↦ ⟨e.symm (0, g), congrArg Prod.snd (e.apply_symm_apply _)⟩
    exact hp.denseRange.separableSpace (continuous_snd.comp e.continuous)
  intro hs
  exact e.toHomeomorph.isEmbedding.separableSpace

end PsiSpace

end TopologyByExample
