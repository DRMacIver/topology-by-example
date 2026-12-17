/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Tactic.FunProp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Ring
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.TinyBundle012
public import TopologyByExample.Theorems.BlockData
public import TopologyByExample.Theorems.TinyBundle037

/-!
# `TopologyByExample.Spaces.TinyBundle013`

Antichain bundle of 5 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.AxisCompact
section _Consolidated_001

/-!
# The compact topology of a translation-invariant block system

As in the incidence topology, each nonempty open set has complement covered
by finitely many blocks. Its trace on a block is empty or cofinite. Every point
belongs to some block, so allowing a finite number of exceptional points in
the covering condition gives the same topology.

Every subset is compact. On an uncountable group the blocks are exactly the
infinite proper irreducible closed subsets. Hence every homeomorphism preserves
the blocks and therefore acts by a translation. Any countably infinite family
of distinct blocks has countable dense union.

This file adapts David R. MacIver’s IncidenceTopology. It was written by
Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.Incidence.AxisCompact

variable {G : Type} [Group G]

/-- The points of the compact incidence topology. -/
def Point (_D : BlockData G) := G

variable (D : BlockData G)

/-- The point indexed by a group element. -/
abbrev pt (x : G) : Point D := x

/-- The group element indexing a point. -/
abbrev val (x : Point D) : G := x

instance [Uncountable G] : Uncountable (Point D) := inferInstanceAs (Uncountable G)

/-- A distinguished set in the new space. -/
abbrev block (i : D.blocks) : Set (Point D) := i.val

private theorem cover (x : Point D) : ∃ i, x ∈ block D i := by
  obtain ⟨B, hB⟩ := D.nonempty
  obtain ⟨b, hb⟩ := (D.inf B hB).nonempty
  exact ⟨⟨_, D.left (val D x * b⁻¹) B hB⟩, b, hb, inv_mul_cancel_right _ _⟩

private theorem block_inf (i : D.blocks) : (block D i).Infinite := D.inf _ i.property

private theorem block_inter {i j : D.blocks} (h : i ≠ j) :
    (block D i ∩ block D j).Finite :=
  D.inter _ i.property _ j.property fun he ↦ h (Subtype.ext he)

/-- Sets covered by finitely many blocks. -/
def Small (A : Set (Point D)) : Prop :=
  ∃ I : Set D.blocks, I.Finite ∧ A ⊆ ⋃ i ∈ I, block D i

private theorem small_block (i : D.blocks) : Small D (block D i) :=
  ⟨{i}, finite_singleton i, fun _ hx ↦ mem_iUnion₂.mpr ⟨i, rfl, hx⟩⟩

private theorem small_subset {A B : Set (Point D)} (h : Small D A) (hs : B ⊆ A) :
    Small D B := by
  obtain ⟨I, hi, hsub⟩ := h
  exact ⟨I, hi, hs.trans hsub⟩

instance : TopologicalSpace (Point D) where
  IsOpen U := (U.Nonempty → Small D Uᶜ) ∧
    ∀ i, ∀ x ∈ U, x ∈ block D i → (block D i \ U).Finite
  isOpen_univ := by
    refine ⟨fun _ ↦ ⟨∅, finite_empty, by simp⟩, ?_⟩
    simp
  isOpen_inter U V hu hv := by
    constructor
    · rintro ⟨x, hx, hy⟩
      obtain ⟨I, hi, hI⟩ := hu.1 ⟨x, hx⟩
      obtain ⟨J, hj, hJ⟩ := hv.1 ⟨x, hy⟩
      rw [compl_inter]
      exact ⟨I ∪ J, hi.union hj, union_subset
        (hI.trans (biUnion_mono subset_union_left fun _ _ ↦ Subset.rfl))
        (hJ.trans (biUnion_mono subset_union_right fun _ _ ↦ Subset.rfl))⟩
    · rintro i x ⟨hx, hy⟩ h
      rw [sdiff_inter]
      exact (hu.2 i x hx h).union (hv.2 i x hy h)
  isOpen_sUnion S hs := by
    constructor
    · rintro ⟨x, U, hu, hx⟩
      exact small_subset D ((hs U hu).1 ⟨x, hx⟩)
        (compl_subset_compl.mpr (subset_sUnion_of_mem hu))
    · rintro i x ⟨U, hu, hx⟩ h
      exact ((hs U hu).2 i x hx h).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hu))

/-- Each block meeting an open set has cofinite trace on it. -/
theorem open_iff {U : Set (Point D)} : IsOpen U ↔ (U.Nonempty → Small D Uᶜ) ∧
    ∀ i, ∀ x ∈ U, x ∈ block D i → (block D i \ U).Finite := Iff.rfl

instance : T1Space (Point D) where
  t1 x := by
    obtain ⟨i, hi⟩ := cover D x
    rw [← isOpen_compl_iff, open_iff, compl_compl]
    refine ⟨fun _ ↦ small_subset D (small_block D i) (singleton_subset_iff.mpr hi), ?_⟩
    intro j y hy hj
    rw [sdiff_compl]
    exact (finite_singleton x).subset inter_subset_right

private theorem compact_of_punctures (A : Set (Point D))
    (h : ∀ x ∈ A, ∀ U : Set (Point D), IsOpen U → x ∈ U → IsCompact (A \ U)) :
    IsCompact A := by
  classical
  rcases A.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  apply isCompact_of_finite_subcover
  intro ι U ho hcov
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
  obtain ⟨s, hs⟩ := (h x hx _ (ho i) hi).elim_finite_subcover U ho (sdiff_subset.trans hcov)
  refine ⟨insert i s, fun y hy ↦ ?_⟩
  by_cases h : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
  obtain ⟨j, hj, h'⟩ := mem_iUnion₂.mp (hs ⟨hy, h⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, h'⟩

private theorem compact_small {A : Set (Point D)} (h : Small D A) : IsCompact A := by
  obtain ⟨I, hi, hs⟩ := h
  rw [← inter_eq_self_of_subset_left hs, inter_iUnion₂]
  refine hi.isCompact_biUnion fun i _ ↦ compact_of_punctures D _ ?_
  rintro x ⟨-, hx⟩ U ho hu
  apply Set.Finite.isCompact
  exact (((open_iff D).mp ho).2 i x hu hx).subset fun _ h ↦ ⟨h.1.2, h.2⟩

