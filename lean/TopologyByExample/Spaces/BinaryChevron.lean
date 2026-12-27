/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Order.WellFounded
import Mathlib.Order.Filter.Finite

/-!
# Full binary trees with chevron neighbourhoods

The chevron topology (Nyikos, *Various topologies on trees*, Example 3) on a
full binary tree fixes an initial segment of the point and omits all its
strict extensions. We also study the coarsening that fixes only finitely
many coordinates. Both topologies are totally disconnected, even though
the latter can fail to be Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.BinaryChevron

universe u

/-- A binary sequence on an initial segment of the linear order, including possibly
the whole order. The flag chooses between whole prefixes and single coordinates. -/
@[ext] structure Tree (I : Type u) [LinearOrder I] (whole : Bool) where
  /-- The bit at a given coordinate, or a blank beyond the domain. -/
  val : I → Option Bool
  /-- Once the sequence stops, all later entries are blank. -/
  initial : ∀ ⦃i j⦄, i ≤ j → val j ≠ none → val i ≠ none

variable {I : Type u} [LinearOrder I] {whole : Bool} {x y z : Tree I whole}

/-- All the bits of the first point are also on the second. -/
def Prefix (x y : Tree I whole) : Prop :=
  ∀ i, x.val i ≠ none → y.val i = x.val i

/-- The complement of the strict upper cone of a point. -/
def avoid (x : Tree I whole) : Set (Tree I whole) := {y | Prefix x y → y = x}

/-- An observation at `i` checks either the whole prefix through `i` or only bit `i`. -/
def observes (whole : Bool) (i j : I) : Prop := j = i ∨ whole = true ∧ j ≤ i

/-- The observations indexed by `F` agree with those of `x`. -/
def cylinder (x : Tree I whole) (F : Finset I) : Set (Tree I whole) :=
  {y | ∀ i ∈ F, ∀ j, observes whole i j → y.val j = x.val j}

/-- A neighbourhood at `x` for `F` a finite subset of its domain. -/
def basic (x : Tree I whole) (F : Finset I) : Set (Tree I whole) :=
  cylinder x F ∩ avoid x

/-- The topology of the full binary tree for either choice of observations. -/
instance : TopologicalSpace (Tree I whole) where
  IsOpen U := ∀ x ∈ U, ∃ F : Finset I, (∀ i ∈ F, x.val i ≠ none) ∧ basic x F ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨∅, fun _ hi ↦ (Finset.notMem_empty _ hi).elim, subset_univ _⟩
  isOpen_inter U V hU hV := by
    intro x hx
    obtain ⟨F, hF, hf⟩ := hU x hx.1
    obtain ⟨G, hG, hg⟩ := hV x hx.2
    refine ⟨F ∪ G, fun i hi ↦ (Finset.mem_union.mp hi).elim (hF i) (hG i),
      fun y hy ↦ ⟨hf ⟨?_, hy.2⟩, hg ⟨?_, hy.2⟩⟩⟩
    · exact fun i hi ↦ hy.1 i (Finset.mem_union_left G hi)
    · exact fun i hi ↦ hy.1 i (Finset.mem_union_right F hi)
  isOpen_sUnion S hS := by
    intro x hx
    obtain ⟨U, hU, hx⟩ := mem_sUnion.mp hx
    obtain ⟨F, hF, hf⟩ := hS U hU x hx
    exact ⟨F, hF, hf.trans (subset_sUnion_of_mem hU)⟩

/-- The centre satisfies its own observations and is not a strict extension of itself. -/
theorem mem_basic (x : Tree I whole) (F : Finset I) : x ∈ basic x F :=
  ⟨fun _ _ _ _ ↦ rfl, fun _ ↦ rfl⟩

private theorem Prefix.trans (h : Prefix x y) (k : Prefix y z) : Prefix x z := by
  intro i hi
  have e := h i hi
  exact (k i (e.symm ▸ hi)).trans e

private theorem either_prefix (h : ¬ Prefix x y) (k : ¬ Prefix y x) :
    ∃ i, x.val i ≠ none ∧ y.val i ≠ none ∧ y.val i ≠ x.val i := by
  unfold Prefix at h k
  push Not at h k
  obtain ⟨i, hi, hy⟩ := h
  obtain ⟨j, hj, hx⟩ := k
  rcases le_total i j with hij | hji
  · exact ⟨i, hi, y.initial hij hj, hy⟩
  · exact ⟨j, x.initial hji hi, hj, Ne.symm hx⟩

