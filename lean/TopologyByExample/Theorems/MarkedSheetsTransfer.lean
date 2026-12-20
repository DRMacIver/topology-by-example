/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedSheetsSpace
public import TopologyByExample.Theorems.MarkerTreeDimension
import TopologyByExample.Theorems.CoveringDimCountableSum
import TopologyByExample.Theorems.WeakDimensionUnion
import Mathlib.Tactic.FinCases

/-!
# Exact dimension transfer across bounded sheets

The marked sheet extension is a countable union of closed subspaces of the
unextended tree, up to homeomorphism. This gives upper bounds for covering
dimension and transfers weak infinite dimension. The closed copy of the
parameter space gives the reverse implications.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MarkedSheets

open MarkerSpace NormInfinityExtension PolishSpaces

/-- Two distinct points in a connected T₁ space prevent a disjoint shrinking of the
cover by their complements. -/
theorem not_coveringDimLe_zero {X : Type*} [TopologicalSpace X] [T1Space X]
    [PreconnectedSpace X] [Nontrivial X] : ¬CoveringDimLe X 0 := by
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  let U (i : Fin 2) : Set X := {if i = 0 then a else b}ᶜ
  have hU : (⋃ i, U i) = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases hx : x = a
    · exact mem_iUnion.mpr ⟨1, by simpa [U, hx] using hab⟩
    · exact mem_iUnion.mpr ⟨0, by simpa [U] using hx⟩
  obtain ⟨V, ho, hs, hc, hd⟩ := h 2 U (fun _ ↦ isClosed_singleton.isOpen_compl) hU
  have hcov : (univ : Set X) ⊆ V 0 ∪ V 1 := by
    intro x _
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ i, V i)
    fin_cases i
    · exact Or.inl hi
    · exact Or.inr hi
  have ha : a ∈ V 1 := (hcov (mem_univ a)).resolve_left fun hx ↦ hs 0 hx rfl
  have hb : b ∈ V 0 := (hcov (mem_univ b)).resolve_right fun hx ↦ hs 1 hx rfl
  obtain ⟨x, -, hx, hy⟩ := isPreconnected_univ _ _ (ho 0) (ho 1) hcov
    ⟨b, trivial, hb⟩ ⟨a, trivial, ha⟩
  exact (by decide : (0 : Fin 2) ≠ 1) ((ncard_le_one_iff_subsingleton.mp (hd x)) hx hy)

variable (Z : Type*) [TopologicalSpace Z] [IsCompletelyMetrizableSpace Z] [SeparableSpace Z]
  [Infinite Z] (n : ℕ) [NeZero n]

