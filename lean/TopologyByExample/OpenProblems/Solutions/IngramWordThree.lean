/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Basic.Real.Basic
public import TopologyByExample.OpenProblems.Solutions.IngramStar
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Ingram's four-leg graph-word has no combinatorial triod cover

We prove the case n = 3 of Lemma 7.4 in Hoehn and Maldonado-Garcia,
*Combinatorial n-od covers of graphs* (arXiv:2506.11979). Each source leg is an
eight-edge walk from their common branch vertex. Its placement marks restrict which positions
can collide, and the four legs have distinct radial marks at the three internal even positions.

The distance to the target hub changes by one along an edge. When the image of the common source
vertex is farther than nine edges from the hub, shifting all four walks inward preserves
adjacency and collisions. It therefore suffices to enumerate a finite collection of walks.
The enumeration discards walks as soon as they identify differently colored positions.
Lean's kernel checks that none of the remaining quadruples meets the radial inequality.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section
open Function

namespace TopologyByExample.OpenProblems.Solutions.IngramStar.WordThree
/-- Vertices of the subdivided target triod. -/
abbrev V := Vertex 3

/-- The four numbered branch markings, with 4 representing the intermediate origin mark. -/
def color (p : ℕ) := if p % 2 = 1 then 4 else p / 2 % 4

private def neighbors : V → List V
  | none => [some (0, 0), some (1, 0), some (2, 0)]
  | some (i, 0) => [none, some (i, 1)]
  | some (i, j + 1) => [some (i, j), some (i, j + 2)]

private lemma mem_neighbors {v w : V} (h : Adj v w) : w ∈ neighbors v := by
  cases v with
  | none =>
    obtain _ | ⟨i, j⟩ := w
    · exact False.elim h
    change j = 0 at h
    subst j
    fin_cases i <;> decide
  | some v =>
    obtain ⟨i, k⟩ := v
    cases w with
    | none =>
      change k = 0 at h
      subst k
      simp [neighbors]
    | some w =>
      obtain ⟨j, l⟩ := w
      obtain ⟨rfl, hh⟩ := h
      cases k <;> simp [neighbors] <;> omega

private def extend (p : List V) : List (List V) :=
  ((neighbors (p.getLastD none)).filter fun w ↦
    (List.range p.length).all fun j ↦ decide (p[j]! ≠ w ∨ color j = color p.length)).map
    fun w ↦ p ++ [w]

private def walks (r : V) : ℕ → List (List V)
  | 0 => [[r]]
  | k + 1 => (walks r k).flatMap extend

private def word (f : ℕ → V) (k : ℕ) := (List.range (k + 1)).map f