/-- A test for a bit from a specified set, on nodes where the bit is present. -/
theorem isOpen_at (i : I) {A : Set (Option Bool)} (hA : none ∉ A) :
    IsOpen {x : Tree I whole | x.val i ∈ A} := by
  intro x hx
  refine ⟨{i}, fun j hj ↦ ?_, fun y hy ↦ ?_⟩
  · have hji : j = i := Finset.mem_singleton.mp hj
    subst j
    exact fun he ↦ hA (he ▸ (show x.val i ∈ A from hx))
  · change y.val i ∈ A
    rw [hy.1 i (Finset.mem_singleton_self i) i (Or.inl rfl)]
    exact hx

/-- Any point outside a strict upper cone has a neighbourhood missing the cone. -/
theorem isOpen_avoid (x : Tree I whole) : IsOpen (avoid x) := by
  intro y hy
  by_cases h : Prefix y x
  · refine ⟨∅, fun _ hi ↦ (Finset.notMem_empty _ hi).elim, fun z hz hx ↦ ?_⟩
    obtain rfl := hz.2 (h.trans hx)
    exact hy hx
  have k : ¬ Prefix x y := fun hx ↦ h (by rw [hy hx]; exact fun _ _ ↦ rfl)
  obtain ⟨i, hi, hj, hn⟩ := either_prefix k h
  refine ⟨{i}, fun j h' ↦ Finset.mem_singleton.mp h' ▸ hj, fun z hz hx ↦ ?_⟩
  exact (hn ((hz.1 i (Finset.mem_singleton_self i) i (Or.inl rfl)).symm.trans
    (hx i hi))).elim

/-- Cylinders of positive observations are open. -/
theorem isOpen_cylinder (x : Tree I whole) {F : Finset I} (hF : ∀ i ∈ F, x.val i ≠ none) :
    IsOpen (cylinder x F) := by
  intro y hy
  refine ⟨F, fun i hi he ↦ hF i hi ?_, fun z hz i hi j hj ↦ ?_⟩
  · exact (hy i hi i (Or.inl rfl)).symm.trans he
  · exact (hz.1 i hi j hj).trans (hy i hi j hj)

/-- The basic neighbourhoods are open. -/
theorem isOpen_basic (x : Tree I whole) {F : Finset I} (hF : ∀ i ∈ F, x.val i ≠ none) :
    IsOpen (basic x F) :=
  (isOpen_cylinder x hF).inter (isOpen_avoid x)

/-- A sufficient convergence test, using the defining observations. -/
theorem tendsto {α : Type*} {l : Filter α} {v : α → Tree I whole}
    (h : ∀ i, x.val i ≠ none → ∀ᶠ a in l, ∀ j, observes whole i j → (v a).val j = x.val j)
    (he : ∀ᶠ a in l, v a ∈ avoid x) : Tendsto v l (𝓝 x) := by
  apply tendsto_nhds.mpr
  intro U hU hx
  obtain ⟨F, hF, hf⟩ := hU x hx
  have hobs : ∀ᶠ a in l, v a ∈ cylinder x F :=
    (eventually_all_finset F).mpr fun i hi ↦ h i (hF i hi)
  exact (hobs.and he).mono fun _ ha ↦ hf ha

/-- Every point can be omitted by a neighbourhood of any other point. -/
instance : T1Space (Tree I whole) where
  t1 y := by
    apply isOpen_compl_iff.mp
    intro x hx
    by_cases hp : Prefix x y
    · refine ⟨∅, fun _ hi ↦ (Finset.notMem_empty _ hi).elim, fun z hz hzy ↦ ?_⟩
      obtain rfl : z = y := hzy
      exact hx (hz.2 hp).symm
    unfold Prefix at hp
    push Not at hp
    obtain ⟨i, hi, hne⟩ := hp
    refine ⟨{i}, fun j hj ↦ Finset.mem_singleton.mp hj ▸ hi, fun z hz hzy ↦ ?_⟩
    obtain rfl : z = y := hzy
    exact hne (hz.1 i (Finset.mem_singleton_self _) i (Or.inl rfl))

variable [WellFoundedLT I]

