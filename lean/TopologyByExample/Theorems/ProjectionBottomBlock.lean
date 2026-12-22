/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionBottomStar
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# A star with countable exceptions in each block of arms

The two real coordinates of an arm name its block and its position
inside that block. A neighbourhood of the hub contains a common lower
ray in every arm and contains all but countably many arms in each block.
One can therefore exclude one point per block simultaneously. This
prevents a topological basis of size continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter
open Cardinal hiding univ

namespace TopologyByExample.IndependentProjection.Block

/-- A real-indexed family of blocks of arms. -/
abbrev Index := ℝ × ℝ

/-- Each arm has real heights, with the common end at minus infinity. -/
inductive Space
  | hub
  | arm (i : Index) (t : ℝ)

open Space

/-- The ideal of sets of arms small in every block. -/
def Thin (E : Set Index) : Prop := ∀ b : ℝ, {j : ℝ | (b, j) ∈ E}.Countable

/-- Keep the lower ray up to height `m` on the exceptional arms. -/
def ball (m : ℝ) (E : Set Index) : Set Space := {z | match z with
  | hub => True
  | arm i t => i ∉ E ∨ t < m}

instance : TopologicalSpace Space where
  IsOpen U := (∀ i, IsOpen (arm i ⁻¹' U)) ∧
    (hub ∈ U → ∃ (m : ℝ) (E : Set Index), Thin E ∧ ball m E ⊆ U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ ↦ ⟨0, ∅, by intro b; simp, subset_univ _⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun i ↦ (hu.1 i).inter (hv.1 i), fun h ↦ ?_⟩
    obtain ⟨m, E, he, hs⟩ := hu.2 h.1
    obtain ⟨n, F, hf, ht⟩ := hv.2 h.2
    refine ⟨min m n, E ∪ F, fun b ↦ (he b).union (hf b), fun z hz ↦ ⟨hs ?_, ht ?_⟩⟩
    · cases z with
      | hub => trivial
      | arm i u =>
        change i ∉ E ∪ F ∨ u < min m n at hz
        exact hz.imp (fun h h' ↦ h (Or.inl h')) (fun h ↦ (lt_min_iff.mp h).1)
    · cases z with
      | hub => trivial
      | arm i u =>
        change i ∉ E ∪ F ∨ u < min m n at hz
        exact hz.imp (fun h h' ↦ h (Or.inr h')) (fun h ↦ (lt_min_iff.mp h).2)
  isOpen_sUnion S hS := by
    refine ⟨fun i ↦ ?_, fun ⟨U, hu, ha⟩ ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).1 i
    obtain ⟨m, E, he, hs⟩ := (hS U hu).2 ha
    exact ⟨m, E, he, hs.trans (subset_sUnion_of_mem hu)⟩

theorem open_ball (m : ℝ) {E : Set Index} (he : Thin E) : IsOpen (ball m E) := by
  refine ⟨fun i ↦ ?_, fun _ ↦ ⟨_, _, he, Subset.rfl⟩⟩
  by_cases h : i ∈ E
  · convert isOpen_Iio (a := m) using 1
    ext t
    simp [ball, h]
  convert isOpen_univ (X := ℝ) using 1
  ext t
  simp [ball, h]

theorem at_hub {U : Set Space} (hu : U ∈ 𝓝 hub) :
    ∃ m E, Thin E ∧ ball m E ⊆ U := by
  obtain ⟨V, hv, ho, h⟩ := mem_nhds_iff.mp hu
  obtain ⟨m, E, he, hs⟩ := ho.2 h
  exact ⟨m, E, he, hs.trans hv⟩

theorem arm_cont (i : Index) : Continuous (arm i) :=
  continuous_def.mpr fun _ h ↦ h.1 i

theorem arm_open (i : Index) : IsOpenMap (arm i) := by
  intro U hu
  refine ⟨fun j ↦ ?_, by simp⟩
  by_cases h : i = j
  · subst j
    rwa [show arm i ⁻¹' (arm i '' U) = U from
      Function.Injective.preimage_image (fun _ _ h ↦ (arm.inj h).2) _]
  convert isOpen_empty (X := ℝ) using 1
  ext t
  simp [h]

theorem arm_embed (i : Index) : IsOpenEmbedding (arm i) :=
  .of_continuous_injective_isOpenMap (arm_cont i) (fun _ _ h ↦ (arm.inj h).2) (arm_open i)

/-- Give the set of arm names the discrete topology. -/
abbrev D := WithDiscreteTopology Index

/-- Forget the discrete topology on arm names. -/
def names : D ≃ Index := WithTopology.equiv _ ⊥

/-- The product of the discrete index set and a line is the punctured star. -/
def punct (z : D × ℝ) : Space := arm (names z.1) z.2

