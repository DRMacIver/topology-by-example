/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Combinatorics.SimpleGraph.Girth
public import Mathlib.Combinatorics.SimpleGraph.Metric
public import TopologyByExample.Slices.FiniteT0.FiniteT0FullFixedPointCrown

/-!
# Shortest cycles of the minimal-point graph and the fixed-point property

For a partial order `P`, the *minimal-point graph* joins two distinct minimal points when some
point lies above both. In a finite partial order in which every point lies above at most two
minimal points, a cycle in this graph rules out the fixed-point property: a shortest cycle is
isometric, and the distances to two adjacent points of it satisfy the hypotheses of
`CrownRetraction.not_orderFixedPointProperty_of_crown`.

Together with `not_orderFixedPointProperty_of_split_overlap`, this shows that a finite partial
order of covering dimension at most one with the fixed-point property has an acyclic
minimal-point graph, and that the points above two adjacent minimal points form a set with no
separation into two nonempty pieces without comparisons between them.

## Main results

* `TopologyByExample.FinitePoset.girth_le_of_isPath`: two paths of different lengths between the
  same vertices give a cycle of at most their total length.
* `TopologyByExample.FinitePoset.dist_getVert_of_girth`: a shortest cycle is isometric.
* `TopologyByExample.FinitePoset.minGraph_isAcyclic_of_orderFixedPointProperty`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open SimpleGraph

section Graph

variable {V : Type*} {G : SimpleGraph V}

/-- Two paths of different lengths between the same vertices give a cycle no longer than their
total length. -/
theorem girth_le_of_isPath {u v : V} {p q : G.Walk u v} (hp : p.IsPath) (hq : q.IsPath)
    (hne : p.length ≠ q.length) : G.girth ≤ p.length + q.length := by
  obtain ⟨_, -, -, c, hc, hlen⟩ := hp.exists_isCycle_length_le_add_of_ne hq fun h ↦ hne (h ▸ rfl)
  exact hc.girth_le_length.trans hlen

/-- If a walk from `v` with `u` on it is a shortest walk to its end, then the distance from `u`
to the end is shorter unless `u = v`. -/
theorem dist_lt_of_mem_support {u v w : V} {p : G.Walk v w}
    (hp : p.length = G.dist v w) (hu : u ∈ p.support) (huv : u ≠ v) :
    G.dist u w < G.dist v w := by
  classical
  exact hp ▸ (dist_le _).trans_lt (Walk.length_dropUntil_lt_length hu huv)

/-- A shortest cycle is isometric: the distance between its vertices is their distance along the
cycle. -/
theorem dist_getVert_of_girth {a : V} {w : G.Walk a a} (hw : w.IsCycle)
    (hg : G.girth = w.length) {i j : ℕ} (hij : i ≤ j) (hj : j ≤ w.length) :
    G.dist (w.getVert i) (w.getVert j) = min (j - i) (w.length - (j - i)) := by
  -- The arc of the cycle from `i` to `j`.
  obtain ⟨arc, harc, harcl⟩ : ∃ arc : G.Walk (w.getVert i) (w.getVert j),
      (j < w.length ∨ 0 < i → arc.IsPath) ∧ arc.length = j - i := by
    rcases Nat.eq_zero_or_pos i with rfl | hi
    · refine ⟨(w.take j).copy (by simp) rfl, fun h ↦ ?_, by simp [Walk.take_length, hj]⟩
      rw [Walk.isPath_copy]
      exact hw.isPath_take (h.resolve_right (lt_irrefl 0))
    · refine ⟨((w.drop i).take (j - i)).copy rfl (by rw [Walk.drop_getVert]; congr 1; omega),
        fun _ ↦ ?_, ?_⟩
      · rw [Walk.isPath_copy]
        exact (hw.isPath_drop hi).take _
      · simp only [Walk.length_copy, Walk.take_length, Walk.drop_length]
        omega
  have hup₁ : G.dist (w.getVert i) (w.getVert j) ≤ j - i := harcl ▸ dist_le arc
  have hup₂ : G.dist (w.getVert i) (w.getVert j) ≤ w.length - (j - i) := by
    rw [dist_comm]
    have := dist_le ((w.drop j).append (w.take i))
    simp only [Walk.length_append, Walk.drop_length, Walk.take_length] at this
    omega
  refine le_antisymm (le_min hup₁ hup₂) ?_
  by_contra hlt
  push Not at hlt
  have hdl : G.dist (w.getVert i) (w.getVert j) < j - i := by omega
  have hpath : arc.IsPath := harc (by
    by_contra h
    push Not at h
    omega)
  obtain ⟨p, hp, hpl⟩ := arc.reachable.exists_path_of_dist
  have := girth_le_of_isPath hp hpath (by omega)
  omega

