/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.OpenProblems.Solutions.CoSober.VanDouwen

/-!
# TBE-OP-3497: products of co-sober spaces need not be co-sober

Following Xu–Ji (arXiv:2610.14434): for a `T₁` space `M` and a point `c`, the coarser topology
`τ_c` (open sets: `M`-open sets that are cofinite if they contain `c`) is `T₁` and co-sober
whenever every proper nonempty compact `k`-irreducible subset of `M` is a singleton. If `a ≠ b`,
the diagonal embeds `M` into `(M, τ_a) × (M, τ_b)` (here the `Bool`-indexed product), so if
`univ` is `k`-irreducible in `M` (and `M` is compact) the diagonal is a non-singleton
`k`-irreducible compact saturated subset of a `T₁` product: the product is not co-sober.
Van Douwen's space supplies `M`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology
open TopologyByExample.OpenProblems.SpmAndArxivSurveys
open TopologyByExample.OpenProblems.Solutions.CoSober

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3497

/-- Type synonym carrying the coarser topology `τ_c`. -/
@[nolint unusedArguments]
def Coarse (M : Type) (_c : M) : Type := M

variable {M : Type} [tM : TopologicalSpace M] [T1Space M]

set_option linter.unusedSectionVars false

instance instTopCoarse (c : M) : TopologicalSpace (Coarse M c) where
  IsOpen U := @IsOpen M tM U ∧ (c ∈ U → {x : M | x ∉ U}.Finite)
  isOpen_univ := ⟨isOpen_univ, fun _ => (finite_empty).subset fun _ hx => hx trivial⟩
  isOpen_inter U V hU hV := ⟨hU.1.inter hV.1, fun h =>
      ((hU.2 h.1).union (hV.2 h.2)).subset fun x hx => by
        by_contra hn
        simp only [mem_union, mem_ofPred_eq, not_or, not_not] at hn
        exact hx ⟨hn.1, hn.2⟩⟩
  isOpen_sUnion S hS := ⟨isOpen_sUnion fun U hU => (hS U hU).1, fun h => by
      obtain ⟨U, hUS, hcU⟩ := mem_sUnion.mp h
      exact ((hS U hUS).2 hcU).subset fun x hx hxU => hx (subset_sUnion_of_mem hUS hxU)⟩

omit [T1Space M] in
theorem isOpen_coarse {c : M} {U : Set (Coarse M c)} :
    IsOpen U ↔ @IsOpen M tM U ∧ (c ∈ U → {x : M | x ∉ U}.Finite) := Iff.rfl

/-- The identity map from `M` to `Coarse M c`. -/
def toC (c : M) : M → Coarse M c := id

omit [T1Space M] in
theorem continuous_toC (c : M) : Continuous (toC c) :=
  continuous_def.2 fun _ hU => hU.1

instance (c : M) : T1Space (Coarse M c) := by
  refine ⟨fun x => ?_⟩
  rw [← isOpen_compl_iff, isOpen_coarse]
  exact ⟨(isClosed_singleton (X := M) (x := x)).isOpen_compl,
    fun _ => (finite_singleton (x : M)).subset fun z hz => by_contra fun h => hz h⟩

omit [T1Space M] in
theorem isCompact_of_mem {c : M} {K : Set (Coarse M c)} (hc : c ∈ K) : IsCompact K := by
  apply isCompact_of_finite_subcover
  intro ι U hU hcov
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hc)
  have hfin : (K \ U i).Finite := ((hU i).2 hi).subset (fun x hx => hx.2)
  obtain ⟨t, ht⟩ := hfin.isCompact.elim_finite_subcover U hU (sdiff_subset.trans hcov)
  classical
  refine ⟨insert i t, fun x hx => ?_⟩
  by_cases hxi : x ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hxi⟩
  · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (ht ⟨hx, hxi⟩)
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hxj⟩