instance : NoetherianSpace (Point D) := by
  refine noetherianSpace_iff_isCompact.mpr fun A ↦ compact_of_punctures D A ?_
  intro x _ U ho hu
  exact compact_small D (small_subset D (((open_iff D).mp ho).1 ⟨x, hu⟩) fun _ h ↦ h.2)

/-- No infinite Noetherian space is Hausdorff. -/
theorem notT2Y : ¬ T2Space (Point D) := by
  intro ht
  obtain ⟨B, hB⟩ := D.nonempty
  have : Finite (Point D) := NoetherianSpace.finite
  exact block_inf D ⟨B, hB⟩ (Set.toFinite _)

private theorem small_closed {A : Set (Point D)} (hc : IsClosed A) (hn : A ≠ univ) :
    Small D A := by
  simpa only [compl_compl] using
    ((open_iff D).mp hc.isOpen_compl).1 (nonempty_compl.mpr hn)

/-- Every proper closed set is countable. -/
theorem closed_countable {A : Set (Point D)} (hc : IsClosed A) (hn : A ≠ univ) :
    A.Countable := by
  obtain ⟨I, hi, hs⟩ := small_closed D hc hn
  exact (hi.countable.biUnion (t := fun i _ ↦ block D i)
    (fun i _ ↦ D.count _ i.property)).mono hs

private def translate (a : G) (i : D.blocks) : D.blocks := ⟨_, D.left a i i.property⟩

/-- Continuity of left multiplication. -/
theorem cont (a : G) : Continuous (fun x : Point D ↦ pt D (a * val D x)) := by
  let f (x : Point D) := pt D (a * val D x)
  have hf : Function.Injective f := by
    intro x y h
    change val D x = val D y
    exact mul_left_cancel (show a * val D x = a * val D y from h)
  rw [continuous_def]
  intro U ho
  rw [open_iff] at ho ⊢
  constructor
  · rintro ⟨x, hx⟩
    obtain ⟨I, hi, hs⟩ := ho.1 ⟨f x, hx⟩
    refine ⟨translate D a⁻¹ '' I, hi.image _, fun y hy ↦ ?_⟩
    obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (hs (show f y ∈ Uᶜ from hy))
    exact mem_iUnion₂.mpr ⟨_, mem_image_of_mem _ hi, a * val D y, hyi,
      inv_mul_cancel_left _ _⟩
  · intro i x hx hx'
    have hz : f x ∈ block D (translate D a i) := ⟨val D x, hx', rfl⟩
    refine ((ho.2 _ _ hx hz).preimage hf.injOn).subset ?_
    intro y hy
    exact ⟨⟨val D y, hy.1, rfl⟩, hy.2⟩

/-- Left multiplication acts by homeomorphisms. -/
def leftY (a : G) : Point D ≃ₜ Point D where
  toFun x := pt D (a * val D x)
  invFun x := pt D (a⁻¹ * val D x)
  left_inv x := inv_mul_cancel_left a (val D x)
  right_inv x := mul_inv_cancel_left a (val D x)
  continuous_toFun := cont D _
  continuous_invFun := cont D _

private theorem block_closed (i : D.blocks) : IsClosed (block D i) := by
  rw [← isOpen_compl_iff, open_iff, compl_compl]
  refine ⟨fun _ ↦ small_block D i, fun j x hx hj ↦ ?_⟩
  rw [sdiff_compl]
  exact block_inter D (by rintro rfl; exact hx hj)

