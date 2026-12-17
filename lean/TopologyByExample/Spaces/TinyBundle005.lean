/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.Bounded
public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.Data.List.OfFn
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Logic.Equiv.List
public import Mathlib.Order.Filter.CountablyGenerated
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Topology.Algebra.FilterBasis
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Instances.Irrational
public import Mathlib.Topology.Instances.RatLemmas
public import Mathlib.Topology.Irreducible
public import Mathlib.Topology.Order.Real
public import Mathlib.Topology.Separation.NotNormal
public import TopologyByExample.Spaces.Ellentuck
public import TopologyByExample.Spaces.SparseTwin006
public import TopologyByExample.Spaces.TinyBundle003
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.TinyBundle009

/-!
# `TopologyByExample.Spaces.TinyBundle005`

Antichain bundle of 6 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.EllentuckAlmostDisjoint
section _Consolidated_001

/-!
# Almost disjoint branches in the Ellentuck space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.Ellentuck

/-- The first n bits of a binary sequence. -/
def bitPrefix (x : ℕ → Bool) (n : ℕ) : List Bool := List.ofFn (fun i : Fin n ↦ x i)

/-- Code a finite binary bitPrefix by a natural number. -/
def prefixCode (x : ℕ → Bool) (n : ℕ) : ℕ := Encodable.encode (bitPrefix x n)

/-- Prefix codes remember their lengths. -/
theorem prefixCode_length {x y : ℕ → Bool} {m n : ℕ}
    (h : prefixCode x m = prefixCode y n) : m = n := by
  have he : bitPrefix x m = bitPrefix y n := Encodable.encode_injective h
  simpa [bitPrefix] using congrArg List.length he

/-- The codes along one branch are distinct. -/
theorem prefixCode_injective (x : ℕ → Bool) : Function.Injective (prefixCode x) :=
  fun _ _ h ↦ prefixCode_length h

/-- An infinite set of codes along one binary branch. -/
def branch (x : ℕ → Bool) : Ellentuck :=
  ⟨range (prefixCode x), Set.infinite_range_of_injective (prefixCode_injective x)⟩

/-- Equal bitPrefix codes agree at every earlier coordinate. -/
theorem prefixCode_agree {x y : ℕ → Bool} {m n k : ℕ}
    (h : prefixCode x m = prefixCode y n) (hk : k < m) : x k = y k := by
  have he := prefixCode_length h
  subst n
  have hl : bitPrefix x m = bitPrefix y m := Encodable.encode_injective h
  have hb := congrArg (fun l : List Bool ↦ l[k]?) hl
  simpa [bitPrefix, hk] using hb

/-- Different branches have finite intersection. -/
theorem finite_inter_branch {x y : ℕ → Bool} (hxy : x ≠ y) :
    (val (branch x) ∩ val (branch y)).Finite := by
  classical
  obtain ⟨k, hk⟩ := Function.ne_iff.mp hxy
  apply ((finite_Iic k).image (prefixCode x)).subset
  rintro a ⟨⟨m, rfl⟩, ⟨n, hn⟩⟩
  refine ⟨m, ?_, rfl⟩
  exact le_of_not_gt fun hkm ↦ hk (prefixCode_agree hn.symm hkm)

/-- Infinite reservoirs with finite intersection give disjoint basic sets. -/
theorem disjoint_basic_of_finite_inter {A B : Set ℕ} (h : (A ∩ B).Finite) :
    Disjoint (basic ∅ A) (basic ∅ B) := by
  apply Set.disjoint_left.mpr
  intro C hCA hCB
  exact (infinite_val C) (h.subset (subset_inter hCA.2 hCB.2))

/-- The branch neighborhoods are pairwise disjoint and nonempty. -/
theorem pairwise_disjoint_branch_basic :
    Pairwise (fun x y : ℕ → Bool ↦ Disjoint (basic ∅ (val (branch x)))
      (basic ∅ (val (branch y)))) :=
  fun _ _ h ↦ disjoint_basic_of_finite_inter (finite_inter_branch h)

/-- The Ellentuck space has uncountably many disjoint nonempty open sets. -/
theorem not_countableChainCondition :
    ¬ ∀ S : Set (Set Ellentuck), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  classical
  intro h
  let f : (ℕ → Bool) → Set Ellentuck := fun x ↦ basic ∅ (val (branch x))
  have hne (x : ℕ → Bool) : (f x).Nonempty := ⟨branch x, by simp [f, basic]⟩
  have hfi : Function.Injective f := by
    intro x y he
    by_contra hxy
    have hd := pairwise_disjoint_branch_basic hxy
    obtain ⟨B, hB⟩ := hne x
    have hBy : B ∈ f y := by rw [← he]; exact hB
    exact Set.disjoint_left.mp hd hB hBy
  have hc := h (range f) (by
    rintro _ ⟨x, rfl⟩
    exact ⟨isOpen_basic _ _, hne x⟩) (by
      rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hxy
      exact pairwise_disjoint_branch_basic (fun he ↦ hxy (congrArg f he)))
  have hcu : (univ : Set (ℕ → Bool)).Countable :=
    countable_of_injective_of_countable_image hfi.injOn (by simpa only [image_univ] using hc)
  have hcount : Countable (ℕ → Bool) := countable_univ_iff.mp hcu
  have hle := @Cardinal.mk_le_aleph0 (ℕ → Bool) hcount
  rw [← Cardinal.power_def, Cardinal.mk_bool, Cardinal.mk_nat,
    Cardinal.two_power_aleph0] at hle
  exact (not_le_of_gt Cardinal.aleph0_lt_continuum) hle

end TopologyByExample.Ellentuck
end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.EllentuckNormality
section _Consolidated_002

/-!
# A closed separable nonnormal subspace of the Ellentuck space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample.Ellentuck

/-- The fixed odd part of the reservoirs. -/
def odds : Set ℕ := {k | k % 2 = 1}

/-- The fixed odd part is infinite. -/
theorem infinite_odds : odds.Infinite := by
  apply (Set.infinite_range_of_injective
    (show Function.Injective (fun n : ℕ ↦ 2 * n + 1) from by intro a b h; dsimp at h; omega)).mono
  rintro _ ⟨n, rfl⟩
  change (2 * n + 1) % 2 = 1
  omega

/-- The subspace of all reservoirs containing every odd number. -/
def oddSupersets : Set Ellentuck := {B | odds ⊆ val B}

/-- The supersets subspace is closed. -/
theorem isClosed_oddSupersets : IsClosed oddSupersets := by
  apply isOpen_compl_iff.mp
  intro B hB
  refine ⟨∅, by simp, ?_⟩
  intro C hC hCF
  exact hB (hCF.trans hC.2)

