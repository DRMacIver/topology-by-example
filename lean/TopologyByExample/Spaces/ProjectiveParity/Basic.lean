/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ProjectiveParity.Square
public import TopologyByExample.Theorems.ProjectiveTree.Realization
public import TopologyByExample.Theorems.FunctionallyCountable

/-!
# Basic properties of the three-fold sum

Each summand is a hereditarily Lindelöf weak P-space.
Since its colour space is a singleton every continuous real
function on it has countable range.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveParity

open SuslinLine

open ProjectiveFree ProjectiveTree OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

namespace Family

variable (P : Family)

open Cardinal hiding univ

/-- The inclusion of one projection as a clopen summand. -/
def incl (i : Fin 3) (x : P.X i) : P.SumSpace := ⟨i,x⟩

/-- Each inclusion is an open embedding. -/
theorem open_incl (i : Fin 3) : IsOpenEmbedding (P.incl i) :=
  IsOpenEmbedding.sigmaMk (σ := fun k ↦ ↥(P.X k)) (i := i)

/-- The three-fold sum still has size aleph one. -/
theorem cardinality : #P.SumSpace = ℵ₁ := by
  let f (p : Fin 3 × Node) := P.incl p.1 (P.pt p.1 p.2)
  have hf : Surjective f := by
    rintro ⟨i,x⟩
    obtain ⟨u,rfl⟩ := P.pt_onto i x
    exact ⟨(i,u),rfl⟩
  have hc : #(Fin 3 × Node) ≤ ℵ₁ := by
    rw [mk_prod,lift_id,lift_id,mk_names]
    exact (mul_le_mul' ((lt_aleph0_of_finite _).le.trans aleph0_lt_aleph_one.le)
      le_rfl).trans_eq (mul_eq_self aleph0_lt_aleph_one.le)
  exact le_antisymm ((mk_le_of_surjective hf).trans hc)
    ((P.part 0).cardinality.symm.le.trans (mk_le_of_injective (P.open_incl 0).injective))

/-- Every countable subset of the sum is closed. -/
theorem countable_closed : CountableSetsClosed P.SumSpace :=
  ⟨fun _ hs ↦ isClosed_sigma_iff.mpr fun i ↦ (P.part i).countable_closed.out _
    (hs.preimage (P.open_incl i).injective)⟩

/-- Hereditary Lindelöfness passes from the three parts to the sum. -/
theorem hereditarily_lindelof : HereditarilyLindelofSpace P.SumSpace := by
  refine ⟨fun S _ ↦ ?_⟩
  have he : S = ⋃ i, P.incl i '' (P.incl i ⁻¹' S) := by
    refine subset_antisymm ?_ (iUnion_subset fun i ↦ image_preimage_subset _ _)
    rintro ⟨i,x⟩ hx
    exact mem_iUnion.mpr ⟨i,x,hx,rfl⟩
  rw [he]
  refine isLindelof_iUnion fun i ↦ ?_
  have := (P.part i).hereditarily_lindelof
  exact (HereditarilyLindelofSpace.isLindelof _).image (P.open_incl i).continuous

/-- Each continuous function to the reals has countable range. -/
theorem functionally_countable : FunctionallyCountable P.SumSpace := by
  intro g hg
  have hc (i) : (range (g ∘ P.incl i)).Countable := by
    obtain ⟨F,-,he⟩ := (P.part i).presentation.countable_images
      (hg.comp (P.open_incl i).continuous)
    rw [he]
    exact countable_iUnion fun n ↦ countable_range (F n)
  refine (countable_iUnion hc).mono ?_
  rintro _ ⟨⟨i,x⟩,rfl⟩
  exact mem_iUnion.mpr ⟨i,x,rfl⟩

/-- Complete regularity passes to arbitrary topological sums. -/
theorem completelyRegular_sigma {I : Type*} (A : I → Type*) [∀ i, TopologicalSpace (A i)]
    [∀ i, CompletelyRegularSpace (A i)] : CompletelyRegularSpace (Σ i, A i) := by
  classical
  constructor
  rintro ⟨i,x⟩ K hk hx
  obtain ⟨f,hf,h₀,h₁⟩ := CompletelyRegularSpace.completely_regular x _
    (isClosed_sigma_iff.mp hk i) hx
  let g (y : Σ i, A i) := if h : y.1 = i then f (h ▸ y.2) else 1
  have he (x : A i) : g ⟨i,x⟩ = f x := dite_eq_left rfl
  refine ⟨g,continuous_sigma_iff.mpr fun j ↦ ?_,(he x).trans h₀,?_⟩
  · by_cases h : j = i
    · subst j
      simp only [he]
      exact hf
    simp only [g,h,dite_eq_right,not_false_eq_true]
    exact continuous_const
  rintro ⟨j,y⟩ hy
  by_cases h : j = i
  · subst j
    exact (he y).trans (h₁ hy)
  exact dite_eq_right h

/-- Complete regularity and Hausdorff separation pass to the sum. -/
theorem tychonoff : CompletelyRegularSpace P.SumSpace ∧ T2Space P.SumSpace :=
  ⟨completelyRegular_sigma (fun i ↦ ↥(P.X i)),inferInstance⟩

end Family

end TopologyByExample.ProjectiveParity