theorem punct_embedding : IsOpenEmbedding punct := by
  refine .of_continuous_injective_isOpenMap ?_ ?_ ?_
  · refine continuous_def.mpr fun U hu ↦ isOpen_prod_iff.mpr fun i t ht ↦
      ⟨{i}, _, isOpen_discrete _, hu.1 (names i), rfl, ht, ?_⟩
    rintro ⟨j, u⟩ ⟨hj, hu⟩
    change j = i at hj
    subst j
    exact hu
  · intro x y h
    exact Prod.ext (names.injective (arm.inj h).1) (arm.inj h).2
  intro U hu
  have eq : punct '' U = ⋃ i : D, arm (names i) '' (Prod.mk i ⁻¹' U) := by
    ext z
    simp [punct, Prod.exists]
  rw [eq]
  exact isOpen_iUnion fun i ↦ arm_open _ _ (hu.preimage (continuous_const.prodMk continuous_id))

theorem arms_dense : DenseRange punct := by
  intro z
  cases z with
  | arm i t => exact subset_closure ⟨(names.symm i, t), by simp [punct]⟩
  | hub =>
    refine mem_closure_iff.mpr fun U hu hh ↦ ?_
    obtain ⟨m, E, _, hs⟩ := hu.2 hh
    exact ⟨_, hs (show punct (names.symm 0, m - 1) ∈ ball m E from
      Or.inr (by linarith)), mem_range_self _⟩

theorem baire : BaireSpace Space :=
  baireSpace_of_isInducing_of_denseRange punct_embedding.isEmbedding.isInducing arms_dense

open PolishSpaces in
theorem dim : CountableDimensionalSpace Space := by
  have : EmbeddableInRealLine ℝ := ⟨id, IsEmbedding.id⟩
  have : CountableDimensionalSpace ℝ := embeddableInRealLine_countableDimensional
  have : CountableDimensionalSpace D := zeroDimensional_countableDimensional
  refine (countableDimensional_iff_of_extra_point punct_embedding.isEmbedding hub ?_).mpr
    prod_countableDimensional
  rintro (_ | ⟨i, t⟩)
  · exact Or.inl rfl
  exact Or.inr ⟨(names.symm i, t), by simp [punct]⟩

theorem size : #Space ≤ 𝔠 := by
  let f : Option (Index × ℝ) → Space
    | none => hub
    | some (i, t) => arm i t
  have h : Function.Surjective f := by
    rintro (_ | ⟨i, t⟩)
    · exact ⟨none, rfl⟩
    exact ⟨some (i, t), rfl⟩
  apply (mk_le_of_surjective h).trans
  simp [Index, mk_option, mk_prod, mk_real, Cardinal.mul_eq_self aleph0_le_continuum,
    add_one_eq aleph0_le_continuum]

/-- Choosing a different block for each proposed basic open set defeats
any family of at most continuum many basic neighbourhoods. -/
theorem not_weight : ¬ WeightAtMostContinuum Space := by
  intro h
  obtain ⟨B, hb, hc⟩ := h.out
  let F := {U : Set Space | U ∈ B ∧ hub ∈ U}
  have hF : #F ≤ #ℝ := (mk_le_mk_of_subset (show F ⊆ B from fun _ hu ↦ hu.1)).trans
    (hc.trans_eq mk_real.symm)
  obtain ⟨e⟩ := hF
  have aux (U : F) : ∃ j, arm (e U, j) 0 ∈ U.val := by
    obtain ⟨m, E, he, hs⟩ := (hb.isOpen U.prop.1).2 U.prop.2
    by_contra hn
    apply not_countable_real
    apply (he (e U)).mono
    intro j _
    change (e U, j) ∈ E
    exact by_contra fun hj ↦ hn ⟨j, hs (Or.inl hj)⟩
  choose j hj using aux
  let E := range (fun U ↦ (e U, j U))
  have he : Thin E := by
    intro b
    apply Set.Subsingleton.countable
    rintro x ⟨U, hu⟩ y ⟨V, hv⟩
    have h : U = V := e.injective ((congrArg Prod.fst hu).trans (congrArg Prod.fst hv).symm)
    subst V
    exact congrArg Prod.snd (hu.symm.trans hv)
  obtain ⟨V, hv, ha, hs⟩ := hb.isOpen_iff.mp (open_ball 0 he) hub trivial
  let U : F := ⟨V, hv, ha⟩
  exact Or.elim (show (e U, j U) ∉ E ∨ (0 : ℝ) < 0 from hs (hj U))
    (fun h ↦ h (mem_range_self U)) (lt_irrefl _)

end TopologyByExample.IndependentProjection.Block
