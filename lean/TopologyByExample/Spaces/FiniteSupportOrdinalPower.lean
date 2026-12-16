/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOneTimesSuccessor
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.Category

/-!
# The finite-support subspace of the countable power of the closed ordinal interval

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped OnePoint

namespace TopologyByExample.FiniteSupportOrdinalPower

/-- The closed interval of ordinals from zero to the first uncountable ordinal. -/
abbrev Coord := OnePoint OmegaOne

/-- The distinguished coordinate value is the least ordinal. -/
noncomputable def base : Coord := ((⊥ : OmegaOne) : Coord)

/-- Sequences eventually equal to the ordinal zero, with the subspace topology. -/
def Space := {x : ℕ → Coord // ∃ n, ∀ i ≥ n, x i = base}

instance : TopologicalSpace Space := inferInstanceAs (TopologicalSpace (Subtype _))

/-- A sequence is eventually zero exactly when its nonzero support is finite. -/
theorem eventually_base_iff_finite (x : ℕ → Coord) :
    (∃ n, ∀ i ≥ n, x i = base) ↔ {i | x i ≠ base}.Finite := by
  constructor
  · rintro ⟨n, hn⟩
    exact (finite_Iio n).subset fun i hi ↦ lt_of_not_ge fun h ↦ hi (hn i h)
  · intro h
    obtain ⟨b, hb⟩ := h.bddAbove
    exact ⟨b + 1, fun i hi ↦ by
      by_contra hne
      exact (Nat.lt_of_succ_le hi).not_ge (hb (show i ∈ {j | x j ≠ base} from hne))⟩

/-- Evaluation at a coordinate. -/
def ev (i : ℕ) (x : Space) : Coord := x.val i

/-- Evaluation is continuous. -/
theorem continuous_ev (i : ℕ) : Continuous (ev i) :=
  (continuous_apply i).comp continuous_subtypeVal

/-- A tuple supported on the first `n` coordinates. -/
noncomputable def pad (n : ℕ) (v : Fin n → Coord) : Space :=
  ⟨fun i ↦ if h : i < n then v ⟨i, h⟩ else base,
    n, fun _ hi ↦ dite_eq_right (Nat.not_lt.mpr hi)⟩

/-- Padding finite tuples by zeros is continuous. -/
theorem continuous_pad (n : ℕ) : Continuous (pad n) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  by_cases h : i < n
  · simpa only [h, ↓reduceDIte] using continuous_apply (A := fun _ : Fin n ↦ Coord) ⟨i, h⟩
  · simp only [h, ↓reduceDIte]
    exact continuous_const

/-- The compact stage of points supported below `n`. -/
noncomputable def stage (n : ℕ) : Set Space := range (pad n)

/-- Membership in a finite stage is equivalent to vanishing on the tail. -/
theorem mem_stage {x : Space} {n : ℕ} : x ∈ stage n ↔ ∀ i ≥ n, ev i x = base := by
  constructor
  · rintro ⟨v, rfl⟩ i hi
    exact dite_eq_right (Nat.not_lt.mpr hi)
  · intro h
    refine ⟨fun i ↦ ev i x, Subtype.ext (funext fun i ↦ ?_)⟩
    change (if _ : i < n then _ else _) = _
    split_ifs with hi
    · rfl
    · exact (h i (Nat.le_of_not_lt hi)).symm

/-- Each finite stage is compact. -/
theorem isCompact_stage (n : ℕ) : IsCompact (stage n) := isCompact_range (continuous_pad n)

/-- The stages exhaust the finite-support space. -/
theorem iUnion_stage : ⋃ n, stage n = univ := by
  apply eq_univ_of_forall
  intro x
  obtain ⟨n, hn⟩ := x.property
  exact mem_iUnion.mpr ⟨n, mem_stage.mpr hn⟩

instance : SigmaCompactSpace Space := ⟨stage, isCompact_stage, iUnion_stage⟩

instance : T2Space Space := inferInstanceAs (T2Space (Subtype _))

instance : ZeroDimensionalSpace Space :=
  zeroDimensionalSpace_of_isInducing (f := (Subtype.val : Space → ℕ → Coord))
    ⟨rfl⟩

/-- A single varying coordinate, the rest zero. -/
noncomputable def axis (a : Coord) : Space := pad 1 (fun _ ↦ a)

/-- The first coordinate recovers an axis point. -/
theorem ev_axis (a : Coord) : ev 0 (axis a) = a := rfl

/-- The axis map is continuous. -/
theorem continuous_axis : Continuous axis :=
  (continuous_pad 1).comp (continuous_pi fun _ ↦ continuous_id)

/-- The first coordinate exhibits the axis as a retract. -/
theorem leftInverse_axis : Function.LeftInverse (ev 0) axis := ev_axis

instance : Nontrivial Space := leftInverse_axis.injective.nontrivial

/-- A continuous retract of the finite-support space fails sequentiality. -/
theorem not_sequentialSpace : ¬ SequentialSpace Space := by
  intro _
  have hq : IsQuotientMap (ev 0) := by
    refine ⟨isCoinducing_iff.mpr fun U ↦ ⟨fun h ↦ ?_, fun h ↦ h.preimage (continuous_ev 0)⟩,
      leftInverse_axis.surjective⟩
    exact h.preimage continuous_axis
  exact OmegaOnePlusOne.not_sequentialSpace hq.sequentialSpace

/-- The first coordinate maps onto a space which violates the countable chain condition. -/
theorem not_countableChainCondition :
    ¬ ∀ O : Set (Set Space), (∀ U ∈ O, IsOpen U ∧ U.Nonempty) →
      O.PairwiseDisjoint id → O.Countable := by
  intro h
  exact OmegaOne.not_countableChainCondition (ccc_of_isOpenEmbedding OnePoint.isOpenEmbedding_coe
    (ccc_of_continuous_surjective (continuous_ev 0) leftInverse_axis.surjective h))

/-- The product of the first two ordinal coordinates, with all other entries zero. -/
noncomputable def twoAxes (p : Coord × Coord) : Space :=
  pad 2 (fun i ↦ if i.val = 0 then p.1 else p.2)

private theorem continuous_twoAxes : Continuous twoAxes := by
  apply (continuous_pad 2).comp (continuous_pi fun i ↦ ?_)
  by_cases h : i.val = 0 <;> simp only [h, ↓reduceIte]
  · exact continuous_fst
  · exact continuous_snd

private theorem embedding_twoAxes : IsEmbedding twoAxes :=
  (show Function.LeftInverse (fun x ↦ (ev 0 x, ev 1 x)) twoAxes from fun _ ↦ rfl).isEmbedding
    ((continuous_ev 0).prodMk (continuous_ev 1)) continuous_twoAxes

/-- The first two coordinates contain the nonnormal product of the open and closed ordinal rays. -/
theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace Space := by
  intro _
  let h := embedding_twoAxes.comp (OnePoint.isOpenEmbedding_coe.isEmbedding.prodMap
    (IsEmbedding.id (X := Coord)))
  let _ := h.isInducing.completelyNormalSpace
  exact OmegaOneTimesSuccessor.not_normalSpace inferInstance

/-- Modify a single coordinate to the greatest ordinal. -/
noncomputable def perturb (x : Space) (n : ℕ) : Space :=
  ⟨Function.update x.val n ∞, by
    obtain ⟨k, hk⟩ := x.property
    refine ⟨max k (n + 1), fun i hi ↦ ?_⟩
    rw [Function.update_of_ne (by omega : i ≠ n)]
    exact hk i (by omega)⟩

/-- Moving the modified coordinate towards infinity gives convergence in the product topology. -/
theorem tendsto_perturb (x : Space) : Tendsto (perturb x) atTop (𝓝 x) := by
  apply tendsto_subtype_rng.mpr
  apply tendsto_pi_nhds.mpr
  intro i
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_gt_atTop i] with n hn
  exact (Function.update_of_ne hn.ne _ _).symm