/-- Add a finite set to the fixed odd part. -/
def finiteExtension (s : Finset ℕ) : oddSupersets :=
  ⟨⟨odds ∪ (s : Set ℕ), infinite_odds.mono subset_union_left⟩, subset_union_left⟩

/-- Finite extensions of the odd part are dense in its supersets subspace. -/
theorem dense_finiteExtension : Dense (range finiteExtension) := by
  apply dense_iff_inter_open.mpr
  intro U hU ⟨B, hBU⟩
  obtain ⟨V, hVo, hVU⟩ := isOpen_induced_iff.mp hU
  have hBV : B.val ∈ V := by
    change B ∈ Subtype.val ⁻¹' V
    rw [hVU]
    exact hBU
  obtain ⟨s, hs, hsV⟩ := hVo B.val hBV
  refine ⟨finiteExtension s, ?_, mem_range_self s⟩
  rw [← hVU]
  apply hsV
  exact ⟨subset_union_right, union_subset B.property hs⟩

/-- The supersets subspace is separable. -/
instance : SeparableSpace oddSupersets :=
  ⟨⟨range finiteExtension, countable_range _, dense_finiteExtension⟩⟩

/-- Choose exactly one element of each even pair, retaining all odds. -/
def choiceReservoir (x : ℕ → Bool) : Ellentuck :=
  ⟨odds ∪ range (fun n ↦ 4 * n + if x n then 2 else 0), infinite_odds.mono subset_union_left⟩

/-- The zero choice in a pair belongs exactly when the corresponding bit is false. -/
theorem zero_mem_choice (x : ℕ → Bool) (n : ℕ) :
    4 * n ∈ val (choiceReservoir x) ↔ x n = false := by
  change (4 * n ∈ odds ∪ range (fun m ↦ 4 * m + if x m then 2 else 0)) ↔ _
  constructor
  · rintro (h | ⟨m, hm⟩)
    · change (4 * n) % 2 = 1 at h; omega
    · dsimp at hm
      split_ifs at hm with hx
      · omega
      · have : m = n := by omega
        simpa [this] using hx
  · intro hx
    exact Or.inr ⟨n, by simp [hx]⟩

/-- The other choice in a pair belongs exactly when the bit is true. -/
theorem two_mem_choice (x : ℕ → Bool) (n : ℕ) :
    4 * n + 2 ∈ val (choiceReservoir x) ↔ x n = true := by
  change (4 * n + 2 ∈ odds ∪ range (fun m ↦ 4 * m + if x m then 2 else 0)) ↔ _
  constructor
  · rintro (h | ⟨m, hm⟩)
    · change (4 * n + 2) % 2 = 1 at h; omega
    · dsimp at hm
      split_ifs at hm with hx
      · have : m = n := by omega
        simpa [this] using hx
      · omega
  · intro hx
    exact Or.inr ⟨n, by simp [hx]⟩

/-- The closed family whose even pairs each contain precisely one choice. -/
def choiceFamily : Set Ellentuck :=
  {B | B ∈ oddSupersets ∧ ∀ n, (4 * n ∈ val B ↔ 4 * n + 2 ∉ val B)}

/-- Binary choice reservoirs belong to the family. -/
theorem choiceReservoir_mem (x : ℕ → Bool) : choiceReservoir x ∈ choiceFamily := by
  refine ⟨subset_union_left, fun n ↦ ?_⟩
  rw [zero_mem_choice, two_mem_choice]
  cases x n <;> simp

/-- The family is closed: a finite stem witnesses failure of the choice conditions. -/
theorem isClosed_choiceFamily : IsClosed choiceFamily := by
  classical
  apply isOpen_compl_iff.mp
  intro B hB
  by_cases ho : B ∈ oddSupersets
  · have hn : ∃ n, ¬ (4 * n ∈ val B ↔ 4 * n + 2 ∉ val B) := by
      by_contra! h
      exact hB ⟨ho, h⟩
    obtain ⟨n, hn⟩ := hn
    by_cases hzero : 4 * n ∈ val B
    · have htwo : 4 * n + 2 ∈ val B := by tauto
      refine ⟨{4 * n, 4 * n + 2}, ?_, ?_⟩
      · intro k hk
        simp only [Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton] at hk
        rcases hk with rfl | rfl <;> assumption
      · intro C hC hCD
        exact ((hCD.2 n).mp (hC.1 (by simp))) (hC.1 (by simp))
    · have htwo : 4 * n + 2 ∉ val B := by tauto
      refine ⟨∅, by simp, ?_⟩
      intro C hC hCD
      exact hzero (hC.2 ((hCD.2 n).mpr (fun hk ↦ htwo (hC.2 hk))))
  · refine ⟨∅, by simp, ?_⟩
    intro C hC hCD
    exact ho (hCD.1.trans hC.2)

/-- Two members of the family cannot be properly included in one another. -/
theorem choiceFamily_antichain {B C : Ellentuck} (hB : B ∈ choiceFamily)
    (hC : C ∈ choiceFamily) (hCB : val C ⊆ val B) : C = B := by
  apply val_injective
  apply subset_antisymm hCB
  intro k hk
  have hc : k % 2 = 1 ∨ k = 4 * (k / 4) ∨ k = 4 * (k / 4) + 2 := by omega
  rcases hc with ho | hz | ht
  · exact hC.1 ho
  · rw [hz] at hk ⊢
    apply (hC.2 _).mpr
    intro hn
    exact ((hB.2 _).mp hk) (hCB hn)
  · rw [ht] at hk ⊢
    by_contra hn
    exact ((hB.2 _).mp (hCB ((hC.2 _).mpr hn))) hk

/-- The family is a discrete subspace. -/
instance : DiscreteTopology choiceFamily := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro B
  have he : ({B} : Set choiceFamily) = Subtype.val ⁻¹' basic ∅ (val B.val) := by
    ext C
    constructor
    · rintro rfl
      exact ⟨by simp, subset_rfl⟩
    · intro hC
      exact Subtype.ext (choiceFamily_antichain B.property C.property hC.2)
  rw [he]
  exact (isOpen_basic _ _).preimage continuous_subtypeVal

/-- The binary choices can be recovered from their reservoirs. -/
theorem choiceReservoir_injective : Function.Injective choiceReservoir := by
  intro x y h
  funext n
  have he : (x n = true) ↔ (y n = true) := by
    rw [← two_mem_choice, ← two_mem_choice, h]
  cases hx : x n <;> cases hy : y n <;> simp_all

