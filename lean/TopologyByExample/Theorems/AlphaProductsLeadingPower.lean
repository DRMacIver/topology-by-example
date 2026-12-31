/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsLeadingApex

/-!
# A countable Fréchet paratopological group whose powers have no dense sequential subspace

The group and its dense subspaces have α₄ and fail α₃. Each countable
power with at least two coordinates fails α₄ and sequentiality on every
dense subspace, via the retract of paired cells.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function

namespace TopologyByExample.Alpha.Crossed

variable (p : Pair)

/-- Through every point of every dense subspace the whole label space
occurs as a retract. -/
theorem group_retract {A : Set (MatrixGroup p)} (hd : Dense A) (x : A) :
    ∃ (s : Joined p → A) (q : A → Joined p), Continuous s ∧ Continuous q ∧
      s WedgeAt.glue = x ∧ LeftInverse q s := by
  have := t1_joined p
  have := countable_joined p
  obtain ⟨s, hs, hx, he⟩ := Leading.dense_section (isolated_label p) hd x
  exact ⟨s, _, hs, (Leading.label_continuous _).comp continuous_subtypeVal, hx, he⟩

/-- Every dense subspace has the same two α-values and is Fréchet. -/
theorem dense_group {A : Set (MatrixGroup p)} (hd : Dense A) :
    FrechetUrysohnSpace A ∧ Space .four A ∧ ¬Space .three A := by
  have := t1_joined p
  have := Leading.frechet (frechet_joined p) (enumeration p)
  have := Leading.lift (by simp) (four_joined p) (enumeration p)
  obtain ⟨x, hx⟩ := hd.nonempty
  obtain ⟨s, q, hs, hq, _, he⟩ := group_retract p hd ⟨x, hx⟩
  exact ⟨IsInducing.subtypeVal.frechetUrysohnSpace, of_embedding IsEmbedding.subtypeVal,
    fun _ ↦ not_three_joined p (of_embedding (he.isEmbedding hq hs))⟩

/-- The failures hold on all dense subspaces of all countable powers
with at least two coordinates. -/
theorem dense_power_failure {I : Type*} [Countable I] [Nontrivial I]
    {A : Set (I → MatrixGroup p)} (hd : Dense A) :
    ¬Space .four A ∧ ¬SequentialSpace A := by
  obtain ⟨x, hx⟩ := hd.nonempty
  obtain ⟨s, q, hs, hq, -, he⟩ := power_retract p hd ⟨x, hx⟩
  have h : IsQuotientMap q := IsQuotientMap.of_comp hs hq
    (by rw [he.comp_eq_id]; exact IsQuotientMap.id)
  exact ⟨fun _ ↦ paired_not_four p (of_embedding (he.isEmbedding hq hs)),
    fun _ ↦ paired_not_sequential p h.sequentialSpace⟩

private theorem transfer {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (h : ¬Space .four Y ∧ ¬SequentialSpace Y) :
    ¬Space .four X ∧ ¬SequentialSpace X :=
  ⟨fun h' ↦ h.1 ((space_iff e).mp h'), fun _ ↦ h.2 e.isQuotientMap.sequentialSpace⟩

/-- The square formulation, including dense sets which are not products. -/
theorem dense_square_failure {A : Set (MatrixGroup p × MatrixGroup p)} (hd : Dense A) :
    ¬Space .four A ∧ ¬SequentialSpace A := by
  let e : (MatrixGroup p × MatrixGroup p) ≃ₜ (Fin 2 → MatrixGroup p) :=
    Homeomorph.finTwoArrow.symm
  exact transfer (e.image A)
    (dense_power_failure p (e.surjective.denseRange.dense_image e.continuous hd))

/-- A ZFC example with the two failures persistent on dense subsets. -/
theorem leading_zfc :
    ∃ (G : Type) (_ : AddCommGroup G) (_ : TopologicalSpace G),
      Countable G ∧ T1Space G ∧ RegularSpace G ∧ ZeroDimensionalSpace G ∧ HomogeneousSpace G ∧
      ContinuousAdd G ∧ ¬Continuous (fun x : G ↦ -x) ∧ ¬HasIsolatedPoint G ∧
      FrechetUrysohnSpace G ∧ Space .four G ∧ ¬Space .three G ∧
      ¬Space .four (G × G) ∧ ¬SequentialSpace (G × G) ∧
      ¬Space .four (ℕ → G) ∧ ¬SequentialSpace (ℕ → G) ∧
      (∀ A : Set G, Dense A → FrechetUrysohnSpace A ∧ Space .four A ∧ ¬Space .three A) ∧
      (∀ A : Set (G × G), Dense A → ¬Space .four A ∧ ¬SequentialSpace A) ∧
      (∀ (I : Type) [Countable I] [Nontrivial I] (A : Set (I → G)), Dense A →
        ¬Space .four A ∧ ¬SequentialSpace A) := by
  obtain ⟨p⟩ := tests_zfc
  have := t1_joined p
  have hn := Leading.no_isolated (not_isolated_label p) (enumeration p)
  have h₂ : ¬Space .four (MatrixGroup p × MatrixGroup p) ∧
      ¬SequentialSpace (MatrixGroup p × MatrixGroup p) :=
    transfer (Homeomorph.Set.univ _).symm (dense_square_failure p dense_univ)
  have hω : ¬Space .four (ℕ → MatrixGroup p) ∧ ¬SequentialSpace (ℕ → MatrixGroup p) :=
    transfer (Homeomorph.Set.univ _).symm (dense_power_failure p dense_univ)
  exact ⟨MatrixGroup p, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, Leading.homogeneous _, inferInstance, Leading.discontinuous_neg hn, hn,
    Leading.frechet (frechet_joined p) _, Leading.lift (by simp) (four_joined p) _,
    fun h ↦ not_three_joined p ((Leading.group_iff (isolated_label p) (enumeration p)
      (k := .three) (by simp)).mp h), h₂.1, h₂.2, hω.1, hω.2, fun _ ↦ dense_group p,
    fun _ ↦ dense_square_failure p, fun _ _ _ _ ↦ dense_power_failure p⟩

end TopologyByExample.Alpha.Crossed
