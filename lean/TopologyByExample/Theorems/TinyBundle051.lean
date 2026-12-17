/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.TinyBundle006
public import TopologyByExample.Theorems.TinyBundle016
public import TopologyByExample.Theorems.TinyBundle047

/-!
# `TopologyByExample.Theorems.TinyBundle051`

Antichain bundle of 2 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ScaleCodes
section _Consolidated_001

/-!
# Coding increasing functions as infinite subsets

A strictly increasing natural function is recovered from the characteristic
function of its range. If its n-th value exceeds a cutoff, at most n true
coordinates occur before that cutoff. These facts connect the actual bounding
scale to the compact finite-support cores of Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ScaleSets

/-- The characteristic sequence of the range of a natural-valued function. -/
def rangeCode (f : ℕ → ℕ) (k : ℕ) : Bool := by
  classical
  exact decide (k ∈ range f)

/-- The support of the range code is exactly the original function range. -/
theorem support_rangeCode (f : ℕ → ℕ) : support (rangeCode f) = range f := by
  ext k
  simp only [support, rangeCode, mem_ofPred_eq, decide_eq_true_eq]

/-- Strictly increasing enumerations with the same range are equal. -/
theorem eq_of_strictMono_of_range_eq {f g : ℕ → ℕ} (hf : StrictMono f) (hg : StrictMono g)
    (he : range f = range g) : f = g := by
  funext n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    apply le_antisymm
    · obtain ⟨j, hj⟩ := he.symm ▸ mem_range_self n
      by_cases hnj : n ≤ j
      · exact (hf.monotone hnj).trans_eq hj
      · have hjn := lt_of_not_ge hnj
        exact False.elim ((hg hjn).ne ((ih j hjn).symm.trans hj))
    · obtain ⟨j, hj⟩ := he ▸ mem_range_self n
      by_cases hnj : n ≤ j
      · exact (hg.monotone hnj).trans_eq hj
      · have hjn := lt_of_not_ge hnj
        exact False.elim ((hf hjn).ne ((ih j hjn).trans hj))

/-- Range codes distinguish strictly increasing functions. -/
theorem rangeCode_injective_on_strictMono {f g : ℕ → ℕ} (hf : StrictMono f) (hg : StrictMono g)
    (h : rangeCode f = rangeCode g) : f = g := by
  apply eq_of_strictMono_of_range_eq hf hg
  rw [← support_rangeCode, ← support_rangeCode, h]

/-- An increasing function gives an infinite-support binary sequence. -/
theorem rangeCode_notMem_finiteSupport {f : ℕ → ℕ} (hf : StrictMono f) :
    rangeCode f ∉ finiteSupport := by
  change ¬(support (rangeCode f)).Finite
  rw [support_rangeCode]
  exact infinite_range_of_injective hf.injective

/-- A large n-th enumeration value forces a sparse prefix in its range code. -/
theorem rangeCode_sparse_prefix {f : ℕ → ℕ} (hf : StrictMono f) {n m : ℕ} (hm : m < f n) :
    ((Finset.range m).filter fun k ↦ rangeCode f k = true).card ≤ n := by
  classical
  have hs : (Finset.range m).filter (fun k ↦ rangeCode f k = true) ⊆
      (Finset.range n).image f := by
    intro k hk
    obtain ⟨hkm, hcode⟩ := Finset.mem_filter.mp hk
    have hkr : k ∈ range f := by simpa only [rangeCode, decide_eq_true_eq] using hcode
    obtain ⟨j, rfl⟩ := hkr
    have hjn : j < n := by
      by_contra! hnj
      exact (not_lt_of_ge (hf.monotone hnj)) ((Finset.mem_range.mp hkm).trans hm)
    exact Finset.mem_image.mpr ⟨j, Finset.mem_range.mpr hjn, rfl⟩
  exact (Finset.card_le_card hs).trans ((Finset.card_image_le).trans_eq (Finset.card_range n))

