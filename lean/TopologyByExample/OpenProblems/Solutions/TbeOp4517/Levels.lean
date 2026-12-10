/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# Two metrics on discrete levels converging to a point

Points are a tip and, for each `n : ℕ` and each label `a` (a subset of `ℕ`, under a fixed
well-order), an isolated point `node n a` at height `2⁻ⁿ` above the tip. Between distinct points
the distance lies between the maximum and the sum of the heights. In the plain metric it is the
sum. In the ordered metric the distance from `node n c` to `node (n + 1) a` is shortened to `2⁻ⁿ`
when `c < a`, so that the points preferred to `node n a` form the closed ball of radius `2⁻ⁿ`
about `node (n + 1) a` (`earlier_eq_ball`). Both metrics give the same topology, which is
strongly zero-dimensional and not separable. This space is used for TBE-OP-4517 and TBE-OP-4513.

The construction and proof were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4517

/-- Labels for the points on a level, equipped with a fixed well-order. -/
def Label := Set ℕ

open scoped Classical in
noncomputable instance : LinearOrder Label := linearOrderOfSTO WellOrderingRel
instance : WellFoundedLT Label := WellOrderingRel.isWellOrder.wf

instance : Uncountable Label := by
  rw [← Cardinal.aleph0_lt_mk_iff]
  change Cardinal.aleph0 < Cardinal.mk (Set ℕ)
  simpa using Cardinal.cantor Cardinal.aleph0

/-- Countably many labelled levels and a tip. The parameter chooses the metric. -/
inductive Point (ordered : Bool) where
  /-- The common limit of the levels. -/
  | tip
  /-- An isolated point on level `n`. -/
  | node (n : ℕ) (a : Label)

open Point

/-- Distance from level `n` to the tip. -/
def weight (n : ℕ) : ℝ := (1 / 2 : ℝ) ^ n

/-- All levels have positive height. -/
theorem weight_pos (n : ℕ) : 0 < weight n := by unfold weight; positivity

/-- Higher numbered levels are strictly nearer the tip. -/
theorem weight_anti : StrictAnti weight :=
  pow_right_strictAnti₀ (by norm_num) (by norm_num)

/-- The height of a point above the tip. -/
def height {b : Bool} : Point b → ℝ
  | tip => 0
  | node n _ => weight n

private theorem height_nonneg {b : Bool} (x : Point b) : 0 ≤ height x := by
  cases x with
  | tip => exact le_rfl
  | node n => exact (weight_pos n).le

/-- A shortened edge in the direction of increasing level number. -/
def link {b : Bool} : Point b → Point b → Prop
  | node n a, node m c => b = true ∧ m = n + 1 ∧ a < c
  | _, _ => False

/-- The distance, with shortcuts in the ordered version. -/
noncomputable def distance {b : Bool} (x y : Point b) : ℝ := by
  classical
  exact if x = y then 0 else if link x y ∨ link y x then max (height x) (height y)
    else height x + height y

/-- The shortcut condition is symmetric in the distance formula. -/
theorem distance_comm {b : Bool} (x y : Point b) : distance x y = distance y x := by
  classical
  simp only [distance, eq_comm (a := x) (b := y), or_comm (a := link x y), max_comm (height x),
    add_comm (height x)]

/-- The distance to a different point dominates the height. -/
theorem height_le_distance {b : Bool} {x y : Point b} (hne : x ≠ y) :
    height x ≤ distance x y := by
  classical
  simp only [distance, hne, ↓reduceIte]
  split
  · exact le_max_left ..
  · exact le_add_of_nonneg_right (height_nonneg y)

/-- The route through the tip bounds the distance from above. -/
theorem distance_le_sum {b : Bool} (x y : Point b) :
    distance x y ≤ height x + height y := by
  classical
  unfold distance
  split
  · exact add_nonneg (height_nonneg x) (height_nonneg y)
  split
  · exact max_le (le_add_of_nonneg_right (height_nonneg y))
      (le_add_of_nonneg_left (height_nonneg x))
  · exact le_rfl

noncomputable instance (b : Bool) : MetricSpace (Point b) where
  dist := distance
  dist_self x := by simp [distance]
  dist_comm := distance_comm
  dist_triangle x z y := by
    by_cases hx : x = z
    · subst z; simp [distance]
    by_cases hy : y = z
    · subst z; simp [distance]
    exact (distance_le_sum x y).trans (add_le_add (height_le_distance hx)
      ((height_le_distance hy).trans_eq (distance_comm y z)))
  eq_of_dist_eq_zero {x y} h := by
    by_contra hne
    have hx := (height_le_distance hne).trans_eq h
    have hy := (height_le_distance (Ne.symm hne)).trans_eq ((distance_comm y x).trans h)
    cases x <;> cases y <;>
      first | exact hne rfl | exact (weight_pos _).not_ge hx | exact (weight_pos _).not_ge hy

/-- Distinct points are at least the height of either endpoint apart. -/
theorem height_le_dist {b : Bool} {x y : Point b} (h : x ≠ y) : height x ≤ dist x y :=
  height_le_distance h

/-- The height gives the exact distance to the tip. -/
@[simp] theorem dist_tip {b : Bool} (x : Point b) : dist x tip = height x := by
  change distance x tip = height x
  cases x <;> simp [distance, height, link]

/-- Every point on a numbered level is isolated. -/
theorem isOpen_node {b : Bool} (n : ℕ) (a : Label) : IsOpen ({node n a} : Set (Point b)) := by
  rw [Metric.isOpen_iff]
  rintro _ rfl
  refine ⟨weight n, weight_pos n, fun z hz ↦ ?_⟩
  by_contra h
  exact (not_lt_of_ge (height_le_dist (Ne.symm h))) (by
    simpa only [Metric.mem_ball, height, dist_comm z] using hz)

