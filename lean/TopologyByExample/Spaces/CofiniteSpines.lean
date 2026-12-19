/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.ConnectednessExtremes

/-!
# A pseudocompact paracompact space with uncountable extent

The cofinite layers on a spine are linked by convergent sequences. Every
continuous real function has one value on the spine, hence on the whole
space since the spines approach a common point. Independently truncating
the spines gives locally finite refinements.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.CofiniteSpines

/-- A common point and a sequence of countable layers for each real number. -/
inductive Space
  /-- The common limit of the spines. -/
  | tip
  /-- The point of index k on layer n of spine x. -/
  | node (x : ℝ) (n k : ℕ)

open Space

instance : Nonempty Space := ⟨tip⟩

/-- The layers required in a neighbourhood of the point of index k on layer n. -/
def Follows (n k m : ℕ) := m = n ∨ k = 0 ∧ m = n + 1

instance : TopologicalSpace Space where
  IsOpen U :=
    (tip ∈ U → ∀ x, ∀ᶠ n in atTop, ∀ k, node x n k ∈ U) ∧
    ∀ x n k, node x n k ∈ U → ∀ m, Follows n k m → ∀ᶠ j in atTop, node x m j ∈ U
  isOpen_univ := ⟨fun _ _ ↦ .of_forall fun _ _ ↦ trivial,
    fun _ _ _ _ _ _ ↦ .of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ h g := by
    refine ⟨fun a x ↦ ?_, fun x n k a m b ↦ (h.2 x n k a.1 m b).and (g.2 x n k a.2 m b)⟩
    exact ((h.1 a.1 x).and (g.1 a.2 x)).mono fun _ h k ↦ ⟨h.1 k, h.2 k⟩
  isOpen_sUnion S h := by
    constructor
    · rintro ⟨U,hu,hp⟩ x
      exact ((h U hu).1 hp x).mono fun _ hn k ↦ mem_sUnion_of_mem (hn k) hu
    rintro x n k ⟨U,hu,hp⟩ m hm
    exact ((h U hu).2 _ _ _ hp _ hm).mono fun _ hj ↦ mem_sUnion_of_mem hj hu

instance : T1Space Space where
  t1 p := by
    rw [← isOpen_compl_iff]
    cases p with
    | tip =>
      exact ⟨fun h ↦ (h rfl).elim, fun _ _ _ _ _ _ ↦ .of_forall fun _ h ↦ by cases h⟩
    | node a b c =>
      refine ⟨fun _ _ ↦ (eventually_gt_atTop b).mono fun _ hn _ he ↦ ?_,
        fun _ _ _ _ _ _ ↦ (eventually_gt_atTop c).mono fun _ hj he ↦ ?_⟩
      · exact hn.ne (node.inj he).2.1.symm
      · exact hj.ne (node.inj he).2.2.symm

private theorem to_node (x : ℝ) (n k m : ℕ) (h : Follows n k m) :
    Tendsto (node x m) atTop (𝓝 (node x n k)) :=
  tendsto_nhds.mpr fun _ ho ha ↦ ho.2 _ _ _ ha _ h

private theorem to_tip (x : ℝ) : Tendsto (fun n ↦ node x n 0) atTop (𝓝 tip) :=
  tendsto_nhds.mpr fun _ ho ha ↦ (ho.1 ha x).mono fun _ h ↦ h 0

/-- Every real-valued continuous function is constant on the space. -/
theorem constant (f : Space → ℝ) (hf : Continuous f) (p : Space) : f p = f tip := by
  cases p with
  | tip => rfl
  | node x n k =>
    have eq (i j m l r : ℕ) (h : Follows i j r) (g : Follows m l r) :
        f (node x i j) = f (node x m l) :=
      tendsto_nhds_unique ((hf.tendsto _).comp (to_node x i j r h))
        ((hf.tendsto _).comp (to_node x m l r g))
    have e (m : ℕ) : f (node x m 0) = f (node x 0 0) := by
      induction m with
      | zero => rfl
      | succ m ih => exact (eq _ _ _ _ (m+1) (.inl rfl) (.inr ⟨rfl,rfl⟩)).trans ih
    have ht : Tendsto (fun m ↦ f (node x m 0)) atTop (𝓝 (f (node x 0 0))) :=
      tendsto_const_nhds.congr (fun m ↦ (e m).symm)
    exact (eq n k n 0 n (.inl rfl) (.inl rfl)).trans
      ((e n).trans (tendsto_nhds_unique ht ((hf.tendsto _).comp (to_tip x))))

/-- The common value bounds the image on both sides. -/
theorem pseudocompact : PseudocompactSpace Space := by
  constructor
  intro f
  have hs : range f ⊆ {f tip} := by
    rintro _ ⟨p,rfl⟩
    exact constant f f.continuous p
  exact ⟨bddAbove_singleton.mono hs, bddBelow_singleton.mono hs⟩

private def arm (x : ℝ) : Set Space := {p | ∃ n k, p = node x n k}

private theorem arm_open (x : ℝ) : IsOpen (arm x) := by
  refine ⟨fun ⟨_,_,h⟩ ↦ (by cases h), ?_⟩
  rintro y n k ⟨a,b,he⟩ m _
  obtain ⟨rfl, -, -⟩ := node.inj he
  exact .of_forall fun j ↦ ⟨m,j,rfl⟩