/-- Adjoin every finite-support point to a coded family of increasing functions. -/
def withFiniteSupport {J : Type*} (f : J → ℕ → ℕ) : Set (ℕ → Bool) :=
  finiteSupport ∪ range (fun a ↦ rangeCode (f a))

/-- Every finite-support point belongs to the scale space. -/
theorem finiteSupport_subset_withFiniteSupport {J : Type*} (f : J → ℕ → ℕ) :
    finiteSupport ⊆ withFiniteSupport f := subset_union_left

end TopologyByExample.ScaleSets
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.PPointHomogeneity
section _Consolidated_002

/-!
# `TopologyByExample.Theorems.PPointHomogeneity`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.PointedClopenCorrespondence
section _Consolidated_001

/-!
# Countable clopen correspondences with distinguished points

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every pair in the clopen correspondence agrees at the distinguished points. -/
def PreservesPoint (R : Set (Clopens X × Clopens Y)) (p : X) (q : Y) : Prop :=
  ∀ C ∈ R, p ∈ C.1 ↔ q ∈ C.2

/-- A pointed correspondence gives equal signatures of its distinguished points. -/
theorem PreservesPoint.signature {R : Set (Clopens X × Clopens Y)} {p : X} {q : Y}
    (h : PreservesPoint R p q) :
    signature (fun i : R ↦ i.val.1) p = signature (fun i : R ↦ i.val.2) q := by
  classical
  funext i
  change decide (p ∈ i.val.1) = decide (q ∈ i.val.2)
  exact decide_eq_decide.mpr (h i.val i.property)

