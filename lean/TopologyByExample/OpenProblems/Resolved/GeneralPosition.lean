/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ClosedUnions
import TopologyByExample.OpenProblems.Resolved.Decomposition
import TopologyByExample.OpenProblems.Resolved.Helpers.DimensionGap
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp0316
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.Theorems.CoveringDimCountableSum
import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.OpenProblems.Resolved.Basic
import Mathlib.Tactic

/-!
# Partitions in general position

Let countably many closed subsets `Z j` of a compact metrizable space be given, of dimension at most
`n j`. Disjoint closed sets have a partition which meets each `Z j` in a set of dimension at most
`n j - 1`, by the Baire category theorem in a space of sequences of functions. In particular the
partition can miss any given countable set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Resolved.GeneralPosition

open OpenProblems.Solutions ClosedUnions Decomposition

/-! ### Closed subsets of compact metrizable spaces -/

section Metrizable

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X]

/-- For closed subsets of compact metrizable spaces the description by partitions agrees with the
covering dimension. -/
theorem cut_iff_covering {S : Set X} (hS : IsClosed S) {k : ℕ} :
    Cut (k + 1) S ↔ TopologyByExample.CoveringDimLe S k := by
  have : CompactSpace S := isCompact_iff_compactSpace.1 hS.isCompact
  rw [cut_succ_iff hS]
  exact ⟨fun h ↦ DimBasic.coveringDimLe_iff.1 (DimensionGap.coveringDimLe_of_largeInductiveDimLe h),
    largeInductiveDimLe_of_coveringDimLe⟩

/-- For closed subsets of compact metrizable spaces the description by partitions agrees with the
small inductive dimension. -/
theorem cut_iff_small {S : Set X} (hS : IsClosed S) {k : ℕ} :
    Cut (k + 1) S ↔ SmallInductiveDimLe k S := by
  have : CompactSpace S := isCompact_iff_compactSpace.1 hS.isCompact
  rw [cut_iff_covering hS, ← DimBasic.coveringDimLe_iff, coveringDimLe_iff_small]

