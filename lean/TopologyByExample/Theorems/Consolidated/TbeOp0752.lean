/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.Topology.MetricSpace.PiNat

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp0752`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0752/Matching.lean
section _Consolidated_001

/-!
# A matching dichotomy for Borel relations

For a Borel relation on Baire space, either countably many vertices meet every pair,
or there is a family of continuum many mutually disjoint pairs. Loops are allowed.
We follow the perfect-set argument in Koszmider and Laustsen, *A Banach space induced by an
almost disjoint family, admitting only few operators and decompositions*. In a continuous
parametrization of the relation, remove the open sets admitting a countable cover by vertices.
Every neighborhood of a remaining parameter contains two disjoint pairs, so one may split
recursively into cylinders with disjoint sets of vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0752

open Set Filter Topology TopologicalSpace PiNat MeasureTheory

/-- The two vertices of an ordered pair. -/
def vertices {X : Type} (p : X × X) : Set X := {p.1, p.2}

private abbrev B := ℕ → ℕ
private abbrev Param := B → B × B

private def Small (f : Param) (U : Set B) : Prop :=
  ∃ s : Set B, s.Countable ∧ ∀ x ∈ U, (f x).1 ∈ s ∨ (f x).2 ∈ s

private def negligible (f : Param) : Set B :=
  ⋃ U : {U : Set B // IsOpen U ∧ Small f U}, U.val

private theorem negligible_small (f : Param) : Small f (negligible f) := by
  let I := {U : Set B // IsOpen U ∧ Small f U}
  obtain ⟨s, hs, he⟩ := isOpen_iUnion_countable (fun u : I ↦ u.val) fun u ↦ u.property.1
  have h (u : I) := u.property.2
  unfold Small at h
  choose C hc ht using h
  refine ⟨⋃ u ∈ s, C u, hs.biUnion (fun u _ ↦ hc u), fun x hx ↦ ?_⟩
  change x ∈ ⋃ u : I, u.val at hx
  rw [← he] at hx
  obtain ⟨u, hu, hxu⟩ := mem_iUnion₂.mp hx
  exact (ht u x hxu).imp (fun hi ↦ mem_iUnion₂.mpr ⟨u, hu, hi⟩)
    (fun hi ↦ mem_iUnion₂.mpr ⟨u, hu, hi⟩)

private theorem split_points (f : Param) {U : Set B} (ho : IsOpen U) {x : B}
    (hx : x ∈ U) (h : x ∉ negligible f) :
    ∃ y ∈ U, y ∉ negligible f ∧ Disjoint (vertices (f x)) (vertices (f y)) := by
  obtain ⟨C, hc, ht⟩ := negligible_small f
  by_contra! hh
  apply h
  have hU : Small f U := by
    refine ⟨C ∪ vertices (f x), hc.union (by unfold vertices; simp), fun y hy ↦ ?_⟩
    by_cases he : y ∈ negligible f
    · exact (ht y he).imp Or.inl Or.inl
    obtain ⟨v, hv, hm⟩ := not_disjoint_iff.mp (hh y hy he)
    rcases hm with rfl | rfl
    · exact Or.inl (Or.inr hv)
    · exact Or.inr (Or.inr hv)
  exact mem_iUnion.mpr ⟨⟨U, ho, hU⟩, hx⟩

private theorem disjoint_open (f : Param) (hf : Continuous f) :
    IsOpen {p : B × B | Disjoint (vertices (f p.1)) (vertices (f p.2))} := by
  have h1 := hf.comp (continuous_fst (Y := B))
  have h2 := hf.comp (continuous_snd (X := B))
  have h := ((isOpen_ne_fun h1.fst h2.fst).inter (isOpen_ne_fun h1.fst h2.snd)).inter
    ((isOpen_ne_fun h1.snd h2.fst).inter (isOpen_ne_fun h1.snd h2.snd))
  convert h using 1
  ext p
  simp [vertices, not_or, eq_comm]
  tauto

private theorem exists_cylinder {x : B} {U : Set B} (hu : U ∈ 𝓝 x) :
    ∃ n : ℕ, cylinder x n ⊆ U := by
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨W, ⟨y, n, rfl⟩, hy, hw⟩ :=
    (isTopologicalBasis_cylinders (fun _ ↦ ℕ)).exists_subset_of_mem_open hx ho
  refine ⟨n, fun z hz ↦ hv (hw (mem_cylinder_iff.mpr fun i hi ↦ ?_))⟩
  exact (mem_cylinder_iff.mp hz i hi).trans (mem_cylinder_iff.mp hy i hi)

private structure Node (f : Param) where
  x : B
  h : x ∉ negligible f
  len : ℕ

private def cell {f : Param} (u : Node f) := cylinder u.x u.len

private theorem split {f : Param} (hf : Continuous f) (u : Node f) :
    ∃ v : Bool → Node f,
      (∀ b, u.len < (v b).len ∧ cell (v b) ⊆ cell u) ∧
      (∀ x ∈ cell (v false), ∀ y ∈ cell (v true), Disjoint (vertices (f x)) (vertices (f y))) := by
  obtain ⟨y, hy, hn, hd⟩ := split_points f (isOpen_cylinder _ u.x u.len)
    (self_mem_cylinder _ _) u.h
  have ho := (disjoint_open f hf).mem_nhds (x := (u.x, y)) hd
  obtain ⟨U, hu, V, hv, h⟩ := mem_nhds_prod_iff.mp ho
  obtain ⟨m, hm⟩ := exists_cylinder hu
  obtain ⟨n, hk⟩ := exists_cylinder hv
  let k := u.len + m + n + 1
  refine ⟨fun b ↦ if b then ⟨y, hn, k⟩ else ⟨u.x, u.h, k⟩, ?_, ?_⟩
  · have hlt : u.len < k := by unfold k; omega
    rintro (_ | _)
    · exact ⟨hlt, cylinder_anti _ hlt.le⟩
    · refine ⟨hlt, fun z hz ↦ mem_cylinder_iff.mpr fun i hi ↦ ?_⟩
      exact (mem_cylinder_iff.mp (show z ∈ cylinder y k from hz) i (hi.trans hlt)).trans
        (mem_cylinder_iff.mp hy i hi)
  · intro a ha b hb
    exact h (a := (a, b))
      ⟨hm (cylinder_anti u.x (show m ≤ k by unfold k; omega) ha),
        hk (cylinder_anti y (show n ≤ k by unfold k; omega) hb)⟩

private def path {f : Param} (s : Node f → Bool → Node f) (u : Node f) (b : ℕ → Bool) :
    ℕ → Node f
  | 0 => u
  | n + 1 => s (path s u b n) (b n)

private theorem exists_branch {f : Param} (s : Node f → Bool → Node f)
    (h : ∀ u b, u.len < (s u b).len ∧ cell (s u b) ⊆ cell u) (u : Node f) (b : ℕ → Bool) :
    ∃ x : B, ∀ n, x ∈ cell (path s u b n) := by
  let t := path s u b
  have hm : Antitone fun n ↦ cell (t n) :=
    antitone_nat_of_succ_le fun n ↦ (h (t n) (b n)).2
  have hl : StrictMono fun n ↦ (t n).len :=
    strictMono_nat_of_lt_succ fun n ↦ (h (t n) (b n)).1
  refine ⟨fun i ↦ (t (i + 1)).x i, fun n ↦ mem_cylinder_iff.mpr fun i hi ↦ ?_⟩
  let j := max n (i + 1)
  have hw : (t j).x ∈ cell (t j) := self_mem_cylinder _ _
  have he := mem_cylinder_iff.mp (hm (show i + 1 ≤ j from le_max_right _ _) hw) i
    (Nat.lt_succ_of_le le_rfl |>.trans_le (hl.id_le _))
  exact he.symm.trans (mem_cylinder_iff.mp (hm (le_max_left _ _) hw) i hi)

private theorem branch_separation {f : Param} (s : Node f → Bool → Node f)
    (h : ∀ u, ∀ x ∈ cell (s u false), ∀ y ∈ cell (s u true),
      Disjoint (vertices (f x)) (vertices (f y)))
    (u : Node f) (g : (ℕ → Bool) → B) (hg : ∀ b n, g b ∈ cell (path s u b n)) :
    Pairwise fun i j ↦ Disjoint (vertices (f (g i))) (vertices (f (g j))) := by
  intro i j hij
  let k := firstDiff i j
  have e : ∀ m ≤ k, path s u i m = path s u j m := by
    intro m
    induction m with
    | zero => exact fun _ ↦ rfl
    | succ m ih =>
      intro hm
      have hm' : i m = j m := mem_cylinder_iff.mp (mem_cylinder_firstDiff i j) m hm
      rw [path, path, ih (Nat.le_of_succ_le hm), hm']
  have hi := hg i (k + 1)
  have hj := hg j (k + 1)
  rw [path, e k le_rfl] at hi
  rw [path] at hj
  have hn : i k ≠ j k := apply_firstDiff_ne hij
  cases e₁ : i k <;> cases e₂ : j k <;> simp only [e₁, e₂] at hn hi hj
  · exact (hn rfl).elim
  · exact h _ _ hi _ hj
  · exact (h _ _ hj _ hi).symm
  · exact (hn rfl).elim

/-- Either countably many vertices cover a Borel relation on Baire space, or it contains a
matching indexed by Cantor space. The relation need not be symmetric or irreflexive. -/
theorem borel_matching (r : Set ((ℕ → ℕ) × (ℕ → ℕ))) (hr : MeasurableSet r) :
    (∃ s : Set (ℕ → ℕ), s.Countable ∧ ∀ p ∈ r, p.1 ∈ s ∨ p.2 ∈ s) ∨
    ∃ g : (ℕ → Bool) → (ℕ → ℕ) × (ℕ → ℕ), (∀ i, g i ∈ r) ∧
      Pairwise fun i j ↦ Disjoint (vertices (g i)) (vertices (g j)) := by
  obtain ⟨X, t, hP, q, hq, hqr⟩ := analyticSet_iff_exists_polishSpace_range.mp hr.analyticSet
  cases isEmpty_or_nonempty X
  · exact Or.inl ⟨∅, countable_empty, by simp [← hqr]⟩
  obtain ⟨e, he, hs⟩ := PolishSpace.exists_nat_nat_continuous_surjective X
  let f := q ∘ e
  have hf : Continuous f := hq.comp he
  have hfr : range f = r := (hs.range_comp q).trans hqr
  rw [← hfr]
  by_cases h : ∀ x, x ∈ negligible f
  · obtain ⟨s, hs, h'⟩ := negligible_small f
    refine Or.inl ⟨s, hs, ?_⟩
    rintro _ ⟨x, rfl⟩
    exact h' x (h x)
  push Not at h
  obtain ⟨x, hx⟩ := h
  let u : Node f := ⟨x, hx, 0⟩
  choose s hs ht using split hf
  choose g hg using exists_branch s hs u
  exact Or.inr ⟨fun i ↦ f (g i), fun i ↦ mem_range_self _, branch_separation s ht u g hg⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0752

end
end _Consolidated_001