end Graph

section MinGraph

variable (P : Type*) [PartialOrder P]

/-- The minimal-point graph: distinct minimal points are adjacent when some point lies above
both. -/
def minGraph : SimpleGraph P where
  Adj u w := u ≠ w ∧ IsMin u ∧ IsMin w ∧ ∃ x, u ≤ x ∧ w ≤ x
  symm := ⟨fun _ _ h ↦ ⟨h.1.symm, h.2.2.1, h.2.1, h.2.2.2.imp fun _ hx ↦ ⟨hx.2, hx.1⟩⟩⟩
  loopless := ⟨fun _ h ↦ h.1 rfl⟩

variable {P}

/-- The distance in the minimal-point graph, with value `k` at unreachable points. -/
noncomputable def cappedDist (k : ℕ) (a v : P) : ℕ := by
  classical
  exact if (minGraph P).Reachable a v then (minGraph P).dist a v else k

theorem cappedDist_of_reachable {k : ℕ} {a v : P} (h : (minGraph P).Reachable a v) :
    cappedDist k a v = (minGraph P).dist a v := by
  simp [cappedDist, h]

theorem cappedDist_of_not_reachable {k : ℕ} {a v : P} (h : ¬ (minGraph P).Reachable a v) :
    cappedDist k a v = k := by
  simp [cappedDist, h]

/-- Distances in the minimal-point graph change by at most one along an adjacency. -/
theorem cappedDist_adj {k : ℕ} {a u w : P} (h : (minGraph P).Adj u w) :
    cappedDist k a w ≤ cappedDist k a u + 1 := by
  by_cases hu : (minGraph P).Reachable a u
  · have hw : (minGraph P).Reachable a w := hu.trans h.reachable
    rw [cappedDist_of_reachable hu, cappedDist_of_reachable hw]
    have := hu.dist_triangle_left w
    rw [dist_eq_one_iff_adj.mpr h] at this
    exact this
  · have hw : ¬ (minGraph P).Reachable a w := fun hw ↦ hu (hw.trans h.symm.reachable)
    rw [cappedDist_of_not_reachable hu, cappedDist_of_not_reachable hw]
    omega

