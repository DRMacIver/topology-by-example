/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseStrataPower
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SparseTwin044
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Algebra.Module.LocallyConvex
import Mathlib.Topology.Metrizable.Urysohn

/-!
# The Cantor set and the Hilbert cube with one dense set declared open

In a countable power of a space with two points `a ≠ b`, declare the set of sequences that are
eventually `a` open. For a separable metrizable space this gives a second countable metacompact
Hausdorff space that is not semiregular and is meagre in itself. From two points we get a totally
separated space, from the unit interval one that is injectively path connected and locally so.
Both are pseudocompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample

namespace OneTail

variable {A : Type*} [TopologicalSpace A] {a b : A}

/-- The two values that are taken eventually. -/
def target (a b : A) (i : Bool) : ℕ → A := fun _ ↦ bif i then a else b

open scoped Classical in
/-- The stratification with the sequences that are eventually `a` as upper stratum. -/
noncomputable def data (h : a ≠ b) : DenseStrata (ℕ → A) Bool where
  rank x := decide (x ∈ powerTail (target a b true))
  dense_fibre i := by
    refine (dense_powerTail (target a b i)).mono fun x hx ↦ ?_
    cases i with
    | true => exact decide_eq_true hx
    | false =>
      refine decide_eq_false fun hx' ↦ ?_
      exact disjoint_left.1 (disjoint_powerTail fun n ↦ ⟨n, le_rfl, h⟩) hx' hx

theorem rank_eq_true (h : a ≠ b) {x : ℕ → A} :
    (data h).rank x = true ↔ x ∈ powerTail (target a b true) := by
  classical exact decide_eq_true_iff