private theorem agreement {C : Set (Tree I whole)} (hC : IsPreconnected C) (i : I) :
    ∀ x ∈ C, ∀ y ∈ C, x.val i = y.val i := by
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    intro x hx y hy
    by_cases hs : ∃ z ∈ C, z.val i = none
    · obtain ⟨z, hz, hi⟩ := hs
      have singleton : ∀ t ∈ C, t = z := by
        intro t ht
        by_contra hn
        obtain ⟨w, hw, he, hne⟩ := hC (avoid z) {z}ᶜ (isOpen_avoid z)
          isClosed_singleton.isOpen_compl
          (fun a _ ↦ or_iff_not_imp_right.mpr fun ha ↦
            (show a = z from not_not.mp ha).symm ▸ (show z ∈ avoid z from fun _ ↦ rfl))
          ⟨z, hz, fun _ ↦ rfl⟩ ⟨t, ht, hn⟩
        exact hne (he fun j hj ↦ ih j
          (lt_of_not_ge fun hij ↦ z.initial hij hj hi) w hw z hz)
      rw [singleton x hx, singleton y hy]
    have present : ∀ t ∈ C, t.val i ≠ none := fun t ht hi ↦ hs ⟨t, ht, hi⟩
    by_contra hxy
    let A : Set (Option Bool) := {x.val i}
    let B : Set (Option Bool) := {b | b ≠ none ∧ b ≠ x.val i}
    obtain ⟨w, _, hw, hn⟩ := hC _ _ (isOpen_at i (A := A) (Ne.symm (present x hx)))
      (isOpen_at i (A := B) fun h ↦ h.1 rfl)
      (fun t ht ↦ or_iff_not_imp_left.mpr fun h ↦ ⟨present t ht, h⟩)
      ⟨x, hx, rfl⟩ ⟨y, hy, present y hy, Ne.symm hxy⟩
    exact hn.2 hw

/-- Every preconnected subset of the tree is a singleton or empty. -/
instance : TotallyDisconnectedSpace (Tree I whole) :=
  ⟨fun _ _ hC x hx y hy ↦ Tree.ext (funext fun i ↦ agreement hC i x hx y hy)⟩

/-- Two distinct nodes have a first coordinate of disagreement, which may be blank
on one of the nodes. -/
theorem first_difference (hne : x ≠ y) :
    ∃ i, x.val i ≠ y.val i ∧ ∀ j < i, x.val j = y.val j := by
  let D := {i | x.val i ≠ y.val i}
  have hd : D.Nonempty := by
    by_contra h
    exact hne (Tree.ext (funext fun i ↦ by_contra fun hi ↦ h ⟨i, hi⟩))
  exact ⟨wellFounded_lt.min D hd, wellFounded_lt.min_mem D hd, fun j hj ↦
    by_contra fun h ↦ wellFounded_lt.not_lt_min D (show j ∈ D from h) hj⟩

omit [WellFoundedLT I] in
private theorem disjoint_of_blank {x y : Tree I true} {i : I}
    (hx : x.val i = none) (hy : y.val i ≠ none) (h : ∀ j < i, x.val j = y.val j) :
    Disjoint (avoid x) (cylinder y {i}) := by
  refine disjoint_left.mpr fun z hz ht ↦ ?_
  have he : z = x := hz fun j hj ↦ by
    have hji := lt_of_not_ge fun hij ↦ x.initial hij hj hx
    exact (ht i (Finset.mem_singleton_self _) j (Or.inr ⟨rfl, hji.le⟩)).trans (h j hji).symm
  exact hy ((ht i (Finset.mem_singleton_self _) i (Or.inl rfl)).symm.trans (he ▸ hx))

/-- The chevron topology separates a pair at its first difference. -/
instance : T2Space (Tree I true) where
  t2 x y h := by
    obtain ⟨i, hi, hf⟩ := first_difference h
    have ho {z : Tree I true} (hz : z.val i ≠ none) : IsOpen (cylinder z {i}) :=
      isOpen_cylinder z fun j hj ↦ Finset.mem_singleton.mp hj ▸ hz
    by_cases hx : x.val i = none
    · have hy : y.val i ≠ none := fun h' ↦ hi (hx.trans h'.symm)
      exact ⟨_, _, isOpen_avoid x, ho hy, fun _ ↦ rfl, (mem_basic y _).1,
        disjoint_of_blank hx hy hf⟩
    by_cases hy : y.val i = none
    · exact ⟨_, _, ho hx, isOpen_avoid y, (mem_basic x _).1, fun _ ↦ rfl,
        (disjoint_of_blank hy hx fun j hj ↦ (hf j hj).symm).symm⟩
    refine ⟨_, _, ho hx, ho hy, (mem_basic x _).1, (mem_basic y _).1,
      disjoint_left.mpr fun z hz ht ↦ hi ?_⟩
    exact (hz i (Finset.mem_singleton_self _) i (Or.inl rfl)).symm.trans
      (ht i (Finset.mem_singleton_self _) i (Or.inl rfl))

end TopologyByExample.BinaryChevron