/-- The choice family, regarded inside the closed separable subspace. -/
def relativeChoices : Set oddSupersets := Subtype.val ⁻¹' choiceFamily

/-- The relative choice family is closed. -/
theorem isClosed_relativeChoices : IsClosed relativeChoices :=
  isClosed_choiceFamily.preimage continuous_subtypeVal

/-- The relative choice family is discrete. -/
instance : DiscreteTopology relativeChoices := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro B
  have he : ({B} : Set relativeChoices) =
      (fun C : relativeChoices ↦ C.val.val) ⁻¹' basic ∅ (val B.val.val) := by
    ext C
    constructor
    · rintro rfl
      exact ⟨by simp, subset_rfl⟩
    · intro hC
      exact Subtype.ext (Subtype.ext
        (choiceFamily_antichain B.property C.property hC.2))
  rw [he]
  exact (isOpen_basic _ _).preimage (continuous_subtypeVal.comp continuous_subtypeVal)

/-- Continuum many binary choices belong to the relative family. -/
theorem continuum_le_relativeChoices : Cardinal.continuum ≤ Cardinal.mk relativeChoices := by
  let f : (ℕ → Bool) → relativeChoices := fun x ↦
    ⟨⟨choiceReservoir x, (choiceReservoir_mem x).1⟩, choiceReservoir_mem x⟩
  have hf : Function.Injective f := by
    intro x y h
    exact choiceReservoir_injective (congrArg (fun z : relativeChoices ↦ z.val.val) h)
  have hc := Cardinal.mk_le_of_injective hf
  rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.lift_aleph0,
    Cardinal.lift_ofNat, Cardinal.two_power_aleph0] at hc
  exact hc

/-- The Ellentuck space is not normal. -/
theorem not_normalSpace : ¬ NormalSpace Ellentuck := by
  intro h
  let := h
  let : NormalSpace oddSupersets := isClosed_oddSupersets.isClosedEmbedding_subtypeVal.normalSpace
  exact isClosed_relativeChoices.not_normal_of_continuum_le_mk continuum_le_relativeChoices
    inferInstance

/-- No sigma-locally finite base exists on the Ellentuck space. -/
theorem not_sigmaLocallyFiniteBase : ¬ SigmaLocallyFiniteBase Ellentuck := by
  intro h
  let := h
  let : SecondCountableTopology oddSupersets :=
    secondCountableTopology_of_sigmaLocallyFiniteBase_of_separableSpace
  have hc : Countable relativeChoices := separableSpace_iff_countable.mp inferInstance
  exact (not_le_of_gt Cardinal.aleph0_lt_continuum)
    (continuum_le_relativeChoices.trans (@Cardinal.mk_le_aleph0 relativeChoices hc))

/-- The same closed separable subspace excludes countable paracompactness. -/
theorem not_countablyParacompactSpace : ¬ CountablyParacompactSpace Ellentuck := by
  intro h
  let := h
  let : CountablyParacompactSpace oddSupersets :=
    isClosed_oddSupersets.isClosedEmbedding_subtypeVal.countablyParacompactSpace
  exact isClosed_relativeChoices.not_countablyParacompactSpace_of_continuum_le_mk
    continuum_le_relativeChoices inferInstance

end TopologyByExample.Ellentuck
end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.SparseTwin031
section _Consolidated_003

/-!
# `TopologyByExample.Spaces.SparseTwin031`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.ErdosClopen
section _Consolidated_001

/-!
# The clopen obstruction in Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
open scoped lp
namespace TopologyByExample.ErdosSpace

/-- A finite initial segment of rational coordinates. -/
def initialSum (q : ℕ → ℚ) (n : ℕ) : ErdosSpace :=
  ∑ i ∈ Finset.range n, single i (q i)

@[simp] theorem partial_zero (q : ℕ → ℚ) : initialSum q 0 = 0 := by simp [initialSum]

@[simp] theorem partial_succ (q : ℕ → ℚ) (n : ℕ) :
    initialSum q (n + 1) = initialSum q n + single n (q n) := by
  simp [initialSum, Finset.sum_range_succ]

/-- Coordinates of a finite initial segment. -/
theorem partial_apply (q : ℕ → ℚ) (n k : ℕ) :
    inclusion (initialSum q n) k = if k < n then (q k : ℝ) else 0 := by
  unfold initialSum
  rw [inclusion_sum]
  simp only [inclusion_single, lp.coeFn_sum, Finset.sum_apply, lp.single_apply]
  simp

/-- Bounded rational initial segments converge in the norm to a rational-coordinate point. -/
theorem exists_limit_of_bounded_partial (q : ℕ → ℚ) (C : ℝ)
    (hC : ∀ n, ‖initialSum q n‖ ≤ C) :
    ∃ x : ErdosSpace, (∀ k, inclusion x k = q k) ∧
      Tendsto (initialSum q) atTop (𝓝 x) := by
  have hp : Tendsto (fun n ↦ (inclusion (initialSum q n) : ℕ → ℝ))
      atTop (𝓝 (fun k ↦ (q k : ℝ))) := by
    apply tendsto_pi_nhds.mpr
    intro k
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop k] with n hn
    simp [partial_apply, hn]
  have hb : Bornology.IsBounded (range (fun n ↦ inclusion (initialSum q n))) := by
    apply isBounded_iff_forall_norm_le.mpr
    exact ⟨C, forall_mem_range.mpr hC⟩
  have hm : Memℓp (fun k ↦ (q k : ℝ)) 2 := lp.memℓp_of_tendsto hb hp
  let x : ErdosSpace := ⟨⟨fun k ↦ (q k : ℝ), hm⟩, fun k ↦ ⟨q k, rfl⟩⟩
  have hx : ∀ k, inclusion x k = (q k : ℝ) := fun _ ↦ rfl
  refine ⟨x, hx, ?_⟩
  apply isometry_inclusion.isEmbedding.tendsto_nhds_iff.mpr
  simpa only [Function.comp_def, initialSum, inclusion_sum, inclusion_single, hx] using
    (lp.hasSum_single (p := 2) (by norm_num) (inclusion x)).tendsto_sum_nat

/-- A positive dyadic coordinate can be appended inside any open neighbourhood. -/
theorem exists_dyadic_append {U : Set ErdosSpace} (hU : IsOpen U)
    {x : ErdosSpace} (hx : x ∈ U) (n : ℕ) :
    ∃ m : ℕ, x + single n ((1 / 2 : ℚ) ^ m) ∈ U := by
  have ht : Tendsto (fun m : ℕ ↦ (1 / 2 : ℚ) ^ m) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  have hl := (continuous_line x n).continuousAt.tendsto.comp ht
  have hh : ∀ᶠ m in atTop, x + single n ((1 / 2 : ℚ) ^ m) ∈ U := by
    apply hl.eventually
    simpa using hU.mem_nhds hx
  exact hh.exists

