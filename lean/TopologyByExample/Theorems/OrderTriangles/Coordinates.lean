/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart03
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02
public import TopologyByExample.Theorems.Tietze.Diamond
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Parametrizing edges and triangles of finite orders

An oriented triangle is the diamond disk with one side on the lower
arc and the other two on the upper arc. The positive weights determine
the vertices of the open cell and the parameters on the open cell.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EdgeGraph.Realization

/-! ## Barycentric coordinates on a diamond

Parametrize a triangle by the unit ball in the sum norm. The lower arc
is a single side and the upper arc traverses the two remaining sides
in equal time.
-/

section

open Function

open PresentationMoves
open scoped unitInterval

namespace Coordinates

/-- Weight of the middle vertex of the triangle. -/
def mid (d : Diamond) := (d.val.2 + 1 - |d.val.1|) / 2

/-- Weight of the first vertex of the triangle. -/
def fst (d : Diamond) := (1 - mid d - d.val.1) / 2

/-- Weight of the last vertex of the triangle. -/
def last (d : Diamond) := (1 - mid d + d.val.1) / 2

@[fun_prop] theorem continuous_mid : Continuous mid := by unfold mid; fun_prop
@[fun_prop] theorem continuous_fst : Continuous fst := by unfold fst; fun_prop
@[fun_prop] theorem continuous_last : Continuous last := by unfold last; fun_prop

theorem sum (d : Diamond) : fst d + mid d + last d = 1 := by
  unfold fst last
  ring

theorem mid_nonneg (d : Diamond) : 0 ≤ mid d := by
  unfold mid
  linarith [d.property, neg_le_abs d.val.2]

theorem fst_nonneg (d : Diamond) : 0 ≤ fst d := by
  unfold fst mid
  linarith [d.property, le_abs_self d.val.1, le_abs_self d.val.2]

theorem last_nonneg (d : Diamond) : 0 ≤ last d := by
  unfold last mid
  linarith [d.property, neg_le_abs d.val.1, le_abs_self d.val.2]

/-- The open diamond. -/
def Interior (d : Diamond) : Prop := |d.val.1| + |d.val.2| < 1

theorem pos {d : Diamond} (h : Interior d) :
    0 < fst d ∧ 0 < mid d ∧ 0 < last d := by
  unfold Interior at h
  unfold fst last mid
  refine ⟨?_, ?_, ?_⟩ <;>
    linarith [le_abs_self d.val.1, le_abs_self d.val.2, neg_le_abs d.val.1, neg_le_abs d.val.2]

theorem sub (d : Diamond) : last d - fst d = d.val.1 := by
  unfold last fst
  ring

theorem reconstruct (d : Diamond) :
    2 * mid d - 1 + |last d - fst d| = d.val.2 := by
  rw [sub, mid]
  ring

