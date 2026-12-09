/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.ThmOne.Scheme

/-!
# Building the tree of discs

The recursive choice of the points `d t` and discs in the proof of Theorem 1 of
M. G. Charalambous, *Resolving a question of Arkhangel'skiĭ's*, Fund. Math. 192 (2006) 67–76
(p. 72, "Remark 2 supplies for each tuple `t` a point `d_t` and an open disc `D_t`"). The input
is a `GoodSystem`: a class of admissible points (in the application, those produced by
Remarks 1–2 in `ThmOne/Remarks.lean`) with a root and a child step, an enumeration `e` covering
the countable set `C`, and the annulus system `a`. The output is a `DiscTree`
(`GoodSystem.toDiscTree`): each child's closed disc is chosen inside the annulus, off the
rational circle through the parent when the parent is not in `Q`, of radius at most
`2 ^ (-(level))`, and avoiding the points `e 0, …, e (level - 1)` of `C` (the paper's "the first
`|t|` points of `ℝ² ∖ A` do not lie in `D̄_t`").

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

/-- The input of the recursive construction of the tree of discs. -/
structure GoodSystem (K C : Set ℂ) (a : ℕ → ℕ) where
  /-- The admissible points. -/
  Good : ℂ → Prop
  /-- The root of the tree. -/
  root : ℂ
  root_good : Good root
  good_mem : ∀ x, Good x → x ∈ K ∩ P
  step : ∀ x, Good x → ∀ ε > 0, ∃ m : ℕ, 1 / (a m : ℝ) < ε ∧ ∀ n : ℕ, ∃ y, Good y ∧
    y ∈ ann a x (m + n) ∧ (x ∉ Q → ∀ c, x ∈ ratCircle c → y ∉ ratCircle c)
  /-- An enumeration covering `C`. -/
  e : ℕ → ℂ
  C_subset : C ⊆ range e
  C_disjoint : Disjoint C P
  a_mono : StrictMono a
  a_pos : 1 ≤ a 0

namespace GoodSystem

variable {K C : Set ℂ} {a : ℕ → ℕ} (G : GoodSystem K C a)

/-- The rational circle through `x` when `x ∉ Q` (and the empty set otherwise). -/
def circleThrough (x : ℂ) : Set ℂ := {z | x ∉ Q ∧ ∃ c, x ∈ ratCircle c ∧ z ∈ ratCircle c}

/-- The rational circle through a point (empty for points of `Q`) is closed. -/
theorem isClosed_circleThrough (x : ℂ) : IsClosed (circleThrough x) := by
  by_cases hx : x ∈ Q
  · have : circleThrough x = ∅ := eq_empty_of_forall_notMem fun z hz => hz.1 hx
    rw [this]; exact isClosed_empty
  · by_cases hc : ∃ c, x ∈ ratCircle c
    · obtain ⟨c₀, hc₀⟩ := hc
      have : circleThrough x = ratCircle c₀ := by
        ext z
        constructor
        · rintro ⟨-, c, hxc, hzc⟩
          by_cases hcc : c = c₀
          · exact hcc ▸ hzc
          · exact absurd ⟨c, c₀, hcc, hxc, hc₀⟩ hx
        · exact fun hz => ⟨hx, c₀, hc₀, hz⟩
      rw [this]; exact isClosed_sphere
    · have : circleThrough x = ∅ :=
        eq_empty_of_forall_notMem fun z hz => hc (let ⟨_, c, hxc, _⟩ := hz; ⟨c, hxc⟩)
      rw [this]; exact isClosed_empty

/-- Annuli are open. -/
theorem isOpen_ann (x : ℂ) (k : ℕ) : IsOpen (ann a x k) :=
  (isOpen_lt continuous_const (continuous_id.dist continuous_const)).inter
    (isOpen_lt (continuous_id.dist continuous_const) continuous_const)

/-- One step of the construction: an offset `m` and, for each level `k` and index `n`, a child
point with a closed disc having all the required properties. -/
theorem child_exists {x : ℂ} (hx : G.Good x) {ρ : ℝ} (hρ : 0 < ρ) :
    ∃ m : ℕ, 1 / (a m : ℝ) < ρ / 2 ∧ ∀ k n : ℕ, ∃ y : ℂ, ∃ r : ℝ, G.Good y ∧ 0 < r ∧
      r ≤ (1 / 2 : ℝ) ^ (k + 1) ∧ closedBall y r ⊆ ann a x (m + n) ∧
      (x ∉ Q → ∀ c, x ∈ ratCircle c → Disjoint (closedBall y r) (ratCircle c)) ∧
      (∀ i ≤ k, G.e i ∈ C → G.e i ∉ closedBall y r) := by
  obtain ⟨m, hm, hy⟩ := G.step x hx (ρ / 2) (half_pos hρ)
  refine ⟨m, hm, fun k n => ?_⟩
  obtain ⟨y, hyG, hyA, hyc⟩ := hy n
  set Fk : Set ℂ := (G.e '' Iic k) ∩ C with hFk
  have hFkc : IsClosed Fk := ((finite_Iic k).image _).inter_of_left _ |>.isClosed
  have hyF : y ∉ Fk := fun h => Set.disjoint_left.1 G.C_disjoint h.2 (G.good_mem y hyG).2
  have hyZ : y ∉ circleThrough x := fun ⟨hxQ, c, hxc, hyc'⟩ => hyc hxQ c hxc hyc'
  set O : Set ℂ := ann a x (m + n) ∩ (circleThrough x)ᶜ ∩ Fkᶜ with hO
  have hOo : IsOpen O :=
    ((isOpen_ann x _).inter (isClosed_circleThrough x).isOpen_compl).inter hFkc.isOpen_compl
  obtain ⟨ε, hε, hεO⟩ := Metric.isOpen_iff.1 hOo y ⟨⟨hyA, hyZ⟩, hyF⟩
  set r : ℝ := min (ε / 2) ((1 / 2 : ℝ) ^ (k + 1)) with hr
  have hr0 : 0 < r := lt_min (half_pos hε) (by positivity)
  have hrO : closedBall y r ⊆ O :=
    (closedBall_subset_ball (lt_of_le_of_lt (min_le_left _ _) (half_lt_self hε))).trans hεO
  refine ⟨y, r, hyG, hr0, min_le_right _ _, fun z hz => (hrO hz).1.1, ?_, ?_⟩
  · intro hxQ c hxc
    rw [Set.disjoint_left]
    exact fun z hz hzc => (hrO hz).1.2 ⟨hxQ, c, hxc, hzc⟩
  · intro i hi hiC hiB
    exact (hrO hiB).2 ⟨⟨i, hi, rfl⟩, hiC⟩

/-- The nodes of the tree: a point and a radius, with the invariant. -/
def node : List ℕ → {p : ℂ × ℝ // G.Good p.1 ∧ 0 < p.2}
  | [] => ⟨(G.root, 1), G.root_good, one_pos⟩
  | n :: t =>
    let N := node t
    let H := (G.child_exists N.property.1 N.property.2).choose_spec.2 t.length n
    ⟨(H.choose, H.choose_spec.choose), H.choose_spec.choose_spec.1,
      H.choose_spec.choose_spec.2.1⟩

/-- The offsets of the tree. -/
def offset (t : List ℕ) : ℕ :=
  (G.child_exists (G.node t).property.1 (G.node t).property.2).choose

/-- The properties of a child node chosen by the construction. -/
theorem node_cons_spec (t : List ℕ) (n : ℕ) :
    let x := (G.node t).val.1
    let y := (G.node (n :: t)).val.1
    let r := (G.node (n :: t)).val.2
    r ≤ (1 / 2 : ℝ) ^ (t.length + 1) ∧ closedBall y r ⊆ ann a x (G.offset t + n) ∧
      (x ∉ Q → ∀ c, x ∈ ratCircle c → Disjoint (closedBall y r) (ratCircle c)) ∧
      (∀ i ≤ t.length, G.e i ∈ C → G.e i ∉ closedBall y r) :=
  ((G.child_exists (G.node t).property.1 (G.node t).property.2).choose_spec.2 t.length
    n).choose_spec.choose_spec.2.2

/-- The annuli around a node lie in the disc of half its radius. -/
theorem offset_spec (t : List ℕ) : 1 / (a (G.offset t) : ℝ) < (G.node t).val.2 / 2 :=
  (G.child_exists (G.node t).property.1 (G.node t).property.2).choose_spec.1

/-- The tree of discs produced by the construction. -/
def toDiscTree : DiscTree K C a where
  d t := (G.node t).val.1
  ρ t := (G.node t).val.2
  off := G.offset
  a_mono := G.a_mono
  a_pos := G.a_pos
  ρ_pos t := (G.node t).property.2
  ρ_le t := by
    cases t with
    | nil => simp [node]
    | cons n t => simpa using (G.node_cons_spec t n).1
  d_mem t := G.good_mem _ (G.node t).property.1
  child_ann t n := (G.node_cons_spec t n).2.1
  ann_small t := G.offset_spec t
  child_circle t n := (G.node_cons_spec t n).2.2.1
  avoid z hz := by
    obtain ⟨i, rfl⟩ := G.C_subset hz
    refine ⟨i + 1, fun t ht => ?_⟩
    cases t with
    | nil => simp at ht
    | cons n t =>
      exact (G.node_cons_spec t n).2.2.2 i (by simp at ht; omega) hz

end GoodSystem

end TopologyByExample.OpenProblems.Solutions.TbeOp1242
