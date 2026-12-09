/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.Spaces.DoubleArrow
public import Mathlib.Topology.Instances.CantorSet
public import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# Functionally countable dense subspaces of pointwise function spaces

For a separable compact Hausdorff space K, a dense functionally countable subspace of
Cₚ(K) would be countable, since evaluations on a dense sequence separate its points.
These countably many functions would also separate the points of K and metrize it.
The double-arrow space therefore answers Problems 21 and 22 in Tkachuk's
*Cₚ-theory in 2022* negatively. This witness also follows from Tkachuk's later
characterization of zero-dimensional countably compact spaces with this property
(Journal of Mathematical Analysis and Applications 533 (2024), Theorem 3.21).

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1083

open Set Function TopologicalSpace Topology QagtPartQ3

/-- A countable family of real functions separating points of a functionally countable
space forces that space to be countable. Use cuts outside all the coordinate ranges,
so their characteristic functions are continuous. -/
private theorem countable_of_separating {Y : Type} [TopologicalSpace Y]
    (hY : IsFunctionallyCountable Y) (F : ℕ → C(Y, ℝ))
    (hF : ∀ x y, (∀ n, F n x = F n y) → x = y) : Countable Y := by
  classical
  let S := ⋃ n, range (F n)
  have hS : S.Countable := countable_iUnion fun n => hY (F n)
  obtain ⟨T, hTS, hTc, hT⟩ := (hS.dense_compl (𝕜 := ℝ)).exists_countable_dense_subset
  have : Countable T := hTc.to_subtype
  have : Nonempty T := hT.nonempty.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ × T)
  let U (n : ℕ) (t : T) : Set Y := {y | F n y < t.val}
  have hU (n : ℕ) (t : T) : IsClopen (U n t) := by
    have hne (y : Y) : F n y ≠ t.val := fun h =>
      hTS t.property (mem_iUnion.mpr ⟨n, y, h⟩)
    refine ⟨?_, isOpen_lt (F n).continuous continuous_const⟩
    have heq : U n t = {y | F n y ≤ t.val} :=
      Set.ext fun y => lt_iff_le_and_ne.trans (and_iff_left (hne y))
    rw [heq]
    exact isClosed_le (F n).continuous continuous_const
  let c (y : Y) (k : ℕ) := (U (e k).1 (e k).2).boolIndicator y
  have hc : Continuous c := continuous_pi fun k =>
    (continuous_boolIndicator_iff_isClopen _).2 (hU _ _)
  have hi : Injective c := by
    intro x y hxy
    apply hF
    intro n
    have same (t : T) : x ∈ U n t ↔ y ∈ U n t := by
      obtain ⟨k, hk⟩ := he (n, t)
      have hk' := congrFun hxy k
      simp only [c, hk] at hk'
      rw [(U n t).mem_iff_boolIndicator x, (U n t).mem_iff_boolIndicator y, hk']
    have hle (a b : Y) (hab : ∀ t : T, a ∈ U n t ↔ b ∈ U n t) : F n a ≤ F n b := by
      by_contra! h
      obtain ⟨t, ht, ⟨htb, hta⟩⟩ := hT.exists_mem_open isOpen_Ioo (nonempty_Ioo.mpr h)
      exact hta.not_gt ((hab ⟨t, ht⟩).2 htb)
    exact le_antisymm (hle x y same) (hle y x fun t => (same t).symm)
  let f : C(Y, ℝ) := ⟨fun y => (cantorSetHomeomorphNatToBool.symm (c y)).val,
    continuous_subtypeVal.comp (cantorSetHomeomorphNatToBool.symm.continuous.comp hc)⟩
  have hf : Injective f :=
    Subtype.val_injective.comp (cantorSetHomeomorphNatToBool.symm.injective.comp hi)
  have : Countable (range f) := (hY f).to_subtype
  exact hf.codRestrict (fun x => mem_range_self x) |>.countable

/-- For compact separable Hausdorff K, density of a functionally countable subspace in
Cₚ(K) implies metrizability of K. -/
theorem metrizable_of_dense_functionallyCountable {K : Type} [TopologicalSpace K]
    [Nonempty K] [CompactSpace K] [T2Space K] [SeparableSpace K]
    {D : Set (CpSpace K)} (hd : Dense D) (hfc : IsFunctionallyCountable D) :
    MetrizableSpace K := by
  obtain ⟨a, ha⟩ := TopologicalSpace.exists_dense_seq K
  let ev (x : K) : C(CpSpace K, ℝ) :=
    ⟨fun f => f.val x, (continuous_apply x).comp continuous_subtypeVal⟩
  let F (n : ℕ) : C(D, ℝ) := (ev (a n)).comp ⟨_, continuous_subtypeVal⟩
  have : Countable D := countable_of_separating hfc F fun f g h =>
    Subtype.ext (Subtype.ext (ha.equalizer f.val.property g.val.property (funext h)))
  let j (x : K) (f : D) := f.val.val x
  have hj : Continuous j := continuous_pi fun f => f.val.property
  have hij : Injective j := by
    intro x y h
    by_contra hne
    obtain ⟨f, hcont, hf⟩ := separatesPoints_continuous_of_t35Space hne
    have hclosed := isClosed_eq (ev x).continuous (ev y).continuous
    have hall := hclosed.closure_subset_iff.mpr
      (show D ⊆ {g | ev x g = ev y g} from fun g hg => congrFun h ⟨g, hg⟩)
      (hd (⟨f, hcont⟩ : CpSpace K))
    exact hf hall
  exact (hj.isClosedEmbedding hij).isEmbedding.metrizableSpace

/-- The compact double-arrow space refutes the claim for general Tychonoff domains. -/
theorem disproved : ¬ TkachukCpHasDenseFuncCountableSubspace := by
  intro h
  obtain ⟨D, hd, hfc⟩ := h DoubleArrow inferInstance
  exact DoubleArrow.not_metrizableSpace (metrizable_of_dense_functionallyCountable hd hfc)

/-- The same double-arrow witness refutes the compact Hausdorff claim. -/
theorem compact_disproved : ¬ TkachukCpCompactHasDenseFuncCountableSubspace := by
  intro h
  obtain ⟨D, hd, hfc⟩ := h DoubleArrow inferInstance inferInstance
  exact DoubleArrow.not_metrizableSpace (metrizable_of_dense_functionallyCountable hd hfc)

end TopologyByExample.OpenProblems.Solutions.TbeOp1083