/-- **The cycle case of conjecture C1.** In a finite partial order in which every point lies
above at most two minimal points, a cycle in the minimal-point graph gives a monotone self-map
without fixed points. -/
theorem not_orderFixedPointProperty_of_not_isAcyclic
    (hdim : ∀ x : P, ∃ u w, IsMin u ∧ IsMin w ∧ u ≤ x ∧ w ≤ x ∧
      ∀ m, IsMin m → m ≤ x → m = u ∨ m = w)
    (hcyc : ¬ (minGraph P).IsAcyclic) : ¬ OrderFixedPointProperty P := by
  classical
  choose lo hi hlo hhi hlox hhix hS using hdim
  obtain ⟨a, w, hw, hgirth⟩ := exists_girth_eq_length.mpr hcyc
  set k := w.length with hk
  have hk3 : 3 ≤ k := hw.three_le_length
  let c : ℕ → P := w.getVert
  have hcadj {j : ℕ} (hj : j < k) : (minGraph P).Adj (c j) (c (j + 1)) := w.adj_getVert_succ hj
  have hck : c k = c 0 := by simp [c, hk, Walk.getVert_length]
  have hcmin (j : ℕ) : IsMin (c j) := by
    rcases lt_or_ge j k with hj | hj
    · exact (hcadj hj).2.1
    · have : c j = c 0 := by simp [c, Walk.getVert_of_length_le w hj]
      rw [this]
      exact (hcadj (by omega : 0 < k)).2.1
  -- A point above `c j` and `c (j + 1)`.
  let e (j : ℕ) : P := if h : (minGraph P).Adj (c j) (c (j + 1)) then h.2.2.2.choose else c j
  have hce (j : ℕ) : c j ≤ e j ∧ c (j + 1) ≤ e j := by
    by_cases h : (minGraph P).Adj (c j) (c (j + 1))
    · simp only [e, h, dite_true]
      exact h.2.2.2.choose_spec
    · simp only [e, h, dite_false]
      have hj : k ≤ j := by
        by_contra hj
        exact h (hcadj (by omega))
      have h1 : c j = a := Walk.getVert_of_length_le w hj
      have h2 : c (j + 1) = a := Walk.getVert_of_length_le w (by omega)
      rw [h1, h2]
      exact ⟨le_rfl, le_rfl⟩
  have hcne (j : ℕ) (hj : j < k) : c j ≠ c (j + 1) := (hcadj hj).ne
  let c₁ := c 1
  have hadj01 : (minGraph P).Adj (c 0) c₁ := hcadj (by omega)
  have hc0 : c 0 = a := Walk.getVert_zero w
  -- The distances to `c 0` and `c 1`.
  let d₀ : P → ℕ := cappedDist k (c 0)
  let d₁ : P → ℕ := cappedDist k c₁
  have hreach {v : P} : (minGraph P).Reachable (c 0) v ↔ (minGraph P).Reachable c₁ v :=
    ⟨fun h ↦ hadj01.symm.reachable.trans h, fun h ↦ hadj01.reachable.trans h⟩
  have hadj_of {u v x : P} (hu : IsMin u) (hv : IsMin v) (hux : u ≤ x) (hvx : v ≤ x)
      (huv : u ≠ v) : (minGraph P).Adj u v := ⟨huv, hu, hv, x, hux, hvx⟩
  -- The values on the cycle.
  have hcdist {i j : ℕ} (hij : i ≤ j) (hj : j ≤ k) :
      (minGraph P).dist (c i) (c j) = min (j - i) (k - (j - i)) :=
    dist_getVert_of_girth hw hgirth hij hj
  have hcreach (i j : ℕ) : (minGraph P).Reachable (c i) (c j) :=
    (w.takeUntil _ (w.getVert_mem_support i)).reverse.reachable.trans
      (w.takeUntil _ (w.getVert_mem_support j)).reachable
  -- Geodesic paths.
  have hgeo {u v : P} (h : (minGraph P).Reachable u v) :
      ∃ p : (minGraph P).Walk u v, p.IsPath ∧ p.length = (minGraph P).dist u v :=
    h.exists_path_of_dist
  refine CrownRetraction.not_orderFixedPointProperty_of_crown lo hi
    (fun x ↦ ⟨hlo x, hlox x⟩) (fun x ↦ ⟨hhi x, hhix x⟩) hS k hk3 c e hcmin hce hck hcne d₀ d₁
    ?hL₀ ?hL₁ ?hA ?hG₁ ?hG₂ ?hC₀ ?hC₁
  case hL₀ | hL₁ =>
    intro u v x hu hv hux hvx
    by_cases huv : u = v
    · rw [huv]
      omega
    · exact cappedDist_adj (hadj_of hu hv hux hvx huv)
  case hA =>
    intro u _
    by_cases h : (minGraph P).Reachable (c 0) u
    · have h' := hreach.mp h
      simp only [d₀, d₁, cappedDist_of_reachable h, cappedDist_of_reachable h']
      have t₁ := hadj01.reachable.dist_triangle_left u
      have t₂ := hadj01.symm.reachable.dist_triangle_left u
      rw [dist_eq_one_iff_adj.mpr hadj01] at t₁
      rw [dist_eq_one_iff_adj.mpr hadj01.symm] at t₂
      omega
    · have h' : ¬ (minGraph P).Reachable c₁ u := fun h' ↦ h (hreach.mpr h')
      simp only [d₀, d₁, cappedDist_of_not_reachable h, cappedDist_of_not_reachable h']
      omega
  case hG₁ =>
    intro u _ hdu
    by_cases h : (minGraph P).Reachable (c 0) u
    · have h' := hreach.mp h
      simp only [d₀, d₁, cappedDist_of_reachable h, cappedDist_of_reachable h'] at hdu ⊢
      obtain ⟨p₀, hp₀, hp₀l⟩ := hgeo h
      obtain ⟨p₁, hp₁, hp₁l⟩ := hgeo h'
      -- `c 0` is not on the geodesic from `c 1`.
      have hnot : c 0 ∉ p₁.support := fun hm ↦ by
        have := dist_lt_of_mem_support hp₁l hm hadj01.ne
        omega
      have hpath : (Walk.cons hadj01 p₁).IsPath := (Walk.cons_isPath_iff _ _).mpr ⟨hp₁, hnot⟩
      have := girth_le_of_isPath hp₀ hpath (by simp only [Walk.length_cons]; omega)
      simp only [Walk.length_cons] at this
      omega
    · simp only [d₀, cappedDist_of_not_reachable h]
      omega
  case hG₂ =>
    intro u v x hu hv hux hvx hd hdv hdu ht
    have huv : u ≠ v := fun h ↦ by rw [h] at hdv; omega
    have hadj := hadj_of hu hv hux hvx huv
    by_cases h : (minGraph P).Reachable (c 0) u
    · have hv0 : (minGraph P).Reachable (c 0) v := h.trans hadj.reachable
      have hu1 := hreach.mp h
      have hv1 := hreach.mp hv0
      simp only [d₀, d₁, cappedDist_of_reachable h, cappedDist_of_reachable hv0,
        cappedDist_of_reachable hu1, cappedDist_of_reachable hv1] at hd hdv hdu ht ⊢
      obtain ⟨p₀, hp₀, hp₀l⟩ := hgeo h
      obtain ⟨p₁, hp₁, hp₁l⟩ := hgeo hv1
      -- The walk `c 0, c 1, …, v, u` is a path of length `t + 2`.
      have hu_not : u ∉ p₁.support := fun hm ↦ by
        have := (dist_le (p₁.takeUntil u hm)).trans (p₁.length_takeUntil_le_length hm)
        omega
      have hconc : (p₁.concat hadj.symm).IsPath := hp₁.concat hu_not _
      have h0_not : c 0 ∉ (p₁.concat hadj.symm).support := by
        simp only [Walk.support_concat, List.mem_append, List.mem_singleton]
        rintro (hm | hm)
        · have := dist_lt_of_mem_support hp₁l hm hadj01.ne
          omega
        · have : (minGraph P).dist (c 0) u = 0 := by rw [hm, dist_self]
          omega
      have hpath : (Walk.cons hadj01 (p₁.concat hadj.symm)).IsPath :=
        (Walk.cons_isPath_iff _ _).mpr ⟨hconc, h0_not⟩
      have := girth_le_of_isPath hp₀ hpath
        (by simp only [Walk.length_cons, Walk.length_concat]; omega)
      simp only [Walk.length_cons, Walk.length_concat] at this
      omega
    · have hv0 : ¬ (minGraph P).Reachable (c 0) v := fun hv0 ↦ h (hv0.trans hadj.symm.reachable)
      simp only [d₀, cappedDist_of_not_reachable h, cappedDist_of_not_reachable hv0] at hdv
      omega
  case hC₀ =>
    intro j hj
    simp only [d₀, cappedDist_of_reachable (hcreach 0 j)]
    rw [hcdist (Nat.zero_le j) hj.le]
    omega
  case hC₁ =>
    intro j hj
    simp only [d₁, c₁, cappedDist_of_reachable (hcreach 1 j)]
    split_ifs with h0
    · subst h0
      rw [SimpleGraph.dist_comm, hcdist (by omega) (by omega)]
      omega
    · rw [hcdist (by omega) hj.le]
      omega

end MinGraph

end TopologyByExample.FinitePoset
