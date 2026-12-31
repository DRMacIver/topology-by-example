/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.HSpacePrimitive
public import TopologyByExample.Theorems.HSpaceReduce
public import TopologyByExample.Theorems.HSpaceSubdivision
public import TopologyByExample.Theorems.DimensionSheets
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.DimensionSheets

/-!
# Finite homology of H-spaces from bounded refinements

The uniform bound on multiplicities of refinements over images of
compact second countable spaces controls the cap length on each
homology class. Consequently the total homology is finite dimensional.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf.Split

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

universe u


open Set Filter TopologicalSpace Convexity CoverSheetColour

variable {X : Type u} [TopologicalSpace X] {b : ℕ}

/-- A uniform multiplicity bound for refinements over sets covering
the images of any finite family of simplices in a single degree. -/
def BoundedSupports (X : Type u) [TopologicalSpace X] (b : ℕ) : Prop :=
  ∀ (n : ℕ) (T : Finset (Lefschetz.Simplex X n)), ∃ K : Set X,
    BoundedRefinements K b ∧ ∀ t ∈ T, range t ⊆ K

/-- It suffices to control refinements on continuous images of compact
second countable spaces. -/
theorem BoundedSupports.of_images
    (h : ∀ (M : Type u) [TopologicalSpace M] [CompactSpace M] [SecondCountableTopology M]
      (f : M → X), Continuous f → BoundedRefinements (range f) b) : BoundedSupports X b := by
  intro n T
  let M := Σ _ : T, StdSimplex ℝ (Fin (n + 1))
  have : SecondCountableTopology (StdSimplex ℝ (Fin (n + 1))) :=
    (StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin (n + 1))).secondCountableTopology
  let f (t : M) := t.1.val t.2
  have hf : Continuous f := continuous_sigma fun t ↦ t.val.continuous
  refine ⟨range f, h M f hf, ?_⟩
  rintro t ht _ ⟨x, rfl⟩
  exact ⟨⟨⟨t, ht⟩, x⟩, rfl⟩

/-- In finite dimension compactness of simplex closures suffices. -/
theorem BoundedSupports.of_closures (hd : CoveringDimLe X b)
    (h : ∀ n, ∀ t : Lefschetz.Simplex X n, IsCompact (closure (range t))) :
    BoundedSupports X b := by
  intro n T
  let K := ⋃ t ∈ T, closure (range t)
  have hk : IsCompact K := T.isCompact_biUnion fun t _ ↦ h n t
  have hc : IsClosed K := isClosed_biUnion_finset fun _ _ ↦ isClosed_closure
  exact ⟨K, boundedRefinements_of_closed hd hk hc, fun t ht y hy ↦
    mem_iUnion₂.mpr ⟨t, ht, subset_closure hy⟩⟩

variable [Coefficients] (s : Split X)

section CapLength

variable [HSpace X] [PathConnectedSpace X]
variable (hs : LocalHomotopy.SemiContractible X) (hb : BoundedSupports X b)

include hs hb

private theorem homogeneous {n : ℕ} (x : SingularHomology 𝕜 X n) :
    incl X n (s.i n x) ∈ s.capLevel (b + 1) := by
  obtain ⟨K, href, hK⟩ := hb n (s.i n x).support
  choose W hw hc using fun p ↦ hs p
  obtain ⟨m, A, r, ho, hr, hcov, hm⟩ :=
    href (fun p ↦ interior (W p)) (fun _ ↦ isOpen_interior)
      (fun p ↦ mem_interior_iff_mem_nhds.mpr (hw p))
  have hnull (i) : (baseMap (A i)).Nullhomotopic :=
    (hc (r i)).comp_left (⟨fun y : A i ↦ ⟨y.val, interior_subset (hr i y.property)⟩,
      continuous_subtypeVal.subtype_mk _⟩ : C(A i, W (r i)))
  obtain ⟨y, hy, hd, he⟩ := s.small_representative ho x fun t ht z ↦
    hcov (t z) (hK t ht ⟨z, rfl⟩)
  rw [← he]
  exact s.capLevel_of_layer hnull hm Nat.zero_lt_one (by omega) hd hy

/-- Uniform multiplicity bounds on small covers suffice for finite total
homology, as measured by the range of the homology projection. -/
theorem finite_of_refinements : Module.Finite 𝕜 (LinearMap.range s.P) := by
  have h (x) : s.P x ∈ s.capLevel (b + 1) := by
    induction x using lin with
    | zero => rw [map_zero]; exact Submodule.zero_mem _
    | add _ _ h k => rw [map_add]; exact Submodule.add_mem _ h k
    | smul r _ h => rw [map_smul]; exact Submodule.smul_mem _ r h
    | basis i =>
      obtain ⟨n, t⟩ := i
      rw [← incl_e, s.P_incl]
      exact s.homogeneous hs hb _
  exact s.finite_of_capLevel ⟨b + 1, fun x hx ↦ by rw [← hx]; exact h x⟩

end CapLength

private def rep (n : ℕ) : SingularHomology 𝕜 X n →ₗ[𝕜] LinearMap.range s.P :=
  ((incl X n).comp (s.i n)).codRestrict _ fun x ↦
    ⟨incl X n (s.i n x), by rw [s.P_incl, s.pi]; rfl⟩

private theorem rep_injective (n : ℕ) : Function.Injective (s.rep n) := by
  have he : Function.LeftInverse (fun y : LinearMap.range s.P ↦ s.p n (proj X n y.val))
      (s.rep n) := by
    intro x
    change s.p n (proj X n (incl X n (s.i n x))) = x
    rw [proj_incl, s.pi]
  exact he.injective

/-- A finite-dimensional space of representatives gives finite Betti
numbers and vanishing in large degrees. -/
theorem hasEuler_of_range [Module.Finite 𝕜 (LinearMap.range s.P)] :
    ∃ z, HasEulerOver 𝕜 X z := by
  obtain ⟨T, ht⟩ := finite_support_of_submodule (LinearMap.range s.P)
  let N := T.sup (sing X).g
  have hv (n : ℕ) (hn : N < n) : Subsingleton (SingularHomology 𝕜 X n) := by
    have he (x : SingularHomology 𝕜 X n) : s.rep n x = 0 := by
      apply Subtype.ext
      ext i
      change (s.rep n x).val i = 0
      by_contra hi
      have hg : (sing X).g i = n :=
        (Finsupp.mem_supported 𝕜 _).mp (incl_mem X n (s.i n x)) (Finsupp.mem_support_iff.mpr hi)
      have hm : i ∈ T := by
        by_contra hm
        exact hi (ht _ (s.rep n x).property i hm)
      exact hn.not_ge (hg.ge.trans (Finset.le_sup hm))
    exact ⟨fun x y ↦ s.rep_injective n ((he x).trans (he y).symm)⟩
  refine ⟨partialEuler 𝕜 X N, fun n ↦ Module.Finite.of_injective (s.rep n) (s.rep_injective n),
    (eventually_gt_atTop N).mono hv, ?_⟩
  apply (eventually_ge_atTop N).mono
  intro n hn
  symm
  apply Finset.sum_subset (Finset.range_mono (Nat.succ_le_succ hn))
  intro j _ hj
  have := hv j (by rw [Finset.mem_range] at hj; omega)
  simp [Module.finrank_eq_zero_of_subsingleton]

end TopologyByExample.CWComplexes.Hopf.Split