/-- The finite stages have empty interior. -/
theorem nowhereDense_stage (n : ℕ) : IsNowhereDense (stage n) := by
  rw [IsNowhereDense, (isCompact_stage n).isClosed.closure_eq]
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  have he : ∀ᶠ i in atTop, perturb x i ∈ stage n :=
    (tendsto_perturb x) (mem_interior_iff_mem_nhds.mp hx)
  obtain ⟨i, hi, hi'⟩ := (he.and (eventually_ge_atTop n)).exists
  have h := mem_stage.mp hi i hi'
  simp [ev, perturb, base] at h

/-- The finite-support space is meagre in itself. -/
theorem isMeagre_univ : IsMeagre (univ : Set Space) := by
  rw [← iUnion_stage]
  exact isMeagre_iUnion (fun n ↦ (nowhereDense_stage n).isMeagre)

/-- A sequence of single-coordinate perturbations witnesses failure of sequential discreteness. -/
theorem not_sequentiallyDiscreteSpace : ¬ SequentiallyDiscreteSpace Space := by
  intro h
  let x := axis base
  obtain ⟨n, hn⟩ := (h.eventually_eq_of_tendsto _ _ (tendsto_perturb x)).exists
  have he := congrArg (ev n) hn
  simp [ev, perturb, x, axis, pad, base] at he

