/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.AlphaBases
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Theorems.SeparableSubmaximalDiscrete
public import TopologyByExample.Theorems.SparseTwin044
import TopologyByExample.Spaces.RationalKTopology

/-!
# Refining the Michael line

The α-topology of the Michael line permits arbitrary deletions of
rational points. The rational tails are then closed, and the Baire
category theorem on the irrationals obstructs countable metacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelLine

/-- The irrationals are discrete, leaving just countably many further points. -/
theorem sigmaDiscrete : SigmaDiscreteSpace MichaelLine := by
  apply SigmaDiscreteSpace.of_countable_discrete
    ((countable_range ((↑) : ℚ → ℝ)).preimage toReal.injective)
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
  exact ⟨{x}, isOpen_singleton hx, inter_eq_left.mpr
    (singleton_subset_iff.mpr hx)⟩

/-- One layer of isolated singletons and countably many Euclidean sets. -/
theorem sigmaDisjointBase : HasSigmaDisjointBase MichaelLine := by
  obtain ⟨V, hv, -, -⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open
    (mem_univ (0 : ℝ)) isOpen_univ
  obtain ⟨B, hb⟩ := (countable_countableBasis ℝ).exists_eq_range ⟨V, hv⟩
  have ht : IsTopologicalBasis (range B) := hb ▸ isBasis_countableBasis ℝ
  let L : ℕ → Set (Set MichaelLine)
    | 0 => {S | ∃ x : MichaelLine, Irrational (toReal x) ∧ {x} = S}
    | n + 1 => {toReal ⁻¹' B n}
  refine ⟨L, ?_, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_⟩
  · rintro (_ | n)
    · rintro _ ⟨x, -, rfl⟩ _ ⟨y, -, rfl⟩ h
      exact disjoint_left.mpr fun z hx hy ↦ h (congrArg singleton
        ((mem_singleton_iff.mp hx).symm.trans (mem_singleton_iff.mp hy)))
    exact fun _ hx _ hy h ↦
      (h ((mem_singleton_iff.mp hx).trans (mem_singleton_iff.mp hy).symm)).elim
  · intro U hu
    obtain ⟨_ | n, h⟩ := mem_iUnion.mp hu
    · obtain ⟨x, hx, rfl⟩ := h
      exact isOpen_singleton hx
    rw [show U = toReal ⁻¹' B n from h]
    exact (ht.isOpen (mem_range_self n)).preimage continuous_toReal
  intro x U hx hu
  by_cases hi : Irrational (toReal x)
  · exact ⟨{x}, mem_iUnion.mpr ⟨0, x, hi, rfl⟩, rfl, singleton_subset_iff.mpr hx⟩
  obtain ⟨Z, hz, hsub⟩ := (mem_nhds_of_not_irrational hi).mp (hu.mem_nhds hx)
  obtain ⟨W, ⟨n, rfl⟩, hw, hm⟩ := ht.mem_nhds_iff.mp hz
  exact ⟨_, mem_iUnion.mpr ⟨n + 1, rfl⟩, hw, (preimage_mono hm).trans hsub⟩

open NowhereDenseRefinement

/-- The Michael line with arbitrary rational deletions. -/
abbrev Refined := NowhereDenseRefinement MichaelLine

private theorem closed_rational (n : ℕ) :
    IsClosed (forget ⁻¹' (toReal.trans RationalKTopology.toReal.symm ⁻¹'
      RationalKTopology.ratTail n)) := by
  apply IdealRefinement.isClosed_of_mem (J := nowhereDenseIdeal MichaelLine)
  have hn : IsNowhereDense {x : MichaelLine | ¬ Irrational (toReal x)} := by
    rw [isClosed_rationals.isNowhereDense_iff, interior_eq_empty_iff_dense_compl]
    exact dense_irrationals.mono fun _ hx h ↦ h hx
  refine hn.mono ?_
  rintro x ⟨q, -, hq⟩
  change ¬ Irrational (toReal x)
  exact fun h ↦ h ⟨q, hq⟩

private theorem tail_subset (n : ℕ) (U : Set MichaelLine) (hu : IsOpen U)
    (h : ∀ q : ℚ, n ≤ Encodable.encode q → toReal.symm q ∈ U) :
    Dense (interior (toReal.symm ⁻¹' U)) := by
  refine (RationalKTopology.dense_ratTail n).mono ?_
  rintro _ ⟨q, hq, rfl⟩
  have hi : ¬Irrational (toReal (toReal.symm (q : ℝ))) := q.not_irrational
  obtain ⟨V, hv, hs⟩ := (mem_nhds_of_not_irrational hi).mp (hu.mem_nhds (h q hq))
  refine mem_interior_iff_mem_nhds.mpr (mem_of_superset hv ?_)
  exact fun y hy ↦ hs (a := toReal.symm y) hy

/-- Open neighbourhoods of the closed rational tails have dense open
traces in the ordinary space of irrationals. -/
theorem refined_not_countablyMetacompact : ¬ CountablyMetacompactSpace Refined := by
  have : BaireSpace {x : ℝ | Irrational x} :=
    IsGδ.baireSpace_of_dense IsGδ.setOfPred_irrational dense_irrational
  have : Nonempty {x : ℝ | Irrational x} := ⟨⟨√2, irrational_sqrt_two⟩⟩
  let e (x : {x : ℝ | Irrational x}) : Refined := forget.symm (toReal.symm x.val)
  let f := toReal.trans RationalKTopology.toReal.symm
  apply not_countablyMetacompactSpace_of_dense_interiors e
    (fun n ↦ forget ⁻¹' (f ⁻¹' RationalKTopology.ratTail n)) closed_rational
    (fun _ _ h ↦ preimage_mono (preimage_mono (RationalKTopology.antitone_ratTail h)))
    (by rw [← preimage_iInter, ← preimage_iInter, RationalKTopology.iInter_ratTail]
        simp)
  intro n W hw hs
  obtain ⟨U, E, hu, he, heq⟩ := (isOpen_iff_diff (A := forget.symm ⁻¹' W)).mp hw
  have hd := tail_subset n U hu fun q hq ↦
    (heq.subset (hs (a := forget.symm (toReal.symm q)) ⟨q, hq, rfl⟩)).1
  apply Dense.mono (s₁ := Subtype.val ⁻¹' interior (toReal.symm ⁻¹' U))
  swap
  · refine dense_iff_inter_open.mpr fun V hv ⟨x, hx⟩ ↦ ?_
    obtain ⟨Z, hz, rfl⟩ := isOpen_induced_iff.mp hv
    obtain ⟨y, hym, hy⟩ := dense_irrational.inter_open_nonempty _ (hz.inter isOpen_interior)
      (hd.inter_open_nonempty Z hz ⟨x.val, hx⟩)
    exact ⟨⟨y, hy⟩, hym⟩
  refine interior_maximal ?_ (isOpen_interior.preimage continuous_subtypeVal)
  intro x hx
  have hm : x.val ∈ toReal.symm ⁻¹' U := interior_subset hx
  exact heq.symm.subset ⟨hm, isolated_not_mem
    (isOpen_singleton (x := toReal.symm x.val) x.property) he⟩

end TopologyByExample.MichaelLine
