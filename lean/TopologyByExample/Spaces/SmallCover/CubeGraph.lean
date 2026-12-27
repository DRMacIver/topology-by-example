/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SmallCover.CubeCharts
public import TopologyByExample.Spaces.SmallCover.CubeHomology

/-!
# A flag triangulation of the three-sphere and four characters

Take the join of two pentagons and subdivide one edge joining them. The vertices `0, …, 4`
and `5, …, 9` form the pentagons, and `10` subdivides the edge between `0` and `5`. We record
the graph, a colouring of its vertices by nonzero vectors with four binary coordinates which
are independent on every clique, and the fact that for each linear functional the vertices
at which it is nonzero can be dismantled to at most one vertex. Dismantling means removing
dominated vertices one at a time. The fan of the graph is Euclidean space of dimension four:
starting from four pairs of opposite rays, subdivide three edges.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
The finite sign test was refactored by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.CubeManifold

/-- The eleven vertices. -/
abbrev Vert : Type := Fin 11

/-- Adjacency given by a list of pairs which are not adjacent. -/
def rel (L : List (Vert × Vert)) (u v : Vert) : Prop := u ≠ v ∧ (u, v) ∉ L ∧ (v, u) ∉ L

instance (L : List (Vert × Vert)) : DecidableRel (rel L) := fun u v ↦
  inferInstanceAs (Decidable (u ≠ v ∧ (u, v) ∉ L ∧ (v, u) ∉ L))

theorem rel_symm {L : List (Vert × Vert)} {u v : Vert} (h : rel L u v) : rel L v u :=
  ⟨h.1.symm, h.2.2, h.2.1⟩

/-- Opposite vertices in two squares. -/
abbrev list₀ : List (Vert × Vert) := [(0, 2), (1, 3), (5, 7), (6, 8)]

/-- Pairs which are not adjacent in the first pentagon and the second square. -/
abbrev list₁ : List (Vert × Vert) :=
  [(0, 2), (0, 3), (1, 3), (1, 4), (2, 4), (5, 7), (6, 8)]

/-- Pairs which are not adjacent in the two pentagons. -/
abbrev list₂ : List (Vert × Vert) :=
  [(0, 2), (0, 3), (1, 3), (1, 4), (2, 4), (5, 7), (5, 8), (6, 8), (6, 9), (7, 9)]

/-- Pairs which are not adjacent after the last subdivision. -/
abbrev list₃ : List (Vert × Vert) :=
  [(0, 2), (0, 3), (1, 3), (1, 4), (2, 4), (5, 7), (5, 8), (6, 8), (6, 9), (7, 9),
    (0, 5), (10, 2), (10, 3), (10, 7), (10, 8)]

/-- The graph. -/
abbrev graph : Vert → Vert → Prop := rel list₃

section Fan

/-- The vertices of the two squares. -/
abbrev base : Finset Vert := {0, 1, 2, 3, 5, 6, 7, 8}

theorem step₁ : Subdivides (rel list₀) (rel list₁) (↑base : Set Vert) 3 0 4 := by
  constructor <;> decide +kernel

theorem step₂ : Subdivides (rel list₁) (rel list₂) (insert 4 (↑base : Set Vert)) 8 5 9 := by
  constructor <;> decide +kernel

theorem step₃ : Subdivides (rel list₂) (rel list₃)
    (insert 9 (insert 4 (↑base : Set Vert))) 0 5 10 := by
  constructor <;> decide +kernel

/-- The first ray of each of the four opposite pairs. -/
def pos : Fin 4 → Vert := ![0, 1, 5, 6]

/-- The second ray of each of the four opposite pairs. -/
def neg : Fin 4 → Vert := ![2, 3, 7, 8]

