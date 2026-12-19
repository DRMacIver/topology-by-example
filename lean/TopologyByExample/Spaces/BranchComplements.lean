/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideBranchTree
public import TopologyByExample.Theorems.CountableSpread
import Mathlib.Data.Set.Card

/-!
# Branches with the complements of cylinders open

A neighbourhood of a branch may exclude only finitely many directions
of first disagreement. This gives a Fréchet–Urysohn space of countable
spread. The finite intersections of cylinder complements form a basis
of cardinality at most the continuum, although there are more branches.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Topology Filter TopologicalSpace

namespace TopologyByExample.BranchComplements

open WideBranchTree (I Node)

/-- A binary branch of the tree, specified by the coordinates with bit one. -/
@[ext] structure Space where
  /-- The support of the branch. -/
  bits : Set I

/-- Two branches agree up to but not including coordinate i and disagree there. -/
def Split (x y : Space) (i : I) : Prop :=
  (∀ j < i, j ∈ x.bits ↔ j ∈ y.bits) ∧ ¬ (i ∈ x.bits ↔ i ∈ y.bits)

/-- The coordinates where branches of A first diverge from x. -/
def splits (x : Space) (A : Set Space) : Set I := {i | ∃ y ∈ A, Split x y i}

variable {x y z : Space} {i j : I} {A B : Set Space}

private theorem Split.symm (h : Split x y i) : Split y x i :=
  ⟨fun k hk ↦ (h.1 k hk).symm, fun he ↦ h.2 he.symm⟩

