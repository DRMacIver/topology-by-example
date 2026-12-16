/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EllentuckAlmostDisjoint
public import TopologyByExample.Spaces.PsiSpace
import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.SparseTwin002
public import TopologyByExample.Theorems.SparseTwin085

/-!
# `TopologyByExample.Spaces.MADPsiSpace`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.PsiPseudocompact
section _Consolidated_001

/-!
# Pseudocompactness of the maximal almost-disjoint family space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PsiSpace

variable {𝒜 : Set (Set ℕ)}

/-- Maximality bounds every continuous real function on the natural-number points. -/
theorem bddAbove_range_nat (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜)
    (f : C(PsiSpace 𝒜, ℝ)) : BddAbove (range fun n => f (nat n)) := by
  classical
  by_contra hn
  have hex (n : ℕ) : ∃ m : ℕ, (n : ℝ) < f (nat m) := by
    obtain ⟨r, ⟨m, rfl⟩, hr⟩ := not_bddAbove_iff.mp hn (n : ℝ)
    exact ⟨m, hr⟩
  choose u hu using hex
  have hinf : (range u).Infinite := by
    intro hfin
    obtain ⟨M, hM⟩ := (hfin.image (fun n => f (nat n))).bddAbove
    obtain ⟨n, hn⟩ := exists_nat_gt M
    have hle := hM (mem_image_of_mem (fun n => f (nat n)) (mem_range_self n))
    exact (not_lt_of_ge hle) (hn.trans (hu n))
  obtain ⟨A, hA, hAi⟩ := h𝒜.meets_infinite (range u) hinf
  let a : 𝒜 := ⟨A, hA⟩
  let U : Set (PsiSpace 𝒜) := {x | f x < f (point a) + 1}
  have hU : IsOpen U := isOpen_lt f.continuous continuous_const
  have hpa : point a ∈ U := by dsimp [U]; linarith
  have hF : (A \ nat ⁻¹' U).Finite := hU a hpa
  obtain ⟨N, hN⟩ := exists_nat_gt (f (point a) + 1)
  obtain ⟨v, hv, hvnot⟩ := hAi.exists_notMem_finite
    (hF.union ((finite_Iic N).image u))
  have hfv : f (nat v) < f (point a) + 1 := by
    by_contra h
    exact hvnot (Or.inl ⟨hv.1, h⟩)
  obtain ⟨n, rfl⟩ := hv.2
  have hNn : N < n := by
    by_contra h
    exact hvnot (Or.inr ⟨n, Nat.le_of_not_gt h, rfl⟩)
  have hNn' : (N : ℝ) < n := by exact_mod_cast hNn
  have hnu := hu n
  linarith

/-- Every continuous real function on a maximal almost-disjoint family space is bounded above. -/
theorem bddAbove_range (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜)
    (f : C(PsiSpace 𝒜, ℝ)) : BddAbove (range f) := by
  obtain ⟨M, hM⟩ := bddAbove_range_nat h𝒜 f
  refine ⟨M, ?_⟩
  rintro _ ⟨x, rfl⟩
  have hsub : range (nat : ℕ → PsiSpace 𝒜) ⊆ {x | f x ≤ M} := by
    rintro _ ⟨n, rfl⟩
    exact hM (mem_range_self n)
  exact closure_minimal hsub (isClosed_le f.continuous continuous_const)
    (denseRange_nat h𝒜.infinite_members x)

/-- The space associated to a maximal almost-disjoint family is pseudocompact. -/
theorem pseudocompactSpace (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜) :
    PseudocompactSpace (PsiSpace 𝒜) := by
  constructor
  intro f
  refine ⟨bddAbove_range h𝒜 f, ?_⟩
  obtain ⟨M, hM⟩ := bddAbove_range h𝒜 (-f)
  refine ⟨-M, ?_⟩
  rintro _ ⟨x, rfl⟩
  have h := hM (mem_range_self x)
  change -f x ≤ M at h
  linarith

end TopologyByExample.PsiSpace

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.MADPsiSpace
section _Consolidated_002

/-!
# The maximal almost-disjoint Ψ-space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PsiSpace

variable {𝒜 : Set (Set ℕ)}

/-- An infinite family space is not countably compact. -/
theorem not_countablyCompactSpace (h𝒜 : 𝒜.Infinite) :
    ¬ CountablyCompactSpace (PsiSpace 𝒜) := by
  intro hc
  let := hc
  let : TopologicalSpace 𝒜 := ⊥
  let : DiscreteTopology 𝒜 := ⟨rfl⟩
  let : CountablyCompactSpace 𝒜 := isClosedEmbedding_point.countablyCompactSpace
  let : Finite 𝒜 := PSpace.finite_of_countablyCompactSpace
  exact h𝒜 (Set.toFinite 𝒜)

/-- The space of an infinite maximal almost-disjoint family is not normal. -/
theorem not_normalSpace (hi : 𝒜.Infinite) (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜) :
    ¬ NormalSpace (PsiSpace 𝒜) := by
  intro hn
  let := hn
  let := pseudocompactSpace h𝒜
  exact not_countablyCompactSpace hi (countablyCompactSpace_of_limitPointCompact
    limitPointCompact_of_normalSpace_of_pseudocompactSpace)

/-- The space of an infinite maximal almost-disjoint family is not realcompact. -/
theorem not_realcompactSpace (hi : 𝒜.Infinite) (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜) :
    ¬ RealcompactSpace (PsiSpace 𝒜) := by
  intro hr
  let := hr
  let := pseudocompactSpace h𝒜
  let := RealcompactSpace.compactSpace (X := PsiSpace 𝒜)
  exact not_countablyCompactSpace hi inferInstance

end TopologyByExample.PsiSpace

namespace TopologyByExample

/-- A continuum-sized seed family, consisting of the codes along binary branches. -/
def binaryBranchFamily : Set (Set ℕ) := range fun x : ℕ → Bool => (Ellentuck.branch x).val

/-- Distinct binary branches give distinct infinite sets of codes. -/
theorem injective_binaryBranch : Function.Injective (fun x : ℕ → Bool =>
    (Ellentuck.branch x).val) := by
  intro x y hxy
  by_contra hne
  dsimp only at hxy
  have hf := Ellentuck.finite_inter_branch hne
  rw [hxy, inter_self] at hf
  exact (Ellentuck.branch y).property hf

/-- The binary-branch seed family is infinite. -/
theorem infinite_binaryBranchFamily : binaryBranchFamily.Infinite :=
  infinite_range_of_injective injective_binaryBranch

/-- Binary branches give an almost-disjoint seed family. -/
theorem almostDisjoint_binaryBranchFamily : IsAlmostDisjointFamily binaryBranchFamily := by
  constructor
  · rintro A ⟨x, rfl⟩
    exact (Ellentuck.branch x).property
  · rintro A ⟨x, rfl⟩ B ⟨y, rfl⟩ hxy
    exact Ellentuck.finite_inter_branch
      (fun h => hxy (congrArg (fun x => (Ellentuck.branch x).val) h))

/-- A fixed maximal almost-disjoint family extending all the binary-branch sets. -/
noncomputable def infiniteMADFamily : Set (Set ℕ) :=
  Classical.choose almostDisjoint_binaryBranchFamily.exists_maximal_extension

/-- The chosen family contains the binary-branch seed. -/
theorem binaryBranchFamily_subset_infiniteMADFamily : binaryBranchFamily ⊆ infiniteMADFamily :=
  (Classical.choose_spec almostDisjoint_binaryBranchFamily.exists_maximal_extension).1

/-- The chosen maximal almost-disjoint family is infinite. -/
theorem infinite_infiniteMADFamily : infiniteMADFamily.Infinite :=
  infinite_binaryBranchFamily.mono binaryBranchFamily_subset_infiniteMADFamily

/-- The chosen family is maximal almost-disjoint. -/
theorem maximal_infiniteMADFamily : IsMaximalAlmostDisjointFamily infiniteMADFamily :=
  (Classical.choose_spec almostDisjoint_binaryBranchFamily.exists_maximal_extension).2

/-- The Ψ-space of a fixed infinite maximal almost-disjoint family on the naturals. -/
abbrev MADPsiSpace := PsiSpace infiniteMADFamily

namespace MADPsiSpace

/-- The chosen Ψ-space is Hausdorff. -/
instance t2Space : T2Space MADPsiSpace :=
  PsiSpace.t2Space maximal_infiniteMADFamily.finite_inter

/-- The chosen Ψ-space is zero-dimensional. -/
instance zeroDimensionalSpace : ZeroDimensionalSpace MADPsiSpace :=
  PsiSpace.zeroDimensionalSpace maximal_infiniteMADFamily.finite_inter

/-- The natural points form a countable dense subset of the chosen Ψ-space. -/
instance separableSpace : SeparableSpace MADPsiSpace :=
  PsiSpace.separableSpace maximal_infiniteMADFamily.infinite_members

/-- The chosen Ψ-space is pseudocompact. -/
instance pseudocompactSpace : PseudocompactSpace MADPsiSpace :=
  PsiSpace.pseudocompactSpace maximal_infiniteMADFamily

/-- The chosen Ψ-space is not countably compact. -/
theorem not_countablyCompactSpace : ¬ CountablyCompactSpace MADPsiSpace :=
  PsiSpace.not_countablyCompactSpace infinite_infiniteMADFamily

/-- The chosen Ψ-space is not normal. -/
theorem not_normalSpace : ¬ NormalSpace MADPsiSpace :=
  PsiSpace.not_normalSpace infinite_infiniteMADFamily maximal_infiniteMADFamily

/-- The chosen Ψ-space is not realcompact. -/
theorem not_realcompactSpace : ¬ RealcompactSpace MADPsiSpace :=
  PsiSpace.not_realcompactSpace infinite_infiniteMADFamily maximal_infiniteMADFamily

/-- Each binary sequence indexes a point of the chosen maximal-family space. -/
def binaryPoint (x : ℕ → Bool) : MADPsiSpace :=
  PsiSpace.point ⟨(Ellentuck.branch x).val,
    binaryBranchFamily_subset_infiniteMADFamily (mem_range_self x)⟩

/-- The binary-sequence points are distinct. -/
theorem injective_binaryPoint : Function.Injective binaryPoint := by
  intro x y h
  exact injective_binaryBranch
    (congrArg (fun A : infiniteMADFamily => A.val) (PsiSpace.point.inj h))

/-- The chosen Ψ-space has cardinality continuum. -/
theorem cardinality_continuum : Cardinal.mk MADPsiSpace = Cardinal.continuum := by
  have hl := Cardinal.mk_le_of_injective injective_binaryPoint
  have hbin : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := by
    simp [Cardinal.two_power_aleph0]
  rw [hbin] at hl
  let code : MADPsiSpace → ℕ ⊕ Set ℕ := fun x => match x with
    | PsiSpace.nat n => Sum.inl n
    | PsiSpace.point A => Sum.inr A.val
  have hcode : Function.Injective code := by
    intro x y h
    cases x <;> cases y <;> simp_all only [code, Sum.inl.injEq, Sum.inr.injEq,
      Sum.inl_ne_inr, Sum.inr_ne_inl, PsiSpace.point.injEq]
    exact Subtype.ext h
  have hu := Cardinal.mk_le_of_injective hcode
  have hsum : Cardinal.mk (ℕ ⊕ Set ℕ) = Cardinal.continuum := by
    simp [Cardinal.mk_sum, Cardinal.mk_set,
      Cardinal.two_power_aleph0, Cardinal.aleph0_add_continuum]
  exact le_antisymm (hu.trans_eq hsum) hl

/-- The closed discrete added-point set has at least continuum many points. -/
theorem continuum_le_mk_addedPoints :
    Cardinal.continuum ≤ Cardinal.mk (PsiSpace.addedPoints (𝒜 := infiniteMADFamily)) := by
  let e : (ℕ → Bool) → PsiSpace.addedPoints (𝒜 := infiniteMADFamily) := fun x =>
    ⟨binaryPoint x, ⟨⟨(Ellentuck.branch x).val,
      binaryBranchFamily_subset_infiniteMADFamily (mem_range_self x)⟩, rfl⟩⟩
  have he : Function.Injective e := by
    intro x y h
    exact injective_binaryPoint (congrArg Subtype.val h)
  simpa [Cardinal.two_power_aleph0] using Cardinal.mk_le_of_injective he

/-- The chosen Ψ-space is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬ CountablyParacompactSpace MADPsiSpace :=
  PsiSpace.isClosed_addedPoints.not_countablyParacompactSpace_of_continuum_le_mk
    continuum_le_mk_addedPoints

end MADPsiSpace

end TopologyByExample

end
end _Consolidated_002