theorem ext {d d' : Diamond} (ha : fst d = fst d') (hb : mid d = mid d')
    (hc : last d = last d') : d = d' := by
  apply Subtype.ext
  apply Prod.ext
  · rw [← sub, ha, hc, sub]
  rw [← reconstruct, ha, hb, hc, reconstruct]

theorem exists_point (a b c : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (h : a + b + c = 1) : ∃ d, fst d = a ∧ mid d = b ∧ last d = c := by
  have hx : |c - a| ≤ 1 - b := abs_le.mpr (by constructor <;> linarith)
  have hd : |c - a| + |(2 * b - 1 + |c - a|)| ≤ 1 := by
    rw [← le_sub_iff_add_le', abs_le]
    constructor <;> linarith
  let d : Diamond := ⟨(c - a, 2 * b - 1 + |c - a|), hd⟩
  have he : mid d = b := by
    change (2 * b - 1 + |c - a| + 1 - |c - a|) / 2 = _
    ring
  refine ⟨d, ?_, he, ?_⟩
  · rw [fst, he]
    change (1 - b - (c - a)) / 2 = a
    linarith
  rw [last, he]
  change (1 - b + (c - a)) / 2 = c
  linarith

theorem lower (t : I) :
    fst (Diamond.lower t) = 1 - t.val ∧ mid (Diamond.lower t) = 0 ∧
      last (Diamond.lower t) = t.val := by
  have h : mid (Diamond.lower t) = 0 := by
    change (|2 * t.val - 1| - 1 + 1 - |2 * t.val - 1|) / 2 = 0
    ring
  refine ⟨?_, h, ?_⟩
  · rw [fst, h]
    change (1 - 0 - (2 * t.val - 1)) / 2 = _
    ring
  rw [last, h]
  change (1 - 0 + (2 * t.val - 1)) / 2 = _
  ring

theorem upper (t : I) :
    mid (Diamond.upper t) = 1 - |2 * t.val - 1| := by
  change (1 - |2 * t.val - 1| + 1 - |2 * t.val - 1|) / 2 = _
  ring

theorem upper_early (t : I) :
    fst (Diamond.upper (early t)) = 1 - t.val ∧ mid (Diamond.upper (early t)) = t.val ∧
      last (Diamond.upper (early t)) = 0 := by
  have h : 2 * (early t).val - 1 = t.val - 1 := by unfold early; dsimp; ring
  have h' := upper (early t)
  rw [h, abs_of_nonpos (sub_nonpos.mpr t.property.2)] at h'
  have h₀ : (Diamond.upper (early t)).val.1 = t.val - 1 := h
  unfold fst last
  rw [h₀]
  refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem upper_late (t : I) :
    fst (Diamond.upper (late t)) = 0 ∧ mid (Diamond.upper (late t)) = 1 - t.val ∧
      last (Diamond.upper (late t)) = t.val := by
  have h : 2 * (late t).val - 1 = t.val := by unfold late; dsimp; ring
  have h' := upper (late t)
  rw [h, abs_of_nonneg t.property.1] at h'
  have h₀ : (Diamond.upper (late t)).val.1 = t.val := h
  unfold fst last
  rw [h₀]
  refine ⟨?_, ?_, ?_⟩ <;> linarith

end Coordinates

end

/-! ## Segments and faces in the order realization

Use linear combinations of the mass-one vertices to describe
individual simplices of dimensions one and two.
-/

section

open Function

open FinitePoset.EdgePath McCord.Realization PresentationMoves
open scoped unitInterval

variable {X : Type*} [PartialOrder X] [Fintype X]

theorem ext {u v : McCord.Realization X} (h : ∀ x, u.weight x = v.weight x) : u = v :=
  Subtype.ext (funext h)

/-- Combine three vertices of a weak chain. -/
def combine (a b c : X) (hab : a ≤ b) (hbc : b ≤ c)
    (u v w : ℝ) (hu : 0 ≤ u) (hv : 0 ≤ v) (hw : 0 ≤ w) (h : u + v + w = 1) :
    McCord.Realization X := by
  let f (x : X) := u * (vertex a).weight x + v * (vertex b).weight x + w * (vertex c).weight x
  have hf (x : X) (hx : 0 < f x) : x = a ∨ x = b ∨ x = c := by
    classical
    by_contra! he
    simp [f, he.1, he.2.1, he.2.2] at hx
  refine ⟨f, ?_, ?_, ?_⟩
  · exact fun x ↦ add_nonneg (add_nonneg (mul_nonneg hu (weight_nonneg _ _))
      (mul_nonneg hv (weight_nonneg _ _))) (mul_nonneg hw (weight_nonneg _ _))
  · simp only [f, Finset.sum_add_distrib, ← Finset.mul_sum, sum_weight, mul_one, h]
  intro x y hx hy
  rcases hf x hx with rfl | rfl | rfl <;> rcases hf y hy with rfl | rfl | rfl <;>
    first | exact .inl le_rfl | exact .inl hab | exact .inl hbc | exact .inl (hab.trans hbc) |
      exact .inr hab | exact .inr hbc | exact .inr (hab.trans hbc)

/-- The affine edge parametrization. -/
def segment (e : Edge X) : C(I, McCord.Realization X) where
  toFun t := combine e.val.1 e.val.2 e.val.2 e.property.le le_rfl
    (1 - t.val) t.val 0 (sub_nonneg.mpr t.property.2) t.property.1 le_rfl (by simp)
  continuous_toFun := by
    apply Continuous.subtype_mk
    apply continuous_pi
    intro x
    change Continuous (fun t : I ↦ (1 - t.val) * (vertex e.val.1).weight x +
      t.val * (vertex e.val.2).weight x + 0 * (vertex e.val.2).weight x)
    fun_prop

theorem segment_weight (e : Edge X) (t : I) (x : X) :
    (segment e t).weight x =
      (1 - t.val) * (vertex e.val.1).weight x + t.val * (vertex e.val.2).weight x := by
  change _ + 0 * (vertex e.val.2).weight x = _
  rw [zero_mul, add_zero]

@[simp] theorem segment_zero (e : Edge X) : segment e 0 = vertex e.val.1 := by
  apply ext
  intro x
  rw [segment_weight]
  simp

@[simp] theorem segment_one (e : Edge X) : segment e 1 = vertex e.val.2 := by
  apply ext
  intro x
  rw [segment_weight]
  simp

/-- A path in the order realization from an edge. -/
def edgePath (e : Edge X) : Path (vertex e.val.1) (vertex e.val.2) :=
  ⟨segment e, segment_zero e, segment_one e⟩

/-- The characteristic map of a strict triangle. -/
def face (s : Triangle X) : C(Diamond, McCord.Realization X) where
  toFun d := combine s.val.1 s.val.2.1 s.val.2.2 s.property.1.le s.property.2.le
    (Coordinates.fst d) (Coordinates.mid d) (Coordinates.last d)
      (Coordinates.fst_nonneg d) (Coordinates.mid_nonneg d) (Coordinates.last_nonneg d)
      (Coordinates.sum d)
  continuous_toFun := by
    apply Continuous.subtype_mk
    apply continuous_pi
    intro x
    change Continuous fun d : Diamond ↦ Coordinates.fst d * (vertex s.val.1).weight x +
      Coordinates.mid d * (vertex s.val.2.1).weight x +
        Coordinates.last d * (vertex s.val.2.2).weight x
    fun_prop

theorem face_weight (s : Triangle X) (d : Diamond) (x : X) :
    (face s d).weight x = Coordinates.fst d * (vertex s.val.1).weight x +
      Coordinates.mid d * (vertex s.val.2.1).weight x +
        Coordinates.last d * (vertex s.val.2.2).weight x := rfl

end

/-! ## Recovery of closed simplices from weights

An open edge or open triangle can be recognized by its positive
weights. The extremal points of the support give the two end vertices.
-/

section

open Function

open FinitePoset.EdgePath McCord.Realization PresentationMoves
open scoped unitInterval

variable {X : Type*} [PartialOrder X] [Fintype X]

theorem fst_weight (e : Edge X) (t : I) : (segment e t).weight e.val.1 = 1 - t.val := by
  classical
  simp [segment_weight, e.property.ne]

theorem last_weight (e : Edge X) (t : I) : (segment e t).weight e.val.2 = t.val := by
  classical
  simp [segment_weight, e.property.ne']

theorem weight_fst (s : Triangle X) (d : Diamond) :
    (face s d).weight s.val.1 = Coordinates.fst d := by
  classical
  simp [face_weight, s.property.1.ne, (s.property.1.trans s.property.2).ne]

theorem weight_mid (s : Triangle X) (d : Diamond) :
    (face s d).weight s.val.2.1 = Coordinates.mid d := by
  classical
  simp [face_weight, s.property.1.ne', s.property.2.ne]

theorem weight_last (s : Triangle X) (d : Diamond) :
    (face s d).weight s.val.2.2 = Coordinates.last d := by
  classical
  simp [face_weight, s.property.2.ne', (s.property.1.trans s.property.2).ne']

theorem segment_support {e : Edge X} {t : I} {x : X} (h : 0 < (segment e t).weight x) :
    x = e.val.1 ∨ x = e.val.2 := by
  classical
  by_contra! hx
  simp [segment_weight, hx.1, hx.2] at h

theorem face_support {s : Triangle X} {d : Diamond} {x : X} (h : 0 < (face s d).weight x) :
    x = s.val.1 ∨ x = s.val.2.1 ∨ x = s.val.2.2 := by
  classical
  by_contra! hx
  simp [face_weight, hx.1, hx.2.1, hx.2.2] at h

/-- The extremities of the support. -/
structure Ends (w : McCord.Realization X) (a b : X) : Prop where
  left : 0 < w.weight a
  right : 0 < w.weight b
  bound : ∀ x, 0 < w.weight x → a ≤ x ∧ x ≤ b

theorem Ends.unique {w z : McCord.Realization X} {a b c d : X}
    (h : Ends w a b) (g : Ends z c d) (e : w = z) : a = c ∧ b = d := by
  subst z
  exact ⟨le_antisymm (h.bound _ g.left).1 (g.bound _ h.left).1,
    le_antisymm (g.bound _ h.right).2 (h.bound _ g.right).2⟩

theorem ends_vertex (x : X) : Ends (vertex x) x x := by
  classical
  refine ⟨by simp, by simp, ?_⟩
  intro y h
  by_cases hy : y = x
  · simp [hy]
  simp [hy] at h

theorem ends_segment (e : Edge X) (t : I) (ht : 0 < t.val) (ht' : t.val < 1) :
    Ends (segment e t) e.val.1 e.val.2 := by
  refine ⟨by rw [fst_weight]; exact sub_pos.mpr ht', by rwa [last_weight], ?_⟩
  intro x h
  rcases segment_support h with rfl | rfl
  · exact ⟨le_rfl, e.property.le⟩
  exact ⟨e.property.le, le_rfl⟩

theorem ends_face (s : Triangle X) (d : Diamond) (hd : Coordinates.Interior d) :
    Ends (face s d) s.val.1 s.val.2.2 := by
  have h := Coordinates.pos hd
  refine ⟨by rw [weight_fst]; exact h.1, by rw [weight_last]; exact h.2.2, ?_⟩
  intro x hx
  rcases face_support hx with rfl | rfl | rfl
  · exact ⟨le_rfl, (s.property.1.trans s.property.2).le⟩
  · exact ⟨s.property.1.le, s.property.2.le⟩
  exact ⟨(s.property.1.trans s.property.2).le, le_rfl⟩

theorem vertex_ne_segment (x : X) {e : Edge X} {t : I} (ht : 0 < t.val)
    (ht' : t.val < 1) : vertex x ≠ segment e t := by
  intro h
  obtain ⟨h₁, h₂⟩ := (ends_vertex x).unique (ends_segment _ t ht ht') h
  exact e.property.ne (h₁.symm.trans h₂)

theorem vertex_ne_face (x : X) {s : Triangle X} {d : Diamond} (hd : Coordinates.Interior d) :
    vertex x ≠ face s d := by
  intro h
  obtain ⟨h₁, h₂⟩ := (ends_vertex x).unique (ends_face _ d hd) h
  exact (s.property.1.trans s.property.2).ne (h₁.symm.trans h₂)

theorem segment_ne_face {e : Edge X} {t : I} (ht : 0 < t.val) (ht' : t.val < 1)
    {s : Triangle X} {d : Diamond} (hd : Coordinates.Interior d) :
    segment e t ≠ face s d := by
  intro h
  obtain ⟨h₁, h₂⟩ := (ends_segment _ t ht ht').unique (ends_face _ d hd) h
  have hx : 0 < (segment e t).weight s.val.2.1 := by
    rw [h, weight_mid]
    exact (Coordinates.pos hd).2.1
  rcases segment_support hx with h' | h'
  · exact s.property.1.ne' (h'.trans h₁)
  exact s.property.2.ne (h'.trans h₂)

theorem segment_inj {e e' : Edge X} {t t' : I} (ha : 0 < t.val) (hb : t.val < 1)
    (hc : 0 < t'.val) (hd : t'.val < 1) (h : segment e t = segment e' t') :
    e = e' ∧ t = t' := by
  obtain ⟨h₁, h₂⟩ := (ends_segment _ t ha hb).unique (ends_segment _ t' hc hd) h
  have he : e = e' := Subtype.ext (Prod.ext h₁ h₂)
  subst e'
  refine ⟨rfl, Subtype.ext ?_⟩
  exact (last_weight e t).symm.trans ((congrArg (fun w ↦ w.weight e.val.2) h).trans
    (last_weight e t'))

theorem face_inj {s s' : Triangle X} {d d' : Diamond}
    (hd : Coordinates.Interior d) (hd' : Coordinates.Interior d') (h : face s d = face s' d') :
    s = s' ∧ d = d' := by
  obtain ⟨h₁, h₂⟩ := (ends_face _ d hd).unique (ends_face _ d' hd') h
  have hx : 0 < (face s' d').weight s.val.2.1 := by
    rw [← h, weight_mid]
    exact (Coordinates.pos hd).2.1
  have hm : s.val.2.1 = s'.val.2.1 := by
    rcases face_support hx with h' | h' | h'
    · exact (s.property.1.ne' (h'.trans h₁.symm)).elim
    · exact h'
    exact (s.property.2.ne (h'.trans h₂.symm)).elim
  have hs : s = s' := Subtype.ext (Prod.ext h₁ (Prod.ext hm h₂))
  subst s'
  refine ⟨rfl, Coordinates.ext ?_ ?_ ?_⟩
  · rw [← weight_fst s, h, weight_fst]
  · rw [← weight_mid s, h, weight_mid]
  rw [← weight_last s, h, weight_last]

end

end TopologyByExample.EdgeGraph.Realization
