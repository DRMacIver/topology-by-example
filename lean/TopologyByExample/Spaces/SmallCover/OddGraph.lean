/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SmallCover.CubeCharts
public import TopologyByExample.Spaces.SmallCover.CubeCore
import TopologyByExample.Spaces.SmallCover.CharacterSupports
import TopologyByExample.Spaces.SmallCover.CliqueTest

/-!
# The join of two pentagons with four characters

The join of two pentagons is a flag triangulation of the three-sphere with ten vertices. The
vertices `0, 1, 2, 3, 9` and `4, 5, 7, 6, 8` form the pentagons; the pairs listed below are
the pairs which are not adjacent, and they form two complementary pentagons. We record the
graph, a colouring of its vertices by nonzero vectors with four binary coordinates which are
independent on every clique, and orders of removal of dominated vertices from the supports of
the linear functionals. For fourteen of the sixteen functionals one vertex remains; for one of
the other two a pair of vertices which are not adjacent remains, and for the last one a cycle
of length four.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
The finite character check was refactored by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OddCube

open CubeManifold

/-- The ten vertices. -/
abbrev Vert : Type := Fin 10

/-- Adjacency given by a list of pairs which are not adjacent. -/
def rel (L : List (Vert × Vert)) (u v : Vert) : Prop := u ≠ v ∧ (u, v) ∉ L ∧ (v, u) ∉ L

instance (L : List (Vert × Vert)) : DecidableRel (rel L) := fun u v ↦
  inferInstanceAs (Decidable (u ≠ v ∧ (u, v) ∉ L ∧ (v, u) ∉ L))

theorem rel_symm {L : List (Vert × Vert)} {u v : Vert} (h : rel L u v) : rel L v u :=
  ⟨h.1.symm, h.2.2, h.2.1⟩

/-- Four opposite pairs. -/
abbrev list₀ : List (Vert × Vert) := [(0, 1), (2, 3), (4, 5), (6, 7)]

/-- Pairs which are not adjacent after the first subdivision. -/
abbrev list₁ : List (Vert × Vert) :=
  [(0, 1), (2, 3), (4, 5), (6, 7), (5, 7), (4, 8), (6, 8)]

/-- Pairs which are not adjacent after the second subdivision. -/
abbrev list₂ : List (Vert × Vert) :=
  [(0, 1), (2, 3), (4, 5), (6, 7), (5, 7), (4, 8), (6, 8), (1, 2), (0, 9), (3, 9)]

/-- The graph. -/
abbrev graph : Vert → Vert → Prop := rel list₂

section Fan

/-- The vertices of the four opposite pairs. -/
abbrev base : Finset Vert := {0, 1, 2, 3, 4, 5, 6, 7}

theorem step₁ : Subdivides (rel list₀) (rel list₁) (↑base : Set Vert) 5 7 8 := by
  constructor <;> decide +kernel

theorem step₂ : Subdivides (rel list₁) (rel list₂) (insert 8 (↑base : Set Vert)) 1 2 9 := by
  constructor <;> decide +kernel

/-- The first ray of each of the four opposite pairs. -/
def pos : Fin 4 → Vert := ![0, 2, 4, 6]

/-- The second ray of each of the four opposite pairs. -/
def neg : Fin 4 → Vert := ![1, 3, 5, 7]

/-- The point of the fan with given differences of opposite coordinates. -/
def spread (z : Fin 4 → ℝ) : Vert → ℝ :=
  ![max (z 0) 0, max (-z 0) 0, max (z 1) 0, max (-z 1) 0,
    max (z 2) 0, max (-z 2) 0, max (z 3) 0, max (-z 3) 0, 0, 0]