/-- Adding a clopen to a countable correspondence can preserve the distinguished P-point. -/
theorem Corresponds.extend_left_pointed [CompactSpace Y] [ZeroDimensionalSpace Y]
    [T1Space Y] [PerfectSpace Y] (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {R : Set (Clopens X × Clopens Y)} (hR : Corresponds R) (hc : R.Countable)
    {p : X} {q : Y} (hpq : PreservesPoint R p q) (hq : SpecialPoints.IsPPoint q)
    (U : Clopens X) :
    ∃ V : Clopens Y, Corresponds (insert (U, V) R) ∧ PreservesPoint (insert (U, V) R) p q := by
  let := hc.to_subtype
  obtain ⟨V, hV, hpV⟩ := exists_matching_clopen_pointed hS hG hR.samePatterns hpq.signature hq U
  refine ⟨V, hR.insert_of_matching hV, ?_⟩
  intro C hC
  rcases mem_insert_iff.mp hC with rfl | hC
  · exact hpV
  · exact hpq C hC

/-- Swapping the two spaces also swaps the distinguished-point condition. -/
theorem PreservesPoint.swap {R : Set (Clopens X × Clopens Y)} {p : X} {q : Y}
    (h : PreservesPoint R p q) : PreservesPoint (Prod.swap '' R) q p := by
  rintro _ ⟨C, hC, rfl⟩
  exact (h C hC).symm

/-- The right extension step preserves the distinguished source P-point. -/
theorem Corresponds.extend_right_pointed [CompactSpace X] [ZeroDimensionalSpace X]
    [T1Space X] [PerfectSpace X] (hS : CountableSeparation X) (hG : InfiniteGdeltaInterior X)
    {R : Set (Clopens X × Clopens Y)} (hR : Corresponds R) (hc : R.Countable)
    {p : X} {q : Y} (hpq : PreservesPoint R p q) (hp : SpecialPoints.IsPPoint p)
    (V : Clopens Y) :
    ∃ U : Clopens X, Corresponds (insert (U, V) R) ∧ PreservesPoint (insert (U, V) R) p q := by
  obtain ⟨U, hU, hpU⟩ := hR.swap.extend_left_pointed hS hG (hc.image _) hpq.swap hp V
  have he : Prod.swap '' insert (V, U) (Prod.swap '' R) = insert (U, V) R := by
    rw [image_insert_eq, image_image]
    simp only [Prod.swap_prod_mk, Prod.swap_swap, image_id']
  exact ⟨U, he ▸ hU.swap, he ▸ hpU.swap⟩

/-- A countable clopen correspondence together with its distinguished-point invariant. -/
structure PointedState (p : X) (q : Y) extends State X Y where
  /-- Membership in every paired clopen agrees at the two points. -/
  preservesPoint : PreservesPoint pairs p q

namespace PointedState

variable (p : X) (q : Y)

/-- The empty pointed correspondence. -/
def empty : PointedState p q := by
  letI : Nonempty X := ⟨p⟩
  letI : Nonempty Y := ⟨q⟩
  exact ⟨State.empty, fun _ h ↦ h.elim⟩

variable {p q}

/-- Two pointed extension steps satisfy one prescribed clopen requirement on each side. -/
theorem exists_extend [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T1Space X] [T1Space Y]
    [PerfectSpace X] [PerfectSpace Y]
    (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q)
    (S : PointedState p q) (U : Clopens X) (V : Clopens Y) :
    ∃ T : PointedState p q, S.pairs ⊆ T.pairs ∧
      (∃ W, (U, W) ∈ T.pairs) ∧ (∃ W, (W, V) ∈ T.pairs) := by
  obtain ⟨V', hV', hpV'⟩ :=
    S.corresponds.extend_left_pointed hSY hGY S.countable S.preservesPoint hq U
  obtain ⟨U', hU', hpU'⟩ :=
    hV'.extend_right_pointed hSX hGX (S.countable.insert _) hpV' hp V
  refine ⟨⟨⟨insert (U', V) (insert (U, V') S.pairs),
    (S.countable.insert _).insert _, hU'⟩, hpU'⟩, ?_, ?_, ?_⟩
  · exact (subset_insert _ _).trans (subset_insert _ _)
  · exact ⟨V', mem_insert_of_mem _ (mem_insert _ _)⟩
  · exact ⟨U', mem_insert _ _⟩

end PointedState
end TopologyByExample.ClopenPatterns

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.PointedClopenBackAndForth
section _Consolidated_002

/-!
# The pointed back-and-forth construction

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns
namespace PointedBackAndForth

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [Nonempty X] [Nonempty Y] {p : X} {q : Y}

/-- Coherence of the underlying unpointed history. -/
def Good {a : OmegaOne} (old : Iio a → PointedState p q) : Prop :=
  BackAndForth.Good (fun b ↦ (old b).toState)

/-- The union of the past retains the distinguished-point invariant. -/
def past {a : OmegaOne} (old : Iio a → PointedState p q) (hg : Good old) :
    PointedState p q := by
  refine ⟨BackAndForth.past (fun b ↦ (old b).toState) hg, ?_⟩
  intro C hC
  change C ∈ ⋃ i, BackAndForth.pastSets (fun b ↦ (old b).toState) i at hC
  obtain ⟨i, hi⟩ := mem_iUnion.mp hC
  cases i with
  | none => exact hi.elim
  | some b => exact (old b).preservesPoint C hi

/-- A successor contains every earlier pair and satisfies both new clopen requirements. -/
def StepSpec {a : OmegaOne} (old : Iio a → PointedState p q)
    (U : Clopens X) (V : Clopens Y) (T : PointedState p q) : Prop :=
  BackAndForth.StepSpec (fun b ↦ (old b).toState) U V T.toState

variable [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T1Space X] [T1Space Y]
    [PerfectSpace X] [PerfectSpace Y]

/-- The two extension steps preserve the distinguished P-points. -/
theorem exists_step (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q)
    {a : OmegaOne} (old : Iio a → PointedState p q) (hg : Good old)
    (U : Clopens X) (V : Clopens Y) : ∃ T, StepSpec old U V T := by
  obtain ⟨T, hT, hU, hV⟩ := (past old hg).exists_extend hSX hGX hSY hGY hp hq U V
  refine ⟨T, fun b ↦ ?_, hU, hV⟩
  exact (subset_iUnion (BackAndForth.pastSets (fun c ↦ (old c).toState)) (some b)).trans hT

/-- Select the next pointed state for every coherent history. -/
def next (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q)
    (a : OmegaOne) (old : Iio a → PointedState p q) (U : Clopens X) (V : Clopens Y) :
    PointedState p q := by
  classical
  exact if hg : Good old then (exists_step hSX hGX hSY hGY hp hq old hg U V).choose
    else PointedState.empty p q

/-- The selected state has its full specification when the history is coherent. -/
theorem next_spec (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q)
    (a : OmegaOne) (old : Iio a → PointedState p q) (hg : Good old)
    (U : Clopens X) (V : Clopens Y) :
    StepSpec old U V (next hSX hGX hSY hGY hp hq a old U V) := by
  simp only [next, dite_eq_left hg]
  exact (exists_step hSX hGX hSY hGY hp hq old hg U V).choose_spec

/-- The actual omega-one recursion of pointed correspondences. -/
def stages (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) : OmegaOne → PointedState p q :=
  wellFounded_lt.fix fun a old ↦ next hSX hGX hSY hGY hp hq a
    (fun b ↦ old b.val b.property) (A a) (B a)

/-- Induction verifies coherence and both requirements at every stage. -/
theorem stages_spec (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) (a : OmegaOne) :
    StepSpec (fun b : Iio a ↦ stages hSX hGX hSY hGY hp hq A B b.val)
      (A a) (B a) (stages hSX hGX hSY hGY hp hq A B a) := by
  induction a using (wellFounded_lt : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop)).induction
    with
  | h a ih =>
    have hg : Good (fun b : Iio a ↦ stages hSX hGX hSY hGY hp hq A B b.val) := by
      intro b c hbc
      exact (ih c.val c.property).1 ⟨b.val, hbc⟩
    conv_rhs => rw [stages, WellFounded.fix_eq]
    exact next_spec hSX hGX hSY hGY hp hq a _ hg (A a) (B a)