private theorem isOpen_base : IsOpen ({base} : Set Coord) := by
  simpa only [base, image_singleton] using
    OnePoint.isOpen_image_coe.mpr (SuccOrder.isOpen_singleton_bot (α := OmegaOne))

/-- Every finite-support sequence has a zero coordinate. -/
theorem exists_zero (x : Space) : ∃ i, ev i x = base := by
  obtain ⟨n, hn⟩ := x.property
  exact ⟨n, hn n le_rfl⟩

/-- The first coordinate at which a finite-support sequence is zero. -/
noncomputable def firstZero (x : Space) : ℕ := by
  classical
  exact Nat.find (exists_zero x)

private theorem firstZero_eq (x : Space) (m : ℕ) :
    firstZero x = m ↔ ev m x = base ∧ ∀ i < m, ev i x ≠ base := by
  classical
  exact Nat.find_eq_iff (exists_zero x)

/-- The first-zero index varies continuously, since zero is clopen. -/
theorem continuous_firstZero : Continuous firstZero := by
  apply continuous_discrete_rng.mpr
  intro m
  have he : firstZero ⁻¹' {m} =
      ev m ⁻¹' {base} ∩ ⋂ i ∈ Finset.range m, (ev i ⁻¹' {base})ᶜ := by
    ext x
    simp [firstZero_eq, mem_preimage]
  rw [he]
  exact (isOpen_base.preimage (continuous_ev m)).inter
    (isOpen_biInter_finset fun i _ ↦ (isClosed_singleton.preimage (continuous_ev i)).isOpen_compl)

/-- Every natural number is the first zero of a suitable finite-support sequence. -/
theorem surjective_firstZero : Function.Surjective firstZero := by
  intro m
  refine ⟨pad m (fun _ ↦ ∞), (firstZero_eq _ _).mpr ⟨?_, ?_⟩⟩
  · simp [ev, pad]
  · intro i hi
    simp [ev, pad, hi, base]

/-- The first-zero map is a continuous surjection onto the discrete natural numbers. -/
theorem continuous_surjective_firstZero : Continuous firstZero ∧ Function.Surjective firstZero :=
  ⟨continuous_firstZero, surjective_firstZero⟩

/-- A coarser metrizable topology would embed the nonmetrizable compact ordinal axis. -/
theorem not_submetrizableSpace : ¬ SubmetrizableSpace Space := by
  rintro ⟨t, ht, hm⟩
  have hcts : @Continuous Coord Space _ t axis :=
    ⟨fun U hU ↦ @Continuous.isOpen_preimage Coord Space _ instTopologicalSpaceSpace axis
      continuous_axis U (ht U hU)⟩
  let _ : TopologicalSpace Space := t
  let _ : MetrizableSpace Space := hm
  let _ := (hcts.isClosedEmbedding leftInverse_axis.injective).isEmbedding.metrizableSpace
  exact OmegaOnePlusOne.not_firstCountableTopology inferInstance

open Cardinal in
/-- The space has cardinality aleph one. -/
theorem cardinality : #Space = aleph 1 := by
  have hc : #Coord = aleph 1 := by
    change #(Option OmegaOne) = _
    rw [mk_option, OrdinalCardinalities.omegaOne,
      add_eq_left (aleph0_le_aleph _) (one_le_aleph0.trans (aleph0_le_aleph _))]
  rw [← hc]
  apply le_antisymm _ (mk_le_of_injective leftInverse_axis.injective)
  let f (l : List Coord) := pad l.length l.get
  have hs : Function.Surjective f := by
    intro x
    obtain ⟨n, hn⟩ := x.property
    refine ⟨List.ofFn (fun i : Fin n ↦ ev i x), Subtype.ext (funext fun i ↦ ?_)⟩
    by_cases hi : i < n
    · simp [f, pad, List.get_eq_getElem, hi, ev]
    · simp [f, pad, hi, hn i (Nat.le_of_not_lt hi)]
  exact (mk_le_of_surjective hs).trans_eq (mk_list_eq_mk Coord)

end TopologyByExample.FiniteSupportOrdinalPower
