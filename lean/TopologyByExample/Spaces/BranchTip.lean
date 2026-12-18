/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrefixEscape
public import TopologyByExample.Theorems.GenericPoints
public import Mathlib.Topology.NoetherianSpace

/-!
# A binary tree with a common generic point

A word is identified with the cylinder of branches extending it. The empty
cylinder is a point above every word. Open sets are downward closed under
inclusion of cylinders, and nonempty ones omit only points on finitely
many branches. Each branch is well ordered by length, so every subset is
compact. A countable neighbourhood basis at the top would require a
countable family of branches covering every branch by finite subfamilies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BranchTip

open BranchMAD (Node branch finite_branch_inter infinite_branch)

/-- The branches extending a finite word. Invalid codes give the empty cylinder. -/
def cylinder (p : Node) : Set (Set ℕ) := {A | p ∈ branch A}

/-- The finite binary cylinders and the empty cylinder. -/
@[ext] structure Space where
  /-- Branches passing through the point. -/
  paths : Set (Set ℕ)
  /-- The word representing this cylinder. -/
  encoded : ∃ p, paths = cylinder p

/-- Read a word as a point. -/
def node (p : Node) : Space := ⟨cylinder p, p, rfl⟩

/-- The common generic point, on no branch. -/
def tip : Space := ⟨∅, (0, {0}), by
  classical
  ext A
  simp [cylinder, branch]⟩

/-- The root corresponds to the empty word. -/
def root : Space := node (0, ∅)

theorem root_paths : root.paths = univ := by
  classical
  ext A
  simp [root, node, cylinder, branch]

instance : Nontrivial Space := ⟨root, tip, by
  intro h
  have he := congrArg Space.paths h
  rw [root_paths] at he
  exact Set.univ_nonempty.ne_empty he⟩

theorem surjective_node : Function.Surjective node := by
  intro x
  obtain ⟨p, hp⟩ := x.encoded
  exact ⟨p, Space.ext hp.symm⟩

instance : Countable Space := surjective_node.countable

/-- The points along one branch. -/
def line (A : Set ℕ) : Set Space := {x | A ∈ x.paths}

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U,
    (∀ y : Space, y.paths ⊆ x.paths → y ∈ U) ∧
    ∃ F : Set (Set ℕ), F.Finite ∧ Uᶜ ⊆ ⋃ A ∈ F, line A
  isOpen_univ := fun _ _ ↦ ⟨fun _ _ ↦ trivial, ∅, finite_empty, by simp⟩
  isOpen_inter U V h k x hx := by
    obtain ⟨hu, F, hf, hs⟩ := h x hx.1
    obtain ⟨hv, G, hg, ht⟩ := k x hx.2
    refine ⟨fun y hy ↦ ⟨hu y hy, hv y hy⟩, F ∪ G, hf.union hg, ?_⟩
    rw [compl_inter, biUnion_union]
    exact union_subset_union hs ht
  isOpen_sUnion _ h := by
    rintro x ⟨U, hu, hx⟩
    obtain ⟨ho, F, hf, hs⟩ := h U hu x hx
    exact ⟨fun y hy ↦ mem_sUnion_of_mem (ho y hy) hu, F, hf,
      (compl_subset_compl.mpr (subset_sUnion_of_mem hu)).trans hs⟩

/-- The points on a branch form a closed chain. -/
theorem closed_line (A : Set ℕ) : IsClosed (line A) := by
  refine isOpen_compl_iff.mp fun x hx ↦
    ⟨fun y hy h ↦ hx (hy h), {A}, finite_singleton _, ?_⟩
  simp

/-- Cylinder inclusion gives specialisation. -/
theorem spec {x y : Space} (h : y.paths ⊆ x.paths) : y ⤳ x :=
  specializes_iff_forall_open.mpr fun _ ho hx ↦ (ho x hx).1 y h

instance : T0Space Space where
  t0 x y h := by
    apply Space.ext
    ext A
    exact (inseparable_iff_forall_isClosed.mp h (line A) (closed_line A))

instance : HasGenericPoint Space := ⟨tip, fun _ ↦ spec (empty_subset _)⟩

instance : HasFocalPoint Space := by
  refine ⟨root, fun _ ↦ spec ?_⟩
  rw [root_paths]
  exact subset_univ _

private theorem nested {p q : Node} {A : Set ℕ} (hp : p ∈ branch A) (hq : q ∈ branch A)
    (hle : p.1 ≤ q.1) : (node q).paths ⊆ (node p).paths := by
  classical
  intro B hb
  change p.2 = (Finset.range p.1).filter (· ∈ A) at hp
  change q.2 = (Finset.range q.1).filter (· ∈ A) at hq
  change q.2 = (Finset.range q.1).filter (· ∈ B) at hb
  change p.2 = (Finset.range p.1).filter (· ∈ B)
  rw [hp]
  ext k
  simp only [Finset.mem_filter, Finset.mem_range]
  by_cases hk : k < p.1
  · have he := congrArg (fun s : Finset ℕ ↦ k ∈ s) (hq.symm.trans hb)
    simpa [hk, hk.trans_le hle] using he
  simp [hk]

