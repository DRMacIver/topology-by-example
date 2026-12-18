/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

import Mathlib.Topology.Separation.Connected
import Mathlib.Algebra.Order.Ring.Star
public import TopologyByExample.Spaces.OrderedRigidity
public import TopologyByExample.Spaces.RigidBranch
public import TopologyByExample.Spaces.SparseTwin050
public import TopologyByExample.Theorems.ApexConsequences
public import TopologyByExample.Theorems.CountableObstructions
public import TopologyByExample.Theorems.DenseApex
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.OrderedCountableClosed
public import TopologyByExample.Theorems.OrderedTreeProperties
public import TopologyByExample.Theorems.SparseTwin043
import TopologyByExample.Theorems.BranchP

/-!
# `TopologyByExample.Spaces.RigidTreeProperties`

Sparse DAG bundle of 5 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.SecondRoot
section _Consolidated_001

/-!
# A rigid totally disconnected space with a nonclosed compact subset

Add a second root to the rigid tree. A neighbourhood of the new point contains
all but finitely many first-level branches. The new point is distinguished by
being a limit of a countable set missing it. Thus every homeomorphism fixes it
and restricts to a homeomorphism of the original rigid tree.

A nonroot vertex belongs to a clopen subtree missing the new point. Hence a
connected set meeting such a vertex is contained in the original tree. Any
other connected set lies in the discrete pair of roots.

The first-level vertices together with the new point form a compact set.
The original root is in its closure but does not belong to it.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Spaces.SecondRoot

open BranchCard

local instance : Fact (∀ x, ℵ₀ < k x) := ⟨large⟩

/-- The original tree with a second root. -/
inductive X where
  /-- The original vertices. -/
  | old : Branch.X k → X
  /-- A point whose neighbourhoods contain cofinitely many entire branches. -/
  | added : X

open X

instance : TopologicalSpace X where
  IsOpen U := IsOpen (old ⁻¹' U) ∧
    (added ∈ U → ∃ S : Set I, S.Finite ∧
      ∀ i ∉ S, ∀ z, [i] <:+ Branch.val k z → old z ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨∅, finite_empty, fun _ _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun h ↦ ?_⟩
    obtain ⟨S, hs, hS⟩ := hu.2 h.1
    obtain ⟨T, ht, hT⟩ := hv.2 h.2
    exact ⟨S ∪ T, hs.union ht, fun i hi z hz ↦
      ⟨hS i (fun h ↦ hi (.inl h)) z hz, hT i (fun h ↦ hi (.inr h)) z hz⟩⟩
  isOpen_sUnion F hf := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hf U hu).1
    rintro ⟨U, hu, hp⟩
    obtain ⟨S, hs, hS⟩ := (hf U hu).2 hp
    exact ⟨S, hs, fun i hi z hz ↦ mem_sUnion.mpr ⟨U, hu, hS i hi z hz⟩⟩

private theorem open_iff {U : Set X} : IsOpen U ↔ IsOpen (old ⁻¹' U) ∧
    (added ∈ U → ∃ S : Set I, S.Finite ∧
      ∀ i ∉ S, ∀ z, [i] <:+ Branch.val k z → old z ∈ U) := Iff.rfl

private theorem old_inj : Function.Injective old := fun _ _ h ↦ old.inj h

theorem old_open : IsOpenEmbedding old := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    (continuous_def.mpr fun _ h ↦ (open_iff.mp h).1) old_inj ?_
  intro U hu
  rw [open_iff, preimage_image_eq _ old_inj]
  exact ⟨hu, by rintro ⟨_, _, h⟩; cases h⟩

private theorem towards (x : Branch.X k) : {i | [i] <:+ Branch.val k x}.Finite := by
  apply Set.Subsingleton.finite
  intro i hi j hj
  have h := List.suffix_of_suffix_length_le hi hj le_rfl
  exact (List.cons.inj (h.eq_of_length rfl)).1

instance : T1Space X where
  t1 x := by
    rw [← isOpen_compl_iff, open_iff]
    cases x with
    | added =>
      have he : old ⁻¹' ({added} : Set X)ᶜ = Set.univ := by ext; simp only [preimage_compl,
          mem_compl_iff, mem_preimage, mem_singleton_iff, reduceCtorEq, not_false_eq_true, mem_univ]
      exact ⟨he.symm ▸ isOpen_univ, fun h ↦ (h rfl).elim⟩
    | old x =>
      have he : old ⁻¹' ({old x} : Set X)ᶜ = {x}ᶜ := by ext; simp only [preimage_compl,
          mem_compl_iff, mem_preimage, mem_singleton_iff, old.injEq]
      refine ⟨he.symm ▸ isClosed_singleton.isOpen_compl, fun _ ↦
        ⟨_, towards x, fun i hi z hz h ↦ ?_⟩⟩
      exact hi (old.inj (show old z = old x from h) ▸ hz)

theorem subtree_clopen (x : Branch.X k) (hx : Branch.val k x ≠ []) :
    IsClopen (old '' Branch.basic k x ∅) := by
  have hu := Branch.basic_clopen k x ∅ (Branch.empty_lt k x)
  refine ⟨?_, old_open.isOpenMap _ hu.isOpen⟩
  rw [← isOpen_compl_iff, open_iff, preimage_compl, preimage_image_eq _ old_inj]
  refine ⟨hu.isClosed.isOpen_compl, fun _ ↦ ⟨_, towards x, fun i hi z hz ↦ ?_⟩⟩
  rintro ⟨y, hy, he⟩
  obtain rfl := old.inj he
  exact hi (List.suffix_of_suffix_length_le hz (Branch.basic_suffix k hy)
    (List.length_pos_of_ne_nil hx))

instance : TotallyDisconnectedSpace X where
  isTotallyDisconnected_univ := by
    intro A _ ha
    by_cases h : ∃ x, old x ∈ A ∧ Branch.val k x ≠ []
    · obtain ⟨x, hx, hne⟩ := h
      have hsub := ha.subset_isClopen (subtree_clopen x hne)
        ⟨old x, hx, x, Branch.mem_basic _ _ _, rfl⟩
      exact (old_open.toIsEmbedding.isTotallyDisconnected_range.mpr inferInstance)
        A (hsub.trans (image_subset_range _ _)) ha
    have hf : A.Finite := by
      refine ((finite_singleton (old (Branch.pt k []))).insert added).subset ?_
      rintro (x | _) hx
      · have he : Branch.val k x = [] := by_contra fun hn ↦ h ⟨x, hx, hn⟩
        exact Or.inr (congrArg old (show x = Branch.pt k [] from he))
      exact Or.inl rfl
    exact ha.isDiscrete_iff_subsingleton.mp hf.isDiscrete

/-- A vertex immediately above the original root. -/
noncomputable def child (i : I) := old (Branch.pt k [i])

private theorem fixed_added (e : X ≃ₜ X) : e added = added := by
  let f := Infinite.natEmbedding I
  let A := range (child ∘ f)
  have ha : added ∉ A := by
    rintro ⟨n, h⟩
    cases h
  have hc : added ∈ closure A := by
    rw [mem_closure_iff]
    intro U hu hp
    obtain ⟨S, hs, hS⟩ := (open_iff.mp hu).2 hp
    obtain ⟨n, hn⟩ := (hs.preimage f.injective.injOn).exists_notMem
    exact ⟨child (f n), hS _ hn _ (List.suffix_refl _), n, rfl⟩
  have hcl := image_closure_subset_closure_image e.continuous (mem_image_of_mem e hc)
  cases he : e added with
  | added => rfl
  | old x =>
    rw [he] at hcl
    have hcount : A.Countable := countable_range _
    have hclosed := Branch.closed_countable k _ ((hcount.image e).preimage old_inj)
    have hx := old_open.isOpenMap.preimage_closure_subset_closure_preimage
      (show x ∈ old ⁻¹' closure (e '' A) from hcl)
    rw [hclosed.closure_eq] at hx
    obtain ⟨w, hw, hwx⟩ := hx
    exact (ha (e.injective (hwx.trans he.symm) ▸ hw)).elim

instance : RigidSpace X where
  out e := by
    have he : e '' range old = range old := by
      have h : range old = ({added} : Set X)ᶜ := by
        ext y
        cases y <;> simp
      rw [h, e.image_compl, image_singleton, fixed_added]
    let a := old_open.toIsEmbedding.toHomeomorph
    let b := (e.image (range old)).trans (Homeomorph.setCongr he)
    let g := a.trans (b.trans a.symm)
    have hg : g = Homeomorph.refl _ :=
      (Branch.rigid k BranchCard.bound BranchCard.inj).out g
    apply Homeomorph.ext
    rintro (x | _)
    · have hx : a.symm (b (a x)) = x := DFunLike.congr_fun hg x
      exact congrArg Subtype.val (a.symm_apply_eq.mp hx)
    exact fixed_added e

private theorem compact_children : IsCompact (insert added (range child)) := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U ho hcover
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover (mem_insert _ _))
  obtain ⟨S, hs, hS⟩ := (open_iff.mp (ho i)).2 hi
  have hsub : child '' S ⊆ ⋃ j, U j :=
    (image_subset_range child S).trans ((subset_insert _ _).trans hcover)
  obtain ⟨F, hF⟩ := (hs.image child).isCompact.elim_finite_subcover U ho hsub
  refine ⟨insert i F, ?_⟩
  rintro y (rfl | ⟨j, rfl⟩)
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hi⟩
  by_cases hj : j ∈ S
  · obtain ⟨l, hl, hy⟩ := mem_iUnion₂.mp (hF (mem_image_of_mem _ hj))
    exact mem_iUnion₂.mpr ⟨l, Finset.mem_insert_of_mem hl, hy⟩
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hS j hj _ (List.suffix_refl _)⟩