theorem spread_mem (z : Fin 4 → ℝ) : spread z ∈ Fan (rel list₀) (↑base : Set Vert) := by
  have hz (t : ℝ) : max t 0 ≠ 0 → max (-t) 0 ≠ 0 → False := by
    intro h1 h2
    rcases le_total t 0 with h | h
    · exact h1 (max_eq_right h)
    · exact h2 (max_eq_right (neg_nonpos.mpr h))
  refine ⟨fun v ↦ ?_, fun v hv ↦ ?_, fun u v huv hu hv ↦ ?_⟩
  · fin_cases v <;> simp [spread]
  · fin_cases v <;> first | rfl | exact absurd (by decide) hv
  · by_contra hn
    have key : ∀ u v : Vert, u ≠ v → ¬rel list₀ u v →
        ∃ i, (u = pos i ∧ v = neg i) ∨ (u = neg i ∧ v = pos i) := by decide +kernel
    obtain ⟨i, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ := key u v huv hn
    · fin_cases i <;> exact hz _ hu hv
    · fin_cases i <;> exact hz _ hv hu

/-- The fan of four opposite pairs is Euclidean space. -/
def crossHomeo : Fan (rel list₀) (↑base : Set Vert) ≃ₜ (Fin 4 → ℝ) where
  toFun y i := y.val (pos i) - y.val (neg i)
  invFun z := ⟨spread z, spread_mem z⟩
  left_inv y := by
    have hp (i : Fin 4) : max (y.val (pos i) - y.val (neg i)) 0 = y.val (pos i) ∧
        max (-(y.val (pos i) - y.val (neg i))) 0 = y.val (neg i) := by
      have h1 := y.property.1 (pos i)
      have h2 := y.property.1 (neg i)
      have h0 : y.val (pos i) = 0 ∨ y.val (neg i) = 0 := by
        by_contra! hne
        have key : ∀ i, pos i ≠ neg i ∧ ¬rel list₀ (pos i) (neg i) := by decide +kernel
        exact (key i).2 (y.property.2.2 _ _ (key i).1 hne.1 hne.2)
      rcases h0 with e | e <;> rw [e] <;> constructor <;> simp [h1, h2]
    apply Subtype.ext
    funext v
    have h8 : y.val 8 = 0 := y.property.2.1 8 (by decide)
    have h9 : y.val 9 = 0 := y.property.2.1 9 (by decide)
    fin_cases v
    · exact (hp 0).1
    · exact (hp 0).2
    · exact (hp 1).1
    · exact (hp 1).2
    · exact (hp 2).1
    · exact (hp 2).2
    · exact (hp 3).1
    · exact (hp 3).2
    · exact h8.symm
    · exact h9.symm
  right_inv z := by
    have h (t : ℝ) : max t 0 - max (-t) 0 = t := by
      rcases le_total t 0 with h | h
      · rw [max_eq_right h, max_eq_left (neg_nonneg.mpr h)]; ring
      · rw [max_eq_left h, max_eq_right (neg_nonpos.mpr h)]; ring
    funext i
    fin_cases i <;> exact h _
  continuous_toFun := continuous_pi fun i ↦
    ((continuous_apply _).comp continuous_subtypeVal).sub
      ((continuous_apply _).comp continuous_subtypeVal)
  continuous_invFun := by
    refine Continuous.subtype_mk (continuous_pi fun v ↦ ?_) _
    have h1 (i : Fin 4) : Continuous fun z : Fin 4 → ℝ ↦ max (z i) 0 :=
      (continuous_apply i).max continuous_const
    have h2 (i : Fin 4) : Continuous fun z : Fin 4 → ℝ ↦ max (-z i) 0 :=
      (continuous_apply i).neg.max continuous_const
    fin_cases v
    · exact h1 0
    · exact h2 0
    · exact h1 1
    · exact h2 1
    · exact h1 2
    · exact h2 2
    · exact h1 3
    · exact h2 3
    · exact continuous_const
    · exact continuous_const

/-- The fan of the graph is Euclidean space of dimension four. -/
def fanHomeo : Fan graph univ ≃ₜ (Fin 4 → ℝ) :=
  (Homeomorph.setCongr (by
    congr 1
    ext v
    fin_cases v <;> simp)).trans
    ((subdivide step₂).trans ((subdivide step₁).trans crossHomeo))

end Fan

section Group