/-- The point of the fan with given differences of opposite coordinates. -/
def spread (z : Fin 4 → ℝ) : Vert → ℝ :=
  ![max (z 0) 0, max (z 1) 0, max (-z 0) 0, max (-z 1) 0, 0,
    max (z 2) 0, max (z 3) 0, max (-z 2) 0, max (-z 3) 0, 0, 0]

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
    have h4 : y.val 4 = 0 := y.property.2.1 4 (by decide)
    have h9 : y.val 9 = 0 := y.property.2.1 9 (by decide)
    have h10 : y.val 10 = 0 := y.property.2.1 10 (by decide)
    fin_cases v
    · exact (hp 0).1
    · exact (hp 1).1
    · exact (hp 0).2
    · exact (hp 1).2
    · exact h4.symm
    · exact (hp 2).1
    · exact (hp 3).1
    · exact (hp 2).2
    · exact (hp 3).2
    · exact h9.symm
    · exact h10.symm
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
    · exact h1 1
    · exact h2 0
    · exact h2 1
    · exact continuous_const
    · exact h1 2
    · exact h1 3
    · exact h2 2
    · exact h2 3
    · exact continuous_const
    · exact continuous_const

/-- The fan of the graph is Euclidean space of dimension four. -/
def fanHomeo : Fan graph univ ≃ₜ (Fin 4 → ℝ) :=
  (Homeomorph.setCongr (by
    congr 1
    ext v
    fin_cases v <;> simp)).trans
    ((subdivide step₃).trans ((subdivide step₂).trans ((subdivide step₁).trans crossHomeo)))

end Fan

section Group

/-- The colouring of the vertices by binary vectors. -/
def colour : Vert → Fin 4 → Bool :=
  ![![false, true, true, true], ![true, false, false, false],
    ![true, false, false, true], ![false, true, false, true],
    ![true, true, false, false], ![false, true, false, false],
    ![false, false, true, false], ![false, true, false, false],
    ![true, true, true, false], ![false, false, true, true],
    ![false, false, false, true]]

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
  [{0, 5, 6, 10}, {2, 1, 10}, {3, 5, 10}, {4, 1, 5}, {7, 5}, {8, 1, 5, 6}, {9, 6, 10}]

/-- The sign change with a given support. -/
def word (W : Finset Vert) (v : Vert) : ℤˣ := if v ∈ W then -1 else 1

theorem word_mem : ∀ W ∈ words, word W ∈ group := by
  change ∀ W ∈ words, ∀ i, ∏ v, (if colour v i then word W v else 1) = 1
  have h : words.all (fun W ↦
      decide (∀ i, ∏ v, (if colour v i then word W v else 1) = 1)) = true := by
    decide +kernel
  simpa only [List.all_eq_true, decide_eq_true_eq] using h