/-- Any two points on a branch are comparable. -/
theorem comparable {A : Set ℕ} {x y : Space} (hx : x ∈ line A) (hy : y ∈ line A) :
    x ⤳ y ∨ y ⤳ x := by
  obtain ⟨p, rfl⟩ := surjective_node x
  obtain ⟨q, rfl⟩ := surjective_node y
  rcases le_total p.1 q.1 with h | h
  · exact Or.inr (spec (nested hx hy h))
  exact Or.inl (spec (nested hy hx h))

private theorem compact_line {A : Set ℕ} {S : Set Space} (hs : S ⊆ line A) :
    IsCompact S := by
  classical
  rcases S.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  obtain ⟨p, rfl⟩ := surjective_node x
  have he : ∃ n : ℕ, ∃ q : Node, node q ∈ S ∧ q.1 = n := ⟨_, p, hx, rfl⟩
  obtain ⟨q, hq, hmin⟩ := Nat.find_spec he
  refine isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hq)
  refine ⟨{i}, fun y hy ↦ mem_iUnion₂.mpr ⟨i, by simp, (ho i _ hi).1 _ ?_⟩⟩
  obtain ⟨r, rfl⟩ := surjective_node y
  exact nested (hs hq) (hs hy) (hmin.le.trans (Nat.find_min' he ⟨r, hy, rfl⟩))

instance : NoetherianSpace Space := by
  classical
  apply noetherianSpace_iff_isCompact.mpr
  intro K
  rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  refine isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
  obtain ⟨F, hf, hs⟩ := (ho i x hi).2
  have he : K \ U i = ⋃ A ∈ F, (K \ U i) ∩ line A := by
    rw [← inter_iUnion₂, eq_comm, inter_eq_left]
    exact (show K \ U i ⊆ (U i)ᶜ from fun _ h ↦ h.2).trans hs
  have hk : IsCompact (K \ U i) := he.symm ▸ hf.isCompact_biUnion
    (fun A _ ↦ compact_line (A := A) inter_subset_right)
  obtain ⟨t, ht⟩ := hk.elim_finite_subcover U ho (sdiff_subset.trans hc)
  refine ⟨insert i t, fun y hy ↦ ?_⟩
  by_cases hiy : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hiy⟩
  obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (ht ⟨hy, hiy⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hyj⟩

/-- A full branch cannot be covered by finitely many other branches. -/
theorem not_covered {A : Set ℕ} {F : Set (Set ℕ)} (hf : F.Finite)
    (h : line A ⊆ ⋃ B ∈ F, line B) : A ∈ F := by
  by_contra ha
  have hi : (branch A ∩ ⋃ B ∈ F, branch B).Finite := by
    rw [inter_iUnion₂]
    exact hf.biUnion fun B hb ↦ finite_branch_inter fun he ↦ ha (he.symm ▸ hb)
  apply infinite_branch A
  refine hi.subset fun p hp ↦ ⟨hp, ?_⟩
  obtain ⟨B, hb, hp'⟩ := mem_iUnion₂.mp (h (show node p ∈ line A from hp))
  exact mem_iUnion₂.mpr ⟨B, hb, hp'⟩

/-- A local basis at the tip must collectively omit every branch. -/
theorem not_firstCountable : ¬ FirstCountableTopology Space := by
  intro _
  obtain ⟨U, hu⟩ := (𝓝 tip).exists_antitone_basis
  have aux (n : ℕ) : ∃ F : Set (Set ℕ), F.Finite ∧ (U n)ᶜ ⊆ ⋃ A ∈ F, line A := by
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp (hu.mem n)
    obtain ⟨F, hf, hs⟩ := (ho tip hx).2
    exact ⟨F, hf, (compl_subset_compl.mpr hv).trans hs⟩
  choose F hf hs using aux
  have hc : (univ : Set (Set ℕ)).Countable := by
    refine (countable_iUnion fun n ↦ (hf n).countable).mono fun A _ ↦ ?_
    obtain ⟨n, _, hn⟩ := hu.toHasBasis.mem_iff.mp
      ((closed_line A).isOpen_compl.mem_nhds (show tip ∉ line A from id))
    exact mem_iUnion.mpr ⟨n, not_covered (hf n) ((subset_compl_comm.mp hn).trans (hs n))⟩
  have := countable_univ_iff.mp hc
  obtain ⟨f, hsur⟩ := exists_surjective_nat (Set ℕ)
  obtain ⟨n, hn⟩ := hsur {i | i ∉ f i}
  exact iff_not_self (Set.ext_iff.mp hn n)

end TopologyByExample.BranchTip