/-- Each element of a suitable countable closed cover embeds as a closed subset of the
original tree. The cover consists of the added point and bounded pieces of individual sheets. -/
theorem closed_cover :
    ∃ F : ℕ → Set (Space Z n), (∀ k, IsClosed (F k)) ∧ (⋃ k, F k) = univ ∧
      ∀ k, ∃ f : F k → W Z, IsClosedEmbedding f := by
  obtain ⟨a, ha⟩ := exists_surjective_nat (Fin n × ℕ)
  let B (k : ℕ) : Set (W Z) := {x | ‖x.val‖ ≤ (a k).2}
  let f (k : ℕ) (x : B k) := incl (treeMap Z n) (x.val, (a k).1)
  have hb (k : ℕ) : IsClosed (B k) :=
    isClosed_le continuous_subtypeVal.norm continuous_const
  have hf (k : ℕ) : IsClosedEmbedding (f k) := by
    apply isClosedEmbedding_incl_comp (isEmbedding_treeMap Z n)
      ((isClosedEmbedding_sheet (a k).1).comp (hb k).isClosedEmbedding_subtypeVal)
      (C := max (a k).2 (1 : ℝ))
    intro x
    change ‖(x.val.val, height (a k).1)‖ ≤ _
    rw [Prod.norm_def]
    exact max_le_max x.property (norm_height_le _)
  let p := point (treeMap Z n)
  refine ⟨consSet {p} (fun k ↦ range (f k)), ?_, ?_, ?_⟩
  · rintro (_ | k)
    · exact isClosed_singleton
    · exact (hf k).isClosed_range
  · rw [iUnion_consSet]
    apply eq_univ_of_forall
    intro z
    obtain rfl | ⟨⟨x, i⟩, rfl⟩ := eq_point_or_incl z
    · exact Or.inl rfl
    obtain ⟨m, hm⟩ := exists_nat_ge ‖x.val‖
    obtain ⟨k, hk⟩ := ha (i, m)
    have hx : x ∈ B k := by simpa [B, hk] using hm
    refine Or.inr (mem_iUnion.mpr ⟨k, ⟨x, hx⟩, ?_⟩)
    exact congrArg (incl _) (Prod.ext rfl (congrArg Prod.fst hk))
  · rintro (_ | k)
    · change ∃ f : (↑({p} : Set (Space Z n))) → W Z, IsClosedEmbedding f
      let g (_ : (↑({p} : Set (Space Z n)))) := sk Z 0
      exact ⟨g, IsClosedEmbedding.of_continuous_injective_isClosedMap continuous_const
        (fun _ _ _ ↦ Subsingleton.elim _ _) fun s _ ↦ (s.toFinite.image g).isClosed⟩
    · let e := (hf k).isEmbedding.toHomeomorph
      exact ⟨_, (hb k).isClosedEmbedding_subtypeVal.comp e.symm.isClosedEmbedding⟩

/-- The marked extension preserves weak infinite dimension in both directions. -/
theorem weaklyInfiniteDimensionalSpace_iff :
    WeaklyInfiniteDimensionalSpace (Space Z n) ↔ WeaklyInfiniteDimensionalSpace Z := by
  refine ⟨weaklyInfiniteDimensionalSpace_of_space Z n, fun h ↦ ?_⟩
  have := (weaklyInfiniteDimensionalSpace_W_iff Z).mpr h
  obtain ⟨F, -, hcov, hf⟩ := closed_cover Z n
  apply weaklyInfiniteDimensional_of_countable_union hcov
  intro k
  obtain ⟨f, he⟩ := hf k
  exact weaklyInfiniteDimensionalSpace_of_isClosedEmbedding he

/-- Every positive covering dimension bound on the root is preserved in the extension. -/
theorem coveringDimLe_of_base {d : ℕ} (hd : 1 ≤ d) (h : CoveringDimLe Z d) :
    CoveringDimLe (Space Z n) d := by
  obtain ⟨F, hc, hcov, hf⟩ := closed_cover Z n
  apply coveringDimLe_of_iUnion_isClosed F hc hcov
  intro k
  obtain ⟨f, he⟩ := hf k
  exact coveringDimLe_of_isClosedEmbedding he ((coveringDimLe_W_iff Z d hd).mpr h)

/-- The extension is finite-dimensional exactly when its root is. -/
theorem finiteDimensionalSpace_iff : FiniteDimensionalSpace (Space Z n) ↔
    FiniteDimensionalSpace Z :=
  ⟨finiteDimensionalSpace_of_space Z n, fun ⟨d, h⟩ ↦
    ⟨d + 1, coveringDimLe_of_base Z n (Nat.succ_pos d) (h.mono (Nat.le_succ d))⟩⟩

/-- Over a totally separated root the dimension is the larger of one and the root dimension. -/
theorem coveringDimLe_iff [TotallySeparatedSpace Z] (d : ℕ) :
    CoveringDimLe (Space Z n) d ↔ 1 ≤ d ∧ CoveringDimLe Z d := by
  refine ⟨fun h ↦ ⟨?_, coveringDimLe_of_isClosedEmbedding (isClosedEmbedding_base Z n 0) h⟩,
    fun h ↦ coveringDimLe_of_base Z n h.1 h.2⟩
  by_contra! hd
  obtain rfl : d = 0 := by omega
  exact not_coveringDimLe_zero h

end TopologyByExample.MarkedSheets