/-- The supports of the linear functionals, with an order of removal for the vertices. A
vertex outside the support is removed without a reason, any other one is dominated by the
given vertex. -/
def table : List (Finset Vert × List (Vert × Option Vert)) :=
  [
   (∅, [(0, none), (1, none), (2, none), (3, none), (4, none), (5, none), (6, none), (7, none),
     (8, none), (9, none), (10, none)]),
   ({0, 2, 3, 9, 10}, [(1, none), (4, none), (5, none), (6, none), (7, none), (8, none),
     (0, some 9), (2, some 3), (3, some 9), (9, some 10)]),
   ({0, 6, 8, 9}, [(1, none), (2, none), (3, none), (4, none), (5, none), (7, none), (10, none),
     (6, some 0), (0, some 8), (8, some 9)]),
   ({2, 3, 6, 8, 10}, [(0, none), (1, none), (4, none), (5, none), (7, none), (9, none),
     (2, some 3), (8, some 3), (3, some 6), (6, some 10)]),
   ({0, 3, 4, 5, 7, 8}, [(1, none), (2, none), (6, none), (9, none), (10, none), (0, some 4),
     (3, some 4), (5, some 4), (4, some 7), (7, some 8)]),
   ({2, 4, 5, 7, 8, 9, 10}, [(0, none), (1, none), (3, none), (6, none), (5, some 9),
     (2, some 8), (7, some 4), (4, some 9), (8, some 9), (9, some 10)]),
   ({3, 4, 5, 6, 7, 9}, [(0, none), (1, none), (2, none), (8, none), (10, none), (3, some 4),
     (5, some 4), (6, some 4), (7, some 4), (4, some 9)]),
   ({0, 2, 4, 5, 6, 7, 10}, [(1, none), (3, none), (8, none), (9, none), (0, some 4),
     (2, some 6), (4, some 6), (5, some 6), (7, some 6), (6, some 10)]),
   ({1, 2, 4, 8}, [(0, none), (3, none), (5, none), (6, none), (7, none), (9, none), (10, none),
     (1, some 2), (2, some 8), (4, some 8)]),
   ({0, 1, 3, 4, 8, 9, 10}, [(2, none), (5, none), (6, none), (7, none), (0, some 9),
     (1, some 9), (3, some 4), (4, some 9), (8, some 9), (9, some 10)]),
   ({0, 1, 2, 4, 6, 9}, [(3, none), (5, none), (7, none), (8, none), (10, none), (2, some 1),
     (1, some 0), (0, some 4), (6, some 4), (4, some 9)]),
   ({1, 3, 4, 6, 10}, [(0, none), (2, none), (5, none), (7, none), (8, none), (9, none),
     (1, some 6), (3, some 4), (4, some 6), (6, some 10)]),
   ({0, 1, 2, 3, 5, 7}, [(4, none), (6, none), (8, none), (9, none), (10, none), (0, some 1),
     (1, some 2), (2, some 3), (5, some 3), (3, some 7)]),
   ({1, 5, 7, 9, 10}, [(0, none), (2, none), (3, none), (4, none), (6, none), (8, none),
     (5, some 1), (7, some 1), (1, some 9), (9, some 10)]),
   ({1, 2, 3, 5, 6, 7, 8, 9}, [(0, none), (4, none), (10, none), (1, some 2), (2, some 3),
     (5, some 3), (6, some 3), (3, some 8), (7, some 8), (8, some 9)]),
   ({0, 1, 5, 6, 7, 8, 10}, [(2, none), (3, none), (4, none), (9, none), (0, some 1),
     (5, some 1), (6, some 1), (7, some 1), (8, some 1), (1, some 10)])]

/-- Check an order of removal. -/
def check (S : Finset Vert) : List (Vert × Option Vert) → Finset Vert → Bool
  | [], T => decide (T.card ≤ 1)
  | (v, none) :: l, T => decide (v ∈ T ∧ v ∉ S) && check S l (T.erase v)
  | (v, some w) :: l, T => decide (v ∈ T ∧ w ∈ S ∧ w ≠ v ∧ w ∈ T ∧
      ∀ u ∈ T, u ≠ w → (u = v ∨ graph v u) → graph u w ∧ graph w u) && check S l (T.erase v)

theorem vanish_of_check (S : Finset Vert) (l : List (Vert × Option Vert)) :
    ∀ T : Finset Vert, check S l T = true → ∀ n, 1 ≤ n →
      Vanish graph (↑T : Set Vert) (↑S : Set Vert) n := by
  induction l with
  | nil =>
    intro T h n hn
    have h1 : T.card ≤ 1 := by simpa [check] using h
    exact vanish_of_subsingleton (fun a ha b hb ↦ Finset.card_le_one.mp h1 a ha b hb) hn
  | cons p l ih =>
    obtain ⟨v, w⟩ := p
    intro T h n hn
    cases w with
    | none =>
      simp only [check, Bool.and_eq_true, decide_eq_true_eq] at h
      have := ih _ h.2 n hn
      rw [Finset.coe_erase] at this
      exact vanish_of_notMem (by simpa using h.1.1) (by simpa using h.1.2) this
    | some w =>
      simp only [check, Bool.and_eq_true, decide_eq_true_eq] at h
      obtain ⟨⟨h1, h2, h3, h4, h5⟩, h6⟩ := h
      have := ih _ h6 n hn
      rw [Finset.coe_erase] at this
      refine vanish_of_dominated (w := w) (by simpa using h1) (by simpa using h2) h3 ?_ this
      intro w' hw'
      obtain rfl := Option.some_injective _ hw'
      exact ⟨by simpa using h4, fun u hu ↦ h5 u (by simpa using hu)⟩

theorem table_check : ∀ p ∈ table, check p.1 p.2 Finset.univ = true := by
  decide +kernel

end Group

end TopologyByExample.CubeManifold
