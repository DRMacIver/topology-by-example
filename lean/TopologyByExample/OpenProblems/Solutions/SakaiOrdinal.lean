/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Spaces.OmegaOnePlusOne
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Piecewise

/-!
# Realcompactness of Sakai's ordinal example

Sakai, *A monotonically retractable realcompact space which is not Lindelöf* (2018),
Proposition 2.2 constructs a variable-height subspace of the product of a second-countable
space with the first uncountable ordinal. We take the real line as the first factor.

To prove realcompactness, view the example inside the product with the compact ordinal
interval. The points outside the example are excluded by real zero sets. Adjoining the
reciprocals of the defining functions embeds the example as a closed subspace of a
realcompact product.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologyByExample
namespace TopologyByExample.OpenProblems.Solutions.SakaiOrdinal

/-- An arbitrary intersection of cozero sets in a realcompact space is realcompact. -/
theorem realcompact_iInter_cozero {X ι : Type*} [TopologicalSpace X] [RealcompactSpace X]
    (f : ι → X → ℝ) (hf : ∀ i, Continuous (f i)) :
    RealcompactSpace {x : X | ∀ i, f i x ≠ 0} := by
  let S := {x : X | ∀ i, f i x ≠ 0}
  let g (x : S) (i : ι) := (f i x.val)⁻¹
  let e (x : S) : X × (ι → ℝ) := (x.val, g x)
  have hg : Continuous g := continuous_pi fun i => ((hf i).comp continuous_subtypeVal).inv₀
    (fun x => x.property i)
  have he : IsEmbedding e :=
    .of_comp (continuous_subtypeVal.prodMk hg) continuous_fst IsEmbedding.subtypeVal
  apply RealcompactSpace.of_closedEmbedding (f := e)
  refine ⟨he, ?_⟩
  have h : range e = ⋂ i, {p : X × (ι → ℝ) | f i p.1 * p.2 i = 1} := by
    ext p
    simp only [mem_range, mem_iInter, mem_ofPred_eq]
    constructor
    · rintro ⟨x, rfl⟩ i
      exact mul_inv_cancel₀ (x.property i)
    · intro hp
      have hn (i : ι) : f i p.1 ≠ 0 := fun h => by simpa [h] using hp i
      refine ⟨⟨p.1, hn⟩, Prod.ext rfl (funext fun i => ?_)⟩
      exact inv_eq_of_mul_eq_one_right (hp i)
  rw [h]
  exact isClosed_iInter fun i => isClosed_eq (((hf i).comp continuous_fst).mul
    ((continuous_apply i).comp continuous_snd)) continuous_const


/-- Sakai's variable-height subspace, with heights on the real line. -/
abbrev X (φ : ℝ → OmegaOne) := {p : ℝ × OmegaOne // p.2 ≤ φ p.1}

private abbrev M := ℝ × OnePoint OmegaOne

private def incl {φ : ℝ → OmegaOne} (x : X φ) : M :=
  (x.val.1, (x.val.2 : OnePoint OmegaOne))

private noncomputable def below (α : OmegaOne) : Set (OnePoint OmegaOne) :=
  (↑) '' Iic α

private theorem below_clopen (α : OmegaOne) : IsClopen (below α) :=
  ⟨((OmegaOne.isCompact_Iic α).image OnePoint.continuous_coe).isClosed,
    OnePoint.isOpenEmbedding_coe.isOpenMap _ (OmegaOne.isOpen_Iic α)⟩

private noncomputable def test (φ : ℝ → OmegaOne) (a : ℝ) (p : M) : ℝ := by
  classical
  exact if p.2 ∈ below (φ a) then 1 else p.1 - a

private theorem test_continuous (φ : ℝ → OmegaOne) (a : ℝ) : Continuous (test φ a) := by
  classical
  apply Continuous.if _ continuous_const (continuous_fst.sub continuous_const)
  have h : IsClopen {p : M | p.2 ∈ below (φ a)} := (below_clopen _).preimage continuous_snd
  simp [isClopen_iff_frontier_eq_empty.mp h]

/-- Sakai's domain is realcompact for any height function. -/
theorem realcompact (φ : ℝ → OmegaOne) : RealcompactSpace (X φ) := by
  classical
  have he : IsEmbedding (incl (φ := φ)) :=
    (IsEmbedding.id.prodMap OnePoint.isOpenEmbedding_coe.isEmbedding).comp IsEmbedding.subtypeVal
  have hr : range (incl (φ := φ)) = {p : M | ∀ i, test φ i p ≠ 0} := by
    ext p
    constructor
    · rintro ⟨x, rfl⟩ a
      by_cases ha : x.val.1 = a
      · have hm : (incl x).2 ∈ below (φ a) := ⟨x.val.2, ha ▸ x.property, rfl⟩
        simp [test, hm]
      · rw [test]
        split_ifs
        · exact one_ne_zero
        · exact sub_ne_zero.mpr ha
    · intro hp
      have hm : p.2 ∈ below (φ p.1) := by
        by_contra hn
        exact hp p.1 (by simp [test, hn])
      obtain ⟨α, hα, heq⟩ := hm
      exact ⟨⟨(p.1, α), hα⟩, Prod.ext rfl heq⟩
  have : RealcompactSpace (range (incl (φ := φ))) := by
    rw [hr]
    exact realcompact_iInter_cozero (test φ) (test_continuous φ)
  exact (Homeomorph.realcompactSpace_iff he.toHomeomorph).2 this

/-- A surjective height function forces the ordinal projection to be onto. -/
theorem not_lindelof (φ : ℝ → OmegaOne) (hφ : Surjective φ) : ¬ LindelofSpace (X φ) := by
  intro h
  let p (x : X φ) := x.val.2
  apply OmegaOne.not_lindelofSpace
  apply LindelofSpace.of_continuous_surjective (f := p) (continuous_snd.comp continuous_subtypeVal)
  intro α
  obtain ⟨a, rfl⟩ := hφ α
  exact ⟨⟨(a, φ a), le_rfl⟩, rfl⟩

/-- No CH assumption is needed to choose the height function. -/
theorem exists_height : ∃ φ : ℝ → OmegaOne, Surjective φ := by
  have h : Cardinal.mk OmegaOne ≤ Cardinal.mk ℝ := by
    change Cardinal.mk (Ordinal.omega 1 : Ordinal.{0}).ToType ≤ _
    rw [Cardinal.mk_toType, Ordinal.card_omega, Cardinal.mk_real]
    exact Cardinal.aleph_one_le_continuum
  obtain ⟨e⟩ := Cardinal.le_def _ _ |>.mp h
  exact ⟨invFun e, invFun_surjective e.injective⟩

end TopologyByExample.OpenProblems.Solutions.SakaiOrdinal