/-- The union of the constructed correspondences preserves all finite patterns. -/
theorem corresponds_union (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) :
    Corresponds (⋃ a, (stages hSX hGX hSY hGY hp hq A B a).pairs) := by
  apply Corresponds.iUnion (fun a ↦ (stages hSX hGX hSY hGY hp hq A B a).corresponds)
  intro a b
  rcases le_total a b with hab | hba
  · refine ⟨b, ?_, subset_rfl⟩
    rcases hab.eq_or_lt with rfl | hab
    · exact subset_rfl
    · exact (stages_spec hSX hGX hSY hGY hp hq A B b).1 ⟨a, hab⟩
  · refine ⟨a, subset_rfl, ?_⟩
    rcases hba.eq_or_lt with rfl | hba
    · exact subset_rfl
    · exact (stages_spec hSX hGX hSY hGY hp hq A B a).1 ⟨b, hba⟩

/-- The union still agrees at the two distinguished points. -/
theorem preservesPoint_union (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) :
    PreservesPoint (⋃ a, (stages hSX hGX hSY hGY hp hq A B a).pairs) p q := by
  intro C hC
  obtain ⟨a, ha⟩ := mem_iUnion.mp hC
  exact (stages hSX hGX hSY hGY hp hq A B a).preservesPoint C ha

end PointedBackAndForth
end TopologyByExample.ClopenPatterns

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.PPointHomogeneity
section _Consolidated_003

/-!
# P-point homogeneity under CH

