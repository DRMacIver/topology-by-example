/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DavisCylinders

/-!
# Two decompositions of the cylinder basis

At each level, one finite prefix determines at most one basic set
meeting the corresponding cylinder. This proves disjointness and gives
a countable bound at an extra point by considering its tail of cylinders.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Davis

/-- Levels for the cylinders, and pairs of width and threshold for the extra points. -/
abbrev Level := ℕ ⊕ ℕ × ℕ

/-- One family for each level. -/
def family : Level → Set (Set Point)
  | .inl k => range fun x ↦ cyl x k
  | .inr (k, r) => (fun t ↦ tail t r) '' {t | t.val.1 = k}

/-- The last coordinate needed to distinguish a level's members. -/
def depth : Level → ℕ
  | .inl k => k
  | .inr (k, _) => k + 1

theorem basic_mem (p : Point) (r : ℕ) : ∃ i, basic p r ∈ family i := by
  cases p with
  | inl x => exact ⟨.inl r, x, rfl⟩
  | inr t => exact ⟨.inr (t.val.1, r), t, rfl, rfl⟩

theorem open_family {i : Level} {U : Set Point} (hu : U ∈ family i) : IsOpen U := by
  rcases i with k | ⟨k, r⟩
  · obtain ⟨x, rfl⟩ := hu
    exact open_cyl _ _
  obtain ⟨t, _, rfl⟩ := hu
  exact open_tail _ _

theorem basis {f : ℕ → Level} (hf : Surjective f) :
    IsTopologicalBasis (⋃ n, family (f n)) := by
  apply isTopologicalBasis_of_isOpen_of_nhds
  · intro U hu
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    exact open_family hn
  intro p U hp hu
  obtain ⟨k, hk⟩ := isOpen_iff.mp hu p hp
  obtain ⟨i, hi⟩ := basic_mem p k
  obtain ⟨n, rfl⟩ := hf i
  exact ⟨_, mem_iUnion.mpr ⟨n, hi⟩, basic_self p k, hk⟩

theorem read_code {t : Tip} {r : ℕ} {x : Branch} (hx : leaf x ∈ tail t r) :
    x (t.val.1 + 1) = code t := by
  obtain ⟨n, -, hn⟩ := mem_iUnion₂.mp (hx.resolve_left leaf_ne_tip)
  exact (leaf_mem_cyl.mp hn _ (Nat.le_add_right _ n)).trans
    (ite_eq_right (Nat.not_succ_le_self _))

private theorem hit_cyl {x y : Branch} {k : ℕ}
    (h : (cyl y k ∩ cyl x k).Nonempty) : cyl y k = cyl x k := by
  obtain ⟨_, hy, z, hz, rfl⟩ := h
  exact (cyl_eq hy).symm.trans (cyl_eq (leaf_mem_cyl.mpr hz))

private theorem hit_tail {x : Branch} {t : Tip} {k r : ℕ} (ht : t.val.1 = k)
    (h : (tail t r ∩ cyl x (k + 1)).Nonempty) : code t = x (k + 1) := by
  obtain ⟨_, hy, y, hz, rfl⟩ := h
  have he := read_code hy
  rw [ht] at he
  exact he.symm.trans (hz _ le_rfl)

/-- A cylinder through the distinguishing coordinate meets at most one
member of a family. -/
theorem at_most_one (i : Level) (x : Branch) :
    {U ∈ family i | (U ∩ cyl x (depth i)).Nonempty}.Subsingleton := by
  rcases i with k | ⟨k, r⟩
  · rintro _ ⟨⟨y, rfl⟩, hy⟩ _ ⟨⟨z, rfl⟩, hz⟩
    exact (hit_cyl hy).trans (hit_cyl hz).symm
  rintro _ ⟨⟨s, hs, rfl⟩, hy⟩ _ ⟨⟨t, ht, rfl⟩, hz⟩
  have := code.injective ((hit_tail hs hy).trans (hit_tail ht hz).symm)
  exact congrArg (fun p ↦ tail p r) this

/-- Every nonempty open set contains a cylinder. -/
theorem exists_cyl {U : Set Point} (hu : IsOpen U) (hne : U.Nonempty) :
    ∃ x k, cyl x k ⊆ U := by
  obtain ⟨p, hp⟩ := hne
  obtain ⟨k, hk⟩ := isOpen_iff.mp hu p hp
  cases p with
  | inl x => exact ⟨x, k, hk⟩
  | inr t => exact ⟨_, _, (box_subset_tail t (le_refl k)).trans hk⟩

theorem pairwise (i : Level) : (family i).PairwiseDisjoint id := by
  intro U hu V hv hne
  apply disjoint_left.mpr
  intro p hp hq
  obtain ⟨x, k, hx⟩ := exists_cyl ((open_family hu).inter (open_family hv)) ⟨p, hp, hq⟩
  have ht := hx (cyl_self _ _)
  exact hne (at_most_one i x ⟨hu, leaf x, ht.1, cyl_self _ _⟩
    ⟨hv, leaf x, ht.2, cyl_self _ _⟩)

theorem local_count (i : Level) (p : Point) :
    ∃ V ∈ 𝓝 p, {U ∈ family i | (U ∩ V).Nonempty}.Countable := by
  let k := depth i
  cases p with
  | inl x =>
    exact ⟨cyl x k, (open_cyl x k).mem_nhds (cyl_self x k), (at_most_one i x).countable⟩
  | inr t =>
    refine ⟨tail t k, (open_tail t k).mem_nhds (mem_insert _ _), ?_⟩
    have ht : {U ∈ family i | tip t ∈ U}.Subsingleton := fun _ hu _ hv ↦
      (pairwise i).elim hu.1 hv.1 (not_disjoint_iff.mpr ⟨tip t, hu.2, hv.2⟩)
    apply (ht.countable.union (countable_iUnion
      (fun n ↦ (at_most_one i (word t n)).countable))).mono
    rintro U ⟨hu, q, hq, rfl | h⟩
    · exact .inl ⟨hu, hq⟩
    obtain ⟨n, hn, hy⟩ := mem_iUnion₂.mp h
    exact .inr (mem_iUnion.mpr ⟨n, hu, q, hq,
      cyl_anti _ (hn.trans (Nat.le_add_left n _)) hy⟩)

/-- A σ-locally countable basis. -/
theorem sigma_locally_countable : HasSigmaLocallyCountableBase Point := by
  obtain ⟨f, hf⟩ := exists_surjective_nat Level
  exact ⟨_, basis hf, fun n ↦ local_count (f n)⟩

/-- The same basis is σ-disjoint. -/
theorem sigma_disjoint : HasSigmaDisjointBase Point := by
  obtain ⟨f, hf⟩ := exists_surjective_nat Level
  exact ⟨_, fun n ↦ pairwise (f n), basis hf⟩

end TopologyByExample.Davis