/-- The original root is missing from the compact set consisting of the second
root and every first-level vertex, although it belongs to its closure. -/
theorem notKC : ¬ KCSpace X := by
  intro hk
  let r := Branch.pt k []
  have hr : old r ∉ insert added (range child) := by
    rintro (h | ⟨i, h⟩)
    · cases h
    · exact List.cons_ne_nil i [] (old.inj h)
  have hc := hk.isClosed_of_isCompact _ compact_children
  have ho := (open_iff.mp hc.isOpen_compl).1
  obtain ⟨S, hs, hsub⟩ := (Branch.nhds k r _).mp (ho.mem_nhds hr)
  have hn : ¬ (Set.univ : Set I) ⊆ S := by
    intro h
    have : #I ≤ #S := by simpa only [mk_univ] using mk_le_mk_of_subset h
    exact hs.not_ge ((BranchCard.bound _).trans this)
  obtain ⟨i, _, hi⟩ := not_subset.mp hn
  have hx : Branch.pt k [i] ∈ Branch.basic k r S :=
    Or.inr ⟨i, hi, List.suffix_refl _⟩
  exact hsub hx (Or.inr (mem_range_self i))

open Filter

private theorem unique_old_limit {u : ℕ → X} {x : Branch.X k} {b : X}
    (hx : Tendsto u atTop (𝓝 (old x))) (hb : Tendsto u atTop (𝓝 b)) : old x = b := by
  by_contra hn
  let A := range u \ {old x}
  have hf : (old ⁻¹' A).Countable :=
    ((countable_range u).mono (sdiff_subset (s := range u) (t := {old x}))).preimage old_inj
  have ho := old_open.isOpenMap _ (Branch.closed_countable k _ hf).isOpen_compl
  have hm : old x ∈ old '' (old ⁻¹' A)ᶜ := ⟨x, fun h ↦ h.2 rfl, rfl⟩
  have hh : b ∈ ({old x} : Set X)ᶜ := fun h ↦ hn (Eq.symm h)
  obtain ⟨n, ⟨z, hz, he⟩, hu⟩ :=
    ((hx.eventually (ho.eventually_mem hm)).and
      (hb.eventually (isClosed_singleton.isOpen_compl.eventually_mem hh))).exists
  exact hz (show old z ∈ A from he.symm ▸
    (show u n ∈ A from ⟨mem_range_self n, hu⟩))

instance : UniqueSequentialLimitsSpace X where
  eq_of_tendsto := by
    intro u a b ha hb
    cases a with
    | old x => exact unique_old_limit ha hb
    | added =>
      cases b with
      | old y => exact (unique_old_limit hb ha).symm
      | added => rfl

/-- The first-level vertices have distinct indices. -/
theorem child_injective : Function.Injective child := by
  intro i j h
  exact (List.cons.inj (old.inj h)).1

/-- Any injective sequence of first-level vertices tends to the added point. -/
theorem child_tendsto {f : ℕ → I} (hf : Function.Injective f) :
    Tendsto (child ∘ f) atTop (𝓝 added) := by
  apply tendsto_nhds.mpr
  intro U ho hu
  obtain ⟨S, hs, hS⟩ := (open_iff.mp ho).2 hu
  rw [← Nat.cofinite_eq_atTop, mem_cofinite]
  exact (hs.preimage hf.injOn).subset fun n hn ↦ by_contra fun hn' ↦
    hn (hS _ hn' _ (List.suffix_refl _))

/-- Disjoint families of first-level vertices can be separated by an open set. -/
theorem separate_children {f g : ℕ → I} (hd : ∀ n m, f n ≠ g m) :
    ∃ U : Set X, IsOpen U ∧ (∀ n, child (f n) ∈ U) ∧ ∀ m, child (g m) ∉ U := by
  let B (n : ℕ) := Branch.basic k (Branch.pt k [f n]) ∅
  refine ⟨old '' (⋃ n, B n), old_open.isOpenMap _
    (isOpen_iUnion fun n ↦ Branch.basic_open k _ _ (Branch.empty_lt k _)),
    fun n ↦ ⟨_, mem_iUnion.mpr ⟨n, Branch.mem_basic _ _ _⟩, rfl⟩, ?_⟩
  rintro m ⟨x, hx, he⟩
  have hx' : x = Branch.pt k [g m] := old.inj he
  subst x
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  exact hd n m (List.cons.inj ((Branch.basic_suffix k hn).eq_of_length rfl)).1

instance : HasNontrivialConvergentSequence X where
  out := by
    let f := Infinite.natEmbedding I
    exact ⟨child ∘ f, added, child_injective.comp f.injective, child_tendsto f.injective⟩

/-- A sequence of distinct children cannot be eventually constant. -/
theorem notSeqDiscrete : ¬ SequentiallyDiscreteSpace X := by
  intro h
  obtain ⟨u, x, hu, ht⟩ := HasNontrivialConvergentSequence.out (X := X)
  obtain ⟨n, hn⟩ := eventually_atTop.1 (h.eventually_eq_of_tendsto u x ht)
  exact Nat.ne_of_lt (Nat.lt_succ_self n)
    (hu ((hn n le_rfl).trans (hn _ (Nat.le_succ n)).symm))

/-- The compact set of children together with the added root is infinite. -/
theorem notAnticompact : ¬ AnticompactSpace X := by
  intro h
  exact (infinite_range_of_injective child_injective)
    ((h.finite_of_isCompact _ compact_children).subset (subset_insert _ _))

instance : Uncountable X := by
  have : Uncountable I := aleph0_lt_mk_iff.mp ((large []).trans_le (BranchCard.bound []))
  exact child_injective.uncountable

/-- The first level already has uncountably many vertices. -/
theorem notCountable : ¬ Countable X := not_countable

end TopologyByExample.Spaces.SecondRoot

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.ThirdRoot
section _Consolidated_002

/-!
# A rigid totally disconnected space with a sequence having two limits

The second root is the limit of two disjoint sequences of children. Adjoin
a third root as a second limit of the first sequence. The second sequence
still converges to the second root alone. This distinguishes the added roots,
because every injective sequence converging to the third root also converges
to the second.

Collapsing the two new roots gives a continuous map back to the original
two-root space. A connected subset lies in a single fibre, which is finite
and discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Spaces.ThirdRoot

open SecondRoot (child child_injective child_tendsto separate_children)

local notation "Y" => SecondRoot.X
local notation "p" => SecondRoot.X.added

/-- The two-root space with a third root. -/
inductive X where
  /-- Points of the two-root space. -/
  | old : Y → X
  /-- The new root. -/
  | added : X

open X

/-- Indices of children converging to both added roots. -/
def even (n : ℕ) := Infinite.natEmbedding BranchCard.I (2 * n)

/-- Indices of children converging only to the second root. -/
def odd (n : ℕ) := Infinite.natEmbedding BranchCard.I (2 * n + 1)

private theorem even_inj : Function.Injective even := by
  intro m n h
  have := (Infinite.natEmbedding BranchCard.I).injective h
  omega

private theorem odd_inj : Function.Injective odd := by
  intro m n h
  have := (Infinite.natEmbedding BranchCard.I).injective h
  omega

/-- Each open set containing the third root must contain a tail of the even sequence. -/
instance : TopologicalSpace X where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ (added ∈ U → ∀ᶠ n in atTop, old (child (even n)) ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ hu hv := ⟨hu.1.inter hv.1, fun h ↦ (hu.2 h.1).and (hv.2 h.2)⟩
  isOpen_sUnion F hf := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hf U hu).1
    rintro ⟨U, hu, hp⟩
    exact ((hf U hu).2 hp).mono fun _ h ↦ mem_sUnion.mpr ⟨U, hu, h⟩

private theorem open_iff {U : Set X} : IsOpen U ↔ IsOpen (old ⁻¹' U) ∧
    (added ∈ U → ∀ᶠ n in atTop, old (child (even n)) ∈ U) := Iff.rfl

private theorem old_inj : Function.Injective old := fun _ _ h ↦ old.inj h

private theorem old_open : IsOpenEmbedding old := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    (continuous_def.mpr fun _ h ↦ (open_iff.mp h).1) old_inj ?_
  intro U hu
  rw [open_iff, preimage_image_eq _ old_inj]
  exact ⟨hu, by rintro ⟨_, _, h⟩; cases h⟩

private theorem avoids {u : ℕ → X} (hu : Function.Injective u) (x : X) :
    ∀ᶠ n in atTop, u n ≠ x := by
  rw [← Nat.cofinite_eq_atTop, eventually_cofinite]
  simp only [not_not]
  exact (finite_singleton x).preimage hu.injOn

instance : T1Space X where
  t1 x := by
    rw [← isOpen_compl_iff, open_iff]
    cases x with
    | added =>
      have he : old ⁻¹' ({added} : Set X)ᶜ = univ := by ext; simp only [preimage_compl,
          mem_compl_iff, mem_preimage, mem_singleton_iff, reduceCtorEq, not_false_eq_true, mem_univ]
      exact ⟨he.symm ▸ isOpen_univ, fun h ↦ (h rfl).elim⟩
    | old x =>
      have he : old ⁻¹' ({old x} : Set X)ᶜ = {x}ᶜ := by ext; simp only [preimage_compl,
          mem_compl_iff, mem_preimage, mem_singleton_iff, old.injEq]
      exact ⟨he.symm ▸ isClosed_singleton.isOpen_compl, fun _ ↦
        avoids (old_inj.comp (child_injective.comp even_inj)) (old x)⟩

/-- Identify the third root with the second one. -/
def collapse : X → Y
  | old x => x
  | added => p

private theorem collapse_continuous : Continuous collapse := by
  rw [continuous_def]
  intro U hu
  exact open_iff.mpr ⟨hu, fun h ↦ (child_tendsto even_inj).eventually (hu.eventually_mem h)⟩

instance : TotallyDisconnectedSpace X where
  isTotallyDisconnected_univ := by
    intro A _ ha
    rcases A.eq_empty_or_nonempty with rfl | ⟨a, ha'⟩
    · exact subsingleton_empty
    have hi := (ha.image collapse collapse_continuous.continuousOn).subsingleton
    have hf : A.Finite := by
      refine ((finite_singleton (old (collapse a))).insert added).subset ?_
      rintro (x | _) hx
      · exact Or.inr (congrArg old (hi (mem_image_of_mem _ hx) (mem_image_of_mem _ ha')))
      exact Or.inl rfl
    exact ha.isDiscrete_iff_subsingleton.mp hf.isDiscrete

private theorem even_first : Tendsto (old ∘ child ∘ even) atTop (𝓝 (old p)) :=
  (old_open.continuous.tendsto p).comp (child_tendsto even_inj)

private theorem even_second : Tendsto (old ∘ child ∘ even) atTop (𝓝 added) :=
  tendsto_nhds.mpr fun _ hu h ↦ (open_iff.mp hu).2 h

/-- The even sequence converges to two distinct roots. -/
theorem notUS : ¬ UniqueSequentialLimitsSpace X := by
  intro hu
  cases hu.eq_of_tendsto even_first even_second

private theorem same_collapse {u : ℕ → X} {a b : X} (ha : Tendsto u atTop (𝓝 a))
    (hb : Tendsto u atTop (𝓝 b)) : collapse a = collapse b :=
  UniqueSequentialLimitsSpace.eq_of_tendsto ((collapse_continuous.tendsto a).comp ha)
    ((collapse_continuous.tendsto b).comp hb)

private theorem second_limit {u : ℕ → X} (hu : Function.Injective u)
    (h : Tendsto u atTop (𝓝 added)) : Tendsto u atTop (𝓝 (old p)) := by
  have ht := (old_open.continuous.tendsto p).comp ((collapse_continuous.tendsto added).comp h)
  apply ht.congr'
  filter_upwards [avoids hu added] with n hn
  change old (collapse (u n)) = u n
  cases he : u n with
  | added => exact (hn he).elim
  | old y => rfl

private theorem odd_first : Tendsto (old ∘ child ∘ odd) atTop (𝓝 (old p)) :=
  (old_open.continuous.tendsto p).comp (child_tendsto odd_inj)

private theorem odd_unique {z : X} (h : Tendsto (old ∘ child ∘ odd) atTop (𝓝 z)) :
    z = old p := by
  cases z with
  | old y => exact congrArg old (same_collapse h odd_first)
  | added =>
    obtain ⟨U, hu, hU, havoid⟩ := separate_children (f := even) (g := odd) (by
      intro n m he
      have hn : 2 * n = 2 * m + 1 := (Infinite.natEmbedding BranchCard.I).injective he
      omega)
    let V := insert added (old '' U)
    have he : old ⁻¹' V = U := by ext; simp only [mem_preimage, mem_insert_iff, reduceCtorEq,
        mem_image, old.injEq, exists_eq_right, false_or, V]
    have ho : IsOpen V := by
      rw [open_iff, he]
      exact ⟨hu, fun _ ↦ Eventually.of_forall fun n ↦ Or.inr ⟨_, hU n, rfl⟩⟩
    obtain ⟨n, hn⟩ := (h.eventually (ho.eventually_mem (mem_insert _ _))).exists
    exact (havoid n (he ▸ (show child (odd n) ∈ old ⁻¹' V from hn))).elim

private theorem fixed_added (e : X ≃ₜ X) : e added = added := by
  have hp : e (old p) ≠ added := by
    intro he
    have h := (e.continuous.tendsto _).comp odd_first
    rw [he] at h
    have ht := second_limit (e.injective.comp (old_inj.comp (child_injective.comp odd_inj))) h
    have he' : e.symm (old p) = old p := odd_unique (by
      simpa [Function.comp_def] using (e.symm.continuous.tendsto _).comp ht)
    have : old p = added := (e.symm_apply_eq.mp he').trans he
    cases this
  have hc := same_collapse ((e.continuous.tendsto added).comp even_second)
    ((e.continuous.tendsto (old p)).comp even_first)
  cases ha : e added with
  | added => rfl
  | old y =>
    cases hb : e (old p) with
    | added => exact (hp hb).elim
    | old z =>
      rw [ha, hb] at hc
      have he := e.injective (ha.trans ((congrArg old (show y = z from hc)).trans hb.symm))
      cases he

instance : RigidSpace X where
  out e := by
    have he : e '' range old = range old := by
      have h : range old = ({added} : Set X)ᶜ := by
        ext y
        cases y <;> simp
      rw [h, e.image_compl, image_singleton, fixed_added]
    let a := old_open.toIsEmbedding.toHomeomorph
    let b := (e.image (range old)).trans (Homeomorph.setCongr he)
    let g := a.trans (b.trans a.symm)
    have hg : g = Homeomorph.refl _ :=
      RigidSpace.out g
    apply Homeomorph.ext
    rintro (x | _)
    · have hx : a.symm (b (a x)) = x := DFunLike.congr_fun hg x
      exact congrArg Subtype.val (a.symm_apply_eq.mp hx)
    exact fixed_added e

instance : Uncountable X := old_inj.uncountable

instance : HasNontrivialConvergentSequence X where
  out := ⟨_, _, old_inj.comp (child_injective.comp even_inj), even_first⟩

/-- The first sequence together with the second root is infinite and compact. -/
theorem notAnticompact : ¬ AnticompactSpace X := by
  intro h
  exact (infinite_range_of_injective (old_inj.comp (child_injective.comp even_inj)))
    ((h.finite_of_isCompact _ even_first.isCompact_insert_range).subset (subset_insert _ _))

private theorem even_discrete : IsDiscrete (range (old ∘ child ∘ even)) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨n, rfl⟩
  let g (m : ℕ) := if m = n then even (n + 1) else even m
  obtain ⟨U, ho, hU, havoid⟩ := separate_children (f := fun _ ↦ even n) (g := g) (by
    intro _ m
    by_cases h : m = n <;> simp [g, h, even_inj.eq_iff, Ne.symm])
  refine ⟨old '' U, old_open.isOpenMap _ ho, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨⟨_, hU 0, rfl⟩, mem_range_self n⟩)⟩
  rintro _ ⟨⟨y, hy, he⟩, m, rfl⟩
  have hmy : y = child (even m) := old_inj he
  subst y
  have hmn : m = n := by
    by_contra hne
    exact havoid m (by simpa [g, hne] using hy)
  subst m
  exact rfl

/-- Adjoining either limit to the even sequence gives a compact set.
Their intersection is an infinite discrete subspace. -/
theorem notCoherent : ¬ CoherentSpace X := by
  intro h
  have hs (A : Set X) : IsSaturated A :=
    isSaturated_iff_forall_specLE.mpr fun a ha b hab ↦ by
      have he : a = b := by simpa only [SpecLE, finite_singleton, Finite.isClosed,
          IsClosed.closure_eq, mem_singleton_iff] using hab
      exact he ▸ ha
  have hc := h.isCompact_inter _ _ even_first.isCompact_insert_range (hs _)
    even_second.isCompact_insert_range (hs _)
  have he (A : Set X) : insert (old p) A ∩ insert added A = A := by
    ext z
    simp only [mem_inter_iff, mem_insert_iff]
    grind
  rw [he] at hc
  exact (infinite_range_of_injective (old_inj.comp (child_injective.comp even_inj)))
    (hc.finite even_discrete)

open BranchCard Cardinal

local instance : Fact (∀ x, ℵ₀ < k x) := ⟨large⟩

/-- The original vertices inside the three-root space. -/
def oldTree : Branch.X k → X := old ∘ SecondRoot.X.old

/-- Adding the roots does not change the original topology. -/
theorem emb : IsOpenEmbedding oldTree := old_open.comp SecondRoot.old_open

/-- Each added root is a limit of original vertices. -/
theorem dense : DenseRange oldTree := by
  have h : ∀ᶠ n in atTop, (old ∘ child ∘ even) n ∈ range oldTree := by
    filter_upwards [avoids (old_inj.comp (child_injective.comp even_inj)) (old p)] with n hn
    change old (child (even n)) ∈ range oldTree
    cases he : child (even n) with
    | old x => exact ⟨x, rfl⟩
    | added => exact (hn (congrArg old he)).elim
  rintro ((x | _) | _)
  · exact subset_closure (mem_range_self x)
  · exact mem_closure_of_tendsto even_first h
  exact mem_closure_of_tendsto even_second h

private theorem subtree_closed (x : Branch.X k) (hx : Branch.val k x ≠ []) :
    IsClosed (oldTree '' Branch.basic k x ∅) := by
  have he : oldTree '' Branch.basic k x ∅ =
      collapse ⁻¹' (SecondRoot.X.old '' Branch.basic k x ∅) := by
    ext z
    cases z <;> simp [oldTree, collapse]
  exact he ▸ (SecondRoot.subtree_clopen x hx).isClosed.preimage collapse_continuous

-- Take a non-root vertex whose label is larger than some other label.
private theorem large_vertex : ∃ x y : List I, x ≠ [] ∧ k y < k x := by
  obtain ⟨i⟩ := (inferInstance : Nonempty I)
  rcases lt_or_gt_of_ne (BranchCard.inj.ne (show [i] ≠ [i,i] by simp)) with h | h
  · exact ⟨[i,i], [i], by simp, h⟩
  exact ⟨[i], [i,i], by simp, h⟩

-- Any neighbourhood of that vertex contains an uncountable closed discrete
-- family of children. Separate all these children by a single open cover of X.
private theorem wide_cover {x y : List I} (hx : x ≠ []) (hxy : k y < k x)
    {V : Set X} (ho : IsOpen V) (hv : oldTree (Branch.pt k x) ∈ V) :
    ∃ W : X → Set X, (∀ z, IsOpen (W z)) ∧ (∀ z, z ∈ W z) ∧
      ∀ A : Set X, A.Countable → ¬ V ⊆ ⋃ z ∈ A, W z := by
  obtain ⟨T, ht, hsub⟩ := (Branch.nhds k (Branch.pt k x) _).mp
    ((ho.preimage emb.continuous).mem_nhds hv)
  have hsize : k y ≤ #(Tᶜ : Set I) := by
    rw [mk_compl_of_infinite T (ht.trans_le (BranchCard.bound x))]
    exact BranchCard.bound y
  obtain ⟨B, hb⟩ := le_mk_iff_exists_set.mp hsize
  let S : Set I := Subtype.val '' B
  have hs : #S = k y := (mk_image_eq Subtype.val_injective).trans hb
  let f (j : I) := oldTree (Branch.pt k (j :: x))
  let D := f '' S
  have hi : Function.Injective f := fun _ _ h ↦ (List.cons.inj (emb.injective h)).1
  have hu : ¬ D.Countable := by
    intro hc
    have hm : #D ≤ ℵ₀ := mk_le_aleph0_iff.mpr hc.to_subtype
    rw [show #D = #S from mk_image_eq hi, hs] at hm
    exact (large y).not_ge hm
  have hd : D ⊆ V := by
    rintro _ ⟨_, ⟨j, _, rfl⟩, rfl⟩
    exact hsub (Or.inr ⟨j.val, j.property, List.suffix_refl _⟩)
  have isolate (z : X) : ∃ U : Set X, IsOpen U ∧ z ∈ U ∧ U ∩ D ⊆ {z} := by
    by_cases hz : z = oldTree (Branch.pt k x)
    · subst z
      refine ⟨oldTree '' Branch.basic k (Branch.pt k x) S, emb.isOpenMap _
        (Branch.basic_open k _ _ (hs.trans_lt hxy)), ⟨_, Branch.mem_basic _ _ _, rfl⟩, ?_⟩
      rintro _ ⟨⟨w, hw, he⟩, j, hj, rfl⟩
      have he' : w = Branch.pt k (j :: x) := emb.injective he
      subst w
      rcases hw with h | ⟨b, hbs, hbj⟩
      · exact congrArg oldTree h
      have he : b :: x = j :: x := hbj.eq_of_length rfl
      exact (hbs ((List.cons.inj he).1.symm ▸ hj)).elim
    by_cases hz' : z ∈ oldTree '' Branch.basic k (Branch.pt k x) ∅
    · obtain ⟨w, hw, rfl⟩ := hz'
      obtain ⟨j, _, hj⟩ := Or.resolve_left hw (fun h ↦ hz (congrArg oldTree h))
      refine ⟨oldTree '' Branch.basic k w ∅, emb.isOpenMap _
        (Branch.basic_open k _ _ (Branch.empty_lt _ _)), ⟨_, Branch.mem_basic _ _ _, rfl⟩, ?_⟩
      rintro _ ⟨⟨a, ha, he⟩, b, _, rfl⟩
      have he' : a = Branch.pt k (b :: x) := emb.injective he
      subst a
      have he : Branch.val k w = b :: x :=
        (Branch.basic_suffix k ha).eq_of_length_le hj.length_le
      exact congrArg oldTree (show Branch.pt k (b :: x) = w from he.symm)
    refine ⟨_, (subtree_closed (Branch.pt k x) hx).isOpen_compl, hz', ?_⟩
    rintro _ ⟨h, j, _, rfl⟩
    exact (h ⟨_, Or.inr ⟨j, notMem_empty j, List.suffix_refl _⟩, rfl⟩).elim
  choose W hW hm hi using isolate
  refine ⟨W, hW, hm, fun A ha hc ↦ hu (ha.mono ?_)⟩
  intro z hz
  obtain ⟨w, hw, hwz⟩ := mem_iUnion₂.mp (hc (hd hz))
  exact (show z = w from hi w ⟨hwz, hz⟩).symm ▸ hw

/-- No countable subcover suffices for the neighbourhood found above. -/
theorem notLindelof : ¬ LindelofSpace X := by
  intro h
  obtain ⟨_, _, hx, hxy⟩ := large_vertex
  obtain ⟨W, ho, hm, hn⟩ := wide_cover hx hxy isOpen_univ (mem_univ _)
  obtain ⟨A, ha, hc⟩ := isLindelof_univ.elim_countable_subcover W ho
    (fun z _ ↦ mem_iUnion.mpr ⟨z, hm z⟩)
  exact hn A ha hc

/-- At the chosen vertex, no neighbourhood is way below the entire space. -/
theorem notCoreCompact : ¬ CoreCompactSpace X := by
  intro h
  obtain ⟨x, _, hx, hxy⟩ := large_vertex
  obtain ⟨V, hv, hm, hw⟩ := h.exists_wayBelowOpen univ isOpen_univ
    (oldTree (Branch.pt k x)) (mem_univ _)
  obtain ⟨W, ho, hz, hn⟩ := wide_cover hx hxy hv hm
  have hc := hw.2 (W '' univ) (by rintro _ ⟨z, _, rfl⟩; exact ho z)
    (fun z _ ↦ ⟨_, ⟨z, mem_univ _, rfl⟩, hz z⟩)
  obtain ⟨A, _, ha, hcov⟩ :=
    (exists_subset_image_finite_and («p» := fun t ↦ V ⊆ ⋃₀ t)).mp hc
  exact hn A ha.countable (by simpa using hcov)

end TopologyByExample.Spaces.ThirdRoot

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.DispersionExtension
section _Consolidated_003

/-!
# A dispersion point with cofinite or dense open neighbourhoods

When every countable set in the base is closed and there are no isolated points,
each nonempty open set is uncountable. Thus the new point cannot be separated
from any old point by disjoint neighbourhoods. If the base is Hausdorff and has
at least two points, this property identifies the new point uniquely.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Spaces.Dispersion

/-- Properties forcing every nonempty open subset of the base to be uncountable. -/
class Base (X : Type) [TopologicalSpace X] : Prop where
  /-- Countable subsets are closed. -/
  closed : ∀ A : Set X, A.Countable → IsClosed A
  /-- No point is isolated. -/
  noIso : ¬HasIsolatedPoint X

/-- Add one point whose open neighbourhoods have nowhere dense complement if
`b = true` and finite complement otherwise. -/
inductive Y (X : Type) (b : Bool) where
  /-- The additional point. -/
  | tip
  /-- A point of the original space. -/
  | point : X → Y X b

/-- The new point. -/
def apex (X : Type) (b : Bool) : Y X b := .tip

/-- The inclusion of the original space. -/
def incl (b : Bool) {X : Type} : X → Y X b := Y.point

variable {X : Type} (b : Bool)

theorem incl_injective : Function.Injective (incl (X := X) b) :=
  fun _ _ h ↦ Y.point.inj h

theorem range_incl : range (incl b) = ({apex X b}ᶜ : Set (Y X b)) := by
  ext z
  cases z <;> simp [incl, apex]

instance [Nonempty X] : Nontrivial (Y X b) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact ⟨apex X b, incl b x, by simp [apex, incl]⟩

/-- Filter of traces required at the new point. -/
def along (X : Type) [TopologicalSpace X] (b : Bool) : Filter X :=
  if b then
    { sets := {s | IsNowhereDense sᶜ}
      univ_sets := by simp only [mem_ofPred_eq, compl_univ, isNowhereDense_empty]
      sets_of_superset := fun h hst ↦ IsNowhereDense.mono (compl_subset_compl.mpr hst) h
      inter_sets := fun h k ↦ by
        simp only [mem_ofPred_eq, compl_inter]
        exact IsNowhereDense.union h k }
  else cofinite

variable [TopologicalSpace X]

instance : TopologicalSpace (Y X b) where
  IsOpen U := IsOpen (incl b ⁻¹' U) ∧ (apex X b ∈ U → incl b ⁻¹' U ∈ along X b)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ univ_mem⟩
  isOpen_inter _ _ hU hV :=
    ⟨hU.1.inter hV.1, fun hx ↦ inter_mem (hU.2 hx.1) (hV.2 hx.2)⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · rintro ⟨U, hU, hx⟩
      exact mem_of_superset ((hS U hU).2 hx) (preimage_mono (subset_sUnion_of_mem hU))

/-- The old space embeds as an open subspace. -/
theorem embedding (X : Type) [TopologicalSpace X] (b : Bool) :
    IsOpenEmbedding (incl (X := X) b) := by
  refine .of_continuous_injective_isOpenMap
    (continuous_def.mpr fun _ h ↦ h.1) (incl_injective b) ?_
  intro U hU
  refine ⟨(preimage_image_eq U (incl_injective b)).symm ▸ hU, ?_⟩
  simp only [incl, apex, mem_image, reduceCtorEq, and_false, exists_false, IsEmpty.forall_iff]

private theorem tendsto_incl :
    Tendsto (incl false) cofinite (𝓝 (apex X false)) :=
  tendsto_nhds.mpr fun _ hU hx ↦ hU.2 hx

/-- Every subset containing the cofinite apex is compact. -/
theorem compact_of_apex {S : Set (Y X false)} (ha : apex X false ∈ S) : IsCompact S := by
  let A := incl false ⁻¹' S
  let f : A → Y X false := incl false ∘ Subtype.val
  have hf : Tendsto f cofinite (𝓝 (apex X false)) :=
    tendsto_incl.comp Subtype.val_injective.tendsto_cofinite
  have he : S = insert (apex X false) (range f) := by
    ext z
    constructor
    · intro hz
      cases z with
      | tip => exact .inl rfl
      | point x => exact .inr ⟨⟨x, hz⟩, rfl⟩
    · rintro (rfl | ⟨x, rfl⟩)
      · exact ha
      · exact x.property
  exact he.symm ▸ hf.isCompact_insert_range_of_cofinite

instance : CompactSpace (Y X false) where
  isCompact_univ := compact_of_apex (mem_univ _)

instance [Infinite X] : HasNontrivialConvergentSequence (Y X false) := by
  let e := Infinite.natEmbedding X
  refine ⟨incl false ∘ e, apex X false, (incl_injective false).comp e.injective, ?_⟩
  have he : Tendsto e atTop cofinite := Nat.cofinite_eq_atTop ▸ e.injective.tendsto_cofinite
  exact tendsto_incl.comp he

variable [Base X]

/-- A countable open set would give an open singleton by deleting all but one point. -/
theorem uncountable_open {U : Set X} (hU : IsOpen U) (hn : U.Nonempty) : ¬U.Countable := by
  intro hc
  obtain ⟨x, hx⟩ := hn
  have h := Base.closed (U \ {x}) (hc.mono sdiff_subset)
  have he : U \ (U \ {x}) = {x} := by grind
  exact Base.noIso (X := X) ⟨x, he ▸ hU.sdiff h⟩

private theorem empty_interior {A : Set X} (ha : A.Countable) : interior A = ∅ := by
  by_contra h
  exact uncountable_open isOpen_interior (ne_empty_iff_nonempty.mp h) (ha.mono interior_subset)

private theorem nowhere_dense {A : Set X} (ha : A.Countable) : IsNowhereDense A := by
  rw [IsNowhereDense, (Base.closed _ ha).closure_eq]
  exact empty_interior ha

instance : T1Space (Y X b) where
  t1 z := by
    have hf := (finite_singleton z).preimage (incl_injective b).injOn
    refine isOpen_compl_iff.mp ⟨(Base.closed _ hf.countable).isOpen_compl, fun _ ↦ ?_⟩
    cases b
    · exact hf.compl_mem_cofinite
    · change IsNowhereDense ((incl true ⁻¹' {z})ᶜ)ᶜ
      rw [compl_compl]
      exact nowhere_dense hf.countable

/-- Removing an old point leaves a compact set that is not closed. -/
theorem not_kc_false [Nonempty X] : ¬KCSpace (Y X false) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  intro h
  have hk : IsCompact ({incl false x}ᶜ : Set (Y X false)) :=
    compact_of_apex (by simp [apex, incl])
  have ho := isClosed_compl_iff.mp (h.isClosed_of_isCompact _ hk)
  have hpre := (embedding X false).continuous.isOpen_preimage _ ho
  have he : incl false ⁻¹' {incl false x} = {x} := by
    ext
    simp only [mem_preimage, mem_singleton_iff, (incl_injective false).eq_iff]
  rw [he] at hpre
  exact Base.noIso (X := X) ⟨x, hpre⟩

theorem not_anticompact_false [Nonempty X] : ¬AnticompactSpace (Y X false) :=
  fun h ↦ not_kc_false (X := X) ⟨fun S hs ↦ (h.finite_of_isCompact S hs).isClosed⟩

omit [Base X] in
/-- An old closed set of empty interior misses an open neighbourhood of the new point. -/
theorem closed_image (A : Set X) (hc : IsClosed A) (hi : interior A = ∅) :
    IsClosed (incl true '' A) := by
  refine isOpen_compl_iff.mp ⟨?_, fun _ ↦ ?_⟩
  · rw [preimage_compl, preimage_image_eq _ (incl_injective true)]
    exact hc.isOpen_compl
  · change IsNowhereDense (incl true ⁻¹' (incl true '' A)ᶜ)ᶜ
    rw [preimage_compl, compl_compl, preimage_image_eq _ (incl_injective true),
      IsNowhereDense, hc.closure_eq, hi]

theorem closed_countable (A : Set (Y X true)) (ha : A.Countable) : IsClosed A := by
  have hc := ha.preimage (incl_injective true)
  refine isOpen_compl_iff.mp ⟨(Base.closed _ hc).isOpen_compl, fun _ ↦ ?_⟩
  change IsNowhereDense (incl true ⁻¹' Aᶜ)ᶜ
  rw [preimage_compl, compl_compl]
  exact nowhere_dense hc

/-- The new point and every old point have no disjoint neighbourhoods. -/
theorem meet (x : X) : ¬Disjoint (𝓝 (apex X b)) (𝓝 (incl b x)) := by
  intro hd
  obtain ⟨U, hU, V, hV, h⟩ := Filter.disjoint_iff.mp hd
  obtain ⟨A, hA, hoA, ha⟩ := mem_nhds_iff.mp hU
  obtain ⟨B, hB, hoB, hx⟩ := mem_nhds_iff.mp hV
  have hc : IsNowhereDense (incl b ⁻¹' A)ᶜ := by
    have hh := hoA.2 ha
    cases b
    · exact nowhere_dense (mem_cofinite.mp hh).countable
    · exact hh
  have hs : incl b ⁻¹' B ⊆ (incl b ⁻¹' A)ᶜ :=
    fun _ hz hw ↦ Set.disjoint_left.mp h (hA hw) (hB hz)
  have hx' := interior_maximal (hs.trans subset_closure) hoB.1 (show x ∈ incl b ⁻¹' B from hx)
  rw [show interior (closure (incl b ⁻¹' A)ᶜ) = ∅ from hc] at hx'
  exact hx'

instance : SequentiallyDiscreteSpace (Y X true) where
  eventually_eq_of_tendsto u x hu := by
    have h := closed_countable (range u \ {x}) ((countable_range u).mono sdiff_subset)
    filter_upwards [hu (h.isOpen_compl.mem_nhds (by simp))] with n hn
    exact by_contra fun hne ↦ hn ⟨mem_range_self n, hne⟩

/-- A sequence with an old limit must be eventually constant. -/
private theorem unique_old {u : ℕ → Y X false} {x : X} {z : Y X false}
    (hx : Tendsto u atTop (𝓝 (incl false x))) (hz : Tendsto u atTop (𝓝 z)) :
    incl false x = z := by
  by_contra hne
  let A := incl false ⁻¹' (range u \ {incl false x})
  have hc : A.Countable := ((countable_range u).mono
    (show range u \ {incl false x} ⊆ range u from sdiff_subset)).preimage (incl_injective false)
  have ho := (embedding X false).isOpenMap _ (Base.closed _ hc).isOpen_compl
  have h1 : ∀ᶠ n in atTop, u n ∈ incl false '' Aᶜ :=
    hx (ho.mem_nhds ⟨x, by simp [A], rfl⟩)
  have h2 : ∀ᶠ n in atTop, u n ≠ incl false x :=
    hz (isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm hne))
  obtain ⟨n, ⟨y, hy, he⟩, hn⟩ := (h1.and h2).exists
  exact hy (show incl false y ∈ range u \ {incl false x} by
    rw [he]
    exact ⟨mem_range_self n, hn⟩)

theorem unique_false : UniqueSequentialLimitsSpace (Y X false) where
  eq_of_tendsto := by
    intro u z w hz hw
    cases z with
    | point x => exact unique_old hz hw
    | tip =>
      cases w with
      | point y => exact (unique_old hw hz).symm
      | tip => rfl

theorem meet_all (z : Y X b) : ¬Disjoint (𝓝 (apex X b)) (𝓝 z) := by
  cases z with
  | tip => exact Filter.not_disjoint_self_iff.mpr nhds_neBot
  | point x => exact meet b x

instance : PreconnectedSpace (Y X b) where
  isPreconnected_univ := by
    intro U V hU hV hu
    rintro ⟨x, -, hx⟩ ⟨y, -, hy⟩
    suffices ¬Disjoint U V by
      obtain ⟨z, hz, hz'⟩ := Set.not_disjoint_iff.mp this
      exact ⟨z, mem_univ z, hz, hz'⟩
    intro hd
    rcases hu (mem_univ (apex X b)) with ha | ha
    · exact meet_all b y (disjoint_of_disjoint_of_mem hd (hU.mem_nhds ha) (hV.mem_nhds hy))
    · exact meet_all b x (disjoint_of_disjoint_of_mem hd.symm (hV.mem_nhds ha) (hU.mem_nhds hx))

instance [TotallyDisconnectedSpace X] : HasDispersionPoint (Y X b) where
  exists_point := by
    refine ⟨apex X b, ?_⟩
    rw [← range_incl, ← image_univ]
    exact (embedding X b).isEmbedding.isTotallyDisconnected_image.mpr
      TotallyDisconnectedSpace.isTotallyDisconnected_univ

variable [T2Space X]

omit [Base X] in
private theorem disjoint_old {x y : X} (hne : x ≠ y) :
    Disjoint (𝓝 (incl b x)) (𝓝 (incl b y)) := by
  rw [← (embedding X b).map_nhds_eq, ← (embedding X b).map_nhds_eq,
    Filter.disjoint_map (incl_injective b)]
  exact disjoint_nhds_nhds.mpr hne

/-- A continuous self-map moving the new point can only take two values.
Its connected image is therefore a singleton. -/
instance : FixedPointProperty (Y X b) where
  out f hf := by
    cases he : f (apex X b) with
    | tip => exact ⟨apex X b, he⟩
    | point x =>
      have hs : range f ⊆ {apex X b, incl b x} := by
        rintro _ ⟨z, rfl⟩
        cases hz : f z with
        | tip => exact .inl rfl
        | point y =>
          right
          by_cases hxy : x = y
          · subst y
            rfl
          have hd : Disjoint (𝓝 (f (apex X b))) (𝓝 (f z)) := by
            rw [he, hz]
            exact disjoint_old b hxy
          exact (meet_all b z ((hf.tendsto _).disjoint hd (hf.tendsto _))).elim
      have hfin := ((finite_singleton (incl b x)).insert (apex X b)).subset hs
      have hsub : (range f).Subsingleton :=
        not_nontrivial_iff.mp fun hn ↦ (isPreconnected_range hf).infinite_of_nontrivial hn hfin
      exact ⟨incl b x, hsub (mem_range_self _) ⟨_, he⟩⟩

variable [Nontrivial X]

/-- The apex is the unique point inseparable by disjoint neighbourhoods from every point. -/
theorem fix_apex (e : Y X b ≃ₜ Y X b) : e (apex X b) = apex X b := by
  have hm (z : Y X b) : ¬Disjoint (𝓝 (e (apex X b))) (𝓝 z) := by
    obtain ⟨w, rfl⟩ := e.surjective z
    rw [← e.map_nhds_eq, ← e.map_nhds_eq, Filter.disjoint_map e.injective]
    exact meet_all b w
  cases he : e (apex X b) with
  | tip => rfl
  | point x =>
    obtain ⟨y, hy⟩ := exists_ne x
    apply False.elim (hm (incl b y) ?_)
    rw [he]
    exact disjoint_old b hy.symm

instance [RigidSpace X] : RigidSpace (Y X b) where
  out e := by
    let S := range (incl (X := X) b)
    have hS (z : Y X b) : z ∈ S ↔ e z ∈ S := by
      simp only [S, range_incl, mem_compl_iff, mem_singleton_iff]
      exact not_congr ((e.injective.eq_iff (a := z) (b := apex X b)).symm.trans
        (by rw [fix_apex b e]))
    let f : S ≃ₜ S := e.subtype hS
    let g : X ≃ₜ S := (embedding X b).isEmbedding.toHomeomorph
    have h : f = Homeomorph.refl S := by
      have hg := RigidSpace.out ((g.trans f).trans g.symm)
      ext w
      obtain ⟨x, rfl⟩ := g.surjective w
      have hh : g.symm (f (g x)) = x := DFunLike.congr_fun hg x
      exact congrArg Subtype.val (g.symm_apply_eq.mp hh)
    ext z
    cases z with
    | tip => exact fix_apex b e
    | point x => exact congrArg Subtype.val (DFunLike.congr_fun h (g x))

end TopologyByExample.Spaces.Dispersion

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.DenseTree
section _Consolidated_004

/-!
# A rigid irreducible T₁ space

Keep only the dense open sets and the empty set in the topology of the tree.
A set smaller than the alphabet is nowhere dense in the tree, so its closure
does not grow under this change. Thus the minimum sizes of accumulating sets
still distinguish all the points. The whole space is now irreducible and has
no generic point.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Cardinal

namespace TopologyByExample.Spaces.DenseTree

open BranchCard OpenDense

local instance : Fact (∀ x, ℵ₀ < k x) := ⟨large⟩

local notation "B" => Branch.X k

/-- The dense open topology on the labelled tree. -/
abbrev Y := OpenDense.X B

private theorem preimageSmall (S : Set Y) : #(f ⁻¹' S) ≤ #S := by
  exact mk_le_of_injective (f := fun a : f ⁻¹' S ↦ (⟨f a.val, a.property⟩ : S))
    (fun _ _ he ↦ Subtype.ext (bijective.1 (congrArg Subtype.val he)))

private theorem lower (x : B) {S : Set Y} (hx : f x ∉ S) (hc : f x ∈ closure S) :
    k (Branch.val k x) ≤ #S := by
  by_contra! h
  have hs := (preimageSmall S).trans_lt (h.trans_le (bound _))
  have ht : IsClosed (f '' closure (f ⁻¹' S)) :=
    closed_image _ isClosed_closure (small _ hs)
  have hsub : S ⊆ f '' closure (f ⁻¹' S) := by
    intro y hy
    obtain ⟨z, rfl⟩ := bijective.2 y
    exact ⟨z, subset_closure hy, rfl⟩
  obtain ⟨z, hz, he⟩ := closure_minimal hsub ht hc
  have eq : z = x := bijective.1 he
  subst z
  exact (Branch.lower k x (A := f ⁻¹' S) hx hz).not_gt ((preimageSmall S).trans_lt h)

private theorem transfer (e : Y ≃ₜ Y) (x y : B) (he : e (f x) = f y) :
    k (Branch.val k y) ≤ k (Branch.val k x) := by
  obtain ⟨A, hx, hc, ha⟩ := Branch.witness k bound x
  have hn : f y ∉ (e ∘ f) '' A := by
    rintro ⟨z, hz, hz'⟩
    exact hx ((bijective.1 (e.injective (hz'.trans he.symm))) ▸ hz)
  have hcl : f y ∈ closure ((e ∘ f) '' A) := by
    rw [← he]
    exact image_closure_subset_closure_image (e.continuous.comp continuous_f)
      (mem_image_of_mem _ hc)
  exact (lower y hn hcl).trans (mk_image_le.trans ha)

instance : RigidSpace Y where
  out e := by
    apply Homeomorph.ext
    intro z
    obtain ⟨x, rfl⟩ := bijective.2 z
    obtain ⟨y, hy⟩ := bijective.2 (e (f x))
    have eq : y = x := BranchCard.inj (le_antisymm (transfer e x y hy.symm)
      (transfer e.symm y x (e.symm_apply_eq.mpr hy)))
    exact hy.symm.trans (congrArg f eq)

/-- Every countable set stays closed. -/
theorem closed (S : Set Y) (hs : S.Countable) : IsClosed S := by
  apply isClosed_of_closure_subset
  intro z hz
  obtain ⟨x, rfl⟩ := bijective.2 z
  by_contra hx
  exact (large _).not_ge ((lower x hx hz).trans (mk_le_aleph0_iff.mpr hs.to_subtype))

instance : T1Space Y := ⟨fun x ↦ closed _ (countable_singleton x)⟩

instance : Uncountable Y := by
  have hi : Function.Injective (fun i ↦ f (Branch.pt k [i])) :=
    fun _ _ he ↦ (List.cons.inj (bijective.1 he)).1
  exact aleph0_lt_mk_iff.mp ((aleph0_lt_continuum.trans
    ((Cardinal.cantor _).trans huge)).trans_le (mk_le_of_injective hi))

theorem crowded (z : Y) : ¬IsOpen ({z} : Set Y) := by
  obtain ⟨x, rfl⟩ := bijective.2 z
  intro ho
  have ht := ho.preimage continuous_f
  have he : f ⁻¹' {f x} = {x} := Set.ext fun _ ↦ bijective.1.eq_iff
  rw [he] at ht
  exact Branch.crowded k bound x ht

end TopologyByExample.Spaces.DenseTree

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.RigidTreeProperties
section _Consolidated_005

/-!
# The rigid labelled tree and its variants

The labelled tree `RigidTree.Tree` is the tree of finite words over a large
alphabet, with the vertices labelled by distinct uncountable cardinals. It is
rigid, every countable set in it is closed, and it has no isolated points.

Adjoining one point whose neighbourhoods are the sets with nowhere dense
complement gives `RigidTree.DenseExtension`; adjoining one point whose
neighbourhoods are the cofinite sets gives `RigidTree.CofiniteExtension`. In
both the new point is a dispersion point and every homeomorphism is the
identity.

This file records the properties of these spaces, of the tree with only its
dense open sets (`DenseTree.Y`), and of the tree with two or three roots
(`SecondRoot.X`, `ThirdRoot.X`), and of the rigid ordered tree `OrderedTree.X`.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
Claude (Anthropic's AI model) moved it out of a solution file into the library, under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Spaces

namespace RigidTree

/-- Every vertex label of the tree is uncountable. -/
instance fact_large : Fact (∀ x, ℵ₀ < BranchCard.k x) := ⟨BranchCard.large⟩

/-- The rigid labelled tree. -/
abbrev Tree := Branch.X BranchCard.k

/-- The rigid tree with a point whose neighbourhoods have nowhere dense complement. -/
abbrev DenseExtension := Dispersion.Y Tree true

/-- The rigid tree with a point whose neighbourhoods are cofinite. -/
abbrev CofiniteExtension := Dispersion.Y Tree false

instance rigidSpace : RigidSpace Tree := Branch.rigid _ BranchCard.bound BranchCard.inj

/-- The tree has no isolated points. -/
theorem crowded : ∀ x : Tree, ¬IsOpen ({x} : Set Tree) :=
  Branch.crowded _ BranchCard.bound

/-- The tree has no isolated point. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint Tree := fun ⟨x, h⟩ ↦ crowded x h

instance base : Dispersion.Base Tree :=
  ⟨Branch.closed_countable _, not_hasIsolatedPoint⟩

/-- The tree is a P-space. -/
theorem pSpace : PSpace Tree := BranchCard.pSpace

/-- The tree has more than `2 ^ 𝔠` points. -/
theorem two_pow_continuum_lt_mk : 2 ^ 𝔠 < #Tree :=
  BranchCard.huge.trans_le (mk_le_of_injective (f := fun i ↦ Branch.pt BranchCard.k [i])
    (fun _ _ he ↦ (List.cons.inj he).1))

/-- The alphabet of the tree has more than `𝔠` letters. -/
theorem continuum_lt_mk_alphabet : 𝔠 < #BranchCard.I := (Cardinal.cantor _).trans BranchCard.huge

instance uncountable : Uncountable Tree :=
  Cardinal.aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans ((Cardinal.cantor _).trans
    two_pow_continuum_lt_mk))

/-- Every countable subset of the tree is closed. -/
theorem closed_countable (A : Set Tree) (ha : A.Countable) : IsClosed A :=
  Branch.closed_countable _ A ha

instance anticompactSpace : AnticompactSpace Tree := CountableClosed.anticompact closed_countable

instance sequentiallyDiscreteSpace : SequentiallyDiscreteSpace Tree :=
  CountableClosed.sequentiallyDiscrete closed_countable

/-- The tree has more than `2 ^ 𝔠` points. -/
theorem not_mk_le_two_pow_continuum : ¬#Tree ≤ 2 ^ 𝔠 := two_pow_continuum_lt_mk.not_ge

/-- The tree is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace Tree := by
  obtain ⟨D, hD, _, _⟩ := Branch.closed_discrete
  exact CountableClosed.notLindelof D hD

/-- The tree does not satisfy the countable chain condition. -/
theorem not_countableChainCondition :
    ¬(∀ S : Set (Set Tree), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :=
  Apex.notCCC id IsOpenEmbedding.id

/-- The tree is not countably tight. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Tree :=
  CountableClosed.notCountablyTight closed_countable crowded

/-- The tree is not pseudocompact. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace Tree := BranchCard.not_pseudocompact

/-- The tree is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace Tree :=
  CountableClosed.notWeaklyLocallyCompact closed_countable crowded

/-- The tree is not core-compact. -/
theorem not_coreCompactSpace : ¬CoreCompactSpace Tree :=
  CountableClosed.notCoreCompact closed_countable crowded

/-- The tree is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace Tree :=
  Apex.notLocallyConnected id IsOpenEmbedding.id crowded

/-- Both one-point extensions of the tree have more than `2 ^ 𝔠` points. -/
theorem two_pow_continuum_lt_mk_extension (b : Bool) : 2 ^ 𝔠 < #(Dispersion.Y Tree b) :=
  two_pow_continuum_lt_mk.trans_le (mk_le_of_injective (Dispersion.incl_injective b))

instance uncountable_extension (b : Bool) : Uncountable (Dispersion.Y Tree b) :=
  (Dispersion.incl_injective b (X := Tree)).uncountable

instance : AnticompactSpace DenseExtension :=
  CountableClosed.anticompact Dispersion.closed_countable
instance : KCSquare DenseExtension := kcSquare_of_t1Space_of_anticompactSpace
instance : KCSpace DenseExtension := kcSpace_of_kcSquare
instance : UniqueSequentialLimitsSpace DenseExtension := uniqueSequentialLimitsSpace_of_kcSpace
instance : UniqueSequentialLimitsSpace CofiniteExtension := Dispersion.unique_false
instance : TotallyPathDisconnectedSpace DenseExtension :=
  totallyPathDisconnectedSpace_of_biconnectedSpace_of_uniqueSequentialLimitsSpace
instance : TotallyPathDisconnectedSpace CofiniteExtension :=
  totallyPathDisconnectedSpace_of_biconnectedSpace_of_uniqueSequentialLimitsSpace

/-- Neither one-point extension of the tree is Hausdorff. -/
theorem not_t2Space_extension (b : Bool) : ¬T2Space (Dispersion.Y Tree b) :=
  fun _ ↦ Dispersion.meet b (Branch.pt BranchCard.k [])
    (disjoint_nhds_nhds.mpr (by
      intro he
      have hr : Dispersion.apex Tree b ∈ range (Dispersion.incl b) := ⟨_, he.symm⟩
      simp [Dispersion.range_incl] at hr))

/-- Neither one-point extension of the tree has an isolated point. -/
theorem crowded_extension (b : Bool) : ∀ x : Dispersion.Y Tree b, ¬IsOpen ({x} : Set _) := by
  intro x hx
  have h := (isClopen_iff.mp (show IsClopen ({x} : Set (Dispersion.Y Tree b)) from
    ⟨isClosed_singleton, hx⟩))
  simp only [singleton_nonempty, Nonempty.ne_empty, singleton_ne_univ, or_self] at h

/-- Neither one-point extension of the tree is totally disconnected. -/
theorem not_totallyDisconnectedSpace_extension (b : Bool) :
    ¬TotallyDisconnectedSpace (Dispersion.Y Tree b) := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne (Dispersion.Y Tree b)
  exact hxy (isPreconnected_univ.subsingleton (mem_univ x) (mem_univ y))

/-- Neither one-point extension of the tree is normal. -/
theorem not_normalSpace_extension (b : Bool) : ¬NormalSpace (Dispersion.Y Tree b) :=
  Apex.notNormal _ _ (Dispersion.range_incl b) (Dispersion.meet b)

/-- Both one-point extensions of the tree are meagre in themselves. -/
theorem isMeagre_univ_extension (b : Bool) : IsMeagre (Set.univ : Set (Dispersion.Y Tree b)) := by
  apply Apex.meagre _ (Dispersion.embedding Tree b)
  rw [DenseRange, Dispersion.range_incl, ← interior_eq_empty_iff_dense_compl]
  by_contra he
  obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp he
  have eq : x = Dispersion.apex Tree b := interior_subset hx
  exact crowded_extension b (Dispersion.apex Tree b) (isOpen_iff_mem_nhds.mpr fun y hy ↦ by
    rw [show y = x from (mem_singleton_iff.mp hy).trans eq.symm]
    exact mem_interior_iff_mem_nhds.mp hx)

namespace DenseExtension

/-- The dense-point extension of the tree is not Hausdorff. -/
theorem not_t2Space : ¬T2Space DenseExtension := not_t2Space_extension true

/-- The dense-point extension of the tree is not normal. -/
theorem not_normalSpace : ¬NormalSpace DenseExtension := not_normalSpace_extension true

/-- The dense-point extension of the tree is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace DenseExtension :=
  Apex.notLindelof _ (Dispersion.incl_injective true) crowded
    Dispersion.closed_image Branch.closed_discrete

/-- The dense-point extension of the tree is not hereditarily Lindelöf. -/
theorem not_hereditarilyLindelofSpace : ¬HereditarilyLindelofSpace DenseExtension :=
  Apex.notHereditarilyLindelof _ (Dispersion.incl_injective true) crowded
    Dispersion.closed_image Branch.closed_discrete

/-- The dense-point extension of the tree is not paracompact. -/
theorem not_paracompactSpace : ¬ParacompactSpace DenseExtension :=
  Apex.notParacompact _ _ (Dispersion.range_incl true) (Dispersion.meet true)
    (CountableClosed.notCompact Dispersion.closed_countable)

/-- The dense-point extension of the tree is not hereditarily paracompact. -/
theorem not_hereditarilyParacompactSpace : ¬HereditarilyParacompactSpace DenseExtension :=
  Apex.notHereditarilyParacompact _ _ (Dispersion.range_incl true) (Dispersion.meet true)
    (CountableClosed.notCompact Dispersion.closed_countable)

/-- The dense-point extension of the tree is not Baire. -/
theorem not_baireSpace : ¬BaireSpace DenseExtension :=
  Apex.notBaire (Dispersion.incl true) (Dispersion.embedding Tree true)

/-- The dense-point extension of the tree has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence :
    ¬HasNontrivialConvergentSequence DenseExtension :=
  CountableClosed.noSequence Dispersion.closed_countable

/-- The dense-point extension of the tree has weight greater than `𝔠`. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum DenseExtension :=
  Apex.notWeight (Dispersion.incl true) (Dispersion.embedding Tree true) continuum_lt_mk_alphabet

/-- The dense-point extension of the tree does not satisfy the countable chain condition. -/
theorem not_countableChainCondition :
    ¬(∀ S : Set (Set DenseExtension), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :=
  Apex.notCCC (Dispersion.incl true) (Dispersion.embedding Tree true)

/-- The dense-point extension of the tree is not countably tight. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace DenseExtension :=
  CountableClosed.notCountablyTight Dispersion.closed_countable (crowded_extension true)

/-- The dense-point extension of the tree is of the first category in itself. -/
theorem not_not_isMeagre_univ : ¬¬IsMeagre (Set.univ : Set DenseExtension) :=
  not_not_intro (isMeagre_univ_extension true)

/-- The dense-point extension of the tree has more than `2 ^ 𝔠` points. -/
theorem not_mk_le_two_pow_continuum : ¬#DenseExtension ≤ 2 ^ 𝔠 :=
  (two_pow_continuum_lt_mk_extension true).not_ge

end DenseExtension

end RigidTree

namespace SecondRoot

/-- The two-root tree is not Hausdorff. -/
theorem not_t2Space : ¬T2Space X :=
  fun _ ↦ notKC kcSpace_of_t2Space

end SecondRoot

namespace ThirdRoot

/-- The three-root tree is not separable. -/
theorem not_separableSpace : ¬SeparableSpace X :=
  fun _ ↦ CountableClosed.notSeparable (Branch.closed_countable BranchCard.k)
    emb.separableSpace

/-- The three-root tree is not first-countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology X :=
  fun _ ↦ CountableClosed.notFirstCountable (Branch.closed_countable _) RigidTree.crowded
    emb.toIsEmbedding.firstCountableTopology

end ThirdRoot

namespace DenseTree

instance : AnticompactSpace Y := CountableClosed.anticompact closed
instance : SequentiallyDiscreteSpace Y := CountableClosed.sequentiallyDiscrete closed
instance : KCSquare Y := kcSquare_of_t1Space_of_anticompactSpace
instance : KCSpace Y := kcSpace_of_kcSquare
instance : UniqueSequentialLimitsSpace Y := uniqueSequentialLimitsSpace_of_kcSpace

/-- The tree with only its dense open sets is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace Y :=
  Apex.notLindelof _ OpenDense.bijective.1 RigidTree.crowded OpenDense.closed_image
    Branch.closed_discrete

/-- The tree with only its dense open sets has weight greater than `𝔠`. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum Y := by
  rintro ⟨C, hb, hC⟩
  let g (x : Y) : Set C := {U | x ∈ U.val}
  have hi : Function.Injective g := by
    intro x y he
    by_contra hxy
    obtain ⟨U, hU, hx, hs⟩ := hb.exists_subset_of_mem_open
      (show x ∈ ({y}ᶜ : Set Y) from hxy) isClosed_singleton.isOpen_compl
    have hy : (⟨U, hU⟩ : C) ∈ g y := he ▸ (show (⟨U, hU⟩ : C) ∈ g x from hx)
    exact hs hy rfl
  have hle := (mk_le_of_injective (OpenDense.bijective (A := RigidTree.Tree)).1).trans
    (mk_le_of_injective hi)
  rw [mk_set] at hle
  exact RigidTree.two_pow_continuum_lt_mk.not_ge (hle.trans (power_le_power_left two_ne_zero hC))

/-- The tree with only its dense open sets is not sober. -/
theorem not_soberSpace : ¬SoberSpace Y := OpenDense.notSober

/-- The tree with only its dense open sets has no isolated point. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint Y := fun ⟨x, h⟩ ↦ crowded x h

/-- The tree with only its dense open sets is not countably tight. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Y :=
  CountableClosed.notCountablyTight closed crowded

end DenseTree

namespace OrderedTree

/-- The rigid ordered tree carries the order topology of a linear order. -/
theorem linearlyOrderable : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

/-- The rigid ordered tree is a P-space. -/
theorem pSpace : PSpace X := CountableClosed.pSpace closed

/-- The rigid ordered tree has no isolated point. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint X := fun ⟨x, h⟩ ↦ crowded x h

/-- The rigid ordered tree is not countably tight. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace X :=
  CountableClosed.notCountablyTight closed crowded

/-- The rigid ordered tree is not separable. -/
theorem not_separableSpace : ¬SeparableSpace X := CountableClosed.notSeparable closed

/-- The rigid ordered tree has more than `2 ^ 𝔠` points. -/
theorem not_mk_le_two_pow_continuum : ¬#X ≤ 2 ^ 𝔠 := huge.not_ge

end OrderedTree

end TopologyByExample.Spaces

end
end _Consolidated_005