/-- Openness imposes only a neighborhood condition at the tip. -/
theorem open_iff_tip {b : Bool} {S : Set (Point b)} :
    IsOpen S ↔ (tip ∈ S → ∃ r > 0, ∀ x, height x < r → x ∈ S) := by
  constructor
  · intro h ht
    simpa only [Metric.ball, dist_tip, subset_def, mem_ofPred_eq] using
      Metric.isOpen_iff.mp h tip ht
  · intro h
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    cases x with
    | tip =>
      obtain ⟨r, hr, hs⟩ := h hx
      exact Filter.mem_of_superset (Metric.ball_mem_nhds _ hr) (fun y hy ↦ hs y (by simpa using hy))
    | node n a =>
      exact Filter.mem_of_superset ((isOpen_node n a).mem_nhds rfl) (singleton_subset_iff.mpr hx)

/-- The common topology admits a finite clopen refinement of each finite cozero cover. -/
theorem stronglyZeroDimensional (b : Bool) : StronglyZeroDimensional (Point b) := by
  intro k f hcov
  have hmem (x : Point b) : ∃ i, f i x ≠ 0 :=
    mem_iUnion.mp (hcov.symm ▸ mem_univ x)
  choose i hi using hmem
  let S := {x : Point b | f (i tip) x ≠ 0}
  have hopen : IsOpen S := isOpen_ne_fun (f (i tip)).continuous continuous_const
  classical
  let V (j : Fin k) := {x : Point b | (if x ∈ S then i tip else i x) = j}
  refine ⟨k, V, fun j ↦ ⟨?_, j, ?_⟩, ?_⟩
  · have htip : tip ∈ S := hi tip
    have ht : tip ∈ V j ↔ i tip = j := by simp [V, htip]
    obtain ⟨r, hr, hS⟩ := open_iff_tip.mp hopen htip
    constructor
    · apply isOpen_compl_iff.mp (open_iff_tip.mpr ?_)
      intro h
      exact ⟨r, hr, fun x hx ↦ by simpa [V, hS x hx] using mt ht.mpr h⟩
    · apply open_iff_tip.mpr
      intro h
      exact ⟨r, hr, fun x hx ↦ by simpa [V, hS x hx] using ht.mp h⟩
  · intro x hx
    change (if x ∈ S then i tip else i x) = j at hx
    split at hx
    · next h => exact hx ▸ h
    · exact hx ▸ hi x
  · exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨_, rfl⟩

/-- A countable dense set cannot contain the isolated points of even one level. -/
theorem not_separableSpace (b : Bool) : ¬ TopologicalSpace.SeparableSpace (Point b) := by
  intro hs
  obtain ⟨D, hc, hd⟩ := hs.exists_countable_dense
  have h (a : Label) : node 0 a ∈ D := by
    obtain ⟨x, rfl, hx⟩ := hd.inter_open_nonempty _ (isOpen_node 0 a) (singleton_nonempty _)
    exact hx
  have : Countable D := hc.to_subtype
  exact (not_countable (α := Label)) (Function.Injective.countable
    (f := fun a : Label ↦ (⟨node 0 a, h a⟩ : D)) (by
      intro a c e
      simpa using congrArg Subtype.val e))

/-- Points preferred over the specified node, including the tip and every deeper level. -/
def earlier {b : Bool} (n : ℕ) (a : Label) : Set (Point b) :=
  {x | match x with
    | tip => True
    | node m c => n < m ∨ m = n ∧ c < a}

/-- A single closed ball in the ordered metric tests all strictly preferred points. -/
theorem earlier_eq_ball (n : ℕ) (a : Label) :
    earlier (b := true) n a = Metric.closedBall (node (n + 1) a) (weight n) := by
  ext x
  rw [Metric.mem_closedBall]
  have hw : weight (n + 1) + weight (n + 1) = weight n := by
    simp only [weight, pow_succ]
    ring
  have hlt := weight_anti (Nat.lt_succ_self n)
  cases x with
  | tip =>
    rw [dist_comm, dist_tip]
    exact iff_of_true trivial hlt.le
  | node m c =>
    change (n < m ∨ m = n ∧ c < a) ↔ _
    rcases lt_trichotomy m n with hm | rfl | hm
    · have hne : (node m c : Point true) ≠ node (n + 1) a := by
        intro e
        have := (Point.node.inj e).1
        omega
      have h := (weight_anti hm).trans_le (height_le_dist hne)
      exact iff_of_false (by omega) h.not_ge
    · have hne : (node m c : Point true) ≠ node (m + 1) a := by simp
      change _ ↔ distance _ _ ≤ _
      by_cases hca : c < a
      · simp [distance, hne, link, hca, height, max_eq_left hlt.le]
      · have hback : m ≠ m + 1 + 1 := by omega
        simp [distance, hne, link, hca, height, hback, weight_pos]
    · refine iff_of_true (Or.inl hm) ?_
      exact (distance_le_sum _ _).trans ((add_le_add
        (weight_anti.antitone (Nat.succ_le_of_lt hm)) (le_refl (weight (n + 1)))).trans_eq hw)

/-- With shortcuts disabled, distances between distinct points are sums of heights. -/
theorem dist_plain {x y : Point false} (hne : x ≠ y) :
    dist x y = height x + height y := by
  change distance x y = _
  have h (p q : Point false) : ¬ link p q := by cases p <;> cases q <;> simp [link]
  simp [distance, hne, h]

end TopologyByExample.OpenProblems.Solutions.TbeOp4517