private theorem tails_open (N : ℝ → ℕ) :
    IsOpen ({p | ∀ x n k, p = node x n k → N x ≤ n} : Set Space) := by
  refine ⟨fun _ x ↦ (eventually_ge_atTop (N x)).mono ?_, ?_⟩
  · rintro n hn k a b c he
    obtain ⟨rfl,rfl,-⟩ := node.inj he
    exact hn
  intro x n k h m hm
  refine .of_forall fun j a b c he ↦ ?_
  obtain ⟨rfl,rfl,-⟩ := node.inj he
  exact (h _ _ _ rfl).trans (by rcases hm with rfl | ⟨_,rfl⟩ <;> omega)

private def first (x : ℝ) := node x 0 0

/-- Taking one point from each initial layer gives a large closed discrete subspace. -/
theorem closed_discrete_continuum :
    ∃ s : Set Space, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  refine ⟨range first, isOpen_compl_iff.mp ?_, ?_, ?_⟩
  · refine ⟨fun _ _ ↦ (eventually_gt_atTop 0).mono ?_, fun _ _ _ _ _ _ ↦
      (eventually_gt_atTop 0).mono ?_⟩
    · rintro _ hn _ ⟨_,h⟩
      exact hn.ne (node.inj h).2.1
    · rintro _ hk ⟨_,h⟩
      exact hk.ne (node.inj h).2.2
  · apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨x,rfl⟩
    refine ⟨arm x, arm_open x, Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨⟨0,0,rfl⟩,mem_range_self x⟩)⟩
    rintro _ ⟨⟨n,k,he⟩,y,rfl⟩
    exact congrArg first (node.inj he).1
  rw [← mk_real]
  exact mk_le_of_injective (f := fun x ↦ (⟨first x, mem_range_self _⟩ : range first))
    (fun _ _ h ↦ (node.inj (congrArg Subtype.val h)).1)

private def patch (x : ℝ) (N : ℕ) : Set Space :=
  {p | ∃ n k, p = node x n k ∧ (n ≤ N ∨ n = N+1 ∧ k ≠ 0)}

private theorem patch_open (x : ℝ) (N : ℕ) : IsOpen (patch x N) := by
  refine ⟨fun ⟨_,_,h,_⟩ ↦ (by cases h), ?_⟩
  rintro y n k ⟨a,b,he,h⟩ m hm
  obtain ⟨rfl,rfl,rfl⟩ := node.inj he
  refine (eventually_gt_atTop 0).mono fun j hj ↦ ⟨m,j,rfl,?_⟩
  unfold Follows at hm
  omega

private theorem finite_layers (x : ℝ) (N : ℕ) :
    IsCompact (⋃ n ∈ Iic N, range (node x n)) := by
  refine (finite_Iic N).isCompact_biUnion fun n _ ↦ ?_
  simpa only [insert_eq_of_mem (mem_range_self (f := node x n) 0)] using
    (to_node x n 0 n (.inl rfl)).isCompact_insert_range

/-- Each spine can be cut off separately above the part left by a neighbourhood of the tip. -/
theorem paracompact : ParacompactSpace Space := by
  classical
  apply Morita.paracompactSpace_of_locallyFinite_finiteCover
  intro ι U ho hcov
  obtain ⟨i, hi⟩ := mem_iUnion.mp (show tip ∈ ⋃ i, U i by rw [hcov]; trivial)
  choose N hN using fun x ↦ eventually_atTop.1 ((ho i).1 hi x)
  let O : Option ℝ → Set Space
    | none => U i
    | some x => patch x (N x)
  refine ⟨Option ℝ, O, ?_, eq_univ_of_forall ?_, ?_, ?_⟩
  · rintro (_|x)
    · exact ho i
    exact patch_open _ _
  · rintro (_ | ⟨x, n, k⟩)
    · exact mem_iUnion.mpr ⟨none,hi⟩
    rcases le_total n (N x) with h | h
    · exact mem_iUnion.mpr ⟨some x,n,k,rfl,.inl h⟩
    exact mem_iUnion.mpr ⟨none, hN x n h k⟩
  · rintro (_ | ⟨x, n, k⟩)
    · refine ⟨_, (tails_open (fun x ↦ N x + 2)).mem_nhds (show ∀ x n k,
        tip = node x n k → N x + 2 ≤ n by simp), (finite_singleton none).subset ?_⟩
      rintro (_|x) ⟨p,hp,h⟩
      · exact rfl
      obtain ⟨n,k,rfl,hn⟩ := hp
      have := h x n k rfl
      omega
    refine ⟨arm x, (arm_open x).mem_nhds ⟨n,k,rfl⟩, (finite_singleton (some x)).insert none
      |>.subset ?_⟩
    rintro (_|y) ⟨p,hp,a,b,he⟩
    · exact .inl rfl
    obtain ⟨m,j,hy,-⟩ := hp
    exact .inr (congrArg some (node.inj (hy.symm.trans he)).1)
  rintro (_|x)
  · exact ⟨{i}, fun _ h ↦ mem_iUnion₂.mpr ⟨i,by simp,h⟩⟩
  obtain ⟨t,ht⟩ := (finite_layers x (N x+1)).elim_finite_subcover U ho
    (by rw [hcov]; exact subset_univ _)
  refine ⟨t,Subset.trans ?_ ht⟩
  rintro _ ⟨n,k,rfl,hn⟩
  exact mem_iUnion₂.mpr ⟨n,show n ≤ N x+1 by omega,mem_range_self k⟩

end TopologyByExample.CofiniteSpines
