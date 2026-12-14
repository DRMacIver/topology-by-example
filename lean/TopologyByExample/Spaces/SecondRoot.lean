/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.RigidBranch
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SmallClasses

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
      have he : old ⁻¹' ({added} : Set X)ᶜ = Set.univ := by ext; simp
      exact ⟨he.symm ▸ isOpen_univ, fun h ↦ (h rfl).elim⟩
    | old x =>
      have he : old ⁻¹' ({old x} : Set X)ᶜ = {x}ᶜ := by ext; simp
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
    have : #I ≤ #S := by simpa using mk_le_mk_of_subset h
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
