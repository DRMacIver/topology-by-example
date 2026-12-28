/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.Spaces.MooreLSpace.Space
import TopologyByExample.Spaces.PengWuPowers.Simultaneous
import TopologyByExample.Theorems.SparseTwin007

/-!
# An L-space in ZFC all of whose countable subsets are closed

For countable ordinals `α` and `β` let `y_β(α)` be the integer part of the value at `α` of the
column with index `β` in the construction of Peng and Wu if `α < β`, and let `β ↦ y_β(α)` be
injective on the ordinals below `α`. The set `X` of all rows `y_β` in the countable power
`ω^{ω₁}` of discrete spaces is

* hereditarily Lindelöf, by the usual argument with a right-separated sequence and a Δ-system:
  every finite pattern is realised on some member of an uncountable family of disjoint finite sets
  of coordinates by a later row from a given uncountable set;
* such that every countable subset is closed, since a coordinate above all indices in the subset
  separates it from any other point up to one point. In particular it is not separable.

This settles Nyikos's question on an L-space in which every countable subset is closed. Adding a
countable dense subset of `ω^{ω₁}` gives a perfectly normal separable space that is not
hereditarily separable.

## References

* J. T. Moore, *A solution to the L space problem*, J. Amer. Math. Soc. 19 (2006).
* Y. Peng and L. Wu, *A Lindelöf group with non-Lindelöf square*, Adv. Math. 325 (2018).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace Cardinal
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.OpenProblems.Resolved.RowSpaces

/-- Every finite pattern is realised on a tuple from each cofinal family of tuples, by a row with
later index from each unbounded set. -/
public def Realises (f : OmegaOne → OmegaOne → ℕ) : Prop :=
  ∀ (k : ℕ) (A : Set (Fin k → OmegaOne)) (B : Set OmegaOne),
    (∀ γ, ∃ a ∈ A, ∀ i, γ < a i) → (∀ a ∈ A, StrictMono a) → (∀ γ, ∃ b ∈ B, γ < b) →
    ∀ h : Fin k → ℕ, ∃ a ∈ A, ∃ b ∈ B, (∀ i, a i < b) ∧ ∀ i, f b (a i) = h i

