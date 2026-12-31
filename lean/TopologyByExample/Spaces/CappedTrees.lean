/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.LocalCountability
import Mathlib.Analysis.Real.Cardinality

/-!
# Countable neighbourhoods over a large discrete set

Index a base by well-founded trees. A cap over a sequence of trees includes
a chosen neighbourhood at each term of a tail. Keep just those points whose
neighbourhoods can miss every other non-leaf one at a time.

The links ensure that a continuous real function has the same value at every
leaf. Each cap also has that value, though no countable collection of
neighbourhoods from the base can cover the leaves.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.CappedTrees

/-- Terms indexing the points and their neighbourhoods. -/
inductive Tree
  /-- A distinguished isolated point. -/
  | hub
  /-- One isolated point per subset of the reals. -/
  | tip (i : Set ℝ)
  /-- The point beneath a tip and the hub. -/
  | link (i : Set ℝ)
  /-- The limit of a sequence with a prescribed neighbourhood at each term. -/
  | cap (s : ℕ → Tree) (a : ℕ → ℕ)

open TopologyByExample.CappedTrees.Tree

/-- A leaf is a tip or the hub. -/
def Leaf (x : Tree) : Prop := x = hub ∨ ∃ i, x = tip i

/-- At a cap the index of a patch specifies which initial segment to discard. -/
def patch : Tree → ℕ → Set Tree
  | hub, _ => {hub}
  | tip i, _ => {tip i}
  | link i, _ => {link i, hub, tip i}
  | cap s a, n => insert (cap s a) (insert hub (⋃ j ≥ n, patch (s j) (a j)))

theorem mem_patch (x : Tree) (n : ℕ) : x ∈ patch x n := by
  cases x <;> simp [patch]

theorem patch_anti (x : Tree) : Antitone (patch x) := by
  intro m n h
  cases x with
  | cap s a =>
    simp only [patch]
    apply insert_subset_insert
    apply insert_subset_insert
    exact iUnion₂_mono' fun j hj ↦ ⟨j, h.trans hj, subset_rfl⟩
  | _ => exact subset_rfl

theorem countable_patch (x : Tree) (n : ℕ) : (patch x n).Countable := by
  induction x generalizing n with
  | cap s a ih =>
    simp only [patch]
    exact ((countable_iUnion fun j ↦ countable_iUnion fun _ ↦ ih j (a j)).insert hub).insert _
  | _ => simp [patch]

private theorem patch_refine (x : Tree) (n : ℕ) (y : Tree) (hy : y ∈ patch x n) :
    ∃ m, patch y m ⊆ patch x n := by
  induction x generalizing n with
  | hub =>
    have e : y = hub := hy
    exact ⟨n, by rw [e]⟩
  | tip i =>
    have e : y = tip i := hy
    exact ⟨n, by rw [e]⟩
  | link i =>
    simp only [patch, mem_insert_iff, mem_singleton_iff] at hy
    rcases hy with rfl | rfl | rfl
    · exact ⟨n, subset_rfl⟩
    · exact ⟨0, by simp [patch]⟩
    · exact ⟨0, by simp [patch]⟩
  | cap s a ih =>
    simp only [patch, mem_insert_iff] at hy
    rcases hy with rfl | rfl | hy
    · exact ⟨n, subset_rfl⟩
    · exact ⟨0, by simp [patch]⟩
    obtain ⟨j, hj, hy⟩ := mem_iUnion₂.mp hy
    obtain ⟨m, hm⟩ := ih j (a j) hy
    exact ⟨m, fun z hz ↦ Or.inr (Or.inr (mem_iUnion₂.mpr ⟨j, hj, hm hz⟩))⟩

/-- At a retained term each other non-leaf can be excluded by passing to a smaller patch. -/
def Good (x : Tree) : Prop := ∀ y, ¬Leaf y → y ≠ x → ∃ n, y ∉ patch x n

