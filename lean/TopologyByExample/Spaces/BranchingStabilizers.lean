/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin013
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Point stabilizers in the complete rationally branching tree

Fix a position on the root edge. At each other rational position of that edge,
interchange children numbered zero and one, carrying the entire descendant trees
with them. This permutes edge coordinates by an involution preserving edge lengths
and attachment positions. Reindexing is continuous for the supremum norm and takes
the union of the edges into itself, so it restricts to a homeomorphism of the closure.

Choose the fixed position to be the root coordinate of a given point. A nonzero
coordinate forces the parent coordinate to equal the attachment position, and in
particular forces it to be nonzero. Tracing back to the root shows that the involution
fixes every nonzero coordinate of the given point. It moves the endpoint of the first
child at any other rational position.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.BranchingTree

private def relabel (r : ℝ) (w : Word) (k : Label) : Label :=
  (k.1, if w.length = 0 ∧ r ≠ attach k then Equiv.swap 0 1 k.2 else k.2)

private def twist (r : ℝ) : Word → Word
  | [] => []
  | k :: w => relabel r w k :: twist r w

private theorem twist_length (r : ℝ) (w : Word) : (twist r w).length = w.length := by
  induction w with
  | nil => rfl
  | cons k w ih => simp only [twist, List.length_cons, ih]

private theorem twist_twice (r : ℝ) : Involutive (twist r) := by
  intro w
  induction w with
  | nil => rfl
  | cons k w ih =>
    rw [twist, twist, ih]
    congr 1
    refine Prod.ext rfl ?_
    have he : attach (relabel r w k) = attach k := rfl
    change (if (twist r w).length = 0 ∧ r ≠ attach (relabel r w k) then
      Equiv.swap 0 1 (relabel r w k).2 else (relabel r w k).2) = k.2
    rw [twist_length, he]
    by_cases h : w.length = 0 ∧ r ≠ attach k
    · simp only [relabel, ite_eq_left h]
      exact (Equiv.swap 0 1).symm_apply_apply k.2
    · simp only [relabel, ite_eq_right h]

private theorem twist_axis (r : ℝ) (w j : Word) (s : ℝ) :
    axis w s (twist r j) = axis (twist r w) s j := by
  by_cases he : j = twist r w
  · rw [he, twist_twice r w, axis_self, axis_self]
  · have hj : twist r j ≠ w :=
      fun h ↦ he (((twist_twice r) j).symm.trans (congrArg (twist r) h))
    rw [axis_other w s hj, axis_other _ _ he]

private theorem twist_edge (r : ℝ) (w j : Word) (t : ℝ) :
    edge w t (twist r j) = edge (twist r w) t j := by
  have hb : base w (twist r j) = base (twist r w) j := by
    induction w with
    | nil => rfl
    | cons k w ih =>
      change base w (twist r j) + axis w (scale w * attach k) (twist r j) =
        base (twist r w) j + axis (twist r w) (scale (twist r w) * attach k) j
      rw [ih, twist_axis, show scale (twist r w) = scale w by simp only [scale, twist_length]]
  change base w (twist r j) + axis w (scale w * t) (twist r j) =
    base (twist r w) j + axis (twist r w) (scale (twist r w) * t) j
  rw [hb, twist_axis, show scale (twist r w) = scale w by simp only [scale, twist_length]]

private def reindex (r : ℝ) (x : E) : E :=
  ⟨fun j ↦ x (twist r j), memℓp_infty_iff.mpr ⟨‖x‖, by
    rintro _ ⟨j, rfl⟩
    exact lp.norm_apply_le_norm ENNReal.top_ne_zero x (twist r j)⟩⟩

private theorem continuous_reindex (r : ℝ) : Continuous (reindex r) := by
  suffices LipschitzWith 1 (reindex r) from this.continuous
  refine LipschitzWith.of_dist_le_mul fun x y ↦ ?_
  rw [dist_eq_norm, dist_eq_norm, NNReal.coe_one, one_mul]
  exact lp.norm_le_of_forall_le (norm_nonneg _)
    fun j ↦ lp.norm_apply_le_norm ENNReal.top_ne_zero (x - y) (twist r j)

