/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedSheetsSections
public import TopologyByExample.Spaces.MarkerTriple
public import TopologyByExample.Spaces.MarkerCut
import TopologyByExample.Theorems.CoveringDimCountableSum

/-!
# Varying dimension with the same group properties

Degree three gives biconnected Polish examples with a fixed point for every
continuous self-map. Their uncountable nonabelian locally finite groups have
exponent six. The choice of root gives each positive finite dimension,
countable dimension with no finite bound, and failure of weak infinite dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open TopologicalSpace

namespace TopologyByExample.MarkedSheets

open FiniteRSW

/-- The simultaneous conclusions of the degree-three construction. -/
def TripleProperties (X : Type*) [TopologicalSpace X] : Prop :=
  IsCompletelyMetrizableSpace X ∧ SeparableSpace X ∧ Nontrivial X ∧ HasDispersionPoint X ∧
  BiconnectedSpace X ∧ FixedPointProperty X ∧ ¬CountableHomeomorphismGroup X ∧
  ¬AbelianHomeomorphismGroup X ∧ Monoid.exponent (X ≃ₜ X) = 6 ∧
  (∀ S : Set (X ≃ₜ X), S.Finite → Finite (Subgroup.closure S)) ∧ CompactOpenHomeoGroup X

/-- All the conclusions hold simultaneously over an arbitrary infinite totally separated
Polish root. -/
theorem tripleProperties (Z : Type*) [TopologicalSpace Z] [IsCompletelyMetrizableSpace Z]
    [SeparableSpace Z] [Infinite Z] [TotallySeparatedSpace Z] : TripleProperties (Space Z 3) :=
  ⟨inferInstance, inferInstance, inferInstance, inferInstance,
    HasDispersionPoint.biconnectedSpace, fixedPointProperty Z 3,
    not_countableHomeomorphismGroup Z 3,
    fun h ↦ (by decide : ¬3 ≤ 2) ((abelianHomeomorphismGroup_iff Z 3).mp h),
    exponent_three Z, finite_closure (groupEquiv Z 3), compactOpenHomeoGroup Z 3⟩

attribute [local instance] infinite_cut cut_totallySeparated sum_totallySeparated
  rswSpace_infinite rswSpace_completelyMetrizable rswSpace_totallySeparated

/-- All positive finite covering dimensions occur. -/
theorem exists_exact_dimension (d : ℕ) :
    ∃ (X : Type) (_ : TopologicalSpace X), TripleProperties X ∧
      CoveringDimLe X (d + 1) ∧ ¬CoveringDimLe X d :=
  ⟨Space (Cut (d + 1)) 3, inferInstance, tripleProperties _, dimension_of_cut d 3⟩

/-- The countable-dimensional example escapes every finite bound. -/
theorem exists_countable_dimension :
    ∃ (X : Type) (_ : TopologicalSpace X), TripleProperties X ∧
      CountableDimensionalSpace X ∧ ¬FiniteDimensionalSpace X :=
  ⟨Space SumSpace 3, inferInstance, tripleProperties _, MarkerTripleSum.countableDimensionalSpace,
    MarkerTripleSum.not_finiteDimensionalSpace⟩

/-- Failure of weak infinite dimension is possible as well. -/
theorem exists_strongly_infinite_dimension :
    ∃ (X : Type) (_ : TopologicalSpace X), TripleProperties X ∧ ¬WeaklyInfiniteDimensionalSpace X :=
  ⟨Space RSWSpace 3, inferInstance, tripleProperties _,
    MarkerTripleRSW.not_weaklyInfiniteDimensionalSpace⟩

/-- The two-coordinate root has covering dimension exactly two. -/
theorem cut_two_dimension : CoveringDimLe (Cut 2) 2 ∧ ¬CoveringDimLe (Cut 2) 1 :=
  ⟨coveringDimLe_cut 2, not_coveringDimLe 1⟩

/-- Three sheets over the two-coordinate root have covering dimension exactly two. -/
theorem MarkerTripleCut.dimension : CoveringDimLe MarkerTripleCut 2 ∧
    ¬CoveringDimLe MarkerTripleCut 1 :=
  dimension_of_cut 1 3