private theorem Split.unique (h : Split x y i) (h' : Split x y j) : i = j := by
  rcases lt_trichotomy i j with hij | hij | hij
  · exact (h.2 (h'.1 i hij)).elim
  · exact hij
  · exact (h'.2 (h.1 j hij)).elim

private theorem Split.earlier (h : Split x y i) (h' : Split y z j) (hij : i < j) :
    Split x z i :=
  ⟨fun k hk ↦ (h.1 k hk).trans (h'.1 k (hk.trans hij)),
    fun he ↦ h.2 (he.trans (h'.1 i hij).symm)⟩

private theorem first_split (hne : x ≠ y) : ∃ i, Split x y i := by
  let D := {i | ¬ (i ∈ x.bits ↔ i ∈ y.bits)}
  have hD : D.Nonempty := by
    by_contra hn
    exact hne (Space.ext (Set.ext fun i ↦ by_contra fun hi ↦ hn ⟨i, hi⟩))
  exact ⟨wellFounded_lt.min D hD, fun j hj ↦ by_contra fun h ↦
    wellFounded_lt.not_lt_min D (show j ∈ D from h) hj, wellFounded_lt.min_mem D hD⟩

private theorem splits_mono (x : Space) (h : A ⊆ B) : splits x A ⊆ splits x B := by
  rintro i ⟨y, hy, hi⟩
  exact ⟨y, h hy, hi⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, (splits x Uᶜ).Finite
  isOpen_univ := by simp [splits]
  isOpen_inter U V hu hv := by
    intro x hx
    refine ((hu x hx.1).union (hv x hx.2)).subset ?_
    rintro i ⟨y, hy, hi⟩
    by_cases h : y ∈ U
    · exact Or.inr ⟨y, fun h' ↦ hy ⟨h, h'⟩, hi⟩
    · exact Or.inl ⟨y, h, hi⟩
  isOpen_sUnion S hS := by
    intro x hx
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    exact (hS U hu x hx).subset (splits_mono x (compl_subset_compl.mpr (subset_sUnion_of_mem hu)))

instance : T1Space Space := by
  constructor
  intro y
  apply isOpen_compl_iff.mp
  intro x hx
  rw [compl_compl]
  obtain ⟨i, hi⟩ := first_split (show x ≠ y from hx)
  refine (finite_singleton i).subset ?_
  rintro j ⟨_, rfl, hj⟩
  exact hj.unique hi

/-- The branches with the specified finite set of directions removed. -/
def basic (x : Space) (F : Set I) : Set Space := {y | ∀ i ∈ F, ¬ Split x y i}

private theorem mem_basic (x : Space) (F : Set I) : x ∈ basic x F :=
  fun _ _ h ↦ h.2 Iff.rfl

private theorem basic_open (x : Space) {F : Set I} (hf : F.Finite) : IsOpen (basic x F) := by
  intro y hy
  have hs : splits x (basic x F)ᶜ ⊆ F := by
    rintro j ⟨z, hz, hj⟩
    by_contra hn
    exact hz fun i hi h ↦ hn (h.unique hj ▸ hi)
  by_cases h : x = y
  · subst y
    exact hf.subset hs
  obtain ⟨i, hi⟩ := first_split h
  refine (hf.insert i).subset ?_
  rintro j ⟨z, hz, hj⟩
  rcases lt_trichotomy i j with hij | hij | hij
  · exact (hy i (hs ⟨z, hz, hi.earlier hj hij⟩) hi).elim
  · exact Or.inl hij.symm
  · exact Or.inr (hs ⟨z, hz, (hj.symm.earlier hi.symm hij).symm⟩)

private theorem basic_inside {U : Set Space} (hx : x ∈ U) :
    basic x (splits x Uᶜ) ⊆ U := by
  intro y hy
  by_contra hn
  obtain ⟨i, hi⟩ := first_split (show x ≠ y from fun he ↦ hn (he ▸ hx))
  exact hy i ⟨y, hn, hi⟩ hi

private def read (n : Node) : Space :=
  ⟨{j | ∃ hj : j ≤ n.1, (⟨j, hj⟩ : Iic n.1) ∈ n.2}⟩

private def node (x : Space) (i : I) : Node := ⟨i, Subtype.val ⁻¹' x.bits⟩

private theorem node_split (x y : Space) (i : I) :
    Split (read (node x i)) y i ↔ Split x y i := by
  have he (j : I) (hj : j ≤ i) : j ∈ (read (node x i)).bits ↔ j ∈ x.bits :=
    ⟨fun ⟨_, h⟩ ↦ h, fun h ↦ ⟨hj, h⟩⟩
  unfold Split
  exact and_congr (forall_congr' fun j ↦ forall_congr' fun hj ↦
    iff_congr (he j hj.le) Iff.rfl) (not_congr (iff_congr (he i le_rfl) Iff.rfl))

private def neighbourhood (F : Finset Node) : Set Space :=
  ⋂ n ∈ F, basic (read n) {n.1}

private theorem basis : IsTopologicalBasis (range neighbourhood) := by
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ ⟨F, rfl⟩
    exact isOpen_biInter_finset fun n _ ↦ basic_open _ (finite_singleton _)
  intro x U hx hu
  let F := ((hu x hx).image (node x)).toFinset
  have h (n : Node) : n ∈ F ↔ ∃ i ∈ splits x Uᶜ, node x i = n :=
    Set.Finite.mem_toFinset _
  have he : neighbourhood F = basic x (splits x Uᶜ) := by
    ext y
    rw [neighbourhood, mem_iInter₂]
    constructor
    · intro hy i hi hs
      exact hy (node x i) ((h _).mpr ⟨i, hi, rfl⟩) i rfl ((node_split _ _ _).mpr hs)
    · intro hy n hn j hj
      obtain ⟨i, hi, rfl⟩ := (h _).mp hn
      obtain rfl : j = i := hj
      exact fun hs ↦ hy _ hi ((node_split _ _ _).mp hs)
  refine ⟨_, mem_range_self F, ?_, ?_⟩
  · rw [he]
    exact mem_basic _ _
  · rw [he]
    exact basic_inside hx

/-- Finite intersections of cylinder complements form a basis of size at most continuum. -/
theorem weight : WeightAtMostContinuum Space := by
  refine ⟨_, basis, mk_range_le.trans ?_⟩
  rcases finite_or_infinite Node with h | h
  · exact mk_le_aleph0.trans aleph0_le_continuum
  rw [mk_finset_of_infinite]
  exact WideBranchTree.nodes_small

/-- The branch space has cardinality strictly greater than the continuum. -/
theorem not_small : ¬ #Space ≤ 𝔠 := by
  intro h
  exact WideBranchTree.branches_large.not_ge
    ((mk_le_of_injective (f := Space.mk) (fun _ _ h ↦ Space.mk.inj h)).trans h)

/-- There are at least two distinct branches. -/
instance : Nontrivial Space := by
  by_contra hn
  have := not_nontrivial_iff_subsingleton.mp hn
  exact not_small (mk_le_aleph0.trans aleph0_le_continuum)

/-- Distinct first disagreements give a convergent sequence at each closure point. -/
theorem frechet : FrechetUrysohnSpace Space := by
  constructor
  intro A x hx
  by_cases ha : x ∈ A
  · exact ⟨fun _ ↦ x, fun _ ↦ ha, tendsto_const_nhds⟩
  have hs : (splits x A).Infinite := by
    intro hf
    obtain ⟨y, hy, hyA⟩ := mem_closure_iff.mp hx _ (basic_open x hf) (mem_basic x _)
    obtain ⟨i, hi⟩ := first_split (show x ≠ y from fun he ↦ ha (he.symm ▸ hyA))
    exact hy i ⟨y, hyA, hi⟩ hi
  let f := hs.natEmbedding _
  choose u hu h using fun n ↦ (f n).property
  refine ⟨u, hu, tendsto_def.mpr fun U hU ↦ ?_⟩
  obtain ⟨V, hsub, ho, hv⟩ := mem_nhds_iff.mp hU
  have hinj : Function.Injective (fun n ↦ (f n).val) := Subtype.val_injective.comp f.injective
  have ht := hinj.tendsto_cofinite
  rw [Nat.cofinite_eq_atTop] at ht
  have he : ∀ᶠ n in atTop, (f n).val ∉ splits x Vᶜ :=
    ht.eventually (ho x hv).eventually_cofinite_notMem
  filter_upwards [he] with n hn
  exact hsub (by_contra fun hu' ↦ hn ⟨u n, hu', h n⟩)

private theorem common_split (hA : ¬ A.Subsingleton) : ∃ i, ∀ x ∈ A, i ∈ splits x A := by
  let D := {i | ∃ x ∈ A, ∃ y ∈ A, ¬ (i ∈ x.bits ↔ i ∈ y.bits)}
  have hD : D.Nonempty := by
    obtain ⟨x, hx, y, hy, hxy⟩ := Set.not_subsingleton_iff.mp hA
    obtain ⟨i, hi⟩ := first_split hxy
    exact ⟨i, x, hx, y, hy, hi.2⟩
  let i := wellFounded_lt.min D hD
  have h (x : Space) (hx : x ∈ A) (y : Space) (hy : y ∈ A) (j : I) (hj : j < i) :
      j ∈ x.bits ↔ j ∈ y.bits :=
    by_contra fun he ↦ wellFounded_lt.not_lt_min D (show j ∈ D from ⟨x, hx, y, hy, he⟩) hj
  obtain ⟨a, ha, b, hb, hab⟩ := (show i ∈ D from wellFounded_lt.min_mem D hD)
  refine ⟨i, fun x hx ↦ ?_⟩
  by_cases he : i ∈ x.bits ↔ i ∈ a.bits
  · exact ⟨b, hb, h x hx b hb, fun hz ↦ hab (he.symm.trans hz)⟩
  · exact ⟨a, ha, h x hx a ha, he⟩

private theorem finite_of_bound (n : ℕ) (A : Set Space)
    (h : ∀ x ∈ A, (splits x A).Finite ∧ (splits x A).ncard ≤ n) : A.Finite := by
  induction n using Nat.strong_induction_on generalizing A with
  | ind n ih =>
    by_cases hs : A.Subsingleton
    · exact hs.finite
    obtain ⟨i, hi⟩ := common_split hs
    obtain ⟨x, hx, -⟩ := Set.not_subsingleton_iff.mp hs
    have hn := (Set.ncard_pos (h x hx).1).mpr ⟨i, hi x hx⟩
    have hp : n - 1 < n := Nat.sub_lt (hn.trans_le (h x hx).2) Nat.one_pos
    have aux (B : Set Space) (hb : B ⊆ A)
        (he : ∀ x ∈ B, ∀ y ∈ B, i ∈ x.bits ↔ i ∈ y.bits) : B.Finite := by
      apply ih (n - 1) hp B
      intro u hu
      have hsub : splits u B ⊂ splits u A := by
        refine ⟨splits_mono u hb, fun h' ↦ ?_⟩
        obtain ⟨y, hy, hsplit⟩ := h' (hi u (hb hu))
        exact hsplit.2 (he u hu y hy)
      obtain ⟨hf, hle⟩ := h u (hb hu)
      have hlt := ncard_lt_ncard hsub hf
      exact ⟨hf.subset hsub.1, by omega⟩
    have h₀ := aux {x ∈ A | i ∉ x.bits} (fun _ hx ↦ hx.1)
      (fun _ hx _ hy ↦ iff_of_false hx.2 hy.2)
    have h₁ := aux {x ∈ A | i ∈ x.bits} (fun _ hx ↦ hx.1)
      (fun _ hx _ hy ↦ iff_of_true hx.2 hy.2)
    exact (h₀.union h₁).subset fun y hy ↦ by
      by_cases hm : i ∈ y.bits
      · exact Or.inr ⟨hy, hm⟩
      · exact Or.inl ⟨hy, hm⟩

/-- In a discrete subspace each branch has only finitely many first disagreements
with the other branches, and a uniform bound on this number gives a finite set. -/
theorem countableSpread : CountableSpread Space := by
  constructor
  intro A ha
  have hf (x : Space) (hx : x ∈ A) : (splits x A).Finite := by
    obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp ha x hx
    have hmem : x ∈ U := (show x ∈ U ∩ A from he.symm ▸ mem_singleton _).1
    refine (hu x hmem).subset ?_
    rintro i ⟨y, hy, hi⟩
    refine ⟨y, fun h ↦ ?_, hi⟩
    have hxy : y = x := mem_singleton_iff.mp (he ▸ (show y ∈ U ∩ A from ⟨h, hy⟩))
    exact hi.2 (by rw [hxy])
  let B (n : ℕ) := {x ∈ A | (splits x A).ncard ≤ n}
  have hc (n : ℕ) : (B n).Countable := by
    apply Set.Finite.countable
    apply finite_of_bound n
    intro x hx
    have hs : splits x (B n) ⊆ splits x A := splits_mono _ fun _ h ↦ h.1
    exact ⟨(hf _ hx.1).subset hs, (ncard_le_ncard hs (hf _ hx.1)).trans hx.2⟩
  have hB : (⋃ n, B n).Countable := countable_iUnion hc
  refine hB.mono fun x hx ↦ ?_
  exact mem_iUnion.mpr ⟨(splits x A).ncard, hx, le_rfl⟩

end TopologyByExample.BranchComplements