@[simp] theorem single_add (n : ℕ) (q r : ℚ) :
    single n (q + r) = single n q + single n r := by
  apply isometry_inclusion.injective
  simp only [inclusion_single, inclusion_add, Rat.cast_add, lp.single_add]

/-- A clopen neighbourhood of zero cannot be contained in the unit ball. -/
theorem not_clopen_small {U : Set ErdosSpace} (hU : IsClopen U) (h0 : 0 ∈ U)
    (hb : ∀ x ∈ U, ‖x‖ < 1) : False := by
  classical
  let pick (n : ℕ) (x : U) := Nat.find (exists_dyadic_append hU.isOpen x.property n)
  let next (n : ℕ) (x : U) : U :=
    ⟨x.val + single n ((1 / 2 : ℚ) ^ pick n x),
      Nat.find_spec (exists_dyadic_append hU.isOpen x.property n)⟩
  let u : ℕ → U := fun n ↦ Nat.rec ⟨0, h0⟩ next n
  let m : ℕ → ℕ := fun n ↦ pick n (u n)
  let q : ℕ → ℚ := fun n ↦ (1 / 2 : ℚ) ^ m n
  have hu : ∀ n, (u n).val = initialSum q n := by
    intro n
    induction n with
    | zero => simp [u]
    | succ n ih =>
      change (u n).val + single n (q n) = initialSum q (n + 1)
      rw [ih, partial_succ]
  have hm : ∀ n, m n ≠ 0 := by
    intro n hn
    have hc : inclusion (initialSum q (n + 1)) n = 1 := by
      simp [partial_apply, q, hn]
    have hlt : ‖initialSum q (n + 1)‖ < 1 := by
      rw [← hu (n + 1)]
      exact hb (u (n + 1)).val (u (n + 1)).property
    have he : ‖inclusion (initialSum q (n + 1))‖ = ‖initialSum q (n + 1)‖ := by
      simpa only [dist_zero_right, inclusion_zero] using
        isometry_inclusion.dist_eq (initialSum q (n + 1)) 0
    have hnorm : 1 ≤ ‖initialSum q (n + 1)‖ := by
      rw [← he]
      have h := lp.norm_apply_le_norm (p := 2) (by norm_num)
        (inclusion (initialSum q (n + 1))) n
      rw [hc, norm_one] at h
      exact h
    exact (not_lt_of_ge hnorm) hlt
  have hout : ∀ n, initialSum q n + single n (2 * q n) ∉ U := by
    intro n
    obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero (hm n)
    have hp : (1 / 2 : ℚ) ^ k = 2 * q n := by
      dsimp [q]
      rw [hk, pow_succ]
      ring
    have hf := Nat.find_min (exists_dyadic_append hU.isOpen (u n).property n)
      (show k < pick n (u n) by change k < m n; omega)
    simpa only [hu, hp] using hf
  obtain ⟨x, _, hlim⟩ := exists_limit_of_bounded_partial q 1
    (fun n ↦ (hu n ▸ hb (u n).val (u n).property).le)
  have hx : x ∈ U := hU.isClosed.mem_of_tendsto hlim
    (Eventually.of_forall fun n ↦ hu n ▸ (u n).property)
  have hshift : Tendsto (fun n ↦ initialSum q (n + 1)) atTop (𝓝 x) :=
    hlim.comp (tendsto_add_atTop_nat 1)
  have hterm : Tendsto (fun n ↦ single n (q n)) atTop (𝓝 0) := by
    simpa only [partial_succ, add_sub_cancel_left, sub_self] using hshift.sub hlim
  have hlim' : Tendsto (fun n ↦ initialSum q n + single n (2 * q n)) atTop (𝓝 x) := by
    have he : ∀ n, initialSum q n + single n (2 * q n) =
        initialSum q (n + 1) + single n (q n) := by
      intro n
      rw [two_mul, single_add, partial_succ, add_assoc]
    simpa only [he, add_zero] using hshift.add hterm
  exact (hU.isOpen.isClosed_compl.mem_of_tendsto hlim'
    (Eventually.of_forall hout)) hx

/-- Erdős space is not zero-dimensional. -/
theorem not_zeroDimensionalSpace : ¬ZeroDimensionalSpace ErdosSpace := by
  intro h
  obtain ⟨U, hU, h0, hsub⟩ := exists_isClopen_mem_of_isOpen Metric.isOpen_ball
    (Metric.mem_ball_self (by norm_num : (0 : ℝ) < 1) : (0 : ErdosSpace) ∈ Metric.ball 0 1)
  exact not_clopen_small hU h0 fun x hx ↦ by
    simpa [Metric.mem_ball, dist_zero_right] using hsub hx

end TopologyByExample.ErdosSpace

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.ErdosSigmaCompact
section _Consolidated_002

/-!
# Failure of sigma-compactness in Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
open scoped lp
namespace TopologyByExample.ErdosSpace

/-- Rational coordinates are continuous as rational-valued maps. -/
theorem continuous_rat_coordinate (n : ℕ) : Continuous (fun x ↦ coordinate x n) :=
  Rat.isEmbedding_coe_real.isInducing.continuous_iff.mpr (by
    simpa only [Function.comp_def, coordinate_cast] using continuous_coordinate n)

/-- A rational sequence dominated by a geometric sequence defines an Erdős point. -/
theorem memℓp_of_geometric_bound (q : ℕ → ℚ)
    (hq : ∀ n, ‖q n‖ ≤ (1 / 2 : ℝ) ^ n) : Memℓp (fun n ↦ (q n : ℝ)) 2 := by
  have hs : Summable (fun n ↦ ‖(q n : ℝ)‖) :=
    (summable_geometric_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2)
      (by norm_num : (1 / 2 : ℝ) < 1)).of_nonneg_of_le (fun _ ↦ norm_nonneg _)
        (fun n ↦ by simpa only [Rat.norm_cast_real] using hq n)
  have hm : Memℓp (fun n ↦ (q n : ℝ)) 1 := by
    apply memℓp_gen
    simpa using hs
  exact hm.of_exponent_ge (by norm_num)