/-- The subspace of retained terms. -/
abbrev Space := {x : Tree // Good x}

/-- The common isolated point. -/
def center : Space := ⟨hub, fun _ h _ ↦ ⟨0, fun he ↦ h (Or.inl he)⟩⟩

/-- An isolated point over a subset of the reals. -/
def isolated (i : Set ℝ) : Space := ⟨tip i, fun _ h _ ↦ ⟨0, fun he ↦ h (Or.inr ⟨i, he⟩)⟩⟩

/-- A point in the closures of the two indicated isolated singletons. -/
def connector (i : Set ℝ) : Space := by
  refine ⟨link i, fun y h hne ↦ ⟨0, ?_⟩⟩
  simp only [patch, mem_insert_iff, mem_singleton_iff]
  rintro (e | e | e)
  · exact hne e
  · exact h (Or.inl e)
  · exact h (Or.inr ⟨i, e⟩)

instance : Nonempty Space := ⟨center⟩

instance : Nontrivial Space :=
  ⟨center, isolated ∅, fun h ↦ Tree.noConfusion (congrArg Subtype.val h)⟩

/-- Restrict patches to the retained terms. -/
def basic (x : Space) (n : ℕ) : Set Space := Subtype.val ⁻¹' patch x.val n

theorem basic_anti (x : Space) : Antitone (basic x) :=
  fun _ _ h ↦ preimage_mono (patch_anti x.val h)

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∃ n, basic x n ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ hu hv x hx := by
    obtain ⟨n, hn⟩ := hu x hx.1
    obtain ⟨m, hm⟩ := hv x hx.2
    exact ⟨max n m, subset_inter ((basic_anti x (le_max_left _ _)).trans hn)
      ((basic_anti x (le_max_right _ _)).trans hm)⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    obtain ⟨n, hn⟩ := h U hu x hxu
    exact ⟨n, hn.trans (subset_sUnion_of_mem hu)⟩

theorem isOpen_basic (x : Space) (n : ℕ) : IsOpen (basic x n) := by
  intro y hy
  obtain ⟨k, hk⟩ := patch_refine x.val n y.val hy
  exact ⟨k, preimage_mono hk⟩

theorem basic_mem (x : Space) (n : ℕ) : basic x n ∈ 𝓝 x :=
  (isOpen_basic x n).mem_nhds (mem_patch x.val n)

theorem nhds_basis (x : Space) : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (basic x) := by
  refine ⟨fun U ↦ ⟨fun h ↦ ?_, fun ⟨n, _, hn⟩ ↦ mem_of_superset (basic_mem x n) hn⟩⟩
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp h
  obtain ⟨n, hn⟩ := ho x hx
  exact ⟨n, trivial, hn.trans hv⟩

instance : FirstCountableTopology Space := ⟨fun x ↦ (nhds_basis x).isCountablyGenerated⟩

instance : LocallyCountableSpace Space where
  out x := ⟨_, basic_mem x 0, (countable_patch x.val 0).preimage Subtype.val_injective⟩

theorem isOpen_leaf (x : Space) (h : Leaf x.val) : IsOpen ({x} : Set Space) := by
  intro z hz
  have hzx : z = x := hz
  subst z
  refine ⟨0, fun y hy ↦ Subtype.ext ?_⟩
  change y.val ∈ patch x.val 0 at hy
  rcases h with h | ⟨i, h⟩ <;> rw [h] at hy ⊢ <;> exact hy

theorem tHalf : THalfSpace Space := by
  intro x
  by_cases h : Leaf x.val
  · exact Or.inl (isOpen_leaf x h)
  right
  apply isOpen_compl_iff.mp
  intro y hy
  obtain ⟨n, hn⟩ := y.property x.val h fun e ↦ hy (Subtype.ext e.symm)
  refine ⟨n, ?_⟩
  intro z hz he
  have hzx : z = x := he
  subst z
  exact hn hz

private theorem center_mem {x : Space} (h : ¬Leaf x.val) (n : ℕ) : center ∈ basic x n := by
  change hub ∈ patch x.val n
  cases he : x.val with
  | hub => exact (h (Or.inl he)).elim
  | tip i => exact (h (Or.inr ⟨i, he⟩)).elim
  | link | cap => simp [patch]

theorem denseIsolatedPoints : DenseIsolatedPoints Space := by
  apply DenseIsolatedPoints.iff.mpr
  rintro U ho ⟨x, hx⟩
  by_cases h : Leaf x.val
  · exact ⟨x, hx, isOpen_leaf x h⟩
  obtain ⟨n, hn⟩ := ho x hx
  exact ⟨center, hn (center_mem h n), isOpen_leaf center (Or.inl rfl)⟩

private theorem center_specializes {x : Space} (h : ¬Leaf x.val) : center ⤳ x := by
  refine specializes_iff_forall_open.mpr fun U ho hx ↦ ?_
  obtain ⟨n, hn⟩ := ho x hx
  exact hn (center_mem h n)

private theorem tip_specializes (i : Set ℝ) : isolated i ⤳ connector i := by
  refine specializes_iff_forall_open.mpr fun U ho hx ↦ ?_
  obtain ⟨n, hn⟩ := ho _ hx
  exact hn (Or.inr (Or.inr rfl))

instance : StronglyConnectedSpace Space where
  apply_eq_apply f x y := by
    have h (z : Space) : f center = f z := by
      by_cases hz : Leaf z.val
      · rcases hz with e | ⟨i, e⟩
        · exact congrArg f (Subtype.ext e.symm)
        have hc : ¬Leaf (connector i).val := by simp [connector, Leaf]
        rw [show z = isolated i from Subtype.ext e]
        exact ((center_specializes hc).map f.continuous).eq.trans
          ((tip_specializes i).map f.continuous).eq.symm
      exact ((center_specializes hz).map f.continuous).eq
    exact (h x).symm.trans (h y)

/-- Every dense set must contain all the tips. -/
theorem not_smallDensity : ¬Cardinals.density Space ≤ 𝔠 := by
  intro h
  obtain ⟨D, hd, hD⟩ := (Cardinals.density_le_iff aleph0_le_continuum).mp h
  let f (i : Set ℝ) : D := ⟨isolated i, hd.mem_of_isOpen_singleton
    (isOpen_leaf _ (Or.inr ⟨i, rfl⟩))⟩
  have hi : Function.Injective f := by
    intro i j e
    exact tip.inj (congrArg (fun x : D ↦ x.val.val) e)
  have hle := (mk_le_of_injective hi).trans hD
  rw [mk_set, mk_real] at hle
  exact (cantor _).not_ge hle

end TopologyByExample.CappedTrees
