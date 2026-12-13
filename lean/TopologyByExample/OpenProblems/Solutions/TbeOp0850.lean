/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.ProductRealBaire

/-!
# An infinite discrete space has no pseudocompact Tychonoff t-equivalent

The discrete natural numbers refute TBE-OP-0850. This is also a counterexample to the
first clause of A. V. Arhangel'skii, *Cₚ-Theory*, in *Recent Progress in General Topology*
(1992), §3, Problem 18, p. 15. The Tychonoff convention in §1.2, p. 5, and the hypotheses
of that clause allow discrete spaces. This argument addresses neither the second clause
about kω-spaces nor the compact-space question restricted to nondiscrete domains.

For X Tychonoff, only finitely many evaluations are bounded above on a given nonempty
open subset of Cₚ(X).
Applied to a compact neighbourhood, this forces X to be finite. Applied to a member of
a countable closed cover with nonempty interior, it shows that when Cₚ(X) is Baire,
every functionally bounded subset of X is finite. This generalizes the category argument
in `DiscreteCpStability` to arbitrary Tychonoff spaces and arbitrary real powers.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0850

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem continuous_eval (x : X) : Continuous (fun f : CpSpace X ↦ f.val x) :=
  (continuous_apply (A := fun _ : X ↦ ℝ) x).comp
    (show Continuous (fun f : CpSpace X ↦ f.val) from continuous_subtypeVal)

/-- Only finitely many evaluations can be bounded above on a set with interior. -/
theorem finite_of_bddAbove_eval [T35Space X] {U : Set (CpSpace X)}
    (hU : (interior U).Nonempty) {A : Set X}
    (hA : ∀ x ∈ A, BddAbove ((fun f : CpSpace X ↦ f.val x) '' U)) : A.Finite := by
  obtain ⟨f, hf⟩ := hU
  obtain ⟨V, hV, h⟩ := isOpen_induced_iff.mp (isOpen_interior (s := U))
  rw [← h] at hf
  obtain ⟨s, t, ht, hsub⟩ := isOpen_pi_iff.mp hV f.val hf
  refine s.finite_toSet.subset fun x hx ↦ ?_
  by_contra hxs
  obtain ⟨u, hu, hux, hus⟩ :=
    CompletelyRegularSpace.completely_regular x _ s.finite_toSet.isClosed hxs
  obtain ⟨b, hb⟩ := hA x hx
  let g : CpSpace X :=
    ⟨fun y ↦ (f.val y - (b + 1)) * (u y : ℝ) + (b + 1),
      ((f.property.sub continuous_const).mul hu.subtypeVal).add continuous_const⟩
  have hg : g ∈ interior U := by
    rw [← h]
    refine hsub (mem_pi.mpr fun y hy ↦ ?_)
    simpa [g, hus hy] using (ht y hy).2
  have hle : g.val x ≤ b := hb (mem_image_of_mem _ (interior_subset hg))
  exact (not_le_of_gt (show (0 : ℝ) < 1 from zero_lt_one)) (by simpa [g, hux] using hle)

/-- A Baire pointwise function space forces every functionally bounded set to be finite. -/
theorem finite_of_bddAbove_image [T35Space X] [BaireSpace (CpSpace X)]
    {A : Set X} (hA : ∀ f : CpSpace X, BddAbove (f.val '' A)) : A.Finite := by
  let F (n : ℕ) := {f : CpSpace X | ∀ x ∈ A, f.val x ≤ n}
  have hc (n : ℕ) : IsClosed (F n) := by
    rw [show F n = ⋂ x ∈ A, {f : CpSpace X | f.val x ≤ n} by ext; simp [F]]
    exact isClosed_biInter fun x _ ↦ isClosed_le (continuous_eval x) continuous_const
  have hcover : ⋃ n, F n = univ := by
    refine eq_univ_of_forall fun f ↦ ?_
    obtain ⟨b, hb⟩ := hA f
    obtain ⟨n, hn⟩ := exists_nat_ge b
    exact mem_iUnion.mpr ⟨n, fun x hx ↦ (hb (mem_image_of_mem _ hx)).trans hn⟩
  have : Nonempty (CpSpace X) := ⟨⟨fun _ ↦ 0, continuous_const⟩⟩
  obtain ⟨n, hn⟩ := nonempty_interior_of_iUnion_of_closed hc hcover
  refine finite_of_bddAbove_eval hn fun x hx ↦ ⟨(n : ℝ), ?_⟩
  rintro _ ⟨f, hf, rfl⟩
  exact hf x hx