/-- The colouring of the vertices by binary vectors. -/
def colour : Vert → Fin 4 → Bool :=
  ![![true, false, false, false], ![false, true, false, false],
    ![false, true, false, false], ![true, true, false, false],
    ![false, false, true, false], ![false, true, true, true],
    ![false, false, false, true], ![false, false, true, true],
    ![true, false, false, true], ![true, false, true, true]]

/-- Sign changes whose signs multiply to one along each coordinate of the colouring. -/
def group : Subgroup (Vert → ℤˣ) where
  carrier := {g | ∀ i, ∏ v, (if colour v i then g v else 1) = 1}
  one_mem' := fun i ↦ by simp
  mul_mem' := fun {g h} hg hh i ↦ by
    have : ∀ v, (if colour v i then (g * h) v else 1) =
        (if colour v i then g v else 1) * (if colour v i then h v else 1) := fun v ↦ by
      split_ifs <;> simp
    rw [Finset.prod_congr rfl fun v _ ↦ this v, Finset.prod_mul_distrib, hg i, hh i, one_mul]
  inv_mem' := fun {g} hg i ↦ by
    have : ∀ v, (if colour v i then g⁻¹ v else 1) = (if colour v i then g v else 1) := fun v ↦ by
      split_ifs <;> simp
    rw [Finset.prod_congr rfl fun v _ ↦ this v, hg i]

/-- Supports of sign changes generating the group. -/
def words : List (Finset Vert) :=
  [{1, 2}, {0, 1, 3}, {1, 4, 5, 6}, {4, 6, 7}, {0, 6, 8}, {0, 4, 6, 9}]

/-- The sign change with a given support. -/
def word (W : Finset Vert) (v : Vert) : ℤˣ := if v ∈ W then -1 else 1

theorem word_mem : ∀ W ∈ {4, 8, 9} :: words, word W ∈ group := by
  change ∀ W ∈ {4, 8, 9} :: words, ∀ i, ∏ v, (if colour v i then word W v else 1) = 1
  have h : ({4, 8, 9} :: words).all (fun W ↦
      decide (∀ i, ∏ v, (if colour v i then word W v else 1) = 1)) = true := by
    decide +kernel
  simpa only [List.all_eq_true, decide_eq_true_eq] using h

/-- The supports of fourteen linear functionals, with a vertex which remains and an order of
removal of the other ones. -/
def table : List (Finset Vert × Finset Vert × List (Vert × Option Vert)) :=
  [(∅, {9}, [(0, none), (1, none), (2, none), (3, none), (4, none), (5, none), (6, none), (7,
     none), (8, none)]),
   ({0, 3, 8, 9}, {9}, [(1, none), (2, none), (4, none), (5, none), (6, none), (7, none), (0,
     some 3), (3, some 8), (8, some 9)]),
   ({1, 2, 3, 5}, {5}, [(0, none), (4, none), (6, none), (7, none), (8, none), (9, none), (1,
     some 3), (2, some 5), (3, some 5)]),
   ({0, 1, 2, 5, 8, 9}, {9}, [(3, none), (4, none), (6, none), (7, none), (0, some 2), (1,
     some 5), (2, some 5), (5, some 8), (8, some 9)]),
   ({4, 5, 7, 9}, {9}, [(0, none), (1, none), (2, none), (3, none), (6, none), (8, none), (4,
     some 7), (5, some 9), (7, some 9)]),
   ({0, 3, 4, 5, 7, 8}, {8}, [(1, none), (2, none), (6, none), (9, none), (0, some 3), (4,
     some 3), (3, some 8), (5, some 8), (7, some 8)]),
   ({1, 2, 3, 4, 7, 9}, {9}, [(0, none), (5, none), (6, none), (8, none), (1, some 4), (2,
     some 4), (3, some 4), (4, some 7), (7, some 9)]),
   ({0, 1, 2, 4, 7, 8}, {8}, [(3, none), (5, none), (6, none), (9, none), (0, some 2), (1,
     some 7), (2, some 7), (4, some 7), (7, some 8)]),
   ({5, 6, 7, 8, 9}, {9}, [(0, none), (1, none), (2, none), (3, none), (4, none), (5, some 9),
     (6, some 9), (7, some 8), (8, some 9)]),
   ({0, 3, 5, 6, 7}, {7}, [(1, none), (2, none), (4, none), (8, none), (9, none), (0, some 3),
     (5, some 3), (6, some 3), (3, some 7)]),
   ({1, 2, 3, 6, 7, 8, 9}, {9}, [(0, none), (4, none), (5, none), (2, some 9), (3, some 1), (1,
     some 9), (6, some 9), (7, some 8), (8, some 9)]),
   ({0, 3, 4, 6, 9}, {9}, [(1, none), (2, none), (5, none), (7, none), (8, none), (0, some 3),
     (3, some 4), (4, some 6), (6, some 9)]),
   ({1, 2, 3, 4, 5, 6, 8}, {8}, [(0, none), (7, none), (9, none), (1, some 3), (4, some 6), (2,
     some 5), (3, some 5), (6, some 5), (5, some 8)]),
   ({0, 1, 2, 4, 5, 6, 9}, {9}, [(3, none), (7, none), (8, none), (0, some 2), (1, some 6), (2,
     some 6), (4, some 6), (5, some 6), (6, some 9)])]