/-- Every sequence of compact subsets misses an Erdős point. -/
theorem exists_outside_compacts (K : ℕ → Set ErdosSpace) (hK : ∀ n, IsCompact (K n)) :
    ∃ x : ErdosSpace, ∀ n, x ∉ K n := by
  have hex : ∀ n, ∃ q : ℚ, q ∉ (fun x ↦ coordinate x n) '' K n ∧
      ‖q‖ < (1 / 2 : ℝ) ^ n := by
    intro n
    have hc := (hK n).image (continuous_rat_coordinate n)
    obtain ⟨q, hq, hb⟩ := (Rat.dense_compl_compact hc).exists_mem_open
      (Metric.isOpen_ball (x := (0 : ℚ)) (ε := (1 / 2 : ℝ) ^ n))
      ⟨0, Metric.mem_ball_self (by positivity)⟩
    exact ⟨q, hq, by simpa only [Metric.mem_ball, dist_zero_right] using hb⟩
  choose q hq hbound using hex
  let x : ErdosSpace :=
    ⟨⟨fun n ↦ (q n : ℝ), memℓp_of_geometric_bound q (fun n ↦ (hbound n).le)⟩,
      fun n ↦ ⟨q n, rfl⟩⟩
  refine ⟨x, fun n hx ↦ hq n ?_⟩
  refine ⟨x, hx, ?_⟩
  apply Rat.cast_injective (α := ℝ)
  exact coordinate_cast x n

/-- Erdős space is not sigma-compact. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace ErdosSpace := by
  intro h
  obtain ⟨K, hK, hcover⟩ := SigmaCompactSpace.exists_compact_covering (X := ErdosSpace)
  obtain ⟨x, hx⟩ := exists_outside_compacts K hK
  have hm : x ∈ ⋃ n, K n := hcover ▸ mem_univ x
  obtain ⟨n, hn⟩ := mem_iUnion.mp hm
  exact hx n hn

end TopologyByExample.ErdosSpace

end
end _Consolidated_002

end _Consolidated_003

-- Source: TopologyByExample.Spaces.Tangora
section _Consolidated_004

/-!
# Tangora's connected space

The real line is partitioned into the dyadic rationals, the remaining rationals and the
irrationals. A Euclidean neighbourhood at a rational point is intersected with its own rational
class. At an irrational point it is intersected with the rationals together with that point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace
open scoped Topology
namespace TopologyByExample

/-- The carrier of Tangora's connected space. -/
def Tangora : Type := ℝ

namespace Tangora

/-- The real coordinate of a point. -/
def toReal : Tangora ≃ ℝ := Equiv.refl _

/-- The dyadic rationals. -/
def dyadic : Set ℝ := {x | ∃ (m : ℤ) (n : ℕ), x = m / (2 : ℝ) ^ n}

/-- The rational numbers as a subset of the real line. -/
def rational : Set ℝ := range ((↑) : ℚ → ℝ)

/-- The rational numbers that are not dyadic. -/
def other : Set ℝ := rational \ dyadic

/-- Every dyadic real number is rational. -/
theorem dyadic_subset_rational : dyadic ⊆ rational := by
  rintro _ ⟨m, n, rfl⟩
  exact ⟨(m : ℚ) / 2 ^ n, by push_cast; rfl⟩

/-- Dyadic rationals are dense in the Euclidean real line. -/
theorem dense_dyadic : Dense dyadic := by
  apply dense_iff_exists_between.2
  intro a b hab
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (1 / (b - a)) (one_lt_two : (1 : ℝ) < 2)
  have hpos : 0 < (2 : ℝ) ^ n := by positivity
  have hgap := (div_lt_iff₀ (sub_pos.2 hab)).1 hn
  let m : ℤ := ⌊a * 2 ^ n⌋ + 1
  refine ⟨_, ⟨m, n, rfl⟩, (lt_div_iff₀ hpos).2 ?_, (div_lt_iff₀ hpos).2 ?_⟩
  · simp [m]
  · have := Int.floor_le (a * 2 ^ n)
    dsimp [m]
    push_cast
    linarith

private theorem sub_mem_dyadic {x y : ℝ} (hx : x ∈ dyadic) (hy : y ∈ dyadic) :
    x - y ∈ dyadic := by
  obtain ⟨m, n, rfl⟩ := hx
  obtain ⟨p, k, rfl⟩ := hy
  refine ⟨m * 2 ^ k - p * 2 ^ n, n + k, ?_⟩
  push_cast
  rw [pow_add]
  field_simp

private theorem third_notMem_dyadic : (1 / 3 : ℝ) ∉ dyadic := by
  rintro ⟨m, n, hm⟩
  have he : (2 : ℤ) ^ n = 3 * m := by
    have h := (div_eq_div_iff (by norm_num : (3 : ℝ) ≠ 0) (by positivity : (2 : ℝ)^n ≠ 0)).1 hm
    exact_mod_cast (by linarith : (2 : ℝ) ^ n = 3 * (m : ℝ))
  have hdiv : (3 : ℤ) ∣ 2 ^ n := ⟨m, he⟩
  have hp : Prime (3 : ℤ) := Nat.prime_iff_prime_int.1 Nat.prime_three
  exact (by decide : ¬(3 : ℤ) ∣ 2) (hp.dvd_of_dvd_pow hdiv)

/-- The nondyadic rational numbers are Euclidean dense. -/
theorem dense_other : Dense other := by
  apply dense_iff_exists_between.2
  intro a b hab
  obtain ⟨x, hx, hax, hxb⟩ := dense_dyadic.exists_between (sub_lt_sub_right hab (1 / 3 : ℝ))
  refine ⟨x + 1 / 3, ⟨?_, ?_⟩, by linarith, by linarith⟩
  · obtain ⟨r, hr⟩ := dyadic_subset_rational hx
    exact ⟨r + 1 / 3, by push_cast; rw [hr]⟩
  · intro h
    exact third_notMem_dyadic (by simpa using sub_mem_dyadic h hx)

/-- The irrational numbers are Euclidean dense. -/
theorem dense_compl_rational : Dense rationalᶜ := dense_irrational

/-- The part of a Euclidean neighbourhood retained at each point. -/
def core (x : ℝ) : Set ℝ := by
  classical exact if x ∈ dyadic then dyadic else if x ∈ rational then other else insert x rational

/-- The neighbourhood core at a dyadic point is the dyadic class. -/
theorem core_of_dyadic {x : ℝ} (hx : x ∈ dyadic) : core x = dyadic := by simp [core, hx]

/-- The neighbourhood core at a nondyadic rational is its rational class. -/
theorem core_of_other {x : ℝ} (hx : x ∈ other) : core x = other := by
  simp [core, hx.1, hx.2]