private theorem block_irreducible (i : D.blocks) : IsIrreducible (block D i) := by
  refine ⟨(block_inf D i).nonempty, ?_⟩
  rintro U V hu hv ⟨x, hx, hx'⟩ ⟨y, hy, hy'⟩
  by_contra hn
  apply block_inf D i
  refine ((((open_iff D).mp hu).2 i _ hx' hx).union
    (((open_iff D).mp hv).2 i _ hy' hy)).subset ?_
  intro z hz
  by_cases h : z ∈ U
  · exact Or.inr ⟨hz, fun h' ↦ hn ⟨z, hz, h, h'⟩⟩
  exact Or.inl ⟨hz, h⟩

private theorem recognize {A : Set (Point D)} (hc : IsClosed A) (hn : A ≠ univ)
    (hi : A.Infinite) (hr : IsIrreducible A) : ∃ i, A = block D i := by
  classical
  obtain ⟨I, hI, hs⟩ := small_closed D hc hn
  have hf := hI.image (block D)
  obtain ⟨B, hB, hsub⟩ := isIrreducible_iff_sUnion_isClosed.mp hr hf.toFinset
    (by
      intro B hB
      obtain ⟨i, _, rfl⟩ := hf.mem_toFinset.mp hB
      exact block_closed D i)
    (by rwa [hf.coe_toFinset, sUnion_image])
  obtain ⟨i, _, rfl⟩ := hf.mem_toFinset.mp hB
  refine ⟨i, Subset.antisymm hsub ?_⟩
  intro x hx
  by_contra ha
  have hfin := ((open_iff D).mp hc.isOpen_compl).2 i x ha hx
  rw [sdiff_compl] at hfin
  exact hi (hfin.subset fun _ h ↦ ⟨hsub h, h⟩)

variable [Uncountable G]

instance : PreirreducibleSpace (Point D) where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
    have hU := closed_countable D hu.isClosed_compl (fun h ↦
      (show x ∈ Uᶜ from h.symm ▸ mem_univ x) hx)
    have hV := closed_countable D hv.isClosed_compl (fun h ↦
      (show y ∈ Vᶜ from h.symm ▸ mem_univ y) hy)
    by_contra hn
    apply not_countable_univ (α := Point D)
    refine (hU.union hV).mono fun z _ ↦ ?_
    by_cases hz : z ∈ U
    · exact Or.inr (fun hv ↦ hn ⟨z, trivial, hz, hv⟩)
    exact Or.inl hz

instance : SeparableSpace (Point D) := by
  have hi : Infinite D.blocks := by
    by_contra! hf
    exact not_countable_univ (α := Point D) ((countable_iUnion
      (t := fun i ↦ block D i) (fun i ↦ D.count _ i.property)).mono
        fun x _ ↦ mem_iUnion.mpr (cover D x))
  let f := Infinite.natEmbedding D.blocks
  refine ⟨⋃ n, block D (f n), countable_iUnion (fun n ↦ D.count _ (f n).property),
    dense_iff_inter_open.mpr ?_⟩
  intro U ho hu
  obtain ⟨I, hI, hs⟩ := ((open_iff D).mp ho).1 hu
  obtain ⟨n, hn⟩ := (hI.preimage f.injective.injOn).exists_notMem
  by_contra hh
  apply block_inf D (f n)
  have hfin : (⋃ i ∈ I, block D (f n) ∩ block D i).Finite :=
    hI.biUnion fun i hi ↦ block_inter D (fun he ↦ hn (show f n ∈ I from he.symm ▸ hi))
  apply hfin.subset
  intro x hx
  have hu' : x ∈ Uᶜ := fun h ↦ hh ⟨x, h, mem_iUnion.mpr ⟨n, hx⟩⟩
  obtain ⟨i, hi, hx'⟩ := mem_iUnion₂.mp (hs hu')
  exact mem_iUnion₂.mpr ⟨i, hi, hx, hx'⟩

private theorem image_block (e : Point D ≃ₜ Point D) (B : Set G) (hB : B ∈ D.blocks) :
    (e.toEquiv : Equiv.Perm G) '' B ∈ D.blocks := by
  let i : D.blocks := ⟨B, hB⟩
  have hc : (e '' block D i).Countable :=
    (show (block D i).Countable from D.count _ hB).image e
  obtain ⟨j, hj⟩ := recognize D (e.isClosedMap _ (block_closed D i))
    (fun he ↦ not_countable_univ (he ▸ hc)) ((block_inf D i).image e.injective.injOn)
    ((block_irreducible D i).image e e.continuous.continuousOn)
  have he : (e.toEquiv : Equiv.Perm G) '' B = j.val := hj
  exact he.symm ▸ j.property

/-- Every homeomorphism preserves the block system, so is a left translation. -/
theorem shiftY (e : Point D ≃ₜ Point D) :
    ∃ a : G, ∀ x, e x = pt D (a * val D x) := by
  let f : Equiv.Perm G := e.toEquiv
  apply D.rigid f
  intro B
  refine ⟨image_block D e B, fun h ↦ ?_⟩
  have hh : f.symm '' (f '' B) ∈ D.blocks := image_block D e.symm _ h
  rwa [Equiv.symm_image_image] at hh

/-- There is a unique translation taking any given point to any other. -/
theorem sharpY : UniquelyHomogeneousSpace (Point D) where
  out x y := by
    let a := val D y * (val D x)⁻¹
    have ha : a * val D x = val D y := inv_mul_cancel_right _ _
    refine ⟨leftY D a, ha, fun f hf ↦ ?_⟩
    obtain ⟨b, hb⟩ := shiftY D f
    have he : b * val D x = val D y := (hb x).symm.trans hf
    rw [mul_right_cancel (he.trans ha.symm)] at hb
    exact Homeomorph.ext hb

end TopologyByExample.Spaces.Incidence.AxisCompact
end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CompleteErdosTruncation
section _Consolidated_002

/-!
# `TopologyByExample.Spaces.CompleteErdosTruncation`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.CompleteErdosBoundedClopen
section _Consolidated_001

/-!
# Bounded clopen obstructions in complete Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
open scoped lp
namespace TopologyByExample.CompleteErdosSpace
open ErdosSpace (initialSum partial_succ partial_apply single inclusion_single)

/-- A clopen neighbourhood of zero cannot be bounded. -/
theorem not_clopen_bounded_zero {U : Set CompleteErdosSpace} (hU : IsClopen U) (h0 : 0 ∈ U)
    (R : ℝ) (hb : ∀ x ∈ U, ‖inclusion x‖ ≤ R) : False := by
  classical
  let State (n : ℕ) := {x : U // ∀ k, n ≤ k → x.val.val k = 0}
  let pick (n : ℕ) (x : State n) := Nat.find
    (exists_dyadic_append hU.isOpen x.val.property n (x.property n le_rfl))
  let next (n : ℕ) (x : State n) : State (n + 1) :=
    ⟨⟨append x.val.val n (pick n x) (x.property n le_rfl), Nat.find_spec
      (exists_dyadic_append hU.isOpen x.val.property n (x.property n le_rfl))⟩, by
      intro k hk
      have hkn : k ≠ n := by omega
      change x.val.val.val k +
        Pi.single (M := fun _ : ℕ ↦ ℝ) n ((1 / 2 : ℝ) ^ pick n x) k = 0
      simp [hkn, x.property k (by omega)]⟩
  let u : (n : ℕ) → State n := Nat.rec ⟨⟨0, h0⟩, fun _ _ ↦ rfl⟩ next
  let m : ℕ → ℕ := fun n ↦ pick n (u n)
  let q : ℕ → ℚ := fun n ↦ (1 / 2 : ℚ) ^ m n
  have hu : ∀ n, inclusion (u n).val.val = initialSum q n := by
    intro n
    induction n with
    | zero => simp [u]
    | succ n ih =>
      change inclusion (append (u n).val.val n (m n) ((u n).property n le_rfl)) =
        initialSum q (n + 1)
      rw [inclusion_append, ih, partial_succ]
  obtain ⟨x, _, hlim⟩ := ErdosSpace.exists_limit_of_bounded_partial q R
    (fun n ↦ hu n ▸ hb (u n).val.val (u n).val.property)
  have hshift : Tendsto (fun n ↦ initialSum q (n + 1)) atTop (𝓝 x) :=
    hlim.comp (tendsto_add_atTop_nat 1)
  have hterm : Tendsto (fun n ↦ single n (q n)) atTop (𝓝 0) := by
    simpa only [partial_succ, add_sub_cancel_left, sub_self] using hshift.sub hlim
  have hm : ∀ᶠ n in atTop, m n ≠ 0 := by
    have hn := (tendsto_order.mp hterm.norm).2 1 (by simp)
    filter_upwards [hn] with n hn
    intro he
    change ‖single n (q n)‖ < 1 at hn
    rw [ErdosSpace.norm_single] at hn
    simp [q, he] at hn
  have hout : ∀ᶠ n in atTop, initialSum q n + single n (2 * q n) ∈ inclusion '' Uᶜ := by
    filter_upwards [hm] with n hmn
    obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero hmn
    have hp : (1 / 2 : ℚ) ^ k = 2 * q n := by
      dsimp [q]
      rw [hk, pow_succ]
      ring
    have hf := Nat.find_min
      (exists_dyadic_append hU.isOpen (u n).val.property n ((u n).property n le_rfl))
      (show k < pick n (u n) by change k < m n; omega)
    refine ⟨append (u n).val.val n k ((u n).property n le_rfl), hf, ?_⟩
    rw [inclusion_append, hu, hp]
  have hx : x ∈ inclusion '' U :=
    (isometry_inclusion.isClosedEmbedding.isClosedMap U hU.isClosed).mem_of_tendsto hlim
      (Eventually.of_forall fun n ↦ ⟨(u n).val.val, (u n).val.property, hu n⟩)
  have hlim' : Tendsto (fun n ↦ initialSum q n + single n (2 * q n)) atTop (𝓝 x) := by
    have he : ∀ n, initialSum q n + single n (2 * q n) =
        initialSum q (n + 1) + single n (q n) := by
      intro n
      rw [two_mul, ErdosSpace.single_add, partial_succ, add_assoc]
    simpa only [he, add_zero] using hshift.add hterm
  have hx' : x ∈ inclusion '' Uᶜ :=
    (isometry_inclusion.isClosedEmbedding.isClosedMap Uᶜ hU.compl.isClosed).mem_of_tendsto
      hlim' hout
  obtain ⟨y, hy, hye⟩ := hx
  obtain ⟨z, hz, hze⟩ := hx'
  exact hz (isometry_inclusion.injective (hye.trans hze.symm) ▸ hy)

end TopologyByExample.CompleteErdosSpace

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.CompleteErdosTruncation
section _Consolidated_002

/-!
# Finite-coordinate approximations in complete Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
open scoped lp
namespace TopologyByExample.CompleteErdosSpace

/-- Retain the first coordinates and replace the rest by zero. -/
def truncate (n : ℕ) (x : CompleteErdosSpace) : CompleteErdosSpace :=
  ⟨∑ i ∈ Finset.range n, lp.single 2 i (x.val i), fun k ↦ by
    have he : (∑ i ∈ Finset.range n, lp.single 2 i (x.val i)) k =
        if k < n then x.val k else 0 := by
      change (∑ i ∈ Finset.range n, (lp.single 2 i (x.val i) : ℓ²(ℕ, ℝ))) k = _
      simp only [lp.coeFn_sum, Finset.sum_apply, lp.single_apply]
      simp
    rw [he]
    split_ifs
    · exact x.property k
    · exact Or.inl rfl⟩

@[simp] theorem truncate_apply (n : ℕ) (x : CompleteErdosSpace) (k : ℕ) :
    (truncate n x).val k = if k < n then x.val k else 0 := by
  change (∑ i ∈ Finset.range n, (lp.single 2 i (x.val i) : ℓ²(ℕ, ℝ))) k = _
  simp only [lp.coeFn_sum, Finset.sum_apply, lp.single_apply]
  simp

/-- Finite-coordinate truncation is continuous. -/
theorem continuous_truncate (n : ℕ) : Continuous (truncate n) := by
  apply Continuous.subtype_mk
  apply continuous_finsetSum
  intro i _
  exact (lp.isometry_single (p := 2) i).continuous.comp
    ((lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 2 i).continuous.comp continuous_subtypeVal)

/-- Truncations converge in the Hilbert metric. -/
theorem tendsto_truncate (x : CompleteErdosSpace) :
    Tendsto (fun n ↦ truncate n x) atTop (𝓝 x) := by
  apply tendsto_subtype_rng.mpr
  exact (lp.hasSum_single (p := 2) (by norm_num) x.val).tendsto_sum_nat

/-- Each allowed coordinate has norm at most one. -/
theorem norm_coordinate_le_one (x : CompleteErdosSpace) (k : ℕ) : ‖x.val k‖ ≤ 1 := by
  rcases x.property k with h | ⟨m, hm⟩
  · rw [h, norm_zero]
    norm_num
  · rw [← hm, norm_pow]
    exact pow_le_one₀ (norm_nonneg _) (by norm_num)

/-- Truncated points have a norm bound depending only on the number of coordinates. -/
theorem norm_truncate_le (n : ℕ) (x : CompleteErdosSpace) : ‖(truncate n x).val‖ ≤ n := by
  calc
    _ ≤ ∑ i ∈ Finset.range n, ‖lp.single (E := fun _ : ℕ ↦ ℝ) 2 i (x.val i)‖ :=
      norm_sum_le _ _
    _ ≤ ∑ _i ∈ Finset.range n, (1 : ℝ) := by
      apply Finset.sum_le_sum
      intro i _
      rw [lp.norm_single (by norm_num)]
      exact norm_coordinate_le_one x i
    _ = n := by simp

/-- Replace an initial coordinate segment by that of a fixed point. -/
def replacePrefix (n : ℕ) (a x : CompleteErdosSpace) : CompleteErdosSpace :=
  ⟨(truncate n a).val + x.val - (truncate n x).val, fun k ↦ by
    change (truncate n a).val k + x.val k - (truncate n x).val k ∈ dyadicValues
    by_cases hk : k < n
    · simpa [truncate_apply, hk] using a.property k
    · simpa [truncate_apply, hk] using x.property k⟩

/-- Replacing finitely many coordinates is continuous. -/
theorem continuous_replacePrefix (n : ℕ) (a : CompleteErdosSpace) :
    Continuous (replacePrefix n a) := by
  apply Continuous.subtype_mk
  exact (continuous_const.add continuous_subtypeVal).sub
    (continuous_subtypeVal.comp (continuous_truncate n))

@[simp] theorem replacePrefix_zero (n : ℕ) (a : CompleteErdosSpace) :
    replacePrefix n a 0 = truncate n a := by
  apply Subtype.ext
  apply lp.ext
  funext k
  have hz : (0 : CompleteErdosSpace).val k = 0 := rfl
  simp [replacePrefix, truncate_apply, hz]

/-- The original norm is bounded by the replaced norm and two finite-coordinate bounds. -/
theorem norm_le_replacePrefix (n : ℕ) (a x : CompleteErdosSpace) :
    ‖x.val‖ ≤ ‖(replacePrefix n a x).val‖ + ‖(truncate n a).val‖ + n := by
  calc
    ‖x.val‖ = ‖((replacePrefix n a x).val - (truncate n a).val) +
        (truncate n x).val‖ := by congr 1; dsimp [replacePrefix]; abel
    _ ≤ ‖(replacePrefix n a x).val - (truncate n a).val‖ + ‖(truncate n x).val‖ :=
      norm_add_le _ _
    _ ≤ (‖(replacePrefix n a x).val‖ + ‖(truncate n a).val‖) + n :=
      add_le_add (norm_sub_le _ _) (norm_truncate_le n x)

/-- Every nonempty clopen set in complete dyadic Erdős space is unbounded. -/
theorem not_clopen_bounded {U : Set CompleteErdosSpace} (hU : IsClopen U)
    (hne : U.Nonempty) (R : ℝ) (hb : ∀ x ∈ U, ‖inclusion x‖ ≤ R) : False := by
  obtain ⟨a, ha⟩ := hne
  obtain ⟨n, hn⟩ := ((tendsto_truncate a).eventually (hU.isOpen.mem_nhds ha)).exists
  let V : Set CompleteErdosSpace := replacePrefix n a ⁻¹' U
  have hV : IsClopen V := hU.preimage (continuous_replacePrefix n a)
  have hzero : (0 : CompleteErdosSpace) ∈ V := by simpa [V] using hn
  apply not_clopen_bounded_zero hV hzero (R + ‖(truncate n a).val‖ + n)
  intro x hx
  have hbound := hb (replacePrefix n a x) hx
  change ‖(replacePrefix n a x).val‖ ≤ R at hbound
  change ‖x.val‖ ≤ _
  exact (norm_le_replacePrefix n a x).trans (by gcongr)

/-- A nonempty clopen set contains points of arbitrarily large norm. -/
theorem exists_norm_gt_of_isClopen {U : Set CompleteErdosSpace} (hU : IsClopen U)
    (hne : U.Nonempty) (R : ℝ) : ∃ x ∈ U, R < ‖inclusion x‖ := by
  by_contra h
  push Not at h
  exact not_clopen_bounded hU hne R h

end TopologyByExample.CompleteErdosSpace

end
end _Consolidated_002

end _Consolidated_002

-- Source: TopologyByExample.Spaces.LambdaConnectedIntervals
section _Consolidated_003

/-!
# Connected subsets between two real points of Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.GillmanJerisonLambda

/-- A connected subset avoiding two real endpoints cannot leave the interval between them
if it meets that interval. -/
theorem connected_subset_real_interval {s : Set GillmanJerisonLambda}
    (hs : IsPreconnected s) {a b x : ℝ} (hax : a < x) (hxb : x < b)
    (hx : real x ∈ s) (ha : real a ∉ s) (hb : real b ∉ s) :
    s ⊆ real '' Ioo a b := by
  let K := real '' Icc a b
  let U := real '' Ioo a b
  have hK : IsClosed K := (isCompact_Icc.image continuous_real).isClosed
  have hU : IsOpen U := isOpenEmbedding_real.isOpenMap _ isOpen_Ioo
  have hUK : U ⊆ K := image_mono Ioo_subset_Icc_self
  have hcover : s ⊆ K ∪ Uᶜ := by
    intro p _
    by_cases hp : p ∈ U
    · exact Or.inl (hUK hp)
    · exact Or.inr hp
  have hdis : s ∩ (K ∩ Uᶜ) = ∅ := by
    apply eq_empty_iff_forall_notMem.2
    rintro p ⟨hp, ⟨y, hy, rfl⟩, hn⟩
    have hyne : y ≠ a ∧ y ≠ b := by
      constructor
      · intro h; exact ha (h ▸ hp)
      · intro h; exact hb (h ▸ hp)
    exact hn ⟨y, ⟨lt_of_le_of_ne hy.1 hyne.1.symm, lt_of_le_of_ne hy.2 hyne.2⟩, rfl⟩
  rcases (isPreconnected_iff_subset_of_disjoint_closed.1 hs) K Uᶜ hK hU.isClosed_compl
      hcover hdis with h | h
  · intro p hp
    obtain ⟨y, hy, rfl⟩ := h hp
    refine ⟨y, ⟨?_, ?_⟩, rfl⟩
    · apply lt_of_le_of_ne hy.1
      intro he
      exact ha (he ▸ hp)
    · apply lt_of_le_of_ne hy.2
      intro he
      exact hb (he ▸ hp)
  · exact False.elim (h hx ⟨x, ⟨hax, hxb⟩, rfl⟩)

end TopologyByExample.GillmanJerisonLambda
end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.NovakSpace
section _Consolidated_004

/-!
# Novak's subspace of beta N

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Cardinal
namespace TopologyByExample.NovakSpace
open NovakAccumulation

/-- One point selected for each countably infinite subset. -/
def chosen : NovakRecursion.Index κ → Ultrafilter ℕ :=
  NovakRecursion.points κ aleph0_lt_kappa.le NovakInvolution.extension
    (fun a ↦ eligible (enumeration a)) (fun a ↦ (cardinal_eligible (enumeration a)).ge)

/-- The set of selected nonprincipal ultrafilters. -/
def selected : Set (Ultrafilter ℕ) := range chosen

/-- Novak's underlying subset of beta N. -/
def underlying : Set (Ultrafilter ℕ) := principals ∪ selected

/-- Novak's space with the subspace topology. -/
abbrev Carrier := underlying

/-- Every chosen point satisfies the prescribed accumulation and avoidance conditions. -/
theorem chosen_mem (a : NovakRecursion.Index κ) : chosen a ∈ eligible (enumeration a) :=
  (NovakRecursion.points_spec κ aleph0_lt_kappa.le NovakInvolution.extension
    (fun a ↦ eligible (enumeration a)) (fun a ↦ (cardinal_eligible (enumeration a)).ge) a).1

/-- The selected set contains no principal ultrafilter. -/
theorem selected_disjoint_principals : Disjoint selected principals := by
  apply disjoint_left.mpr
  rintro _ ⟨a, rfl⟩ hp
  exact (chosen_mem a).2 (Or.inr hp)

/-- The selected set is disjoint from its image under the adjacent-integer involution. -/
theorem selected_disjoint_image : Disjoint selected (NovakInvolution.extension '' selected) :=
  NovakRecursion.disjoint_image κ aleph0_lt_kappa.le NovakInvolution.extension
    NovakInvolution.extension_involutive NovakInvolution.extension_ne
    (fun a ↦ eligible (enumeration a)) (fun a ↦ (cardinal_eligible (enumeration a)).ge)

/-- Every countably infinite ambient subset has a new closure point in the selected set. -/
theorem meets_accumulation (S : Family) : ∃ p ∈ selected, p ∈ closure S.val ∧ p ∉ S.val := by
  obtain ⟨a, rfl⟩ := enumeration.surjective S
  exact ⟨chosen a, mem_range_self a, (chosen_mem a).1,
    fun hp ↦ (chosen_mem a).2 (Or.inl hp)⟩

/-- The selected set already has full ambient cardinality. -/
theorem cardinal_selected : #selected = κ := by
  have hi : Function.Injective chosen :=
    NovakRecursion.points_injective κ aleph0_lt_kappa.le NovakInvolution.extension
      (fun a ↦ eligible (enumeration a)) (fun a ↦ (cardinal_eligible (enumeration a)).ge)
  rw [selected, mk_range_eq _ hi]
  exact Cardinal.mk_ord_toType _

/-- Novak's space has cardinality two to the continuum. -/
theorem cardinal_carrier : #Carrier = κ := by
  apply le_antisymm
  · exact cardinal_ambient ▸ mk_subtype_le (fun x ↦ x ∈ underlying)
  · rw [← cardinal_selected]
    exact mk_le_mk_of_subset (show selected ⊆ underlying from subset_union_right)

/-- The principal ultrafilters form a dense subset of Novak's ambient subset. -/
theorem dense_underlying : Dense underlying :=
  denseRange_pure.mono subset_union_left

/-- Every infinite subset of the carrier has an ambient accumulation point in the carrier. -/
theorem exists_accPt {B : Set (Ultrafilter ℕ)} (hB : B.Infinite) :
    ∃ p ∈ underlying, AccPt p (𝓟 B) := by
  let f := hB.natEmbedding
  let C : Set (Ultrafilter ℕ) := range (fun n ↦ (f n).val)
  have hC : C.Infinite := infinite_range_of_injective (Subtype.val_injective.comp f.injective)
  have hCB : C ⊆ B := by rintro _ ⟨n, rfl⟩; exact (f n).property
  obtain ⟨p, hp, hpc, hpn⟩ := meets_accumulation ⟨C, countable_range _, hC⟩
  refine ⟨p, Or.inr hp, ?_⟩
  apply accPt_iff_nhds.mpr
  intro U hU
  obtain ⟨q, hqU, hqC⟩ := mem_closure_iff_nhds.mp hpc U hU
  exact ⟨q, ⟨hqU, hCB hqC⟩, fun he ↦ hpn (he ▸ hqC)⟩

/-- Novak's subspace is countably compact. -/
theorem isCountablyCompact_underlying : IsCountablyCompact underlying :=
  isCountablyCompact_iff_infinite_subset_has_accPt.mpr fun _ _ hB ↦ exists_accPt hB

/-- Novak's space is countably compact. -/
instance : CountablyCompactSpace Carrier :=
  isCountablyCompact_iff_countablyCompactSpace.mp isCountablyCompact_underlying

end TopologyByExample.NovakSpace
end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.SparseTwin019
section _Consolidated_005

/-!
# `TopologyByExample.Spaces.SparseTwin019`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.BucketHandle
section _Consolidated_001

/-!
# The bucket-handle continuum

The carrier is the inverse limit of unit intervals under the tent map.
Its indecomposability follows from the two-subcontinuum bonding criterion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set
open TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.BucketHandle

/-- The midpoint of the unit interval. -/
def midpoint : unitInterval := ⟨1 / 2, by constructor <;> norm_num⟩

/-- The full tent map on the unit interval. -/
def tent : C(unitInterval, unitInterval) where
  toFun x := ⟨min (2 * (x : ℝ)) (2 - 2 * (x : ℝ)), by
    constructor
    · apply le_min <;> have := x.property.1 <;> have := x.property.2 <;> linarith
    · rcases le_total (x : ℝ) (1 / 2) with h | h
      · exact (min_le_left _ _).trans (by linarith)
      · exact (min_le_right _ _).trans (by linarith)⟩
  continuous_toFun := by fun_prop

/-- The tent map rises linearly on the left half. -/
theorem tent_of_le_half (x : unitInterval) (hx : (x : ℝ) ≤ 1 / 2) :
    (tent x : ℝ) = 2 * (x : ℝ) := by
  change min (2 * (x : ℝ)) (2 - 2 * (x : ℝ)) = 2 * (x : ℝ)
  exact min_eq_left (by linarith)

/-- The tent map falls linearly on the right half. -/
theorem tent_of_half_le (x : unitInterval) (hx : 1 / 2 ≤ (x : ℝ)) :
    (tent x : ℝ) = 2 - 2 * (x : ℝ) := by
  change min (2 * (x : ℝ)) (2 - 2 * (x : ℝ)) = 2 - 2 * (x : ℝ)
  exact min_eq_right (by linarith)

/-- A connected subset containing zero and the midpoint covers the tent's range. -/
theorem tent_image_eq_univ_of_left {A : Set unitInterval} (hA : IsPreconnected A)
    (h₀ : 0 ∈ A) (hm : midpoint ∈ A) : tent '' A = univ := by
  apply eq_univ_of_forall
  intro y
  let x : unitInterval := ⟨(y : ℝ) / 2, by
    have := y.property.1; have := y.property.2; constructor <;> linarith⟩
  have hxm : x ≤ midpoint := by
    change (y : ℝ) / 2 ≤ 1 / 2
    have := y.property.2
    linarith
  refine ⟨x, hA.Icc_subset h₀ hm ⟨bot_le, hxm⟩, ?_⟩
  apply Subtype.ext
  rw [tent_of_le_half x hxm]
  dsimp [x]
  ring

/-- A connected subset containing the midpoint and one covers the tent's range. -/
theorem tent_image_eq_univ_of_right {A : Set unitInterval} (hA : IsPreconnected A)
    (hm : midpoint ∈ A) (h₁ : 1 ∈ A) : tent '' A = univ := by
  apply eq_univ_of_forall
  intro y
  let x : unitInterval := ⟨1 - (y : ℝ) / 2, by
    have := y.property.1; have := y.property.2; constructor <;> linarith⟩
  have hmx : midpoint ≤ x := by
    change 1 / 2 ≤ 1 - (y : ℝ) / 2
    have := y.property.2
    linarith
  refine ⟨x, hA.Icc_subset hm h₁ ⟨hmx, le_top⟩, ?_⟩
  apply Subtype.ext
  rw [tent_of_half_le x hmx]
  dsimp [x]
  ring

/-- The tent map is onto. -/
theorem surjective_tent : Function.Surjective tent := by
  have h := tent_image_eq_univ_of_left isPreconnected_univ (mem_univ 0) (mem_univ midpoint)
  simpa only [image_univ, Set.range_eq_univ] using h

/-- In a two-connected-set cover, one member has full image under the tent map. -/
theorem tent_cover {A B : Set unitInterval} (hA : IsPreconnected A) (hB : IsPreconnected B)
    (hcover : A ∪ B = univ) : tent '' A = univ ∨ tent '' B = univ := by
  have h₀ : (0 : unitInterval) ∈ A ∪ B := hcover ▸ mem_univ 0
  have hm : midpoint ∈ A ∪ B := hcover ▸ mem_univ midpoint
  have h₁ : (1 : unitInterval) ∈ A ∪ B := hcover ▸ mem_univ 1
  rcases h₀ with h₀ | h₀ <;> rcases hm with hm | hm <;> rcases h₁ with h₁ | h₁
  · exact Or.inl (tent_image_eq_univ_of_left hA h₀ hm)
  · exact Or.inl (tent_image_eq_univ_of_left hA h₀ hm)
  · exact Or.inl (tent_image_eq_univ_of_left hA h₀ (hA.Icc_subset h₀ h₁ ⟨bot_le, le_top⟩))
  · exact Or.inr (tent_image_eq_univ_of_right hB hm h₁)
  · exact Or.inl (tent_image_eq_univ_of_right hA hm h₁)
  · exact Or.inr (tent_image_eq_univ_of_left hB h₀ (hB.Icc_subset h₀ h₁ ⟨bot_le, le_top⟩))
  · exact Or.inr (tent_image_eq_univ_of_left hB h₀ hm)
  · exact Or.inr (tent_image_eq_univ_of_left hB h₀ hm)

/-- The bucket-handle is the actual tent-map inverse limit. -/
abbrev Space := Limit (X := fun _ ↦ unitInterval) (fun _ : ℕ ↦ tent)

/-- Every coordinate projection of the bucket-handle is onto. -/
theorem surjective_projection (n : ℕ) :
    Function.Surjective
      (SequentialInverseLimit.projection (X := fun _ ↦ unitInterval) (fun _ ↦ tent) n) :=
  SequentialInverseLimit.surjective_projection (X := fun _ ↦ unitInterval) _
    (fun _ ↦ surjective_tent) n

instance : Nontrivial Space := by
  obtain ⟨x, hx⟩ := surjective_projection 0 0
  obtain ⟨y, hy⟩ := surjective_projection 0 1
  refine ⟨⟨x, y, ?_⟩⟩
  intro h
  have he := hx.symm.trans ((congrArg
    (SequentialInverseLimit.projection (X := fun _ ↦ unitInterval) (fun _ ↦ tent) 0) h).trans hy)
  exact zero_ne_one he

/-- The tent-map inverse limit is indecomposable. -/
theorem indecomposable : IndecomposableSpace Space :=
  SequentialInverseLimit.indecomposableSpace (X := fun _ ↦ unitInterval) (fun _ ↦ tent)
    (fun _ ↦ surjective_tent)
    (fun _ _ _ _ hA _ hB hcover ↦ tent_cover hA hB hcover)

end TopologyByExample.BucketHandle

end
end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.DyadicSolenoid
section _Consolidated_002

/-!
# The dyadic solenoid

The carrier is the inverse limit of complex unit circles under squaring, also
realized as a closed subgroup of the product. The circle bonding criterion
proves indecomposability; group translations prove homogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set
open TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.DyadicSolenoid

/-- The degree-two bonding map of the circle. -/
def square : C(Circle, Circle) where
  toFun z := z ^ 2
  continuous_toFun := by fun_prop

/-- Every circle point has a square root on the circle. -/
theorem surjective_square : Function.Surjective square := by
  intro z
  obtain ⟨t, rfl⟩ := Circle.exp_surjective z
  refine ⟨Circle.exp (t / 2), ?_⟩
  change Circle.exp (t / 2) ^ 2 = Circle.exp t
  rw [← Circle.exp_natCast_mul]
  congr 1
  ring

/-- Negating a point preserves its square. -/
theorem square_neg (z : Circle) : square (-z) = square z := by
  apply Circle.ext
  simp [square]

/-- A circle point with zero imaginary part is one of the two real endpoints. -/
theorem eq_one_or_neg_one_of_im_zero {z : Circle} (hz : (z : ℂ).im = 0) :
    z = 1 ∨ z = -1 := by
  have hn := Circle.normSq_coe z
  rw [Complex.normSq_apply, hz] at hn
  have hp : ((z : ℂ).re - 1) * ((z : ℂ).re + 1) = 0 := by nlinarith
  rcases mul_eq_zero.mp hp with h | h
  · left
    apply Circle.ext
    apply Complex.ext <;> simp_all
    linarith
  · right
    apply Circle.ext
    apply Complex.ext <;> simp_all
    linarith

/-- Rotation relative to a circle point, followed by the imaginary coordinate. -/
def sideCoordinate (u z : Circle) : ℝ := ((z / u : Circle) : ℂ).im

/-- The side coordinate is continuous. -/
theorem continuous_sideCoordinate (u : Circle) : Continuous (sideCoordinate u) := by
  unfold sideCoordinate
  fun_prop

/-- Negation exchanges the two sides of a diameter. -/
theorem sideCoordinate_neg (u z : Circle) : sideCoordinate u (-z) = -sideCoordinate u z := by
  simp [sideCoordinate, neg_div]

/-- Missing a square value excludes the two endpoints of the corresponding diameter. -/
theorem sideCoordinate_ne_zero {u z : Circle} (hz : square z ≠ square u) :
    sideCoordinate u z ≠ 0 := by
  intro he
  have h : (z / u) ^ 2 = 1 := by
    rcases eq_one_or_neg_one_of_im_zero he with h | h <;> simp [h]
  rw [div_pow, div_eq_one] at h
  exact hz h

/-- Every square fiber has representatives on both closed sides of any diameter. -/
theorem square_fiber_both_sides (u y : Circle) :
    ∃ r s : Circle, square r = y ∧ square s = y ∧
      sideCoordinate u r ≤ 0 ∧ 0 ≤ sideCoordinate u s := by
  obtain ⟨z, hz⟩ := surjective_square y
  by_cases h : sideCoordinate u z ≤ 0
  · exact ⟨z, -z, hz, (square_neg z).trans hz, h, by rw [sideCoordinate_neg]; linarith⟩
  · exact ⟨-z, z, (square_neg z).trans hz, hz, by rw [sideCoordinate_neg]; linarith,
      (not_le.mp h).le⟩

/-- In a two-connected-set cover of the circle, one square image is the whole circle. -/
theorem square_cover {A B : Set Circle} (hA : IsPreconnected A)
    (hcover : A ∪ B = univ) : square '' A = univ ∨ square '' B = univ := by
  classical
  by_cases hfull : square '' A = univ
  · exact Or.inl hfull
  right
  obtain ⟨a, ha⟩ := (ne_univ_iff_exists_notMem _).mp hfull
  obtain ⟨u, hu⟩ := surjective_square a
  have hnonzero (z : Circle) (hz : z ∈ A) : sideCoordinate u z ≠ 0 := by
    apply sideCoordinate_ne_zero
    intro he
    exact ha ⟨z, hz, he.trans hu⟩
  have hsides : A ⊆ {z | 0 < sideCoordinate u z} ∨ A ⊆ {z | sideCoordinate u z < 0} :=
    hA.mapsTo_Ioi_or_Iio (continuous_sideCoordinate u).continuousOn hnonzero
  apply eq_univ_of_forall
  intro y
  obtain ⟨r, s, hr, hs, hrl, hsr⟩ := square_fiber_both_sides u y
  rcases hsides with hpos | hneg
  · refine ⟨r, ?_, hr⟩
    have hc : r ∈ A ∪ B := hcover ▸ mem_univ r
    exact hc.resolve_left fun hA ↦ (not_lt_of_ge hrl) (hpos hA)
  · refine ⟨s, ?_, hs⟩
    have hc : s ∈ A ∪ B := hcover ▸ mem_univ s
    exact hc.resolve_left fun hA ↦ (not_lt_of_ge hsr) (hneg hA)

/-- The compatible sequences form a subgroup of the product of circles. -/
def subgroup : Subgroup (ℕ → Circle) where
  carrier := SequentialInverseLimit.carrier (X := fun _ ↦ Circle) (fun _ ↦ square)
  one_mem' n := by simp [square]
  mul_mem' {x y} hx hy n := by
    have hx' : x (n + 1) ^ 2 = x n := hx n
    have hy' : y (n + 1) ^ 2 = y n := hy n
    change (x (n + 1) * y (n + 1)) ^ 2 = x n * y n
    rw [mul_pow, hx', hy']
  inv_mem' {x} hx n := by
    have hx' : x (n + 1) ^ 2 = x n := hx n
    change (x (n + 1))⁻¹ ^ 2 = (x n)⁻¹
    rw [inv_pow, hx']

/-- The dyadic solenoid as the actual subgroup of compatible circle coordinates. -/
abbrev Space : Type := subgroup

instance : CompactSpace Space :=
  inferInstanceAs (CompactSpace (Limit (X := fun _ ↦ Circle) (fun _ : ℕ ↦ square)))

instance : ConnectedSpace Space :=
  inferInstanceAs (ConnectedSpace (Limit (X := fun _ ↦ Circle) (fun _ : ℕ ↦ square)))

instance : TopologicalSpace.MetrizableSpace Space :=
  inferInstanceAs
    (TopologicalSpace.MetrizableSpace (Limit (X := fun _ ↦ Circle) (fun _ : ℕ ↦ square)))

instance : SecondCountableTopology Space :=
  inferInstanceAs
    (SecondCountableTopology (Limit (X := fun _ ↦ Circle) (fun _ : ℕ ↦ square)))

/-- Every solenoid coordinate projection is onto. -/
theorem surjective_projection (n : ℕ) :
    Function.Surjective
      (SequentialInverseLimit.projection (X := fun _ ↦ Circle) (fun _ ↦ square) n) :=
  SequentialInverseLimit.surjective_projection (X := fun _ ↦ Circle) _
    (fun _ ↦ surjective_square) n

instance : Nontrivial Space := by
  obtain ⟨x, hx⟩ := surjective_projection 0 (Circle.exp Real.pi)
  obtain ⟨y, hy⟩ := surjective_projection 0 1
  refine ⟨⟨x, y, ?_⟩⟩
  intro h
  have he := hx.symm.trans ((congrArg
    (SequentialInverseLimit.projection (X := fun _ ↦ Circle) (fun _ ↦ square) 0) h).trans hy)
  exact Circle.exp_pi_ne_one he

/-- The degree-two circle inverse limit is indecomposable. -/
theorem indecomposable : IndecomposableSpace Space :=
  SequentialInverseLimit.indecomposableSpace (X := fun _ ↦ Circle) (fun _ ↦ square)
    (fun _ ↦ surjective_square) (fun _ _ _ _ hA _ _ hcover ↦ square_cover hA hcover)

/-- Group translations carry any chosen solenoid point to any other. -/
theorem homogeneous (x y : Space) : ∃ h : Space ≃ₜ Space, h x = y := by
  refine ⟨Homeomorph.mulLeft (y * x⁻¹), ?_⟩
  simp

end TopologyByExample.DyadicSolenoid

end
end
end _Consolidated_002

end _Consolidated_005