theorem isCompact_coarse_iff {c : M} {K : Set M} (hc : c ∉ K) :
    IsCompact (X := Coarse M c) K ↔ IsCompact K := by
  constructor
  · intro hK
    apply isCompact_of_finite_subcover
    intro ι U hU hcov
    let V : ι → Set (Coarse M c) := fun i => U i \ {c}
    have hV : ∀ i, IsOpen (V i) := fun i =>
      ⟨(hU i).sdiff isClosed_singleton, fun h => (h.2 rfl).elim⟩
    have hcovV : K ⊆ ⋃ i, V i := by
      intro x hx
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
      exact mem_iUnion.mpr ⟨i, hi, fun h => hc ((mem_singleton_iff.mp h) ▸ hx)⟩
    obtain ⟨t, ht⟩ := hK.elim_finite_subcover V hV hcovV
    refine ⟨t, fun x hx => ?_⟩
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht hx)
    exact mem_iUnion₂.mpr ⟨i, hi, hxi.1⟩
  · intro hK
    apply isCompact_of_finite_subcover
    intro ι U hU hcov
    exact hK.elim_finite_subcover (fun i => (U i : Set M)) (fun i => (hU i).1) hcov

/-- The factor `Coarse M c` is co-sober when every proper nonempty compact `k`-irreducible
subset of `M` is a singleton. -/
theorem isCoSober_coarse
    (hirr : ∀ K : Set M, K.Nonempty → IsCompact K → K ≠ univ → IsKIrr K → ∃ q, K = {q})
    (c : M) : IsCoSoberSpace (Coarse M c) := by
  refine ⟨inferInstance, fun K hne hK _ hKirr => ?_⟩
  suffices h : ∃ q, K = {q} by
    obtain ⟨q, rfl⟩ := h
    exact existsUnique_of_eq_specLe (x := q) (by ext y; simp [specLe_iff_eq])
  by_cases hcK : c ∈ K
  · refine ⟨c, ?_⟩
    ext x
    refine ⟨fun hx => ?_, fun hx => (mem_singleton_iff.mp hx) ▸ hcK⟩
    by_contra hxc
    have hxc' : x ≠ c := hxc
    rcases hKirr {x} (K \ {x}) (singleton_nonempty x) isCompact_singleton
      (isSaturatedSet_of_t1Space _) ⟨c, hcK, fun h => hxc' (mem_singleton_iff.mp h).symm⟩
      (isCompact_of_mem ⟨hcK, fun h => hxc' (mem_singleton_iff.mp h).symm⟩)
      (isSaturatedSet_of_t1Space _)
      (by rw [union_sdiff_self, union_eq_right.mpr (singleton_subset_iff.mpr hx)]) with h | h
    · exact hxc' (mem_singleton_iff.mp (h ▸ hcK)).symm
    · exact (h ▸ hx : x ∈ K \ {x}).2 rfl
  · have hKM : IsCompact (X := M) K := (isCompact_coarse_iff (M := M) (c := c) (K := K) hcK).mp hK
    refine hirr K hne hKM (fun h => hcK (h ▸ mem_univ c)) ?_
    intro K₁ K₂ hn₁ hc₁ _ hn₂ hc₂ _ heq
    have h₁ : c ∉ K₁ := fun h => hcK (heq ▸ Or.inl h)
    have h₂ : c ∉ K₂ := fun h => hcK (heq ▸ Or.inr h)
    exact hKirr K₁ K₂ hn₁ ((isCompact_coarse_iff h₁).mpr hc₁) (isSaturatedSet_of_t1Space _)
      hn₂ ((isCompact_coarse_iff h₂).mpr hc₂) (isSaturatedSet_of_t1Space _) heq

/-- The two distinguished points. -/
def pt (a b : M) (i : Bool) : M := if i then a else b

/-- The two factors. -/
abbrev Fam (a b : M) : Bool → Type := fun i => Coarse M (pt a b i)

/-- The diagonal map. -/
def diag (a b : M) (x : M) : ∀ i, Fam a b i := fun _ => x

omit [T1Space M] in
theorem continuous_diag (a b : M) : Continuous (diag a b) :=
  continuous_pi fun i => continuous_toC (pt a b i)

theorem isInducing_diag {a b : M} (hab : a ≠ b) : IsInducing (diag a b) := by
  refine ⟨le_antisymm (continuous_iff_le_induced.mp (continuous_diag a b)) ?_⟩
  rw [TopologicalSpace.le_def]
  intro U hU
  rw [isOpen_induced_iff]
  refine ⟨{f | f true ∈ (U \ {a} : Set M)} ∪ {f | f false ∈ (U \ {b} : Set M)}, ?_, ?_⟩
  · have ht : Continuous fun f : (∀ i, Fam a b i) => f true := continuous_apply true
    have hf : Continuous fun f : (∀ i, Fam a b i) => f false := continuous_apply false
    have hoa : IsOpen (U \ {a} : Set (Coarse M (pt a b true))) :=
      ⟨hU.sdiff isClosed_singleton, fun h => (h.2 rfl).elim⟩
    have hob : IsOpen (U \ {b} : Set (Coarse M (pt a b false))) :=
      ⟨hU.sdiff isClosed_singleton, fun h => (h.2 rfl).elim⟩
    exact (ht.isOpen_preimage _ hoa).union (hf.isOpen_preimage _ hob)
  · ext x
    simp only [diag, mem_preimage, mem_union, mem_ofPred_eq]
    constructor
    · rintro (h | h) <;> exact h.1
    · intro hx
      by_cases hxa : x = a
      · exact Or.inr ⟨hx, fun hxb => hab (hxa ▸ hxb)⟩
      · exact Or.inl ⟨hx, hxa⟩

theorem not_coSober_pi [CompactSpace M] {a b : M} (hirrU : IsKIrr (univ : Set M)) (hab : a ≠ b) :
    ¬ IsCoSoberSpace (∀ i, Fam a b i) := by
  intro h
  have hind := isInducing_diag hab
  have hD : (range (diag a b)).Nonempty := ⟨_, mem_range_self a⟩
  have hDc : IsCompact (range (diag a b)) := isCompact_range (continuous_diag a b)
  have hDirr : IsKIrr (range (diag a b)) := by
    intro K₁ K₂ hn₁ hc₁ _ hn₂ hc₂ _ heq
    have h₁ : K₁ ⊆ range (diag a b) := heq ▸ subset_union_left
    have h₂ : K₂ ⊆ range (diag a b) := heq ▸ subset_union_right
    have hu : (univ : Set M) = diag a b ⁻¹' K₁ ∪ diag a b ⁻¹' K₂ := by
      rw [← preimage_union, ← heq, preimage_range]
    rcases hirrU _ _ (hn₁.preimage' h₁) (hind.isCompact_preimage' hc₁ h₁)
      (isSaturatedSet_of_t1Space _) (hn₂.preimage' h₂) (hind.isCompact_preimage' hc₂ h₂)
      (isSaturatedSet_of_t1Space _) hu with h | h
    · left; rw [← image_univ, h, image_preimage_eq_of_subset h₁]
    · right; rw [← image_univ, h, image_preimage_eq_of_subset h₂]
  obtain ⟨x, hx, -⟩ := h.2 _ hD hDc (isSaturatedSet_of_t1Space _) hDirr
  have ha : diag a b a ∈ {y | SpecLe x y} := hx ▸ mem_range_self a
  have hb : diag a b b ∈ {y | SpecLe x y} := hx ▸ mem_range_self b
  rw [mem_ofPred_eq, specLe_iff_eq] at ha hb
  exact hab (congrFun (ha.symm.trans hb) true)

open TopologyByExample in
/-- Verified resolution of TBE-OP-3497. -/
public theorem disproved : ¬ XuZhaoProductOfCoSoberIsCoSober := by
  intro h
  let d := MADSlicing.labelledFamily
  exact not_coSober_pi (M := VanDouwen.Space d) (a := (0 : ℕ)) (b := (1 : ℕ))
    (OpenProblems.Solutions.CoSober.VanDouwen.isKIrr_univ d) (show (0 : ℕ) ≠ 1 by decide)
    (h Bool (Fam (M := VanDouwen.Space d) (0 : ℕ) (1 : ℕ)) (fun i => isCoSober_coarse
      (fun _ hne hK hKu hirr =>
        OpenProblems.Solutions.CoSober.VanDouwen.eq_singleton_of_isKIrr d hne hK hKu
        hirr) _))

end TopologyByExample.OpenProblems.Solutions.TbeOp3497