/-- The neighbourhood core at an irrational consists of that point and the rationals. -/
theorem core_of_irrational {x : ℝ} (hx : x ∉ rational) : core x = insert x rational := by
  simp [core, hx, mt (@dyadic_subset_rational x) hx]

/-- Each real point belongs to one of the three defining classes. -/
theorem core_cases (x : ℝ) : x ∈ dyadic ∨ x ∈ other ∨ x ∉ rational := by
  by_cases h : x ∈ dyadic
  · exact Or.inl h
  by_cases h' : x ∈ rational
  · exact Or.inr (Or.inl ⟨h', h⟩)
  exact Or.inr (Or.inr h')

/-- Every point belongs to its neighbourhood core. -/
theorem mem_core (x : ℝ) : x ∈ core x := by
  rcases core_cases x with h | h | h
  · rwa [core_of_dyadic h]
  · rwa [core_of_other h]
  · simp [core_of_irrational h]

/-- The core of a point in a core is contained in that core. -/
theorem core_subset_of_mem {x y : ℝ} (hy : y ∈ core x) : core y ⊆ core x := by
  rcases core_cases x with h | h | h
  · rw [core_of_dyadic h] at hy ⊢
    rw [core_of_dyadic hy]
  · rw [core_of_other h] at hy ⊢
    rw [core_of_other hy]
  · rw [core_of_irrational h] at hy ⊢
    rcases hy with rfl | hy
    · rw [core_of_irrational h]
    rcases core_cases y with h' | h' | h'
    · rw [core_of_dyadic h']
      exact dyadic_subset_rational.trans (subset_insert _ _)
    · rw [core_of_other h']
      exact sdiff_subset.trans (subset_insert _ _)
    · exact (h' hy).elim

/-- The neighbourhood filter specified by the ordinary open sets and the point's rational class. -/
def localFilter (x : Tangora) : Filter Tangora :=
  comap toReal (𝓝 (toReal x)) ⊓ 𝓟 (toReal ⁻¹' core (toReal x))

instance : TopologicalSpace Tangora := .mkOfNhds localFilter

/-- Euclidean open neighbourhoods intersected with the core form a filter basis. -/
theorem local_basis (x : Tangora) : (localFilter x).HasBasis
    (fun U : Set ℝ ↦ toReal x ∈ U ∧ IsOpen U) (fun U ↦ toReal ⁻¹' (U ∩ core (toReal x))) :=
  ((nhds_basis_opens (toReal x)).comap toReal).inf_principal _

/-- The constructed topology has the specified neighbourhood filters. -/
theorem nhds_eq (x : Tangora) : 𝓝 x = localFilter x := by
  apply nhds_mkOfNhds_of_hasBasis local_basis
  · exact fun a _ hi ↦ ⟨hi.1, mem_core (toReal a)⟩
  · intro a U hU
    apply (local_basis a).eventually_iff.2
    refine ⟨U, hU, fun y hy ↦ (local_basis y).mem_iff.2 ⟨U, ⟨hy.1, hU.2⟩, ?_⟩⟩
    exact fun z hz ↦ ⟨hz.1, core_subset_of_mem hy.2 hz.2⟩

/-- A neighbourhood basis is obtained by intersecting Euclidean opens with the core. -/
theorem nhds_basis (x : Tangora) : (𝓝 x).HasBasis
    (fun U : Set ℝ ↦ toReal x ∈ U ∧ IsOpen U) (fun U ↦ toReal ⁻¹' (U ∩ core (toReal x))) :=
  nhds_eq x ▸ local_basis x

/-- The real coordinate is continuous into the Euclidean line. -/
theorem continuous_toReal : Continuous toReal := by
  apply continuous_iff_continuousAt.2
  intro x
  rw [ContinuousAt, Filter.Tendsto, Filter.map_le_iff_le_comap, nhds_eq]
  exact inf_le_left

instance : FirstCountableTopology Tangora := ⟨fun x ↦ by
  rw [nhds_eq]
  unfold localFilter
  infer_instance⟩

instance : T2Space Tangora := T2Space.of_injective_continuous toReal.injective continuous_toReal

/-- Every neighbourhood core is open. -/
theorem isOpen_core (x : ℝ) : IsOpen (toReal ⁻¹' core x) := by
  apply isOpen_iff_mem_nhds.2
  intro y hy
  exact (nhds_basis y).mem_iff.2 ⟨univ, ⟨mem_univ _, isOpen_univ⟩, fun _ hz ↦
    core_subset_of_mem hy hz.2⟩

end Tangora
end TopologyByExample
end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.VanDouwenCompact
section _Consolidated_005

/-!
# Compactness and hyperconnectedness of van Douwen's space

A proper closed set lies in a finite union of compact convergent sets. Such
a finite union omits infinitely many points, so two nonempty open sets always
intersect. These statements concern the actual topology generated by the
labelled family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.VanDouwen

open MADSlicing

instance (d : LabelledFamily) : Infinite (Space d) := inferInstanceAs (Infinite ℕ)
instance (d : LabelledFamily) : Countable (Space d) := inferInstanceAs (Countable ℕ)

/-- Every finite family hull omits infinitely many points. -/
theorem infinite_compl_hull (d : LabelledFamily) {F : Set (Set ℕ)}
    (hF : F.Finite) (hFA : F ⊆ d.family) : (hull d F)ᶜ.Infinite := by
  have hp := positive_univ d.maximal.toIsAlmostDisjointFamily d.infinite
  have hinf := (hp.infinite_sdiff_sUnion d.maximal.toIsAlmostDisjointFamily hF hFA).sdiff
    (hF.image d.label)
  apply hinf.mono
  rintro x ⟨⟨_, hxF⟩, hxL⟩ hx
  obtain ⟨A, hA, hxA⟩ := mem_iUnion₂.mp hx
  rcases hxA with rfl | hxA
  · exact hxL (mem_image_of_mem _ hA)
  · exact hxF (mem_sUnion.mpr ⟨A, hA, hxA⟩)

/-- The closed complement of a nonempty open set is compact. -/
theorem isCompact_compl_of_isOpen (d : LabelledFamily) {U : Set (Space d)}
    (hU : IsOpen U) (hUne : U.Nonempty) : IsCompact Uᶜ := by
  obtain ⟨x, hx⟩ := hUne
  obtain ⟨F, hF, hFA, hUF⟩ := exists_finite_hull_of_isOpen d hU hx
  exact (isCompact_hull d hF hFA).of_isClosed_subset hU.isClosed_compl hUF

/-- Each proper closed subset is compact. -/
theorem isCompact_of_isClosed_ne_univ (d : LabelledFamily) {K : Set (Space d)}
    (hK : IsClosed K) (hne : K ≠ univ) : IsCompact K := by
  have h := isCompact_compl_of_isOpen d hK.isOpen_compl
    (nonempty_compl.mpr hne)
  simpa only [compl_compl] using h

/-- Van Douwen's countable topology is compact. -/
instance (d : LabelledFamily) : CompactSpace (Space d) := by
  classical
  constructor
  apply isCompact_of_finite_subcover
  intro ι U hU hcov
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ (0 : ℕ)))
  have hK := isCompact_compl_of_isOpen d (hU i) ⟨(0 : ℕ), hi⟩
  obtain ⟨J, hJ⟩ := hK.elim_finite_subcover U hU (fun x _ ↦ hcov (mem_univ x))
  refine ⟨insert i J, ?_⟩
  intro x _
  by_cases hx : x ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self i J, hx⟩
  · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (hJ hx)
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hxj⟩

/-- Any two nonempty open sets have infinite intersection. -/
theorem infinite_inter_of_isOpen (d : LabelledFamily) {U V : Set (Space d)}
    (hU : IsOpen U) (hV : IsOpen V) (hUne : U.Nonempty) (hVne : V.Nonempty) :
    (U ∩ V).Infinite := by
  classical
  obtain ⟨x, hx⟩ := hUne
  obtain ⟨y, hy⟩ := hVne
  obtain ⟨F, hF, hFA, hUF⟩ := exists_finite_hull_of_isOpen d hU hx
  obtain ⟨G, hG, hGA, hVG⟩ := exists_finite_hull_of_isOpen d hV hy
  apply (infinite_compl_hull d (hF.union hG) (union_subset hFA hGA)).mono
  intro z hz
  constructor
  · by_contra hn
    exact hz (hull_mono d subset_union_left (hUF hn))
  · by_contra hn
    exact hz (hull_mono d subset_union_right (hVG hn))

/-- Van Douwen's space is hyperconnected. -/
instance (d : LabelledFamily) : PreirreducibleSpace (Space d) :=
  PreirreducibleSpace.of_forall_nonempty_inter
    (fun _ _ hU hV hUne hVne ↦ (infinite_inter_of_isOpen d hU hV hUne hVne).nonempty)

end TopologyByExample.VanDouwen
end
end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.CountableUltrafilterGroup
section _Consolidated_006

/-!
# A countable Boolean group whose topology is given by a free ultrafilter

Let `𝓤` be a free ultrafilter on `ℕ` and let `G` be the Boolean group of finitely supported
functions `ℕ → ZMod 2`. For `A ∈ 𝓤` the elements supported in `A` form a subgroup `H A`, and these
subgroups form a basis of neighbourhoods of the identity for a group topology on `G`.

The group `G` is countable and Hausdorff, it is not discrete, and it has no injective convergent
sequence: if `g n → 1` with `g` injective, the largest element of the support of `g n` pushes the
cofinite filter forward onto `𝓤`, which would make the free ultrafilter `𝓤` countably generated.

The construction is standard; nothing here is claimed as new.

## Main results

* `CountableUltrafilterGroup`: the group, with its topology.
* `CountableUltrafilterGroup.admitsTopologicalGroupStructure`, `countable`, `t2Space`,
  `not_discreteTopology`, `not_hasNontrivialConvergentSequence`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Filter Set Topology

namespace TopologyByExample

/-- A free ultrafilter on `ℕ` is not countably generated. -/
theorem not_isCountablyGenerated_hyperfilter_nat :
    ¬ (hyperfilter ℕ : Filter ℕ).IsCountablyGenerated := by
  intro hcg
  obtain ⟨u, hu⟩ := exists_antitone_basis (hyperfilter ℕ : Filter ℕ)
  have hinf : ∀ k, (u k).Infinite := fun k hfin ↦
    notMem_hyperfilter_of_finite hfin (hu.mem k)
  -- a strictly increasing sequence with `a k ∈ u k`
  let a : ℕ → ℕ := fun k ↦ Nat.rec (hinf 0).nonempty.some
    (fun k ak ↦ ((hinf (k + 1)).exists_gt ak).choose) k
  have ha_mem : ∀ k, a k ∈ u k := by
    intro k
    cases k with
    | zero => exact (hinf 0).nonempty.some_mem
    | succ k => exact ((hinf (k + 1)).exists_gt (a k)).choose_spec.1
  have ha_lt : ∀ k, a k < a (k + 1) := fun k ↦
    ((hinf (k + 1)).exists_gt (a k)).choose_spec.2
  have ha_mono : StrictMono a := strictMono_nat_of_lt_succ ha_lt
  have ha_basis : ∀ k j, k ≤ j → a j ∈ u k := fun k j hkj ↦
    (hu.antitone hkj) (ha_mem j)
  let B : Set ℕ := a '' {j | Even j}
  have hB : ∀ s ∈ (hyperfilter ℕ : Filter ℕ),
      (∃ j, Even j ∧ a j ∈ s) ∧ ∃ j, ¬Even j ∧ a j ∈ s := by
    intro s hs
    obtain ⟨k, -, hk⟩ := hu.toHasBasis.mem_iff.1 hs
    refine ⟨⟨2 * k, even_two_mul k, hk (ha_basis k (2 * k) (by omega))⟩,
      ⟨2 * k + 1, fun ⟨r, hr⟩ ↦ by omega, hk (ha_basis k (2 * k + 1) (by omega))⟩⟩
  rcases (hyperfilter ℕ).mem_or_compl_mem B with h | h
  · obtain ⟨j, hj, hjB⟩ := (hB B h).2
    obtain ⟨i, hi, hij⟩ := hjB
    exact hj (ha_mono.injective hij ▸ hi)
  · obtain ⟨j, hj, hjB⟩ := (hB _ h).1
    exact hjB ⟨j, hj, rfl⟩

/-- The Boolean group of finitely supported functions `ℕ → ZMod 2`, written multiplicatively. -/
def CountableUltrafilterGroup : Type := Multiplicative (ℕ →₀ ZMod 2)

namespace CountableUltrafilterGroup

instance : CommGroup CountableUltrafilterGroup :=
  inferInstanceAs (CommGroup (Multiplicative (ℕ →₀ ZMod 2)))

instance countable : Countable CountableUltrafilterGroup :=
  inferInstanceAs (Countable (ℕ →₀ ZMod 2))

/-- The support of an element, as a set of natural numbers. -/
def supp (x : CountableUltrafilterGroup) : Finset ℕ := (Multiplicative.toAdd x).support

theorem supp_mul_subset (x y : CountableUltrafilterGroup) : supp (x * y) ⊆ supp x ∪ supp y := by
  change (Multiplicative.toAdd x + Multiplicative.toAdd y).support ⊆ _
  exact Finsupp.support_add

theorem supp_inv (x : CountableUltrafilterGroup) : supp x⁻¹ = supp x := by
  change (-Multiplicative.toAdd x).support = _
  exact Finsupp.support_neg _

theorem supp_eq_empty {x : CountableUltrafilterGroup} : supp x = ∅ ↔ x = 1 := by
  change (Multiplicative.toAdd x).support = ∅ ↔ _
  rw [Finsupp.support_eq_empty]
  exact toAdd_eq_zero

/-- The subgroup of elements supported in `A`. -/
def H (A : Set ℕ) : Set CountableUltrafilterGroup := {x | (supp x : Set ℕ) ⊆ A}

/-- The neighbourhood basis of the identity: the subgroups `H A` for `A` in a free ultrafilter. -/
@[instance_reducible]
def basis : GroupFilterBasis CountableUltrafilterGroup :=
  groupFilterBasisOfComm (H '' (hyperfilter ℕ : Filter ℕ).sets)
    ⟨H univ, univ, univ_mem, rfl⟩
    (by
      rintro _ _ ⟨A, hA, rfl⟩ ⟨B, hB, rfl⟩
      exact ⟨H (A ∩ B), ⟨A ∩ B, inter_mem hA hB, rfl⟩,
        fun x hx ↦ ⟨fun i hi ↦ (hx hi).1, fun i hi ↦ (hx hi).2⟩⟩)
    (by
      rintro _ ⟨A, -, rfl⟩
      simp [H, supp_eq_empty.2 rfl])
    (by
      rintro _ ⟨A, hA, rfl⟩
      refine ⟨H A, ⟨A, hA, rfl⟩, ?_⟩
      rintro _ ⟨x, hx, y, hy, rfl⟩ i hi
      rcases Finset.mem_union.1 (supp_mul_subset x y hi) with h | h
      exacts [hx h, hy h])
    (by
      rintro _ ⟨A, hA, rfl⟩
      refine ⟨H A, ⟨A, hA, rfl⟩, fun x hx ↦ ?_⟩
      change (supp x⁻¹ : Set ℕ) ⊆ A
      rw [supp_inv]
      exact hx)

instance : TopologicalSpace CountableUltrafilterGroup := basis.topology

instance : IsTopologicalGroup CountableUltrafilterGroup := basis.isTopologicalGroup

theorem admitsTopologicalGroupStructure :
    AdmitsTopologicalGroupStructure CountableUltrafilterGroup :=
  ⟨⟨inferInstance, inferInstance⟩⟩

theorem hasBasis_nhds_one :
    (𝓝 (1 : CountableUltrafilterGroup)).HasBasis (fun A ↦ A ∈ hyperfilter ℕ) H := by
  have := basis.nhds_one_hasBasis
  refine ⟨fun s ↦ ?_⟩
  rw [this.mem_iff]
  constructor
  · rintro ⟨_, ⟨A, hA, rfl⟩, hs⟩
    exact ⟨A, hA, hs⟩
  · rintro ⟨A, hA, hs⟩
    exact ⟨H A, ⟨A, hA, rfl⟩, hs⟩

theorem t2Space : T2Space CountableUltrafilterGroup := by
  rw [basis.t2Space_iff_sInter_subset rfl]
  intro x hx
  by_contra hne
  have hA : ((supp x : Set ℕ))ᶜ ∈ hyperfilter ℕ :=
    compl_mem_hyperfilter_of_finite (supp x).finite_toSet
  obtain ⟨i, hi⟩ : (supp x).Nonempty :=
    Finset.nonempty_of_ne_empty (fun h ↦ hne (supp_eq_empty.1 h))
  exact (hx _ ⟨_, hA, rfl⟩ hi) hi

theorem not_discreteTopology : ¬ DiscreteTopology CountableUltrafilterGroup := by
  intro hd
  obtain ⟨A, hA, hsub⟩ := hasBasis_nhds_one.mem_iff.1
    (isOpen_discrete ({1} : Set CountableUltrafilterGroup) |>.mem_nhds rfl)
  obtain ⟨a, ha⟩ := (hyperfilter ℕ).nonempty_of_mem hA
  let x : CountableUltrafilterGroup := Multiplicative.ofAdd (Finsupp.single a 1)
  have hx : x ∈ H A := by
    intro i hi
    have : i ∈ (Finsupp.single a (1 : ZMod 2)).support := hi
    rw [Finsupp.mem_support_single] at this
    exact this.1 ▸ ha
  have h1 := hsub hx
  have : (Finsupp.single a (1 : ZMod 2)) = 0 := congrArg Multiplicative.toAdd h1
  exact one_ne_zero (Finsupp.single_eq_zero.1 this)

theorem not_hasNontrivialConvergentSequence :
    ¬ HasNontrivialConvergentSequence CountableUltrafilterGroup := by
  rintro ⟨g, x, hg, hgx⟩
  -- translate the sequence to the identity
  let f : ℕ → CountableUltrafilterGroup := fun n ↦ x⁻¹ * g n
  have hf : Tendsto f atTop (𝓝 1) := by
    have := (tendsto_const_nhds (x := x⁻¹)).mul hgx
    simpa [f] using this
  have hfi : Function.Injective f := fun m n h ↦ hg (mul_left_cancel h)
  have hne : ∀ᶠ n in atTop, f n ≠ 1 := by
    have hfin : {n | f n = 1}.Finite :=
      Set.Subsingleton.finite fun m hm n hn ↦ hfi (hm.trans hn.symm)
    rw [← Nat.cofinite_eq_atTop]
    exact hfin.eventually_cofinite_notMem
  let m : ℕ → ℕ := fun n ↦ (supp (f n)).sup id
  have hle : map m atTop ≤ (hyperfilter ℕ : Filter ℕ) := by
    intro A hA
    rw [mem_map]
    filter_upwards [hf (hasBasis_nhds_one.mem_of_mem hA), hne] with n hn hn1
    obtain ⟨i, hi, hsup⟩ := Finset.exists_mem_eq_sup (supp (f n))
      (Finset.nonempty_of_ne_empty fun h ↦ hn1 (supp_eq_empty.1 h)) id
    change m n ∈ A
    simp only [m, hsup, id]
    exact hn hi
  have heq := (hyperfilter ℕ).unique hle
  apply not_isCountablyGenerated_hyperfilter_nat
  rw [← heq]
  infer_instance

end CountableUltrafilterGroup

end TopologyByExample
end

end _Consolidated_006