/-- The rows of a matrix realising all patterns form a hereditarily Lindelöf space. -/
public theorem Realises.hereditarilyLindelof {f : OmegaOne → OmegaOne → ℕ} (hf : Realises f) :
    HereditarilyLindelofSpace (range f) := by
  classical
  by_contra hn
  obtain ⟨x, U, ho, hx, hs⟩ := exists_rightSeparated_of_not_hereditarilyLindelofSpace' hn
  have hinj := injective_of_rightSeparated hx hs
  choose a ha using fun b ↦ (x b).prop
  have hai : Function.Injective a := by
    intro b c he
    apply hinj
    exact Subtype.ext ((ha b).symm.trans ((congrArg f he).trans (ha c)))
  have cells (b : OmegaOne) : ∃ F : Finset OmegaOne, ∀ y : range f,
      (∀ i ∈ F, y.val i = (x b).val i) → y ∈ U b := by
    obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp (ho b)
    have hm := hx b
    rw [← he] at hm ⊢
    obtain ⟨F, W, hw, h⟩ := isOpen_pi_iff.mp hv _ hm
    exact ⟨F, fun y hy ↦ h fun i hi ↦ (hy i hi).symm ▸ (hw i hi).2⟩
  choose F hF using cells
  -- A Δ-system, with the index of the point added to its support.
  set G : OmegaOne → Finset OmegaOne := fun ξ ↦ insert (a ξ) (F ξ)
  have haG : ∀ ξ, a ξ ∈ G ξ := fun ξ ↦ Finset.mem_insert_self _ _
  have hGunc : ¬(G '' univ).Countable := fun hcount ↦ by
    have : (range a).Countable := (hcount.biUnion fun t _ ↦ t.finite_toSet.countable).mono
      (by rintro _ ⟨ξ, rfl⟩; exact mem_biUnion ⟨ξ, mem_univ _, rfl⟩ (haG ξ))
    have : Countable (range a) := this.to_subtype
    exact not_countable (α := OmegaOne) (hai.codRestrict mem_range_self).countable
  obtain ⟨S₀, -, hS₀, hG₀⟩ := exists_injOn_not_bddAbove G hGunc
  obtain ⟨S₁, hS₁₀, hS₁, R, hR⟩ := exists_indexed_deltaSystem hS₀ G hG₀
  set S₂ := S₁ \ a ⁻¹' R
  have hS₂ : ¬BddAbove S₂ :=
    not_bddAbove_diff hS₁ (R.finite_toSet.preimage hai.injOn).countable
  have hdisj : ∀ ξ ∈ S₂, ∀ η ∈ S₂, ∀ y, y ∈ G ξ \ R → y ∈ G η \ R → ξ = η := by
    intro ξ hξ η hη y hyξ hyη
    by_contra hne
    have : y ∈ G ξ ∩ G η := Finset.mem_inter.mpr ⟨(Finset.mem_sdiff.mp hyξ).1,
      (Finset.mem_sdiff.mp hyη).1⟩
    rw [hR ξ hξ.1 η hη.1 hne] at this
    exact (Finset.mem_sdiff.mp hyξ).2 this
  -- The size of the free part, the pattern on it and the values on the root are constant.
  obtain ⟨k, hS₃⟩ := exists_not_bddAbove_fiber hS₂ fun ξ ↦ (G ξ \ R).card
  set S₃ := S₂ ∩ (fun ξ ↦ (G ξ \ R).card) ⁻¹' {k}
  set e : OmegaOne → Fin k → OmegaOne := fun ξ i ↦
    if h : (G ξ \ R).card = k then (G ξ \ R).orderEmbOfFin h i else ⊥
  have he : ∀ ξ ∈ S₃, StrictMono (e ξ) ∧ ∀ y, y ∈ G ξ \ R ↔ ∃ i, e ξ i = y := by
    intro ξ hξ
    have h : (G ξ \ R).card = k := hξ.2
    have : e ξ = (G ξ \ R).orderEmbOfFin h := funext fun i ↦ dite_eq_left h
    rw [this]
    refine ⟨(G ξ \ R).orderEmbOfFin h |>.strictMono, fun y ↦ ?_⟩
    rw [← Finset.mem_coe, ← Finset.range_orderEmbOfFin _ h]
    rfl
  obtain ⟨p, hS₄⟩ := exists_not_bddAbove_fiber hS₃
    fun ξ ↦ (fun i ↦ (x ξ).val (e ξ i), fun r : R ↦ (x ξ).val r)
  set S₄ := S₃ ∩ (fun ξ ↦ (fun i ↦ (x ξ).val (e ξ i), fun r : R ↦ (x ξ).val r)) ⁻¹' {p}
  have hp₁ : ∀ ξ ∈ S₄, ∀ i, (x ξ).val (e ξ i) = p.1 i := fun ξ hξ i ↦
    congrFun (congrArg Prod.fst hξ.2) i
  have hp₂ : ∀ ξ ∈ S₄, ∀ r (hr : r ∈ R), (x ξ).val r = p.2 ⟨r, hr⟩ := fun ξ hξ r hr ↦
    congrFun (congrArg Prod.snd hξ.2) ⟨r, hr⟩
  -- The indices increase along the sequence.
  obtain ⟨S, hS₄', hS, hthin⟩ := exists_thin hS₄ a a fun γ ↦
    ((OmegaOne.countable_Iio γ).preimage hai)
  have hA : ∀ γ, ∃ t ∈ e '' S, ∀ i, γ < t i := by
    intro γ
    have hfail : (S ∩ {ξ | ¬∀ y ∈ G ξ \ R, γ < y}).Countable := by
      refine ((OmegaOne.countable_Iic γ).biUnion fun y _ ↦
        (show {ξ | ξ ∈ S₂ ∧ y ∈ G ξ \ R}.Subsingleton from
          fun ξ hξ η hη ↦ hdisj ξ hξ.1 η hη.1 y hξ.2 hη.2).countable).mono ?_
      rintro ξ ⟨hξ, hfa⟩
      push Not at hfa
      obtain ⟨y, hy, hyγ⟩ := hfa
      exact mem_biUnion (x := y) hyγ ⟨(hS₄' hξ).1.1, hy⟩
    obtain ⟨ξ, hξ, hξ'⟩ := nonempty_of_not_bddAbove (not_bddAbove_diff hS hfail)
    have hP : ∀ y ∈ G ξ \ R, γ < y := by
      by_contra h
      exact hξ' ⟨hξ, h⟩
    exact ⟨e ξ, ⟨ξ, hξ, rfl⟩, fun i ↦ hP _ (((he ξ (hS₄' hξ).1).2 _).mpr ⟨i, rfl⟩)⟩
  have hB : ∀ γ, ∃ b ∈ a '' S, γ < b := by
    intro γ
    obtain ⟨ξ, hξ, hξ'⟩ := nonempty_of_not_bddAbove
      (not_bddAbove_diff hS ((OmegaOne.countable_Iic γ).preimage hai))
    exact ⟨a ξ, ⟨ξ, hξ, rfl⟩, not_le.mp hξ'⟩
  obtain ⟨_, ⟨ξ, hξ, rfl⟩, _, ⟨η, hη, rfl⟩, hlt, hv⟩ := hf k (e '' S) (a '' S) hA
    (by rintro _ ⟨ξ, hξ, rfl⟩; exact (he ξ (hS₄' hξ).1).1) hB p.1
  have hξ₄ := hS₄' hξ
  have hη₄ := hS₄' hη
  have hmem : x η ∈ U ξ := by
    refine hF ξ (x η) fun i hi ↦ ?_
    by_cases hir : i ∈ R
    · rw [hp₂ ξ hξ₄ i hir, hp₂ η hη₄ i hir]
    · obtain ⟨j, rfl⟩ := ((he ξ hξ₄.1).2 i).mp
        (Finset.mem_sdiff.mpr ⟨Finset.mem_insert_of_mem hi, hir⟩)
      rw [hp₁ ξ hξ₄ j, ← hv j, ha]
  obtain ⟨j, hj⟩ := ((he ξ hξ₄.1).2 (a ξ)).mp
    (Finset.mem_sdiff.mpr ⟨haG ξ, fun h ↦ hξ₄.1.1.2 h⟩)
  have hltη : a ξ < a η := hj ▸ hlt j
  rcases lt_trichotomy ξ η with h | h | h
  · exact hs ξ η h hmem
  · exact lt_irrefl _ (h ▸ hltη)
  · exact lt_asymm hltη (hthin η hη ξ hξ h)

/-- There is a matrix of natural numbers that realises all finite patterns and whose column `α`
is injective on the rows with index below `α`. -/
public theorem exists_rows : ∃ f : OmegaOne → OmegaOne → ℕ,
    Realises f ∧ ∀ α, InjOn (fun β ↦ f β α) (Iio α) := by
  choose g hg using fun α : OmegaOne ↦
    countable_iff_exists_injOn.mp (OmegaOne.countable_Iio α)
  refine ⟨fun β α ↦ if β < α then g α β else ⌊PengWuPowers.column 1 β α⌋₊, ?_, ?_⟩
  · intro k A B hA hm hB h
    have ho (i : Fin k) : IsOpen {x : Fin 1 → ℝ | x 0 ∈ Ioo (h i : ℝ) (h i + 1)} :=
      isOpen_Ioo.preimage (continuous_apply 0)
    have hs (a : OmegaOne) : PengWuPowers.sample (fun _ : Fin 1 ↦ PengWuPowers.unit) a =
        fun _ ↦ 1 := rfl
    obtain ⟨a, ha, _, ⟨b, hb, rfl⟩, hab, hu⟩ := PengWuPowers.simultaneous (n := 1) (l := 0) hA
      (B := (fun b (_ : Fin 1) ↦ b) '' B)
      (fun γ ↦ by
        obtain ⟨b, hb, h⟩ := hB γ
        exact ⟨_, mem_image_of_mem _ hb, fun _ ↦ h⟩) hm
      (by rintro _ - i j h; exact absurd h (by omega))
      (fun _ _ ↦ PengWuPowers.unit) _ ho (by
        intro a _ i
        refine ⟨fun _ ↦ h i + 1 / 2, ⟨by norm_num, by norm_num⟩, ?_⟩
        have : (fun _ ↦ h i + 1 / 2 : Fin 1 → ℝ) = (h i + 1 / 2 : ℝ) • fun _ ↦ (1 : ℝ) := by
          funext j
          simp
        rw [this]
        exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨0, hs _⟩))
    refine ⟨a, ha, b, hb, hab, fun i ↦ ?_⟩
    have hi := hu i
    have he : (∑ _ : Fin 1, PengWuPowers.column 1 b (a i) • fun _ : Fin 1 ↦ (1 : ℝ)) 0 =
        PengWuPowers.column 1 b (a i) := by simp
    simp only [hs, mem_ofPred_eq] at hi
    rw [he] at hi
    change (if b < a i then _ else _) = _
    rw [ite_eq_right (not_lt.mpr (hab i).le)]
    exact (Nat.floor_eq_iff ((Nat.cast_nonneg _).trans hi.1.le)).mpr ⟨hi.1.le, hi.2⟩
  · intro α β hβ γ hγ he
    simp only [ite_eq_left (mem_Iio.mp hβ), ite_eq_left (mem_Iio.mp hγ)] at he
    exact hg α hβ hγ he

/-- Countable sets of rows are closed, if every column is injective on the earlier rows. -/
public theorem isClosed_of_countable {f : OmegaOne → OmegaOne → ℕ}
    (hf : ∀ α, InjOn (fun β ↦ f β α) (Iio α)) {C : Set (range f)} (hC : C.Countable) :
    IsClosed C := by
  choose r hr using fun x : range f ↦ x.prop
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hC.image r)
  let i := Order.succ (max b (r x))
  refine ⟨{y | y.val i = x.val i}, ?_, (isOpen_discrete ({x.val i} : Set ℕ)).preimage
    (show Continuous (fun y : range f ↦ y.val i) from
      (continuous_apply i).comp continuous_subtypeVal), rfl⟩
  intro y hy hyC
  change y.val i = x.val i at hy
  rw [← hr y, ← hr x] at hy
  have he := hf i (mem_Iio.mpr (Order.lt_succ_of_le
    ((hb (mem_image_of_mem _ hyC)).trans (le_max_left _ _))))
    (mem_Iio.mpr (Order.lt_succ_of_le (le_max_right _ _))) hy
  exact hx ((show y = x from Subtype.ext ((hr y).symm.trans ((congrArg f he).trans (hr x)))) ▸ hyC)

/-- The space of rows is not separable. -/
public theorem not_separable {f : OmegaOne → OmegaOne → ℕ}
    (hf : ∀ α, InjOn (fun β ↦ f β α) (Iio α)) : ¬SeparableSpace (range f) := by
  intro hs
  have hinj : Function.Injective f := by
    intro a b he
    exact hf (Order.succ (max a b)) (mem_Iio.mpr (Order.lt_succ_of_le (le_max_left _ _)))
      (mem_Iio.mpr (Order.lt_succ_of_le (le_max_right _ _))) (congrFun he _)
  obtain ⟨D, hd, hdense⟩ := exists_countable_dense (range f)
  have he : D = Set.univ := (isClosed_of_countable hf hd).closure_eq.symm.trans hdense.closure_eq
  have ht : Countable (range f) := countable_univ_iff.mp (he ▸ hd)
  exact not_countable (α := OmegaOne) (Function.Injective.countable
    (f := rangeFactorization f) fun _ _ h' ↦ hinj (congrArg Subtype.val h'))

/-- Nyikos's Problem A, second part: in ZFC there is a regular hereditarily Lindelöf
non-separable space in which every countable subset is closed. -/
public theorem op2585 : PearlTopologyProceedings2.NyikosSurveyALSpaceCountableSubsetsClosedZfc := by
  obtain ⟨f, hf, hi⟩ := exists_rows
  exact ⟨range f, inferInstance, inferInstance, inferInstance, hf.hereditarilyLindelof,
    not_separable hi, fun _ hC ↦ isClosed_of_countable hi hC⟩

/-- The union of a hereditarily Lindelöf set and a countable set is hereditarily Lindelöf. -/
private theorem union_countable {X : Type} [TopologicalSpace X] {A D : Set X}
    (hA : HereditarilyLindelofSpace A) (hD : D.Countable) :
    HereditarilyLindelofSpace (A ∪ D : Set X) := by
  have hA' : ∀ t ⊆ A, IsLindelof t := by
    intro t ht
    have := HereditarilyLindelofSpace.isLindelof (Subtype.val ⁻¹' t : Set A)
    have h' := this.image continuous_subtypeVal
    rwa [Subtype.image_preimage_coe, inter_eq_right.mpr ht] at h'
  refine ⟨fun t _ ↦ ?_⟩
  have hi : IsLindelof (Subtype.val '' t : Set X) := by
    have : (Subtype.val '' t : Set X) = (Subtype.val '' t ∩ A) ∪ (Subtype.val '' t ∩ D) := by
      rw [← inter_union_distrib_left, inter_eq_left.mpr]
      rintro _ ⟨x, -, rfl⟩
      exact x.prop
    rw [this]
    exact (hA' _ inter_subset_right).union (hD.mono inter_subset_right).isLindelof
  exact IsInducing.subtypeVal.isLindelof_iff.mpr hi

/-- In ZFC there is a perfectly normal separable space that is not hereditarily separable. -/
public theorem op9045 : FrontierMined.Curated100Frontier9045 := by
  obtain ⟨f, hf, hi⟩ := exists_rows
  have : SeparableSpace (OmegaOne → ℕ) := by
    have h : #OmegaOne ≤ #(ℕ → Bool) := by
      have h' : #OmegaOne = ℵ₁ := by
        change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
        rw [Cardinal.mk_toType, Ordinal.card_omega]
      rw [h']
      simpa using aleph_one_le_continuum
    obtain ⟨e⟩ := h
    exact OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective
  obtain ⟨D, hD, hd⟩ := exists_countable_dense (OmegaOne → ℕ)
  have hHL := union_countable hf.hereditarilyLindelof hD
  refine ⟨(range f ∪ D : Set (OmegaOne → ℕ)), inferInstance,
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace, ?_, fun h ↦ ?_⟩
  · refine ⟨⟨Subtype.val ⁻¹' D, hD.preimage Subtype.val_injective, ?_⟩⟩
    rw [Subtype.dense_iff]
    intro x _
    rw [Subtype.image_preimage_coe, inter_eq_right.mpr subset_union_right]
    exact hd x
  · have := h.out (Subtype.val ⁻¹' range f)
    let g : (Subtype.val ⁻¹' range f : Set (range f ∪ D : Set (OmegaOne → ℕ))) → range f :=
      fun x ↦ ⟨x.val.val, x.prop⟩
    have hg : Continuous g :=
      (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
    have hs : Function.Surjective g := fun x ↦ ⟨⟨⟨x.val, Or.inl x.prop⟩, x.prop⟩, rfl⟩
    exact not_separable hi (hs.denseRange.separableSpace hg)

end TopologyByExample.OpenProblems.Resolved.RowSpaces