/-- The support leading to a circle. -/
abbrev ring : Finset Vert := {4, 6, 8}

/-- The support leading to a torus. -/
abbrev torus : Finset Vert := {0, 1, 2, 6, 7}

theorem table_check : ∀ p ∈ table, p.2.1.card ≤ 1 ∧
    reduce graph p.1 p.2.1 p.2.2 Finset.univ = true := by
  decide +kernel

theorem ring_check : reduce graph ring {4, 8}
    [(0, none), (1, none), (2, none), (3, none), (5, none), (7, none), (9, none),
      (6, some 4)] Finset.univ = true := by
  decide +kernel

theorem torus_check : reduce graph torus {0, 1, 6, 7}
    [(3, none), (4, none), (5, none), (8, none), (9, none), (2, some 0)] Finset.univ = true := by
  decide +kernel

/-- Smaller sets inside the cycle of length four, with orders of removal. -/
def parts : List (Finset Vert × List (Vert × Option Vert)) :=
  [({7}, [(0, none), (1, none), (6, none)]),
   ({0}, [(1, none), (6, none), (7, none)]),
   ({1}, [(0, none), (6, none), (7, none)]),
   ({6}, [(0, none), (1, none), (7, none)]),
   ({0, 1}, [(6, none), (7, none)]),
   ({0}, [(1, none), (7, none), (6, some 0)]),
   ({0}, [(1, none), (6, none), (7, some 0)]),
   ({1}, [(0, none), (7, none), (6, some 1)]),
   ({1}, [(0, none), (6, none), (7, some 1)]),
   ({6, 7}, [(0, none), (1, none)]),
   ({0}, [(7, none), (1, some 6), (6, some 0)]),
   ({0}, [(6, none), (1, some 7), (7, some 0)]),
   ({0}, [(1, none), (6, some 0), (7, some 0)]),
   ({1}, [(0, none), (6, some 1), (7, some 1)])]

private theorem of_empty_filter (B : Finset Vert) (P : Finset Vert → Prop) [DecidablePred P]
    (h : B.powerset.filter (fun S ↦ ¬P S) = ∅) : ∀ S ∈ B.powerset, P S := by
  intro S hs
  by_contra hn
  have hh : S ∈ B.powerset.filter (fun T ↦ ¬P T) := Finset.mem_filter.mpr ⟨hs, hn⟩
  rw [h] at hh
  exact Finset.notMem_empty _ hh

theorem parts_check : ∀ S ∈ Finset.powerset {0, 1, 6, 7}, S ≠ {0, 1, 6, 7} →
    ∃ p ∈ parts, (p.1.card ≤ 1 ∨ p.1 = {0, 1} ∨ p.1 = {6, 7}) ∧
      reduce graph S p.1 p.2 {0, 1, 6, 7} = true := by
  apply of_empty_filter
  decide +kernel