private def discreteCp (X : Type*) [TopologicalSpace X] [DiscreteTopology X] :
    CpSpace X ≃ₜ (X → ℝ) :=
  (Homeomorph.setCongr (show {f : X → ℝ | Continuous f} = univ from
    eq_univ_of_forall fun _ ↦ continuous_of_discreteTopology)).trans (Homeomorph.Set.univ _)

/-- The pointwise function space of a discrete space of any cardinality is Baire. -/
theorem baireSpace_cp_of_discrete [DiscreteTopology X] : BaireSpace (CpSpace X) := by
  have : BaireSpace (X → ℝ) := ProductRealBaire.baireSpace
  exact (discreteCp X).isOpenEmbedding.baireSpace

private theorem baireSpace_cp_of_tEquiv_discrete [DiscreteTopology X]
    (h : AreTEquivalent X Y) : BaireSpace (CpSpace Y) := by
  obtain ⟨e⟩ := h
  have : BaireSpace (CpSpace X) := baireSpace_cp_of_discrete
  exact e.symm.isOpenEmbedding.baireSpace

/-- A Tychonoff k-space has a Baire pointwise function space exactly when it is discrete. -/
theorem baireSpace_cp_iff_discrete [T35Space X] (hk : IsKSpace X) :
    BaireSpace (CpSpace X) ↔ DiscreteTopology X := by
  refine ⟨fun h ↦ discreteTopology_iff_forall_isClosed.mpr fun S ↦ hk S fun K hK ↦ ?_,
    fun _ ↦ baireSpace_cp_of_discrete⟩
  have hfin : K.Finite := finite_of_bddAbove_image fun f ↦ (hK.image f.property).bddAbove
  have := hfin.to_subtype
  exact isClosed_discrete _

/-- In any Tychonoff space t-equivalent to a discrete space every compact subset is finite. -/
theorem finite_of_isCompact_of_tEquiv_discrete [DiscreteTopology X] [T35Space Y]
    (h : AreTEquivalent X Y) {K : Set Y} (hK : IsCompact K) : K.Finite := by
  have : BaireSpace (CpSpace Y) := baireSpace_cp_of_tEquiv_discrete h
  exact finite_of_bddAbove_image fun f ↦ (hK.image f.property).bddAbove

/-- No infinite Tychonoff space is t-equivalent to a finite Tychonoff space. -/
theorem infinite_of_tEquiv [T35Space X] [Infinite X] [T35Space Y]
    (h : AreTEquivalent X Y) : Infinite Y := by
  obtain ⟨e⟩ := h
  refine not_finite_iff_infinite.mp fun hY ↦ ?_
  have : WeaklyLocallyCompactSpace (CpSpace X) :=
    (e.trans (discreteCp Y)).isClosedEmbedding.weaklyLocallyCompactSpace
  obtain ⟨K, hK, h₀⟩ := exists_compact_mem_nhds (X := CpSpace X)
    ⟨fun _ ↦ 0, continuous_const⟩
  exact (infinite_univ (α := X)) (finite_of_bddAbove_eval ⟨_, mem_interior_iff_mem_nhds.mpr h₀⟩
    fun x _ ↦ (hK.image (continuous_eval x)).bddAbove)

/-- An infinite discrete space cannot be t-equivalent to a pseudocompact Tychonoff space. -/
theorem not_tEquiv_pseudocompact [DiscreteTopology X] [Infinite X]
    [T35Space Y] [PseudocompactSpace Y] : ¬ AreTEquivalent X Y := by
  intro h
  have := infinite_of_tEquiv h
  have : BaireSpace (CpSpace Y) := baireSpace_cp_of_tEquiv_discrete h
  refine (infinite_univ (α := Y)) (finite_of_bddAbove_image fun f ↦ ?_)
  rw [image_univ]
  exact PseudocompactSpace.bddAbove_range ⟨f.val, f.property⟩

/-- The discrete natural numbers refute the unrestricted assertion of TBE-OP-0850. -/
theorem op0850 : ¬ TkachukCpVol4.MetrizableSigmaCompactTEquivToCompact := by
  intro h
  obtain ⟨Y, t, hY, hc, _, e⟩ := h ℕ inferInstance inferInstance inferInstance
  exact not_tEquiv_pseudocompact e

end TopologyByExample.OpenProblems.Solutions.TbeOp0850