theorem powerTail_subset (h : a ≠ b) (i : Bool) :
    powerTail (target a b i) ⊆ (data h).rank ⁻¹' {i} := by
  intro x hx
  cases i with
  | true => exact (rank_eq_true h).2 hx
  | false =>
    refine Bool.eq_false_iff.2 fun hx' ↦ ?_
    exact disjoint_left.1 (disjoint_powerTail fun n ↦ ⟨n, le_rfl, h⟩) ((rank_eq_true h).1 hx') hx

/-- The sequences equal to `a` from the index `m` on. -/
def tail (a : A) (m : ℕ) : Set (ℕ → A) := {x | ∀ k ≥ m, x k = a}

theorem isClosed_tail [T1Space A] (m : ℕ) : IsClosed (tail a m) := by
  simp only [tail, ofPred_forall]
  exact isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦
    isClosed_singleton.preimage (continuous_apply k)

theorem rank_true_eq (h : a ≠ b) : (data h).rank ⁻¹' {true} = ⋃ m, tail a m := by
  ext x
  rw [mem_iUnion]
  exact rank_eq_true h

theorem isMeagre_univ [T1Space A] (h : a ≠ b) : IsMeagre (univ : Set (data h).Space) := by
  have : Nontrivial A := ⟨a, b, h⟩
  have ht : ∀ m, IsNowhereDense ((data h).forget ⁻¹' tail a m) := fun m ↦ by
    refine ((isClosed_tail m).preimage (data h).continuous_forget).isNowhereDense_iff.2
      ((data h).interior_eq_empty fun i ↦ ?_)
    exact (dense_powerTail_diff (target a b i) (fun _ ↦ a) m).mono
      (sdiff_subset_sdiff_left (powerTail_subset h i))
  refine ((data h).isNowhereDense_bot.isMeagre.union
    (isMeagre_iUnion fun m ↦ (ht m).isMeagre)).mono fun y _ ↦ ?_
  cases hy : (data h).rank ((data h).forget y) with
  | false => exact .inl hy
  | true => exact .inr (mem_iUnion.2 (mem_iUnion.1 ((rank_true_eq h).le hy)))

/-- Closed sets of the refinement are countable intersections of open sets. -/
theorem isGδ_of_isClosed [T3Space A] [SecondCountableTopology A] (h : a ≠ b)
    {s : Set (data h).Space} (hs : IsClosed s) : IsGδ s := by
  let D := data h
  have hc : ∀ {U : Set (ℕ → A)}, IsOpen U → IsGδ (D.forget ⁻¹' U)ᶜ := fun hU ↦ by
    let := metrizableSpaceMetric (ℕ → A)
    exact hU.isClosed_compl.isGδ.preimage D.continuous_forget
  let U : Bool → Set (ℕ → A) := fun i ↦
    ⋃₀ {V | IsOpen V ∧ ∀ y, D.forget y ∈ V → i ≤ D.rank (D.forget y) → y ∉ s}
  have hU : ∀ i, IsOpen (U i) := fun i ↦ isOpen_sUnion fun _ hV ↦ hV.1
  have hr : IsGδ (D.forget ⁻¹' (D.rank ⁻¹' {true}))ᶜ := by
    rw [rank_true_eq h, preimage_iUnion, compl_iUnion]
    exact .iInter fun m ↦
      ((isClosed_tail m).preimage D.continuous_forget).isOpen_compl.isGδ
  have hsU : s = (D.forget ⁻¹' U false)ᶜ ∩
      ((D.forget ⁻¹' U true)ᶜ ∪ (D.forget ⁻¹' (D.rank ⁻¹' {true}))ᶜ) := by
    ext y
    constructor
    · intro hy
      refine ⟨fun ⟨V, hV, hyV⟩ ↦ hV.2 y hyV (Bool.false_le _) hy, ?_⟩
      rw [← compl_inter]
      exact fun ⟨⟨V, hV, hyV⟩, hyr⟩ ↦ hV.2 y hyV (Eq.ge hyr) hy
    · rintro ⟨h₀, h₁⟩
      by_contra hy
      obtain ⟨V, hV, hyV, hVs⟩ := D.mem_nhds_iff.1 (hs.isOpen_compl.mem_nhds hy)
      cases hyr : D.rank (D.forget y) with
      | false => exact h₀ ⟨V, ⟨hV, fun z hz _ ↦ hVs z hz (hyr ▸ Bool.false_le _)⟩, hyV⟩
      | true =>
        rcases h₁ with h₁ | h₁
        · exact h₁ ⟨V, ⟨hV, fun z hz hzr ↦ hVs z hz (hyr ▸ hzr)⟩, hyV⟩
        · exact h₁ hyr
  rw [hsU]
  exact (hc (hU false)).inter ((hc (hU true)).union hr)

theorem metacompactSpace [T3Space A] [SecondCountableTopology A] (h : a ≠ b) :
    MetacompactSpace (data h).Space :=
  have := countablyMetacompactSpace_of_closed_gdelta fun _ ↦ isGδ_of_isClosed h
  metacompactSpace_of_lindelofSpace_of_countablyMetacompactSpace

theorem not_semiregularSpace (h : a ≠ b) : ¬SemiregularSpace (data h).Space :=
  have : Nonempty (ℕ → A) := ⟨fun _ ↦ a⟩
  (data h).not_semiregularSpace

end OneTail

namespace OneDenseCantor

/-- The Cantor set with the eventually `true` sequences as upper stratum. -/
noncomputable def data : DenseStrata (ℕ → Bool) Bool :=
  OneTail.data (a := true) (b := false) (by simp)

/-- The Cantor set with the set of eventually `true` sequences declared open. -/
abbrev Space := data.Space

instance : Nonempty Space := ⟨data.forget.symm fun _ ↦ false⟩

instance : MetacompactSpace Space := OneTail.metacompactSpace _

theorem not_semiregularSpace : ¬SemiregularSpace Space := OneTail.not_semiregularSpace _

theorem isMeagre_univ : IsMeagre (univ : Set Space) := OneTail.isMeagre_univ _

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace Space := data.not_sigmaCompactSpace

theorem pseudocompactSpace : PseudocompactSpace Space :=
  data.pseudocompactSpace_iff.2 ⟨fun f ↦
    ⟨(isCompact_range f.continuous).bddAbove, (isCompact_range f.continuous).bddBelow⟩⟩

theorem mk_space : Cardinal.mk Space = Cardinal.continuum := by
  rw [Cardinal.mk_congr data.forget]
  simp

end OneDenseCantor

namespace OneDenseCube

local instance : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace

local instance : PathConnectedSpace I := PathConnectedSpace.of_locallyPathConnectedSpace

/-- The Hilbert cube with the eventually zero sequences as upper stratum. -/
noncomputable def data : DenseStrata (ℕ → I) Bool := OneTail.data (zero_ne_one (α := I))

/-- The Hilbert cube with the set of eventually zero sequences declared open. -/
abbrev Space := data.Space

instance : Nonempty Space := ⟨data.forget.symm fun _ ↦ 0⟩

instance : MetacompactSpace Space := OneTail.metacompactSpace _

instance : InjectivelyPathConnectedSpace Space :=
  DenseStrata.injectivelyPathConnectedSpace (OneTail.powerTail_subset _)

instance : LocallyInjectivelyPathConnectedSpace Space :=
  DenseStrata.locallyInjectivelyPathConnectedSpace (OneTail.powerTail_subset _)

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet Space :=
  DenseStrata.not_hasCountableDispersionSet (OneTail.powerTail_subset _)

theorem not_semiregularSpace : ¬SemiregularSpace Space := OneTail.not_semiregularSpace _

theorem isMeagre_univ : IsMeagre (univ : Set Space) := OneTail.isMeagre_univ _

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace Space := data.not_sigmaCompactSpace

theorem pseudocompactSpace : PseudocompactSpace Space :=
  data.pseudocompactSpace_iff.2 ⟨fun f ↦
    ⟨(isCompact_range f.continuous).bddAbove, (isCompact_range f.continuous).bddBelow⟩⟩

theorem mk_space : Cardinal.mk Space = Cardinal.continuum := by
  rw [Cardinal.mk_congr data.forget]
  simp [Cardinal.mk_unitInterval]

end OneDenseCube

end TopologyByExample
