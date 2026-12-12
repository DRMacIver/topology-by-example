/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0081.Evaluation

/-!
# Countably supported covers and rational coordinates

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter
open TopologyByExample.OpenProblems.Solutions.TbeOp1242

namespace TopologyByExample.OpenProblems.TierS.Op0081

variable {X I : Type} [TopologicalSpace X]

/-- At most one rational coordinate is permitted in each tuple. -/
def Sparse (u : I → ℝ) : Prop :=
  ∀ i j : I, ∀ a b : ℚ, u i = a → u j = b → i = j

private theorem clopen_preimage (f : X → ℝ) (hf : Continuous f)
    (avoid : (∀ x : X, ∀ a : ℚ, f x ≠ a) ∨ ∀ x y : X, f x = f y)
    (x : X) (U : Set ℝ) (ho : IsOpen U) (hx : f x ∈ U) :
    ∃ V : Set X, IsClopen V ∧ x ∈ V ∧ V ⊆ f ⁻¹' U := by
  rcases avoid with h | h
  · obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.1 ho _ hx
    obtain ⟨a, ha, ha'⟩ := exists_rat_btwn (show f x - ε < f x by linarith)
    obtain ⟨b, hb, hb'⟩ := exists_rat_btwn (show f x < f x + ε by linarith)
    refine ⟨f ⁻¹' Ioo (a : ℝ) (b : ℝ), ⟨?_, isOpen_Ioo.preimage hf⟩, ⟨ha', hb⟩, ?_⟩
    · have eq : f ⁻¹' Ioo (a : ℝ) (b : ℝ) = f ⁻¹' Icc (a : ℝ) (b : ℝ) :=
        Subset.antisymm (preimage_mono Ioo_subset_Icc_self) fun y hy ↦
          ⟨lt_of_le_of_ne hy.1 (h y a).symm, lt_of_le_of_ne hy.2 (h y b)⟩
      rw [eq]
      exact isClosed_Icc.preimage hf
    · intro y hy
      apply hsub
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      constructor <;> linarith [ha.trans hy.1, hy.2.trans hb']
  · exact ⟨univ, isClopen_univ, trivial, fun y _ ↦ (show f y ∈ U from (h x y) ▸ hx)⟩

private theorem zeroDimensional_of_axes {e : X → I → ℝ} (he : IsInducing e)
    (h : ∀ i, (∀ x : X, ∀ a : ℚ, e x i ≠ a) ∨ ∀ x y : X, e x i = e y i) :
    ZeroDimensionalSpace X := by
  rw [← smallInductiveDimLe_zero_iff]
  intro x U hU hx
  obtain ⟨W, hW, rfl⟩ := he.isOpen_iff.1 hU
  obtain ⟨F, V, ho, hs⟩ := isOpen_pi_iff.mp hW _ hx
  choose C hc hxc hsub using fun i : F ↦ clopen_preimage (fun z ↦ e z i.val)
    ((continuous_apply i.val).comp he.continuous) (h i.val) x _ (ho i i.prop).1 (ho i i.prop).2
  have hcl := isClopen_iInter_of_finite hc
  exact ⟨_, hcl.isOpen, mem_iInter.mpr hxc, fun y hy ↦ hs fun i hi ↦
    hsub ⟨i, hi⟩ (mem_iInter.mp hy _), hcl.frontier_eq⟩

/-- A subspace of a countable power of the reals avoiding simultaneous rational entries
has covering dimension at most one. -/
theorem coveringDimLe_of_sparse [Countable I] {e : X → I → ℝ}
    (he : IsEmbedding e) (h : ∀ x, Sparse (e x)) : CoveringDimLe 1 X := by
  have := he.t35Space
  have := he.isInducing.secondCountableTopology
  let Z : Set X := {x | ∀ i, ∀ a : ℚ, e x i ≠ a}
  have : ZeroDimensionalSpace Z := zeroDimensional_of_axes
    (he.isInducing.comp IsInducing.subtypeVal) fun i ↦ Or.inl fun x ↦ x.prop i
  have := completelyNormalSpace_of_isCosmicSpace (isCosmicSpace_of_secondCountable (X := X))
  refine coveringDimLe_one_of_closed_disjoint Z fun F _ hd ↦ ?_
  let P (i : I × ℚ) := {x : F | e x.val i.1 = (i.2 : ℝ)}
  refine zeroDimensionalSpace_of_iUnion_closed_countable P ?_ ?_ ?_
  · intro i
    exact isClosed_eq ((continuous_apply _).comp (he.continuous.comp continuous_subtypeVal))
      continuous_const
  · refine eq_univ_of_forall fun x ↦ ?_
    by_contra hm
    exact disjoint_left.mp hd x.prop (fun i a ha ↦ hm (mem_iUnion.mpr ⟨(i, a), ha⟩))
  · intro i
    refine zeroDimensional_of_axes
      (he.isInducing.comp (IsInducing.subtypeVal.comp IsInducing.subtypeVal)) fun j ↦ ?_
    by_cases hj : j = i.1
    · subst j
      exact Or.inr fun x y ↦ x.prop.trans y.prop.symm
    · exact Or.inl fun x a ha ↦ hj (h x.val.val j i.1 a i.2 ha x.property)

/-- Every point of the set lies in an open coordinate box using only indices in `J`. -/
def Supported (e : X → I → ℝ) (J : Set I) (U : Set X) : Prop :=
  ∀ x ∈ U, ∃ (F : Finset I) (V : I → Set ℝ), (↑F : Set I) ⊆ J ∧
    (∀ i ∈ F, IsOpen (V i) ∧ e x i ∈ V i) ∧ e ⁻¹' (↑F : Set I).pi V ⊆ U

/-- Hereditary Lindelöfness reduces each open set to countably many coordinates. -/
theorem countable_support [HereditarilyLindelofSpace X] {e : X → I → ℝ}
    (he : IsInducing e) {U : Set X} (hU : IsOpen U) :
    ∃ J : Set I, J.Countable ∧ Supported e J U := by
  obtain ⟨W, hW, hpre⟩ := he.isOpen_iff.mp hU
  choose F V ho hs using fun x : U ↦ isOpen_pi_iff.mp hW (e x.val)
    (show x.val ∈ e ⁻¹' W from hpre.symm ▸ x.prop)
  let A (x : U) := e ⁻¹' (↑(F x) : Set I).pi (V x)
  have hA (x : U) : IsOpen (A x) :=
    (isOpen_set_pi (F x).finite_toSet (fun i hi ↦ (ho x i hi).1)).preimage he.continuous
  obtain ⟨D, hc, hD⟩ := (HereditarilyLindelofSpace.isLindelof U).elim_countable_subcover
    A hA (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, fun i hi ↦ (ho _ i hi).2⟩)
  refine ⟨_, hc.biUnion fun x _ ↦ (F x).finite_toSet.countable, fun x hx ↦ ?_⟩
  obtain ⟨d, hd, hxd⟩ := mem_iUnion₂.mp (hD hx)
  exact ⟨F d, V d, fun _ hi ↦ mem_iUnion₂.mpr ⟨d, hd, hi⟩,
    fun i hi ↦ ⟨(ho d i hi).1, hxd i hi⟩, hpre ▸ preimage_mono (hs d)⟩

end TopologyByExample.OpenProblems.TierS.Op0081