/-- The countable sum theorem. -/
theorem cut_of_iUnion {S : Set X} (hS : IsClosed S) {k : ℕ} {F : ℕ → Set X}
    (hF : ∀ i, IsClosed (F i)) (hFk : ∀ i, Cut (k + 1) (F i)) (hSF : S ⊆ ⋃ i, F i) :
    Cut (k + 1) S := by
  rw [cut_iff_covering hS]
  refine PolishSpaces.coveringDimLe_of_iUnion_isClosed (F := fun i ↦ ((↑) ⁻¹' F i : Set S))
    (fun i ↦ (hF i).preimage continuous_subtypeVal) ?_ fun i ↦ ?_
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hSF x.property)
    exact mem_iUnion.2 ⟨i, hi⟩
  · have h1 := (cut_iff_covering (hF i)).1 (hFk i)
    have : CompactSpace S := isCompact_iff_compactSpace.1 hS.isCompact
    have : CompactSpace (Subtype.val ⁻¹' F i : Set S) :=
      isCompact_iff_compactSpace.1 ((hF i).preimage continuous_subtypeVal).isCompact
    let f : (Subtype.val ⁻¹' F i : Set S) → F i := fun x ↦ ⟨x.val.val, x.property⟩
    have hf : IsClosedEmbedding f := Continuous.isClosedEmbedding
      ((continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _) fun x y h ↦
        Subtype.ext (Subtype.ext (congrArg (fun z ↦ z.val) h))
    exact DimBasic.coveringDimLe_iff.1 (DimBasic.coveringDimLe_of_isClosedEmbedding hf
      (DimBasic.coveringDimLe_iff.2 h1))

/-- The sum theorem for two closed sets. -/
theorem cut_union {S T : Set X} (hS : IsClosed S) (hT : IsClosed T) {k : ℕ}
    (h : Cut (k + 1) S) (h' : Cut (k + 1) T) : Cut (k + 1) (S ∪ T) := by
  refine cut_of_iUnion (hS.union hT) (F := fun i ↦ if i = 0 then S else T) (fun i ↦ ?_)
    (fun i ↦ ?_) ?_
  · split_ifs <;> assumption
  · split_ifs <;> assumption
  · rintro x (hx | hx)
    · exact mem_iUnion.2 ⟨0, by simpa using hx⟩
    · exact mem_iUnion.2 ⟨1, by simpa using hx⟩

end Metrizable

/-- The dimension bound can be weakened. -/
theorem cut_succ {X : Type} [TopologicalSpace X] : ∀ {k : ℕ} {S : Set X}, Cut k S → Cut (k + 1) S
  | 0, S, h => fun A _ hA _ hAB ↦ ⟨A, ∅, hA, isClosed_empty, by simp [show S = ∅ from h], hAB,
      empty_disjoint _, by simp [show S = ∅ from h, Cut]⟩
  | k + 1, S, h => fun A B hA hB hAB ↦ by
      obtain ⟨P, Q, hP, hQ, hS, hPB, hQA, hk⟩ := h A B hA hB hAB
      exact ⟨P, Q, hP, hQ, hS, hPB, hQA, cut_succ hk⟩

theorem cut_le {X : Type} [TopologicalSpace X] {k l : ℕ} (h : k ≤ l) {S : Set X} (hS : Cut k S) :
    Cut l S := by
  induction l, h using Nat.le_induction with
  | base => exact hS
  | succ l _ ih => exact cut_succ ih

/-! ### Generic sequences of functions -/

section Compact

variable {X : Type} [MetricSpace X] [CompactSpace X]

theorem isOpen_avoid_on {Z : Set X} (hZ : IsClosed Z) {n : ℕ} (S : Fin (n + 1) → ℕ)
    (q : Fin (n + 1) → ℝ) : IsOpen {f : ℕ → C(X, ℝ) | ∀ x ∈ Z, ∃ i, f (S i) x ≠ q i} := by
  have hc : IsClosed {p : (ℕ → C(X, ℝ)) × X | p.2 ∈ Z ∧ ∀ i, p.1 (S i) p.2 = q i} := by
    have h₁ : IsClosed {p : (ℕ → C(X, ℝ)) × X | p.2 ∈ Z} := hZ.preimage continuous_snd
    have h₂ : IsClosed {p : (ℕ → C(X, ℝ)) × X | ∀ i, p.1 (S i) p.2 = q i} := by
      simp only [ofPred_forall]
      exact isClosed_iInter fun i ↦ isClosed_eq (by fun_prop) continuous_const
    exact h₁.inter h₂
  convert (isClosedMap_fst_of_compactSpace _ hc).isOpen_compl using 1
  ext f
  simp only [mem_ofPred_eq, mem_compl_iff, mem_image, Prod.exists, exists_and_right,
    exists_eq_right, not_exists, not_and, not_forall, ne_eq]

theorem dense_avoid_on {Z : Set X} (hZ : IsClosed Z) {n : ℕ}
    (hZn : TopologyByExample.CoveringDimLe Z n) {S : Fin (n + 1) → ℕ}
    (hS : Function.Injective S) (q : Fin (n + 1) → ℝ) :
    Dense {f : ℕ → C(X, ℝ) | ∀ x ∈ Z, ∃ i, f (S i) x ≠ q i} := fun f ↦ by
  classical
  refine mem_closure_of_approx fun k ↦ ?_
  have hk : (0 : ℝ) < 1 / ((k : ℝ) + 1) := Nat.one_div_pos_of_nat
  set ε : ℝ := 1 / ((k : ℝ) + 1)
  obtain ⟨g₀, hg₀, hgq⟩ := exists_avoiding hZn (fun i ↦ (f (S i)).restrict Z) q hk
  have hext : ∀ i, ∃ g : C(X, ℝ), (∀ x, |g x - f (S i) x| ≤ ε) ∧ ∀ x : Z, g x = g₀ i x := fun i ↦ by
    obtain ⟨d, hd, hdr⟩ := (g₀ i - (f (S i)).restrict Z).exists_restrict_eq_forall_mem_of_closed
      (t := Icc (-ε) ε) (fun x ↦ abs_le.1 (hg₀ i x)) ⟨0, by constructor <;> linarith⟩ hZ
    refine ⟨f (S i) + d, fun x ↦ ?_, fun x ↦ ?_⟩
    · simpa using abs_le.2 (hd x)
    · have : d x = g₀ i x - f (S i) x := DFunLike.congr_fun hdr x
      simp [this]
  choose g hg hgg using hext
  refine ⟨fun j ↦ if h : ∃ i, S i = j then g h.choose else f j, fun x hx ↦ ?_, fun j _ x ↦ ?_⟩
  · obtain ⟨i, hi⟩ := hgq ⟨x, hx⟩
    have h : ∃ i', S i' = S i := ⟨i, rfl⟩
    refine ⟨i, ?_⟩
    simp only [h, dite_true]
    rw [hS h.choose_spec, hgg i ⟨x, hx⟩]
    exact hi
  · by_cases h : ∃ i, S i = j
    · simp only [h, dite_true]
      have := hg h.choose x
      rwa [h.choose_spec] at this
    · simp only [h, dite_false, sub_self, abs_zero]
      exact hk.le

end Compact

/-- A partition in general position with respect to countably many closed sets. -/
theorem exists_partition {X : Type} [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X]
    {ι : Type} [Countable ι] {Z : ι → Set X} (hZ : ∀ j, IsClosed (Z j)) {n : ι → ℕ}
    (hn : ∀ j, Cut (n j + 1) (Z j)) {A C : Set X} (hA : IsClosed A) (hC : IsClosed C)
    (hAC : Disjoint A C) :
    ∃ P Q : Set X, IsClosed P ∧ IsClosed Q ∧ P ∪ Q = univ ∧ Disjoint P C ∧ Disjoint Q A ∧
      ∀ j, Cut (n j) (Z j ∩ (P ∩ Q)) := by
  classical
  let _ : MetricSpace X := metrizableSpaceMetric X
  obtain ⟨h, hhA, hhC, -⟩ := exists_continuous_zero_one_of_isClosed hA hC hAC
  obtain ⟨O', hO', hOd', hsep⟩ := exists_separating_conditions X
  let I := Σ j : ι, {S : Fin (n j + 1) → ℕ // Function.Injective S} × (Fin (n j + 1) → ℚ)
  let O : I ⊕ ℕ → Set (ℕ → C(X, ℝ)) := Sum.elim
    (fun p ↦ {f | ∀ x ∈ Z p.1, ∃ i, f (p.2.1.val i) x ≠ (p.2.2 i : ℝ)}) O'
  have hO : Dense (⋂ i, O i) := by
    refine dense_iInter_of_isOpen ?_ ?_
    · rintro (p | k)
      · exact isOpen_avoid_on (hZ _) _ _
      · exact hO' k
    · rintro (p | k)
      · exact dense_avoid_on (hZ _) ((cut_iff_covering (hZ _)).1 (hn _)) p.2.1.property _
      · exact hOd' k
  obtain ⟨f, hfh, hf⟩ := hO.inter_open_nonempty {f | dist (f 0) h < 1 / 4}
    (isOpen_lt (by fun_prop) continuous_const) ⟨fun _ ↦ h, by simp⟩
  have hf' : ∀ i, f ∈ O i := mem_iInter.1 hf
  have hclose : ∀ x, |f 0 x - h x| < 1 / 4 := fun x ↦
    (ContinuousMap.dist_apply_le_dist x).trans_lt hfh
  refine ⟨{x | f 0 x ≤ 1 / 2}, {x | 1 / 2 ≤ f 0 x}, isClosed_le (by fun_prop) continuous_const,
    isClosed_le continuous_const (by fun_prop), eq_univ_of_forall fun x ↦ le_total (f 0 x) (1 / 2),
    disjoint_left.2 fun x hx hxC ↦ ?_, disjoint_left.2 fun x hx hxA ↦ ?_, fun j ↦ ?_⟩
  · have h1 := abs_lt.1 (hclose x)
    have h2 : h x = 1 := hhC hxC
    have h3 : f 0 x ≤ 1 / 2 := hx
    linarith
  · have h1 := abs_lt.1 (hclose x)
    have h2 : h x = 0 := hhA hxA
    have h3 : 1 / 2 ≤ f 0 x := hx
    linarith
  set T := Z j ∩ ({x | f 0 x ≤ 1 / 2} ∩ {x | 1 / 2 ≤ f 0 x})
  have hT : ∀ x ∈ T, x ∈ Z j ∧ f 0 x = 1 / 2 := fun x hx ↦ ⟨hx.1, le_antisymm hx.2.1 hx.2.2⟩
  have hTc : IsClosed T := (hZ j).inter ((isClosed_le (by fun_prop) continuous_const).inter
    (isClosed_le continuous_const (by fun_prop)))
  have hav : ∀ (S : Fin (n j + 1) → ℕ) (q : Fin (n j + 1) → ℚ), Function.Injective S →
      ∀ x ∈ Z j, ∃ i, f (S i) x ≠ q i := fun S q hS ↦ hf' (Sum.inl ⟨j, ⟨S, hS⟩, q⟩)
  generalize n j = m at hav
  rcases m with _ | m
  · refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨i, hi⟩ := hav (fun _ ↦ 0) (fun _ ↦ 1 / 2) (fun a b _ ↦ by omega) x
      (hT x hx).1
    exact hi (by push_cast; exact (hT x hx).2)
  · have hTcomp : CompactSpace T := isCompact_iff_compactSpace.1 hTc.isCompact
    refine (cut_succ_iff hTc).2 (largeInductiveDimLe_of_embedding
      (f := fun x i ↦ f (i + 1) x.val) ?_ fun S q x hS ↦ ?_)
    · refine (Continuous.isClosedEmbedding (by fun_prop) fun x y hxy ↦ Subtype.ext ?_).isEmbedding
      refine hsep f (fun k ↦ hf' (Sum.inr k)) _ _ fun i ↦ ?_
      rcases i with _ | i
      · rw [(hT _ x.property).2, (hT _ y.property).2]
      · exact congrFun hxy i
    · obtain ⟨i, hi⟩ := hav (Fin.cons 0 fun i ↦ S i + 1) (Fin.cons (1 / 2) q) (by
        refine Fin.cons_injective_iff.2 ⟨?_, fun a b hab ↦ hS (Nat.succ_injective hab)⟩
        rintro ⟨a, ha⟩
        exact Nat.succ_ne_zero _ ha) x.val (hT _ x.property).1
      induction i using Fin.cases with
      | zero => exact (hi (by simpa using (hT _ x.property).2)).elim
      | succ i => exact ⟨i, by simpa using hi⟩

/-- Countably many sets in general position which contain partitions between all pairs of disjoint
closed sets. -/
theorem exists_family {X : Type} [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X]
    {ι : Type} [Countable ι] {Z : ι → Set X} (hZ : ∀ j, IsClosed (Z j)) {n : ι → ℕ}
    (hn : ∀ j, Cut (n j + 1) (Z j)) :
    ∃ D : ℕ → Set X, (∀ i, IsClosed (D i)) ∧ (∀ i j, Cut (n j) (Z j ∩ D i)) ∧
      ∀ A C : Set X, IsClosed A → IsClosed C → Disjoint A C →
        ∃ (P Q : Set X) (i : ℕ), IsClosed P ∧ IsClosed Q ∧ P ∪ Q = univ ∧ Disjoint P C ∧
          Disjoint Q A ∧ P ∩ Q ⊆ D i := by
  let _ : MetricSpace X := metrizableSpaceMetric X
  obtain ⟨u, hu⟩ := exists_dense_seq C(X, ℝ)
  choose P Q hP hQ hPQ hPC hQA hPQn using fun i ↦ exists_partition hZ hn
    (A := {x | u i x ≤ 1 / 4}) (C := {x | 3 / 4 ≤ u i x})
    (isClosed_le (by fun_prop) continuous_const) (isClosed_le continuous_const (by fun_prop))
    (disjoint_left.2 fun x hx hx' ↦ by
      have h1 : u i x ≤ 1 / 4 := hx
      have h2 : 3 / 4 ≤ u i x := hx'
      linarith)
  refine ⟨fun i ↦ P i ∩ Q i, fun i ↦ (hP i).inter (hQ i), hPQn, fun A C hA hC hAC ↦ ?_⟩
  obtain ⟨h, hhA, hhC, -⟩ := exists_continuous_zero_one_of_isClosed hA hC hAC
  obtain ⟨i, hi⟩ := hu.exists_dist_lt h (ε := 1 / 4) (by norm_num)
  have hclose : ∀ x, |h x - u i x| < 1 / 4 := fun x ↦
    (ContinuousMap.dist_apply_le_dist x).trans_lt hi
  refine ⟨P i, Q i, i, hP i, hQ i, hPQ i, (hPC i).mono_right fun x hx ↦ ?_,
    (hQA i).mono_right fun x hx ↦ ?_, Subset.rfl⟩
  · have h1 := abs_lt.1 (hclose x)
    have h2 : h x = 1 := hhC hx
    change 3 / 4 ≤ u i x
    linarith
  · have h1 := abs_lt.1 (hclose x)
    have h2 : h x = 0 := hhA hx
    change u i x ≤ 1 / 4
    linarith

end TopologyByExample.OpenProblems.Resolved.GeneralPosition