theorem ring_parts_check : ∀ S ∈ Finset.powerset {4, 8}, S ≠ {4, 8} →
    ∃ p ∈ [({4}, [(8, none)]), ({8}, [(4, none)])],
      p.1.card ≤ 1 ∧ reduce graph S p.1 p.2 {4, 8} = true := by
  apply of_empty_filter
  decide +kernel

/-- Every other set of vertices is detected by the group or occurs in the table. -/
theorem characters (s : Finset Vert) (h : s ≠ ring) (h' : s ≠ torus) :
    (∃ g ∈ group, ∏ v ∈ s, g v = -1) ∨ ∃ p ∈ table, p.1 = s := by
  rcases detect_or_mem ({0, 1, 4, 6} : Finset Vert) words
      (ring :: torus :: table.map Prod.fst) (by decide +kernel)
      (by decide +kernel) (by decide +kernel) s with
    ⟨W, hW, hp⟩ | hs
  · exact Or.inl ⟨word W, word_mem W (List.mem_cons_of_mem _ hW), hp⟩
  · simp only [List.mem_cons, h, h', false_or, List.mem_map] at hs
    exact Or.inr hs

theorem square : Square graph 0 1 6 7 := by
  refine ⟨by decide, by decide, by decide, ?_⟩
  rintro u (rfl | rfl) v (rfl | rfl) <;> decide

/-- The colours of the vertices of a clique are independent. -/
theorem group_free : Free graph group := by
  have key : ∀ s : Finset Vert, (∀ u ∈ s, ∀ v ∈ s, u ≠ v → graph u v) →
      (∀ i, Even {v ∈ s | colour v i = true}.card) → s = ∅ :=
    of_checkCliques graph (fun s ↦ (∀ i, Even {v ∈ s | colour v i = true}.card) → s = ∅)
      (List.finRange 10) (by decide) (by decide +kernel)
  intro g hg hc
  have hs := key {v | g v ≠ 1} (fun u hu v hv huv ↦ hc u v huv (by simpa using hu)
    (by simpa using hv)) fun i ↦ ?_
  · funext v
    by_contra hv
    have : v ∈ ({v | g v ≠ 1} : Finset Vert) := by simpa using hv
    rw [hs] at this
    simp at this
  · have h := hg i
    have hp : ∏ v, (if colour v i then g v else 1) =
        ∏ v, if (g v ≠ 1 ∧ colour v i = true) then (-1 : ℤˣ) else 1 := by
      refine Finset.prod_congr rfl fun v _ ↦ ?_
      rcases Int.units_eq_one_or (g v) with e | e <;> simp [e]
    rw [hp, ← Finset.prod_filter, Finset.prod_const] at h
    rw [Finset.filter_filter]
    by_contra ho
    rw [Nat.not_even_iff_odd] at ho
    rw [ho.neg_one_pow] at h
    exact absurd h (by decide)

theorem ring_trivial : ∀ g ∈ group, ∏ v ∈ ring, g v = 1 := by
  intro g hg
  have h := congrArg₂ (· * ·) (hg 2) (hg 3)
  simp only [← Finset.prod_mul_distrib, mul_one] at h
  rw [← h, ← Finset.prod_subset (Finset.subset_univ ring) fun v _ hv ↦ ?_]
  · refine Finset.prod_congr rfl fun v hv ↦ ?_
    fin_cases v <;> first | exact absurd hv (by decide) | simp [colour]
  · fin_cases v <;> first | exact absurd (by decide) hv | simp [colour, Int.units_mul_self]

theorem torus_trivial : ∀ g ∈ group, ∏ v ∈ torus, g v = 1 := by
  intro g hg
  have h := congrArg₂ (· * ·) (congrArg₂ (· * ·) (hg 0) (hg 1)) (hg 3)
  simp only [← Finset.prod_mul_distrib, mul_one] at h
  rw [← h, ← Finset.prod_subset (Finset.subset_univ torus) fun v _ hv ↦ ?_]
  · refine Finset.prod_congr rfl fun v hv ↦ ?_
    fin_cases v <;> first | exact absurd hv (by decide) | simp [colour]
  · fin_cases v <;> first | exact absurd (by decide) hv | simp [colour, Int.units_mul_self]

end Group

end TopologyByExample.OddCube