/-- Three sheets over a discrete countable root have covering dimension exactly one. -/
theorem MarkerTripleNat.dimension : CoveringDimLe MarkerTripleNat 1 ∧
    ¬CoveringDimLe MarkerTripleNat 0 := by
  change CoveringDimLe (Space ℕ 3) 1 ∧ ¬CoveringDimLe (Space ℕ 3) 0
  rw [coveringDimLe_iff, coveringDimLe_iff]
  exact ⟨⟨le_rfl, PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero.mono
    (Nat.zero_le 1)⟩, fun h ↦ Nat.not_succ_le_zero _ h.1⟩

end TopologyByExample.MarkedSheets

open Set Topology

namespace TopologyByExample.PolishSpaces

/-- A covering dimension bound on the puncture of a metric space gives the same bound
on the whole space. -/
theorem coveringDimLe_of_puncture {X : Type*} [MetricSpace X] (p : X) {d : ℕ}
    (h : CoveringDimLe {x : X // x ≠ p} d) : CoveringDimLe X d := by
  let A (k : ℕ) := {x : X | 1 / (k + 1 : ℝ) ≤ dist x p}
  have hc (k : ℕ) : IsClosed (A k) := isClosed_le continuous_const
    (continuous_id.dist continuous_const)
  apply coveringDimLe_of_iUnion_isClosed (consSet {p} A)
  · rintro (_ | k)
    · exact isClosed_singleton
    exact hc k
  · rw [iUnion_consSet]
    apply eq_univ_of_forall
    intro x
    by_cases hx : x = p
    · exact Or.inl hx
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt (dist_pos.mpr hx)
    exact Or.inr (mem_iUnion.mpr ⟨k, hk.le⟩)
  · rintro (_ | k)
    · exact coveringDimLe_of_subsingleton (X := ({p} : Set X)) d
    let f (x : A k) : {x : X // x ≠ p} :=
      ⟨x.val, dist_pos.mp (lt_of_lt_of_le (by positivity) x.property)⟩
    apply coveringDimLe_of_isClosedEmbedding (f := f) _ h
    exact IsClosedEmbedding.of_comp IsEmbedding.subtypeVal (hc k).isClosedEmbedding_subtypeVal

/-- Countably many disjoint copies preserve a covering dimension bound. -/
theorem coveringDimLe_prod_discrete {X I : Type*} [TopologicalSpace X] [TopologicalSpace I]
    [DiscreteTopology I] [Nonempty I] [Countable I] [NormalSpace (X × I)] {d : ℕ}
    (h : CoveringDimLe X d) : CoveringDimLe (X × I) d := by
  obtain ⟨a, ha⟩ := exists_surjective_nat I
  let f (k : ℕ) (x : X) := (x, a k)
  apply coveringDimLe_of_iUnion_isClosed (fun k ↦ range (f k))
  · intro k
    have he : range (f k) = Prod.snd ⁻¹' {a k} := by
      ext p
      exact ⟨by rintro ⟨x, rfl⟩; exact rfl, fun hp ↦ ⟨p.1, Prod.ext rfl (Eq.symm hp)⟩⟩
    exact he ▸ isClosed_singleton.preimage continuous_snd
  · apply eq_univ_of_forall
    rintro ⟨x, i⟩
    obtain ⟨k, rfl⟩ := ha i
    exact mem_iUnion.mpr ⟨k, x, rfl⟩
  · exact fun k ↦ coveringDimLe_range (isEmbedding_prodMkLeft (a k)) h

end TopologyByExample.PolishSpaces

namespace TopologyByExample.MarkerCut

open MarkerSpace FiniteRSW PolishSpaces MarkedSheets NormInfinityExtension

attribute [local instance] cut_two_infinite cut_two_totallySeparated

/-- The one-sheeted example over the two-coordinate section has dimension exactly two. -/
theorem MarkerRigidCut.dimension :
    CoveringDimLe MarkerRigidCut 2 ∧ ¬CoveringDimLe MarkerRigidCut 1 :=
  ⟨coveringDimLe_of_puncture (point _) (coveringDimLe_of_isClosedEmbedding
    (punctured (isEmbedding_val (Cut 2))).isClosedEmbedding
    ((coveringDimLe_W_iff (Cut 2) 2 (by decide)).mpr cut_two_dimension.1)),
    fun h ↦ cut_two_dimension.2 (coveringDimLe_of_isClosedEmbedding (isClosedEmbedding_baseH _) h)⟩

/-- The doubled example over the two-coordinate section has dimension exactly two. -/
theorem MarkerDoubleCut.dimension :
    CoveringDimLe MarkerDoubleCut 2 ∧ ¬CoveringDimLe MarkerDoubleCut 1 :=
  ⟨coveringDimLe_of_puncture (point _) (coveringDimLe_of_isClosedEmbedding
    (punctured (isEmbedding_j2 (Cut 2))).isClosedEmbedding (coveringDimLe_prod_discrete
      ((coveringDimLe_W_iff (Cut 2) 2 (by decide)).mpr cut_two_dimension.1))),
    fun h ↦ cut_two_dimension.2 (coveringDimLe_of_isClosedEmbedding (isClosedEmbedding_baseH2 _) h)⟩

end TopologyByExample.MarkerCut

namespace TopologyByExample.MarkedSheets

open MarkerSpace NormInfinityExtension

/-- The group of locally constant three-letter permutations has exponent six on every
nonempty base. -/
theorem exponent_three_locallyConstant (X : Type*) [TopologicalSpace X] [Nonempty X] :
    Monoid.exponent (LocallyConstant X (Equiv.Perm (Fin 3))) = 6 := by
  rw [exponent_eq (MulEquiv.refl _)]
  have h := exponent_three ℕ
  rwa [exponent_eq (groupEquiv ℕ 3)] at h

/-- A continuous map of a marked sheet space to any T₁ space with a distinguished
point dispersing its complement either respects that point or is constant. -/
theorem constant_of_moves_point (Z : Type*) [TopologicalSpace Z] [IsCompletelyMetrizableSpace Z]
    [SeparableSpace Z] [Infinite Z] [TotallySeparatedSpace Z] (n : ℕ)
    {T : Type*} [TopologicalSpace T] [T1Space T] {b : T}
    (ht : IsTotallyDisconnected ({b}ᶜ : Set T)) {f : Space Z n → T} (hf : Continuous f)
    (hp : f (point (treeMap Z n)) ≠ b) (z : Space Z n) : f z = f (point (treeMap Z n)) := by
  let p := point (treeMap Z n)
  have hj := isEmbedding_treeMap Z n
  have hd := dense_insert_point_image hj.continuous (dense_branches Z n)
  have hs : insert p (incl (treeMap Z n) ''
      (⋃ a : (ℕ × ℕ × List ℕ) × Fin n, range fun w ↦ (erdosBranch Z a.1 w, a.2))) ⊆
      f ⁻¹' {f p} := by
    intro x hx
    rcases hx with rfl | ⟨y, hy, rfl⟩
    · exact rfl
    obtain ⟨a, w, rfl⟩ := mem_iUnion.mp hy
    let g (x : CompleteErdosSpace) := incl (treeMap Z n) (erdosBranch Z a.1 x, a.2)
    have hc : Continuous g := (continuous_incl hj.continuous).comp
      ((continuous_erdosBranch Z a.1).prodMk continuous_const)
    have hb : Continuous (CompleteErdosInfinity.branch p g) :=
      CompleteErdosInfinity.continuous_branch hc fun x ↦ dist_incl_point_le _ (norm_nonneg _)
        ((norm_le_norm_erdosBranch Z a.1 x).trans
          (norm_fst_le (treeMap Z n (erdosBranch Z a.1 x, a.2))))
    have he := CompleteErdosInfinity.constant_of_moves_point ht (hf.comp hb)
      (by rwa [Function.comp_apply, CompleteErdosInfinity.branch_point])
      (CompleteErdosInfinity.ofErdos w)
    rw [Function.comp_apply, CompleteErdosInfinity.branch_ofErdos, Function.comp_apply,
      CompleteErdosInfinity.branch_point] at he
    exact he
  exact closure_minimal hs (isClosed_singleton.preimage hf) (hd z)

end TopologyByExample.MarkedSheets