private theorem mapsTo_reindex (r : ℝ) : MapsTo (reindex r) (closure skeleton)
    (closure skeleton) := by
  refine MapsTo.closure ?_ (continuous_reindex r)
  intro x hx
  obtain ⟨w, t, rfl⟩ := mem_iUnion.mp hx
  exact mem_iUnion.mpr ⟨twist r w, t, lp.ext (funext fun j ↦ (twist_edge r w j t).symm)⟩

private def symmetry (r : ℝ) : Space ≃ₜ Space := by
  let f : Space → Space := fun x ↦ ⟨reindex r x.val, mapsTo_reindex r x.property⟩
  have hc : Continuous f := ((continuous_reindex r).comp continuous_subtypeVal).subtype_mk _
  have hi : Involutive f := fun x ↦
    Subtype.ext (lp.ext (funext fun j ↦ congrArg x.val ((twist_twice r) j)))
  exact ⟨⟨f, f, hi, hi⟩, hc, hc⟩

private theorem twist_fixed (x : Space) (w : Word) (hw : x.val w ≠ 0) :
    twist (x.val []) w = w := by
  induction w with
  | nil => rfl
  | cons k w ih =>
    have hp := parent_eq x hw
    have hw' : x.val w ≠ 0 := hp.symm ▸ (mul_pos (scale_pos w) (attach_pos k)).ne'
    have hn : ¬(w.length = 0 ∧ x.val [] ≠ attach k) := by
      rintro ⟨hl, hne⟩
      obtain rfl := List.length_eq_zero_iff.mp hl
      exact hne (by simpa [scale] using hp)
    simp only [twist, ih hw', relabel, ite_eq_right hn]

private theorem symmetry_fixes (x : Space) : symmetry (x.val []) x = x := by
  refine Subtype.ext (lp.ext (funext fun j ↦ ?_))
  let r := x.val []
  change x.val (twist r j) = x.val j
  by_cases hj : x.val j = 0
  · rw [hj]
    by_contra hn
    have he : twist r j = j := (twist_fixed x _ hn).symm.trans ((twist_twice r) j)
    exact hn (he.symm ▸ hj)
  · rw [show twist r j = j from twist_fixed x j hj]

private theorem symmetry_ne (r : ℝ) : symmetry r ≠ Homeomorph.refl Space := by
  obtain ⟨q, hq⟩ : ∃ q : {q : ℚ // 0 < q ∧ q < 1}, r ≠ (q.val : ℝ) := by
    by_cases h : r = 1 / 2
    · exact ⟨⟨1 / 3, by norm_num⟩, by norm_num [h]⟩
    · exact ⟨⟨1 / 2, by norm_num⟩, by simpa using h⟩
  let w : Word := [(q, 0)]
  have hn : twist r w ≠ w := by
    simp [w, twist, relabel, attach, hq]
  intro he
  have ht := congrArg (fun e : Space ≃ₜ Space ↦ (e (point w 1)).val w) he
  change edge w 1 (twist r w) = edge w 1 w at ht
  rw [edge_coord_zero _ (twist_length r w).ge hn, edge_self, mul_one] at ht
  exact (scale_pos w).ne ht

/-- Every point of the complete rationally branching tree is fixed by a nonidentity
self-homeomorphism. -/
public theorem stabilizer (x : Space) :
    ∃ e : Space ≃ₜ Space, e x = x ∧ e ≠ Homeomorph.refl Space :=
  ⟨symmetry (x.val []), symmetry_fixes x, symmetry_ne _⟩

/-- The tree has a nonidentity homeomorphism fixing the origin of its root edge. -/
public theorem not_rigid : ¬RigidSpace Space := by
  intro h
  obtain ⟨e, -, he⟩ := stabilizer (point [] 0)
  exact he (h.out e)

end TopologyByExample.OpenProblems.Solutions.BranchingTree
