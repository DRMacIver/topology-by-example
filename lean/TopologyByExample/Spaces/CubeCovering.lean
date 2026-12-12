/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletedFortCube
import all TopologyByExample.Spaces.DeletedFortCube
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces

/-!
# Normality of the deleted Fort cube and compact covers of finite supports

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology TopologicalSpace OnePoint

namespace TopologyByExample.Spaces.DeletedFortCube

/-- Two coordinate axes are disjoint closed sets with no disjoint open neighbourhoods. -/
public theorem not_normalSpace : ¬ NormalSpace Space := by
  classical
  intro h
  have : Uncountable DiscreteReal := uncountable_discreteReal
  let A (i : Fin 3) : Set Space := {x | ∀ j, j ≠ i → x.val j = ∞}
  have hc (i : Fin 3) : IsClosed (A i) := by
    unfold A
    simp only [ofPred_forall]
    exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
      isClosed_eq ((continuous_apply j).comp continuous_subtypeVal) continuous_const
  have hd : Disjoint (A 0) (A 1) := by
    refine disjoint_left.mpr fun x h₀ h₁ ↦ ?_
    obtain ⟨j,hj⟩ := x.property
    by_cases h : j = 0
    · subst j
      exact hj (h₁ 0 (by decide))
    exact hj (h₀ j h)
  obtain ⟨U,V,hu,hv,ha,hb,hdj⟩ := normal_separation (hc 0) (hc 1) hd
  have hm (i : Fin 3) (a : DiscreteReal) : axis i a ∈ A i :=
    fun j hj ↦ by simp [axis,hj]
  choose E he hE using fun a ↦ axis_box hu (ha (hm 0 a))
  choose F hf hF using fun a ↦ axis_box hv (hb (hm 1 a))
  obtain ⟨g,hg⟩ := free_triple (fun a ↦ E a ∪ F a) fun a ↦ (he a).union (hf a)
  exact disjoint_left.mp hdj (hE (g 0) g rfl fun j hj h ↦ hg 0 j hj (Or.inl h))
    (hF (g 1) g rfl fun j hj h ↦ hg 1 j hj (Or.inr h))

end TopologyByExample.Spaces.DeletedFortCube

namespace TopologyByExample.OpenProblemFrontierSpaces

open OpenProblems.Solutions.SigmaProductCantorCube

/-- Bounding the size of the support exhausts the finite-support cube by compact sets. -/
public theorem sigmaCompact_sigmaProduct (ι : Type*) : SigmaCompactSpace (SigmaProduct ι) := by
  classical
  let K (n : ℕ) : Set (ι → Bool) :=
    {x | ∀ S : Set ι, S.Finite → S ⊆ {i | x i = true} → S.ncard ≤ n}
  have hk (n : ℕ) : IsClosed (K n) := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    change ¬ (∀ S : Set ι, S.Finite → S ⊆ {i | x i = true} → S.ncard ≤ n) at hx
    push Not at hx
    obtain ⟨S,hs,hsub,hc⟩ := hx
    refine ⟨⋂ i ∈ S, {y | y i = true},fun y hy h ↦ hc.not_ge
      (h S hs fun i hi ↦ mem_iInter₂.mp hy i hi),?_,mem_iInter₂.mpr fun i hi ↦ hsub hi⟩
    exact hs.isOpen_biInter fun i _ ↦
      (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply (A := fun _ : ι ↦ Bool) i)
  have hsub (n : ℕ) : K n ⊆ SigmaProduct ι := by
    intro x hx
    by_contra h
    obtain ⟨S,hs,hf,hc⟩ := Set.Infinite.exists_subset_ncard_eq
      (show {i | x i = true}.Infinite from h) (n+1)
    exact (Nat.not_succ_le_self n) (by simpa only [hc] using hx S hf hs)
  let L (n : ℕ) := (Subtype.val : SigmaProduct ι → ι → Bool) ⁻¹' K n
  have he : (⋃ n, L n) = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨{i | x.val i = true}.ncard,?_⟩
    exact fun _ _ hs ↦ ncard_le_ncard hs x.property
  apply isSigmaCompact_univ_iff.mp
  rw [← he]
  apply isSigmaCompact_iUnion
  intro n
  apply IsCompact.isSigmaCompact
  rw [IsInducing.subtypeVal.isCompact_iff, image_preimage_eq_inter_range,
    Subtype.range_val,inter_eq_left.mpr (hsub n)]
  exact (hk n).isCompact

/-- The finite-support cube on the powerset of the reals is σ-compact. -/
public theorem sigmaCompact_powerset : SigmaCompactSpace SigmaProductCantorCubePowersetReals :=
  sigmaCompact_sigmaProduct _

end TopologyByExample.OpenProblemFrontierSpaces