private theorem word_mem (f : ℕ → V) {k : ℕ} (hk : k ≤ 8)
    (hadj : ∀ k < 8, Adj (f k) (f (k + 1)))
    (hci : ∀ i ≤ 8, ∀ j ≤ 8, f i = f j → color i = color j) :
    word f k ∈ walks (f 0) k := by
  induction k with
  | zero => simp [word, walks]
  | succ k ih =>
    have hk' : k < 8 := by omega
    apply List.mem_flatMap.2 ⟨_, ih (by omega), ?_⟩
    apply List.mem_map.2 ⟨f (k + 1), ?_, ?_⟩
    · apply List.mem_filter.2
      constructor
      · have hlast : (word f k).getLastD none = f k := by
          simp [word, List.range_succ]
        rw [hlast]
        exact mem_neighbors (hadj _ hk')
      · simp only [List.all_eq_true, List.mem_range, decide_eq_true_eq]
        intro i hi
        have hplen : (word f k).length = k + 1 := by simp [word]
        rw [hplen] at hi ⊢
        have hh : (word f k)[i]! = f i := by simp [word, hi]
        exact or_iff_not_imp_left.2 fun h ↦ hci i (by omega) _ (by omega) (by simpa [hh] using h)
    · simp [word, List.range_succ]

/-- The color collision and radial ordering implications restricted to two legs, with the
first leg carrying the greater radial marks. -/
private def compatible (a b : List V) : Bool :=
  ((List.range 9).all fun i ↦ (List.range 9).all fun j ↦
    decide (a[i]! ≠ b[j]! ∨ color i = color j)) &&
  ([2, 4, 6].all fun p ↦ decide
    (a[p]! ≠ b[p]! ∨ b[p]! = none ∨ b[p - 1]! = b[p + 1]!))

private def obstructed (r : V) : Bool :=
  let ws := walks r 8
  ws.all fun a ↦ ws.all fun b ↦ !compatible a b ||
    ws.all fun c ↦ !(compatible a c && compatible b c) ||
    ws.all fun d ↦ !(compatible a d && compatible b d && compatible c d)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 2000000 in
-- The kernel checks all walks of length eight starting at the finitely many normalized roots.
private theorem computed :
    (obstructed none = true) ∧ ∀ (i : Fin 3) (k : Fin 9), obstructed (some (i, k.val)) = true := by
  decide +kernel


private def depth : V → ℕ
  | none => 0
  | some (_, k) => k + 1

private def shift (t : ℕ) : V → V
  | none => none
  | some (i, k) => some (i, k - t)

private def safe (t : ℕ) (v : V) := t = 0 ∨ t < depth v

private lemma depth_step {v w : V} (h : Adj v w) : depth v ≤ depth w + 1 := by
  cases v with
  | none => simp [depth]
  | some v =>
    obtain ⟨i, k⟩ := v
    cases w with
    | none => simpa [Adj, depth] using h
    | some w =>
      obtain ⟨j, l⟩ := w
      obtain ⟨_, hh⟩ := h
      simp only [depth]
      omega

private theorem shift_adj {t : ℕ} {v w : V} (h : Adj v w) (hv : safe t v) (hw : safe t w) :
    Adj (shift t v) (shift t w) := by
  cases v with
  | none =>
    obtain _ | ⟨i, k⟩ := w
    · exact h
    · change k = 0 at h
      simp [shift, h, Adj]
  | some v =>
    obtain ⟨i, k⟩ := v
    cases w with
    | none =>
      change k = 0 at h
      simp [shift, h, Adj]
    | some w =>
      obtain ⟨j, l⟩ := w
      obtain ⟨rfl, hh⟩ := h
      simp only [safe, depth] at hv hw
      change i = i ∧ (_ = _ ∨ _ = _)
      exact ⟨rfl, by omega⟩

private theorem shift_inj {t : ℕ} {v w : V} (hv : safe t v) (hw : safe t w) :
    shift t v = shift t w → v = w := by
  cases v with
  | none => cases w <;> simp [shift]
  | some v =>
    obtain ⟨i, k⟩ := v
    cases w with
    | none => simp [shift]
    | some w =>
      obtain ⟨j, l⟩ := w
      simp only [shift, Option.some.injEq, Prod.mk.injEq, and_imp]
      simp only [safe, depth] at hv hw
      exact fun h₁ h₂ ↦ ⟨h₁, by omega⟩

private theorem computed_shift (v : V) : obstructed (shift (depth v - 9) v) = true := by
  obtain _ | ⟨i, k⟩ := v
  · exact computed.1
  · exact computed.2 i ⟨k - (k + 1 - 9), by omega⟩

/-- At an internal even vertex the radial marks decrease as the leg index increases. If
the higher and lower marks collide away from the hub, the walk of the lower mark must turn. -/
def TurnsAtCollisions (f : Fin 4 → ℕ → V) : Prop :=
  ∀ i j, i < j → ∀ p ∈ [2, 4, 6], f i p ≠ f j p ∨ f j p = none ∨ f j (p - 1) = f j (p + 1)

/-- A common starting vertex and four walks cannot realize Ingram's eight - edge word in a
triod while preserving the colors of marked vertices and turning at lower radial collisions. -/
theorem no_four_walks (r : V) (f : Fin 4 → ℕ → V) (hr : ∀ i, f i 0 = r)
    (he : ∀ i k, k < 8 → Adj (f i k) (f i (k + 1)))
    (hc : ∀ i j p q, p ≤ 8 → q ≤ 8 → f i p = f j q → color p = color q)
    (ht : TurnsAtCollisions f) : False := by
  let t := depth r - 9
  let g (i : Fin 4) (k : ℕ) := shift t (f i k)
  have hbound (i : Fin 4) {k : ℕ} (hk : k ≤ 8) : depth r ≤ depth (f i k) + k := by
    induction k with
    | zero => simp [hr]
    | succ k ih =>
      have := ih (by omega)
      have := depth_step (he i k (by omega))
      omega
  have hs (i : Fin 4) {k : ℕ} (hk : k ≤ 8) : safe t (f i k) := by
    have := hbound i hk
    dsimp [safe, t]
    omega
  have hgmem (i : Fin 4) : word (g i) 8 ∈ walks (shift t r) 8 := by
    have := word_mem (g i) (k := 8) le_rfl
      (fun k hk ↦ shift_adj (he i k hk) (hs i (by omega)) (hs i (by omega)))
      (fun p hp q hq heq ↦ hc i i p q hp hq (shift_inj (hs i hp) (hs i hq) heq))
    simpa [g, hr] using this
  have compat {i j : Fin 4} (hij : i < j) : compatible (word (g i) 8) (word (g j) 8) = true := by
    simp only [compatible, Bool.and_eq_true, List.all_eq_true, List.mem_range, decide_eq_true_eq]
    constructor
    · intro p hp q hq
      simpa [word, hp, hq] using (or_iff_not_imp_left.2 fun heq ↦
        hc i j p q (by omega) (by omega)
          (shift_inj (hs i (by omega)) (hs j (by omega)) (not_not.mp heq)) :
          g i p ≠ g j q ∨ color p = color q)
    · intro p hp
      have hp' : p = 2 ∨ p = 4 ∨ p = 6 := by simpa using hp
      have hp₁ : p < 9 := by omega
      have hp₂ : p - 1 < 9 := by omega
      have hp₃ : p + 1 < 9 := by omega
      have ev (F : ℕ → V) {k : ℕ} (hk : k < 9) : (word F 8)[k]! = F k := by
        simp [word, hk]
      rw [ev _ hp₁, ev _ hp₁, ev _ hp₂, ev _ hp₃]
      rcases ht i j hij p hp with h | h | h
      · exact Or.inl (fun heq ↦ h (shift_inj (hs i (by omega)) (hs j (by omega)) heq))
      · exact Or.inr (Or.inl (by simp [g, h, shift]))
      · exact Or.inr (Or.inr (congrArg (shift t) h))
  have hcheck := computed_shift r
  change obstructed (shift t r) = true at hcheck
  simp only [obstructed, List.all_eq_true, Bool.or_eq_true, Bool.not_eq_true']
    at hcheck
  specialize hcheck _ (hgmem 0) _ (hgmem 1)
  rcases hcheck with hh | hh
  · simp [compat (i := 0) (j := 1) (by decide)] at hh
  specialize hh _ (hgmem 2)
  rcases hh with hh | hh
  · simp [compat (i := 0) (j := 2) (by decide), compat (i := 1) (j := 2) (by decide)] at hh
  specialize hh _ (hgmem 3)
  simp [compat (i := 0) (j := 3) (by decide), compat (i := 1) (j := 3) (by decide),
    compat (i := 2) (j := 3) (by decide)] at hh

/-- Marks are the origin or a branch number together with a radial coordinate. -/
abbrev Mark := Option (ℕ × ℝ)

/-- The three conditions on marked graphs of Definition 4.1 of Hoehn and Maldonado-Garcia,
*Combinatorial n - od covers of graphs*. -/
structure CombinatorialCover {α : Type*} (n : ℕ) (edge : α → α → Prop)
    (mark : α → Mark) (δ : ℝ) where
  /-- Assignment of marked vertices to the subdivided target star. -/
  vertex : α → Vertex n
  /-- Each collision preserves the origin or the branch number. -/
  color_eq : ∀ u v, vertex u = vertex v → (mark u).map Prod.fst = (mark v).map Prod.fst
  /-- The assignment respects edges. -/
  adjacent : ∀ u v, edge u v → Adj (vertex u) (vertex v)
  /-- Two different radial marks at a noncentral straight passage differ by less than δ
  when the lower mark lies on the passage. -/
  radial : ∀ x y z v, edge x y → edge y z → x ≠ z →
    v ≠ x → v ≠ y → v ≠ z → vertex x ≠ vertex z → vertex v = vertex y → vertex y ≠ none →
    ∀ b s t, 0 ≤ s → s < t → t ≤ 1 →
      mark y = some (b, s) → mark v = some (b, t) → t - s < δ

/-- The branch vertex and the eight further vertices of each of four source legs. -/
abbrev WordVertex := Option (Fin 4 × Fin 8)

/-- The point at index p of a leg, used at indices 0 through 8. -/
def atLeg (i : Fin 4) (p : ℕ) : WordVertex :=
  if p = 0 then none else some (i, ⟨(p - 1) % 8, by omega⟩)

/-- Positions of vertices in the subdivided source four - od. -/
def sourcePosition : WordVertex → Vertex 4
  | none => none
  | some (i, k) => some (i, k.val)

/-- The edges of the eight-times subdivided four - od. -/
def sourceAdj (u v : WordVertex) : Prop := Adj (sourcePosition u) (sourcePosition v)

/-- The placement from Definition 7.2 for n=3. -/
noncomputable def ingramMark : WordVertex → Mark
  | none => some (0, 1)
  | some (i, k) => if color (k.val + 1) = 4 then none else
      some (color (k.val + 1), if k.val = 7 then 1 else 1 - (i.val : ℝ) / 3)

private theorem edges (i : Fin 4) {p : ℕ} (hp : p < 8) :
    sourceAdj (atLeg i p) (atLeg i (p + 1)) := by
  interval_cases p <;> norm_num [sourceAdj, sourcePosition, atLeg, Adj]

private theorem mark_color (i : Fin 4) {p : ℕ} (hp : p ≤ 8) :
    ((ingramMark (atLeg i p)).map Prod.fst).getD 4 = color p := by
  interval_cases p <;> rfl

private theorem marked_even (i : Fin 4) {p : ℕ} (hp : p ∈ [2, 4, 6]) :
    ingramMark (atLeg i p) = some (color p, 1 - (i.val : ℝ) / 3) := by
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl <;> rfl

/-- Ingram's four-leg graph-word has no δ-combinatorial triod cover for δ ≤ 1 / 3
(Hoehn and Maldonado-Garcia, Lemma 7.4 at n = 3). -/
theorem no_triod_cover {δ : ℝ} (hδ : δ ≤ 1 / 3) :
    ¬ Nonempty (CombinatorialCover 3 sourceAdj ingramMark δ) := by
  rintro ⟨F⟩
  let f (i : Fin 4) (p : ℕ) := F.vertex (atLeg i p)
  apply no_four_walks (F.vertex none) f (fun _ ↦ rfl)
    (fun i k hk ↦ F.adjacent _ _ (edges i hk))
  · intro i j p q hp hq heq
    exact (mark_color i hp).symm.trans <|
      (congrArg (fun a : Option ℕ ↦ a.getD 4) (F.color_eq _ _ heq)).trans (mark_color j hq)
  · intro i j hij p hp
    by_contra! hn
    obtain ⟨heq, hhub, hstraight⟩ := hn
    have hp' : p = 2 ∨ p = 4 ∨ p = 6 := by simpa using hp
    have hlt : (i.val : ℝ) + 1 ≤ j.val := by exact_mod_cast (show i.val + 1 ≤ j.val from hij)
    have hle : (j.val : ℝ) ≤ 3 := by exact_mod_cast (show j.val ≤ 3 by omega)
    have h₁ : sourceAdj (atLeg j (p - 1)) (atLeg j p) := by
      have := edges j (p := p - 1) (by omega)
      rwa [show p - 1 + 1 = p by omega] at this
    have h₂ := edges j (p := p) (by omega)
    have hj : (p - 1) ≠ 0 ∧ p ≠ 0 ∧ p + 1 ≠ 0 := by omega
    have hxz : atLeg j (p - 1) ≠ atLeg j (p + 1) := by
      rcases hp' with rfl | rfl | rfl <;> norm_num [atLeg]
    have hdiff {k : ℕ} (hk : k ≠ 0) : atLeg i p ≠ atLeg j k := by
      simp [atLeg, hj.2.1, hk, ne_of_lt hij]
    have hd := F.radial _ _ _ _ h₁ h₂ hxz (hdiff hj.1) (hdiff hj.2.1) (hdiff hj.2.2)
      hstraight heq hhub _ _ _ (by linarith : 0 ≤ 1 - (j.val : ℝ) / 3)
      (by linarith : 1 - (j.val : ℝ) / 3 < 1 - i.val / 3)
      (by linarith [Nat.cast_nonneg (α := ℝ) i.val] : 1 - (i.val : ℝ) / 3 ≤ 1)
      (marked_even j hp) (marked_even i hp)
    linarith
assert_standard_axioms no_triod_cover

end TopologyByExample.OpenProblems.Solutions.IngramStar.WordThree