The Parovičenko homeomorphism can preserve any prescribed pair of P-points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.ClopenPatterns

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Exhaustive matching clopen signatures reconstruct a homeomorphism
taking one point to another. -/
theorem SamePatterns.exists_homeomorph_pointed [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T2Space X] [T2Space Y]
    {A : ι → Clopens X} {B : ι → Clopens Y} (h : SamePatterns A B)
    (hA : Function.Surjective A) (hB : Function.Surjective B)
    {p : X} {q : Y} (hpq : signature A p = signature B q) :
    ∃ e : X ≃ₜ Y, e p = q := by
  obtain ⟨e, he⟩ := h.exists_homeomorph_signature hA hB
  exact ⟨e, signature_injective hB ((he p).trans hpq)⟩

/-- Omega-one clopen enumerations give a homeomorphism preserving
any prescribed pair of P-points. -/
theorem exists_pointed_homeomorph_of_enumerations [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T2Space X] [T2Space Y]
    [PerfectSpace X] [PerfectSpace Y]
    (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    {p : X} {q : Y} (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y)
    (hA : Function.Surjective A) (hB : Function.Surjective B) :
    ∃ e : X ≃ₜ Y, e p = q := by
  let : Nonempty X := ⟨p⟩
  let : Nonempty Y := ⟨q⟩
  let R := ⋃ a, (PointedBackAndForth.stages hSX hGX hSY hGY hp hq A B a).pairs
  have hr : Corresponds R := PointedBackAndForth.corresponds_union hSX hGX hSY hGY hp hq A B
  have hpoint : PreservesPoint R p q :=
    PointedBackAndForth.preservesPoint_union hSX hGX hSY hGY hp hq A B
  have hleft : Function.Surjective (fun i : R ↦ i.val.1) := by
    intro U
    obtain ⟨a, rfl⟩ := hA U
    obtain ⟨V, hV⟩ := (PointedBackAndForth.stages_spec hSX hGX hSY hGY hp hq A B a).2.1
    exact ⟨⟨(A a, V), mem_iUnion.mpr ⟨a, hV⟩⟩, rfl⟩
  have hright : Function.Surjective (fun i : R ↦ i.val.2) := by
    intro V
    obtain ⟨a, rfl⟩ := hB V
    obtain ⟨U, hU⟩ := (PointedBackAndForth.stages_spec hSX hGX hSY hGY hp hq A B a).2.2
    exact ⟨⟨(U, B a), mem_iUnion.mpr ⟨a, hU⟩⟩, rfl⟩
  exact hr.samePatterns.exists_homeomorph_pointed hleft hright hpoint.signature

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Under CH, the homeomorphism between Parovičenko spaces can carry a chosen P-point
onto any chosen P-point. -/
theorem exists_pointed_homeomorph_of_ch [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T2Space X] [T2Space Y]
    [PerfectSpace X] [PerfectSpace Y] (hCH : continuum.{0} = aleph 1)
    (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hwX : WeightAtMost X continuum) (hwY : WeightAtMost Y continuum)
    {p : X} {q : Y} (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q) :
    ∃ e : X ≃ₜ Y, e p = q := by
  obtain ⟨A, hA⟩ := exists_clopen_enumeration_of_ch hCH hwX
  obtain ⟨B, hB⟩ := exists_clopen_enumeration_of_ch hCH hwY
  exact exists_pointed_homeomorph_of_enumerations hSX hGX hSY hGY hp hq A B hA hB

end TopologyByExample.ClopenPatterns
namespace TopologyByExample.StoneCechRemainder

/-- Assuming CH, any two P-points of the canonical remainder are related by a homeomorphism. -/
theorem exists_homeomorph_pPoints (hCH : continuum.{0} = aleph 1)
    {p q : StoneCechRemainder} (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q) :
    ∃ e : StoneCechRemainder ≃ₜ StoneCechRemainder, e p = q :=
  ClopenPatterns.exists_pointed_homeomorph_of_ch hCH
    countableSeparation infiniteGdeltaInterior countableSeparation infiniteGdeltaInterior
    weightAtMost_continuum weightAtMost_continuum hp hq

end TopologyByExample.StoneCechRemainder

end
end _Consolidated_003

end _Consolidated_002
