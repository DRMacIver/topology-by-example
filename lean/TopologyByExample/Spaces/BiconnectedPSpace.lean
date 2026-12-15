/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Connected.PathConnected
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.PSpaces

/-!
# A biconnected P-space that is not path connected

Take the reals as a discrete set `D` and add two points `p` and `q`. A set is open if it contains
all of `D` whenever it contains `p`, and all but countably many points of `D` whenever it contains
`q`.

* Countable intersections of open sets are open, so this is a P-space.
* Every nonempty open set meets `D`, and every open set containing `p` contains `D`, so the space
  is connected.
* A connected subset with two points contains `p`: otherwise it contains some `d ∈ D` and another
  point, and `{d}` together with the complement of `{p, d}` disconnects it. Two disjoint sets
  cannot both contain `p`, so the space is biconnected.
* For a path `γ` starting at `q`, the preimages of the points of `D` it meets are disjoint nonempty
  open subsets of `[0, 1]`, so it meets only a countable set `C ⊆ D`. Then `γ⁻¹{q}` is the preimage
  of the open set `{q} ∪ (D \ C)`, so it is clopen, and `γ` is constant. Hence `q` and `p` are not
  joined by a path.

The declarations are in the namespace `TopologyByExample.BiconnectedPSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.BiconnectedPSpace

/-- The reals as a discrete set, with two extra points. -/
inductive PQ : Type
  /-- The point whose neighbourhoods contain every point of `D`. -/
  | p : PQ
  /-- The point whose neighbourhoods contain all but countably many points of `D`. -/
  | q : PQ
  /-- The points of `D`. -/
  | d (x : ℝ) : PQ

namespace PQ

instance : TopologicalSpace PQ where
  IsOpen U := (p ∈ U → ∀ x, d x ∈ U) ∧ (q ∈ U → {x | d x ∉ U}.Countable)
  isOpen_univ := ⟨fun _ _ ↦ trivial, fun _ ↦ by simp⟩
  isOpen_inter U V hU hV := ⟨fun h x ↦ ⟨hU.1 h.1 x, hV.1 h.2 x⟩, fun h ↦
    ((hU.2 h.1).union (hV.2 h.2)).mono fun x hx ↦ by
      by_contra h'
      simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h'
      exact hx ⟨h'.1, h'.2⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun h x ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨U, hU, hpU⟩ := mem_sUnion.1 h
      exact mem_sUnion.2 ⟨U, hU, (hS U hU).1 hpU x⟩
    · obtain ⟨U, hU, hqU⟩ := mem_sUnion.1 h
      refine ((hS U hU).2 hqU).mono ?_
      intro x hx h'
      exact hx (mem_sUnion.2 ⟨U, hU, h'⟩)

theorem isOpen_iff {U : Set PQ} :
    IsOpen U ↔ (p ∈ U → ∀ x, d x ∈ U) ∧ (q ∈ U → {x | d x ∉ U}.Countable) := Iff.rfl

theorem isOpen_singleton_d (x : ℝ) : IsOpen ({d x} : Set PQ) :=
  ⟨fun h ↦ by simp at h, fun h ↦ by simp at h⟩

theorem isClosed_singleton_q : IsClosed ({q} : Set PQ) := by
  rw [← isOpen_compl_iff]
  exact ⟨fun _ x ↦ by simp, fun h ↦ by simp at h⟩

instance : PSpace PQ := by
  refine ⟨fun s ⟨T, hT, hTc, hs⟩ ↦ ?_⟩
  subst hs
  refine ⟨fun h x ↦ mem_sInter.2 fun t ht ↦ (hT t ht).1 (mem_sInter.1 h t ht) x, fun h ↦ ?_⟩
  refine (hTc.biUnion fun t ht ↦ (hT t ht).2 (mem_sInter.1 h t ht)).mono fun x hx ↦ ?_
  simp only [mem_sInter, not_forall] at hx
  obtain ⟨t, ht, hxt⟩ := hx
  exact mem_biUnion ht hxt

/-- Every nonempty open set contains a point of `D`. -/
theorem exists_d_mem {U : Set PQ} (hU : IsOpen U) (hne : U.Nonempty) : ∃ x, d x ∈ U := by
  obtain ⟨z, hz⟩ := hne
  cases z with
  | p => exact ⟨0, hU.1 hz 0⟩
  | q =>
    by_contra h
    push Not at h
    exact Cardinal.not_countable_real ((hU.2 hz).mono fun x _ ↦ h x)
  | d x => exact ⟨x, hz⟩

instance : PreconnectedSpace PQ := by
  refine ⟨fun U V hU hV hcov hUn hVn ↦ ?_⟩
  simp only [univ_inter] at hUn hVn ⊢
  rcases hcov (mem_univ p) with hp | hp
  · obtain ⟨x, hx⟩ := exists_d_mem hV hVn
    exact ⟨d x, hU.1 hp x, hx⟩
  · obtain ⟨x, hx⟩ := exists_d_mem hU hUn
    exact ⟨d x, hx, hV.1 hp x⟩

/-- A preconnected set with two points contains `p`. -/
theorem p_mem_of_isPreconnected {t : Set PQ} (ht : IsPreconnected t) (hn : ¬t.Subsingleton) :
    p ∈ t := by
  by_contra hp
  obtain ⟨a, ha, b, hb, hab⟩ := not_subsingleton_iff.1 hn
  have hd : ∃ x, d x ∈ t := by
    cases a with
    | p => exact absurd ha hp
    | d x => exact ⟨x, ha⟩
    | q =>
      cases b with
      | p => exact absurd hb hp
      | q => exact absurd rfl hab
      | d x => exact ⟨x, hb⟩
  obtain ⟨x, hx⟩ := hd
  obtain ⟨c, hc, hcx⟩ : ∃ c ∈ t, c ≠ d x := by
    by_cases h : a = d x
    · exact ⟨b, hb, fun h' ↦ hab (h.trans h'.symm)⟩
    · exact ⟨a, ha, h⟩
  have hV : IsOpen ({p, d x}ᶜ : Set PQ) := by
    refine ⟨fun h ↦ absurd (Or.inl rfl) h, fun _ ↦ (countable_singleton x).mono fun y hy ↦ ?_⟩
    simp only [mem_ofPred_eq, mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or,
      not_and, not_not] at hy
    simpa using hy
  obtain ⟨z, -, hz1, hz2⟩ := ht _ _ (isOpen_singleton_d x) hV
    (fun z hz ↦ by
      by_cases h : z = d x
      · exact Or.inl h
      · exact Or.inr (by rintro (rfl | rfl) <;> simp_all))
    ⟨d x, hx, rfl⟩ ⟨c, hc, by rintro (rfl | rfl) <;> simp_all⟩
  exact hz2 (Or.inr hz1)

instance : BiconnectedSpace PQ where
  partition_subsingleton s t hs ht hst _ := by
    by_contra h
    push Not at h
    exact disjoint_left.1 hst (p_mem_of_isPreconnected hs (not_subsingleton_iff.2 h.1))
      (p_mem_of_isPreconnected ht (not_subsingleton_iff.2 h.2))

/-- `q` and `p` are not joined by a path. -/
theorem not_joined_q_p : ¬Joined q p := by
  rintro ⟨γ⟩
  set C := {x | d x ∈ range γ}
  have hC : C.Countable := by
    refine Set.PairwiseDisjoint.countable_of_isOpen (s := fun x ↦ γ ⁻¹' {d x}) ?_
      (fun x _ ↦ (isOpen_singleton_d x).preimage γ.continuous) fun x hx ↦ ?_
    · intro x _ y _ hxy
      exact disjoint_left.2 fun t h1 h2 ↦ hxy (by simpa using h1.symm.trans h2)
    · obtain ⟨t, ht⟩ := hx
      exact ⟨t, ht⟩
  have hW : IsOpen ({z | z ≠ p ∧ ∀ x, z = d x → x ∉ C} : Set PQ) := by
    refine ⟨fun h ↦ absurd rfl h.1, fun _ ↦ hC.mono fun x hx ↦ ?_⟩
    simp only [mem_ofPred_eq, ne_eq, reduceCtorEq, not_false_eq_true, true_and, not_forall,
      not_not] at hx
    obtain ⟨y, hy, hyC⟩ := hx
    cases hy
    exact hyC
  have hpre : γ ⁻¹' {z | z ≠ p ∧ ∀ x, z = d x → x ∉ C} = γ ⁻¹' {q} := by
    ext t
    simp only [mem_preimage, mem_ofPred_eq, mem_singleton_iff]
    constructor
    · rintro ⟨hp, hd⟩
      cases h : γ t with
      | p => exact absurd h hp
      | q => rfl
      | d x => exact absurd ⟨t, h⟩ (hd x h)
    · intro h
      rw [h]
      exact ⟨by simp, fun x hx ↦ by cases hx⟩
  have hclopen : IsClopen (γ ⁻¹' {q}) :=
    ⟨isClosed_singleton_q.preimage γ.continuous, hpre ▸ hW.preimage γ.continuous⟩
  have h1 := hclopen.eq_univ ⟨0, by simp⟩
  have : γ 1 = q := by
    have : (1 : unitInterval) ∈ γ ⁻¹' {q} := h1 ▸ mem_univ _
    simp at this
  rw [γ.target] at this
  cases this

theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace PQ :=
  fun h ↦ not_joined_q_p (h.joined q p)

end PQ

end TopologyByExample.BiconnectedPSpace
